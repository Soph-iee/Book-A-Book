import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:book_a_book/src/features/books/data/models/book_metadata_repository.dart';
import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/domain/book_listing_draft.dart';
import 'package:book_a_book/src/features/books/presentation/view_models/books_view_model.dart';
import 'package:book_a_book/src/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:book_a_book/src/features/profile/data/profile_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../widgets/list_book_bottom_action.dart';
import '../widgets/list_book_entry_method.dart';
import '../widgets/list_book_step_five.dart';
import '../widgets/list_book_step_four.dart';
import '../widgets/list_book_step_one.dart';
import '../widgets/list_book_step_three.dart';
import '../widgets/list_book_step_two.dart';
import '../widgets/list_book_styles.dart';
import '../widgets/list_book_top_bar.dart';

class ListBookScreen extends ConsumerStatefulWidget {
  const ListBookScreen({super.key});

  @override
  ConsumerState<ListBookScreen> createState() => _ListBookScreenState();
}

class _ListBookScreenState extends ConsumerState<ListBookScreen> {
  final _searchController = TextEditingController();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _yearController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _readerNoteController = TextEditingController();
  final _locationController = TextEditingController();

  ListBookEntryMethod _entryMethod = ListBookEntryMethod.search;
  int _step = 1;
  int _lendingDays = 14;
  BookCondition _condition = BookCondition.good;
  DateTime? _availableFrom;
  DateTime? _availableUntil;
  Book? _selectedBook;
  List<Book> _results = const [];
  bool _isSearching = false;
  bool _isPublishing = false;
  String? _searchError;
  bool _manualEntry = false;

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _authorController.dispose();
    _yearController.dispose();
    _descriptionController.dispose();
    _readerNoteController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ListBookColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ListBookTopBar(onBack: _goBack, onExit: _confirmExit),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 768),
                  child: _stepContent(),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 768),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_step != 2)
                  ListBookBottomAction(
                    step: _step,
                    onPressed: _step == 5 ? _publishListing : _nextStep,
                    isLoading: _isPublishing,
                  ),
                if (_step != 4)
                  HomeBottomNav(
                    currentIndex: HomeBottomNav.listIndex,
                    onTap: _onNavTap,
                    onListTap: () {},
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (_step) {
      1 => ListBookStepOne(
        entryMethod: _entryMethod,
        searchController: _searchController,
        searchDecoration: _decoration(),
        onMethodChanged: (method) {
          setState(() => _entryMethod = method);
        },
        onSearchSubmitted: (_) => _startFlow(),
      ),
      2 => ListBookStepTwo(
        searchController: _searchController,
        titleController: _titleController,
        authorController: _authorController,
        yearController: _yearController,
        isSearching: _isSearching,
        searchError: _searchError,
        results: _results,
        manualEntry: _manualEntry,
        selectedBook: _selectedBook,
        onSearch: _searchBooks,
        onManualEntry: _useManualEntry,
        onSelectBook: _selectBook,
        onContinue: _nextStep,
        onPhotoUpload: _photoUploadUnavailable,
      ),
      3 => ListBookStepThree(
        condition: _condition,
        descriptionController: _descriptionController,
        descriptionDecoration: _decoration(
          hint: 'Light wear on the lower spine; pages are clean.',
        ),
        onConditionChanged: (condition) {
          setState(() => _condition = condition);
        },
        onPhotoUpload: _photoUploadUnavailable,
      ),
      4 => ListBookStepFour(
        readerNoteController: _readerNoteController,
        readerNoteDecoration: _decoration(),
        availableFrom: _availableFrom,
        availableUntil: _availableUntil,
        lendingDays: _lendingDays,
        locationController: _locationController,
        fieldDecoration: _decoration(),
        onFromSelected: (date) {
          setState(() => _availableFrom = date);
        },
        onUntilSelected: (date) {
          setState(() => _availableUntil = date);
        },
        onLendingDaysSelected: (days) {
          setState(() => _lendingDays = days);
        },
      ),
      _ => ListBookStepFive(
        selectedBook: _selectedBook,
        titleController: _titleController,
        authorController: _authorController,
        condition: _condition,
        locationController: _locationController,
      ),
    };
  }

  InputDecoration _decoration({
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? prefixText,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: prefixIcon == null
          ? null
          : Padding(padding: EdgeInsets.all(14.w), child: prefixIcon),
      prefixIconConstraints: prefixIcon == null
          ? null
          : BoxConstraints(minWidth: 44.w, minHeight: 44.h),
      suffixIcon: suffixIcon,
      prefixText: prefixText,
      filled: true,
      fillColor: const Color(0xFFEBEFE6),
      hintStyle: listBookSans(14, FontWeight.w400, color: ListBookColors.muted),
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: ListBookColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: ListBookColors.green),
      ),
    );
  }

  Future<void> _searchBooks() async {
    FocusScope.of(context).unfocus();
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(
        () => _searchError = 'Enter a title, author, or ISBN to search.',
      );
      return;
    }

    setState(() {
      _isSearching = true;
      _searchError = null;
      _selectedBook = null;
      _titleController.clear();
      _authorController.clear();
      _yearController.clear();
    });

    try {
      final results = await ref.read(bookSearchProvider(query).future);
      if (!mounted) return;
      setState(() {
        _results = results;
        _isSearching = false;
      });
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _isSearching = false;
        _searchError = 'Book search failed: $error';
      });
    }
  }

  void _startFlow() {
    if (_entryMethod == ListBookEntryMethod.scan) {
      _showMessage(
        'Barcode scanning is unavailable. You can enter the ISBN in search.',
      );
      return;
    }
    if (_entryMethod == ListBookEntryMethod.manual) {
      _useManualEntry();
      return;
    }
    setState(() => _step = 2);
    _searchBooks();
  }

  void _useManualEntry() {
    setState(() {
      _manualEntry = true;
      _selectedBook = null;
      _results = const [];
      _searchError = null;
      _titleController.clear();
      _authorController.clear();
      _yearController.clear();
      _step = 2;
    });
  }

  void _selectBook(Book book) {
    setState(() {
      _manualEntry = false;
      _selectedBook = book;
      _titleController.text = book.title;
      _authorController.text = book.author;
      _yearController.clear();
    });
  }

  void _nextStep() {
    switch (_step) {
      case 1:
        _startFlow();
      case 2:
        if (_titleController.text.trim().isEmpty ||
            _authorController.text.trim().isEmpty) {
          _showMessage('Add a title and author before continuing.');
          return;
        }
        setState(() => _step = 3);
      case 3:
        setState(() => _step = 4);
      case 4:
        setState(() => _step = 5);
    }
  }

  Future<void> _publishListing() async {
    if (_isPublishing) return;

    final title = _titleController.text.trim();
    final author = _authorController.text.trim();
    if (title.isEmpty || author.isEmpty) {
      _showMessage('Add a title and author before publishing.');
      return;
    }

    final yearText = _yearController.text.trim();
    final year = yearText.isEmpty ? null : int.tryParse(yearText);
    if (yearText.isNotEmpty && year == null) {
      _showMessage('Enter a valid publication year.');
      return;
    }

    final availableFrom = _availableFrom;
    final availableUntil = _availableUntil;
    if (availableFrom != null &&
        availableUntil != null &&
        availableUntil.isBefore(availableFrom)) {
      _showMessage('The end date must be on or after the start date.');
      return;
    }

    setState(() => _isPublishing = true);
    try {
      final profile = await ref.read(profileRepositoryProvider).ensureCurrent();
      if (!mounted) return;
      if (profile == null) {
        context.go(AppRoute.signIn.path);
        return;
      }

      final draft = BookListingDraft(
        title: title,
        author: author,
        condition: _condition,
        maxLendingDays: _lendingDays,
        isbn: _optionalText(_selectedBook?.isbn ?? ''),
        publicationYear: year,
        description: _optionalText(_descriptionController.text),
        readerNote: _optionalText(_readerNoteController.text),
        availableFrom: availableFrom,
        availableUntil: availableUntil,
        meetupArea: _optionalText(_locationController.text),
      );

      BookMetadata? metadata;
      try {
        metadata = await ref
            .read(bookMetadataRepositoryProvider)
            .generate(
              title: title,
              author: author,
              isbn: draft.isbn,
              description: draft.description,
            )
            .timeout(const Duration(seconds: 15));
      } on Object {
        // AI is optional; continue publishing without its metadata.
      }
      if (!mounted) return;

      await ref
          .read(booksViewModelProvider.notifier)
          .createListing(
            draft,
            ownerId: profile.id,
            aiSummary: metadata?.aiSummary,
            whyRead: metadata?.whyRead,
            genre: metadata?.genre,
            tags: metadata?.tags ?? const [],
          );
      if (!mounted) return;

      ref.invalidate(booksViewModelProvider);
      _showMessage('Book listing published.');
      context.go(AppRoute.books.path);
    } on Object catch (error) {
      if (!mounted) return;
      _showMessage('Could not publish listing: $error');
    } finally {
      if (mounted) setState(() => _isPublishing = false);
    }
  }

  void _goBack() {
    if (_step > 1) {
      setState(() => _step -= 1);
      return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoute.home.path);
    }
  }

  Future<void> _confirmExit() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit listing?'),
        content: const Text('Your progress in this listing flow will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep editing'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Exit'),
          ),
        ],
      ),
    );
    if (shouldExit == true && mounted) context.go(AppRoute.home.path);
  }

  void _photoUploadUnavailable() {
    _showMessage('Photo upload is not connected yet.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  String? _optionalText(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  void _onNavTap(int index) {
    switch (index) {
      case 0:
        context.go(AppRoute.home.path);
      case 1:
        context.go(AppRoute.books.path);
      case 3:
        _showMessage('Activity is not wired up yet.');
      case 4:
        _showMessage('Profile is not wired up yet.');
    }
  }
}
