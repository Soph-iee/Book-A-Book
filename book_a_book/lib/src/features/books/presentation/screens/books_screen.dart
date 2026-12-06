import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/async_value_view.dart';
import '../../../home/presentation/widgets/home_bottom_nav.dart';
import '../../domain/book.dart';
import '../view_models/books_view_model.dart';
import '../widgets/book_card.dart';

class BooksScreen extends ConsumerStatefulWidget {
  const BooksScreen({super.key});

  @override
  ConsumerState<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends ConsumerState<BooksScreen> {
  static const _canvas = Color(0xFFF6FBF1);
  static const _newArrivals = [
    _BookPreview(
      title: 'The Death of Vivek Oji',
      author: 'Akwaeke Emezi',
      price: 'Sample price · \$14.99',
      image: 'assets/images/explore_new_arrival_vivek_oji.png',
    ),
    _BookPreview(
      title: 'My Sister, the Serial Killer',
      author: 'Oyinkan Braithwaite',
      price: 'Sample price · \$12.99',
      image: 'assets/images/explore_new_arrival_sister_serial_killer.png',
    ),
    _BookPreview(
      title: 'Homegoing',
      author: 'Yaa Gyasi',
      price: 'Sample price · \$16.99',
      image: 'assets/images/explore_new_arrival_homegoing.png',
    ),
  ];

  static const _popularBooks = [
    _PopularBook(
      title: 'Things Fall Apart',
      author: 'Chinua Achebe',
      image: 'assets/images/explore_popular_things_fall_apart.png',
    ),
    _PopularBook(
      title: 'Americanah',
      author: 'Chimamanda Ngozi Adichie',
      image: 'assets/images/explore_popular_americanah.png',
    ),
  ];

  final _searchController = TextEditingController();
  var _showLendingCatalog = false;
  var _catalogQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _canvas,
      body: SafeArea(
        child: _showLendingCatalog
            ? _buildLendingCatalog()
            : _buildExploreLanding(),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildBuyBooksBar(),
            HomeBottomNav(
              currentIndex: 1,
              onTap: _handleBottomNavTap,
              onListTap: () => context.go(AppRoute.listBook.path),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreLanding() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth < 360
            ? Insets.sm
            : Insets.reg;

        return SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  Insets.lg,
                  horizontalPadding,
                  Insets.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Explore',
                      style: AppTextStyle.heroTitle.copyWith(
                        color: AppColors.primary,
                        fontSize: 32.sp,
                      ),
                    ),
                    Insets.xs.verticalSpace,
                    Text(
                      'Find books to borrow from your community, or discover '
                      'your next favorite read.',
                      style: AppTextStyle.heroBody.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    Insets.lg.verticalSpace,
                    _buildSearchField(
                      onSubmitted: (query) => _openLenderCatalog(query: query),
                    ),
                    Insets.xl.verticalSpace,
                    _buildCommunityExchangeCard(),
                    Insets.xl.verticalSpace,
                    _buildNewArrivalsSection(),
                    Insets.xl.verticalSpace,
                    _buildCuratedCollectionSection(),
                    Insets.xl.verticalSpace,
                    _buildPopularSection(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchField({required ValueChanged<String> onSubmitted}) {
    return TextField(
      key: const ValueKey('explore-search-field'),
      controller: _searchController,
      textInputAction: TextInputAction.search,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: 'Search titles, authors, or genres',
        prefixIcon: Padding(
          padding: EdgeInsets.all(Insets.md),
          child: SvgPicture.asset('assets/svg/explore_search.svg'),
        ),
        prefixIconConstraints: BoxConstraints(minWidth: 48.w, minHeight: 48.h),
        fillColor: AppColors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: AppColors.outlineVariant, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: AppColors.brandGreen, width: 1.5.w),
        ),
      ),
    );
  }

  Widget _buildCommunityExchangeCard() {
    return Container(
      padding: EdgeInsets.all(Insets.lg),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F1E5),
        borderRadius: AppRadius.lgAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset('assets/svg/explore_community_exchange.svg'),
              Insets.sm.horizontalSpace,
              Expanded(
                child: Text(
                  'Community Exchange',
                  style: AppTextStyle.sectionTitle.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          Insets.sm.verticalSpace,
          Text(
            'Borrow a great read from someone nearby and share stories '
            'with your community.',
            style: AppTextStyle.body.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          Insets.md.verticalSpace,
          FilledButton(
            key: const ValueKey('find-lenders-button'),
            onPressed: _openLenderCatalog,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Find Lenders'),
                Insets.sm.horizontalSpace,
                SvgPicture.asset('assets/svg/explore_external_arrow.svg'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewArrivalsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSectionHeader(
          title: 'New Arrivals',
          actionLabel: 'View all',
          onAction: _showPurchaseNotice,
        ),
        Insets.xs.verticalSpace,
        Text(
          'Sample prices · checkout is coming soon',
          style: AppTextStyle.statLabel.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        Insets.md.verticalSpace,
        SizedBox(
          height: 330.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _newArrivals.length,
            separatorBuilder: (context, index) => Insets.md.horizontalSpace,
            itemBuilder: (context, index) =>
                _buildArrivalCard(_newArrivals[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildArrivalCard(_BookPreview book) {
    return SizedBox(
      width: 156.w,
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: AppColors.cardBorder, width: 1.w),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _showPurchaseNotice,
          child: Padding(
            padding: EdgeInsets.all(Insets.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: AppRadius.smAll,
                  child: Image.asset(
                    book.image,
                    width: double.infinity,
                    height: 184.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Insets.sm.verticalSpace,
                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.cardTitle.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.cardAuthor.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
                const Spacer(),
                Text(
                  book.price,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.badgeLabel.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCuratedCollectionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: SvgPicture.asset(
              'assets/svg/explore_curated_collection.svg',
            ),
          ),
        ),
        Insets.sm.verticalSpace,
        _buildSectionHeader(
          title: 'Curated Collections',
          actionLabel: 'Explore',
          onAction: _showCollectionsNotice,
        ),
        Insets.md.verticalSpace,
        Material(
          color: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mdAll,
            side: BorderSide(color: AppColors.cardBorder, width: 1.w),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _showCollectionsNotice,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  'assets/images/explore_nigerian_authors.png',
                  height: 180.h,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: EdgeInsets.all(Insets.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nigerian Authors',
                        style: AppTextStyle.cardTitle.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      Insets.xs.verticalSpace,
                      Text(
                        'Stories and voices from across Nigeria.',
                        style: AppTextStyle.body.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPopularSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            SvgPicture.asset('assets/svg/explore_popular.svg'),
            Insets.sm.horizontalSpace,
            Expanded(
              child: Text(
                'Popular with Readers',
                style: AppTextStyle.sectionTitle.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        Insets.md.verticalSpace,
        ..._popularBooks.map(_buildPopularBookTile),
      ],
    );
  }

  Widget _buildPopularBookTile(_PopularBook book) {
    return Padding(
      padding: EdgeInsets.only(bottom: Insets.sm),
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: AppColors.cardBorder, width: 1.w),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _openLenderCatalog(query: book.title),
          child: Padding(
            padding: EdgeInsets.all(Insets.sm),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: AppRadius.smAll,
                  child: Image.asset(
                    book.image,
                    width: 48.w,
                    height: 64.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Insets.md.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: AppTextStyle.cardTitle.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      Insets.xs.verticalSpace,
                      Text(
                        book.author,
                        style: AppTextStyle.cardAuthor.copyWith(
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                SvgPicture.asset('assets/svg/explore_external_arrow.svg'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String actionLabel,
    required VoidCallback onAction,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTextStyle.sectionTitle.copyWith(color: AppColors.primary),
          ),
        ),
        TextButton(
          onPressed: onAction,
          child: Text(actionLabel, style: AppTextStyle.viewAll),
        ),
      ],
    );
  }

  Widget _buildLendingCatalog() {
    final query = _catalogQuery.trim();
    final asyncBooks = query.isEmpty
        ? ref.watch(booksViewModelProvider)
        : ref.watch(bookSearchProvider(query));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(Insets.md, Insets.sm, Insets.reg, 0),
          child: Row(
            children: [
              IconButton(
                tooltip: 'Back to Explore',
                onPressed: () => setState(() {
                  _showLendingCatalog = false;
                }),
                icon: SvgPicture.asset('assets/svg/explore_back.svg'),
              ),
              Insets.xs.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Find Lenders',
                      style: AppTextStyle.sectionTitle.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Browse books available to borrow',
                      style: AppTextStyle.statLabel.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Insets.reg,
            vertical: Insets.sm,
          ),
          child: _buildSearchField(onSubmitted: _applyCatalogQuery),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => _refreshLenders(query),
            child: AsyncValueView<List<Book>>(
              value: asyncBooks,
              onRetry: () => _retryLenderQuery(query),
              builder: (books) {
                if (books.isEmpty) {
                  return LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height: constraints.maxHeight,
                        child: const EmptyStateView(
                          message: 'No books available right now.',
                        ),
                      ),
                    ),
                  );
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900
                        ? 4
                        : constraints.maxWidth >= 600
                        ? 3
                        : 2;

                    return GridView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(Insets.md),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: Insets.md,
                        mainAxisSpacing: Insets.md,
                        mainAxisExtent: 360.h,
                      ),
                      itemCount: books.length,
                      itemBuilder: (context, index) {
                        final book = books[index];
                        return BookCard(
                          book: book,
                          ownerRating: null,
                          width: null,
                          onTap: () =>
                              context.go(AppRoute.bookDetailPath(book.id)),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBuyBooksBar() {
    return Container(
      decoration: BoxDecoration(
        color: _canvas,
        border: Border(
          top: BorderSide(color: AppColors.outlineVariant, width: 0.7.w),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: Insets.sm, vertical: Insets.xs),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            onPressed: _handleBuyBarBack,
            icon: SvgPicture.asset('assets/svg/explore_back.svg'),
          ),
          Expanded(
            child: InkWell(
              key: const ValueKey('buy-books-preview'),
              onTap: _showPurchaseNotice,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: Insets.xs),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Buy Books',
                      style: AppTextStyle.sectionTitle.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Preview only · checkout coming soon',
                      style: AppTextStyle.statLabel.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Cart. Purchases are coming soon.',
            onPressed: _showPurchaseNotice,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset('assets/svg/explore_cart.svg'),
                Positioned(
                  top: -2.h,
                  right: -3.w,
                  child: Container(
                    width: 7.w,
                    height: 7.w,
                    decoration: const BoxDecoration(
                      color: Color(0xFFC94A3A),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openLenderCatalog({String? query}) {
    FocusScope.of(context).unfocus();
    setState(() {
      _showLendingCatalog = true;
      if (query != null) {
        _searchController.text = query;
        _catalogQuery = query.trim();
      } else {
        _catalogQuery = _searchController.text.trim();
      }
    });
  }

  void _applyCatalogQuery(String query) {
    FocusScope.of(context).unfocus();
    setState(() => _catalogQuery = query.trim());
  }

  Future<void> _refreshLenders(String query) async {
    if (query.isEmpty) {
      await ref.read(booksViewModelProvider.notifier).refresh();
    } else {
      ref.invalidate(bookSearchProvider(query));
      await ref.read(bookSearchProvider(query).future);
    }
  }

  void _retryLenderQuery(String query) {
    if (query.isEmpty) {
      ref.invalidate(booksViewModelProvider);
    } else {
      ref.invalidate(bookSearchProvider(query));
    }
  }

  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0:
        context.go(AppRoute.home.path);
        return;
      case 1:
        if (_showLendingCatalog) {
          setState(() => _showLendingCatalog = false);
        }
        return;
      case 3:
        _showNotice('Activity is not wired up yet.');
        return;
      case 4:
        _showNotice('Profile is not wired up yet.');
        return;
    }
  }

  void _handleBuyBarBack() {
    if (_showLendingCatalog) {
      setState(() => _showLendingCatalog = false);
      return;
    }

    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoute.home.path);
    }
  }

  void _showPurchaseNotice() {
    _showNotice('Purchasing is not connected yet. This is a preview.');
  }

  void _showCollectionsNotice() {
    _showNotice('Curated collections are coming soon.');
  }

  void _showNotice(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _BookPreview {
  const _BookPreview({
    required this.title,
    required this.author,
    required this.price,
    required this.image,
  });

  final String title;
  final String author;
  final String price;
  final String image;
}

class _PopularBook {
  const _PopularBook({
    required this.title,
    required this.author,
    required this.image,
  });

  final String title;
  final String author;
  final String image;
}
