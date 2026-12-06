import "@supabase/functions-js/edge-runtime.d.ts";
import { withSupabase } from "@supabase/server";

type BookMetadata = {
  ai_summary: string | null;
  why_read: string | null;
  genre: string | null;
  tags: string[];
};

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function jsonResponse(body: unknown, status = 200): Response {
  return Response.json(body, { status, headers: corsHeaders });
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function isBookMetadata(value: unknown): value is BookMetadata {
  return (
    isRecord(value) &&
    (typeof value.ai_summary === "string" || value.ai_summary === null) &&
    (typeof value.why_read === "string" || value.why_read === null) &&
    (typeof value.genre === "string" || value.genre === null) &&
    Array.isArray(value.tags) &&
    value.tags.length <= 8 &&
    value.tags.every((tag: unknown) => typeof tag === "string")
  );
}

function optionalText(value: unknown, maxLength: number): string | null {
  if (typeof value !== "string") return null;
  const text = value.trim();
  return text.length === 0 ? null : text.slice(0, maxLength);
}

export default {
  fetch: withSupabase({ auth: "user" }, async (request, _ctx) => {
    if (request.method === "OPTIONS") {
      return new Response("ok", { headers: corsHeaders });
    }

    if (request.method !== "POST") {
      return jsonResponse({ error: "Use POST." }, 405);
    }

    let input: unknown;
    try {
      input = await request.json();
    } catch {
      return jsonResponse({ error: "Request body must be valid JSON." }, 400);
    }

    if (
      !isRecord(input) ||
      typeof input.title !== "string" ||
      !input.title.trim() ||
      typeof input.author !== "string" ||
      !input.author.trim()
    ) {
      return jsonResponse(
        { error: "Provide a book title and author." },
        400,
      );
    }

    const accountId = Deno.env.get("CLOUDFLARE_ACCOUNT_ID")?.trim();
    const apiToken = Deno.env.get("CLOUDFLARE_API_TOKEN")?.trim();

    if (!accountId || !apiToken) {
      return jsonResponse(
        { error: "Cloudflare credentials are not configured." },
        500,
      );
    }

    const book = {
      title: input.title.trim().slice(0, 200),
      author: input.author.trim().slice(0, 200),
      isbn: optionalText(input.isbn, 32),
      description: optionalText(input.description, 4000),
    };

    let cloudflareResponse: Response;
    try {
      cloudflareResponse = await fetch(
        `https://api.cloudflare.com/client/v4/accounts/${accountId}/ai/v1/chat/completions`,
        {
          method: "POST",
          headers: {
            Authorization: `Bearer ${apiToken}`,
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
           model: "@cf/google/gemma-4-26b-a4b-it",
            messages: [
              {
                role: "system",
                content:
                  "Return a JSON object with exactly these keys: ai_summary, why_read, genre, tags. Use the supplied book details and reliable knowledge. Do not invent plot facts. If uncertain, use null for ai_summary, why_read, or genre. Keep summaries concise and spoiler-free. Return tags as a short array of strings.",
              },
              {
                role: "user",
                content: JSON.stringify(book),
              },
            ],
            response_format: { type: "json_object" },
            max_tokens: 1000,
            temperature: 0.2,
          }),
        },
      );
    } catch {
      return jsonResponse({ error: "Could not reach Cloudflare AI." }, 502);
    }

 if (!cloudflareResponse.ok) {
  const providerError = await cloudflareResponse.text();

  console.error("Cloudflare AI error", {
    status: cloudflareResponse.status,
    response: providerError.slice(0, 1000),
  });
      return jsonResponse({ error: "Cloudflare AI request failed." }, 502);
    }

    let responseBody: unknown;
    try {
      responseBody = await cloudflareResponse.json();
    } catch {
      return jsonResponse(
        { error: "Cloudflare returned an invalid response." },
        502,
      );
    }

    if (!isRecord(responseBody) || !Array.isArray(responseBody.choices)) {
      return jsonResponse(
        { error: "Cloudflare returned an unexpected response." },
        502,
      );
    }

    const firstChoice: unknown = responseBody.choices[0];
    if (
      !isRecord(firstChoice) ||
      !isRecord(firstChoice.message) ||
      typeof firstChoice.message.content !== "string"
    ) {
      return jsonResponse(
        { error: "Cloudflare returned an unexpected response." },
        502,
      );
    }

  const content = firstChoice.message.content.trim();
let metadata: unknown;
try {
  metadata = JSON.parse(content);
} catch {
  return jsonResponse({ error: "AI response was not valid JSON." }, 502);
}

    if (!isBookMetadata(metadata)) {
      return jsonResponse(
        { error: "AI response did not match the expected fields." },
        502,
      );
    }

    return jsonResponse(metadata);
  }),
};
