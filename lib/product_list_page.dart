import 'package:flutter/material.dart';
import '../api.dart';
import '../models/product_dummyjson.dart';
import '../widgets/app_drawer.dart';
import '../product_detail_page.dart';

// ==============================================
// PRODUCT LIST PAGE
// ==============================================
class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  List<Product> allProducts = [];
  List<Product> filteredProducts = [];
  List<String> categories = [];
  bool isLoading = true;
  String? errorMessage;

  String searchText = "";
  String selectedCategory = "all";
  String? selectedBrand;
  String sortBy = "default"; // default, price_asc, price_desc, rating_asc, rating_desc
  double minPrice = 0;
  double maxPrice = 10000;
  double minRating = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    
    try {
      // Load products và categories song song
      final results = await Future.wait([
        testapi.getAlLProduct(),
        testapi.getCategories(),
      ]);
      
      allProducts = results[0] as List<Product>;
      categories = results[1] as List<String>;
      
      // Tính max price từ products
      if (allProducts.isNotEmpty) {
        final prices = allProducts.map((p) => p.price).toList();
        maxPrice = prices.reduce((a, b) => a > b ? a : b);
      }
      
      setState(() {
        filteredProducts = allProducts;
        isLoading = false;
      });
      
      // Áp dụng filter ban đầu
      filterProducts();
    } catch (e) {
      setState(() {
        errorMessage = "Không thể tải dữ liệu. Vui lòng thử lại.";
        isLoading = false;
      });
      debugPrint("Error loading products: $e");
    }
  }

  // Lọc tìm kiếm + danh mục + brand + giá + rating
  Future<void> filterProducts() async {
    setState(() {
      isLoading = true;
    });
    
    try {
      List<Product> products = [];
      
      // Nếu có search text, dùng search API
      if (searchText.isNotEmpty) {
        products = await testapi.searchProducts(searchText);
      }
      // Nếu chọn category cụ thể, dùng category API
      else if (selectedCategory != "all") {
        products = await testapi.getProductsByCategory(selectedCategory);
      }
      // Nếu không, lấy tất cả
      else {
        products = List.from(allProducts);
      }
      
      // Áp dụng các filter client-side (brand, price, rating)
      filteredProducts = products.where((p) {
        // Lọc theo brand
        bool matchBrand = selectedBrand == null || selectedBrand == "all"
            ? true
            : p.brand?.toLowerCase() == selectedBrand?.toLowerCase();
        
        // Lọc theo giá
        bool matchPrice = p.price >= minPrice && p.price <= maxPrice;
        
        // Lọc theo rating
        bool matchRating = p.rating >= minRating;
        
        return matchBrand && matchPrice && matchRating;
      }).toList();
      
      // Sắp xếp sản phẩm
      _sortProducts();
      
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Không thể lọc sản phẩm. Vui lòng thử lại.";
        isLoading = false;
      });
      debugPrint("Error filtering products: $e");
    }
  }
  
  // Sắp xếp sản phẩm
  void _sortProducts() {
    switch (sortBy) {
      case "price_asc":
        filteredProducts.sort((a, b) => a.price.compareTo(b.price));
        break;
      case "price_desc":
        filteredProducts.sort((a, b) => b.price.compareTo(a.price));
        break;
      case "rating_asc":
        filteredProducts.sort((a, b) => a.rating.compareTo(b.rating));
        break;
      case "rating_desc":
        filteredProducts.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case "name_asc":
        filteredProducts.sort((a, b) => a.title.compareTo(b.title));
        break;
      case "name_desc":
        filteredProducts.sort((a, b) => b.title.compareTo(a.title));
        break;
      default:
        // Giữ nguyên thứ tự
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: _buildSearchBar(),
      ),
      body: Column(
        children: [
          if (!isLoading && errorMessage == null) ...[
            _buildCategoryFilter(),
            _buildAdvancedFilters(),
          ],
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
    );
  }

  // ===========================================================
  // SEARCH BAR
  // ===========================================================
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(24),
      ),
      child: TextField(
        onChanged: (value) {
          searchText = value;
          // Debounce search để tránh gọi API quá nhiều
          Future.delayed(const Duration(milliseconds: 500), () {
            if (mounted && searchText == value) {
              filterProducts();
            }
          });
        },
        decoration: const InputDecoration(
          hintText: "Tìm kiếm sản phẩm...",
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }

  // ===========================================================
  // BODY CONTENT
  // ===========================================================
  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: loadData,
              icon: const Icon(Icons.refresh),
              label: const Text("Thử lại"),
            ),
          ],
        ),
      );
    }
    
    if (filteredProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              "Không tìm thấy sản phẩm nào",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              "Thử tìm kiếm với từ khóa khác",
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }
    
    return _buildResponsiveGrid();
  }

  // ===========================================================
  // CATEGORY FILTER
  // ===========================================================
  Widget _buildCategoryFilter() {
    // Sử dụng categories từ API
    List<Map<String, String>> categoryList = [
      {"label": "Tất cả", "value": "all"},
      ...categories.map((cat) => {
        "label": _formatCategoryLabel(cat),
        "value": cat.toLowerCase(),
      }),
    ];

    return Container(
      height: 55,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: categoryList.map((cat) {
          bool isSelected = selectedCategory == cat["value"];

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = cat["value"]!;
              });
              filterProducts(); // Async function
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? Colors.blue : Colors.grey.shade300,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isSelected ? Colors.blue.withOpacity(0.3) : Colors.black12,
                    blurRadius: isSelected ? 4 : 2,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  cat["label"]!,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ===========================================================
  // ADVANCED FILTERS
  // ===========================================================
  Widget _buildAdvancedFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildBrandFilter(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSortFilter(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildPriceRangeFilter(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildRatingFilter(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandFilter() {
    // Lấy danh sách brands từ products
    Set<String> uniqueBrands = allProducts
        .where((p) => p.brand != null && p.brand!.isNotEmpty)
        .map((p) => p.brand!)
        .toSet();
    List<String> sortedBrands = uniqueBrands.toList()..sort();
    
    List<String> brands = ["Tất cả", ...sortedBrands];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButton<String>(
        value: selectedBrand ?? "Tất cả",
        isExpanded: true,
        underline: const SizedBox(),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
        items: brands.map((brand) {
          return DropdownMenuItem<String>(
            value: brand,
            child: Text(
              brand,
              style: const TextStyle(fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            selectedBrand = value == "Tất cả" ? null : value;
          });
          filterProducts(); // Async function
        },
      ),
    );
  }

  Widget _buildSortFilter() {
    final sortOptions = [
      {"label": "Mặc định", "value": "default"},
      {"label": "Giá: Tăng dần", "value": "price_asc"},
      {"label": "Giá: Giảm dần", "value": "price_desc"},
      {"label": "Đánh giá: Cao nhất", "value": "rating_desc"},
      {"label": "Đánh giá: Thấp nhất", "value": "rating_asc"},
      {"label": "Tên: A-Z", "value": "name_asc"},
      {"label": "Tên: Z-A", "value": "name_desc"},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButton<String>(
        value: sortBy,
        isExpanded: true,
        underline: const SizedBox(),
        icon: const Icon(Icons.sort, color: Colors.grey, size: 20),
        items: sortOptions.map((option) {
          return DropdownMenuItem<String>(
            value: option["value"],
            child: Text(
              option["label"]!,
              style: const TextStyle(fontSize: 13),
            ),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            sortBy = value!;
          });
          _sortProducts(); // Chỉ cần sort, không cần gọi API lại
        },
      ),
    );
  }

  Widget _buildPriceRangeFilter() {
    // Tính giá min và max từ products
    if (allProducts.isNotEmpty) {
      final prices = allProducts.map((p) => p.price).toList();
      final currentMax = prices.reduce((a, b) => a > b ? a : b);
      if (maxPrice > currentMax) maxPrice = currentMax;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Khoảng giá",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            Text(
              "\$${minPrice.toStringAsFixed(0)} - \$${maxPrice.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: RangeSlider(
                values: RangeValues(minPrice, maxPrice),
                min: 0,
                max: allProducts.isEmpty 
                    ? 10000 
                    : allProducts.map((p) => p.price).reduce((a, b) => a > b ? a : b),
                divisions: 50,
                labels: RangeLabels(
                  "\$${minPrice.toStringAsFixed(0)}",
                  "\$${maxPrice.toStringAsFixed(0)}",
                ),
                onChanged: (values) {
                  setState(() {
                    minPrice = values.start;
                    maxPrice = values.end;
                  });
                  filterProducts(); // Async function
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRatingFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Đánh giá tối thiểu",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.orange),
                Text(
                  minRating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: minRating,
          min: 0,
          max: 5,
          divisions: 10,
          label: minRating.toStringAsFixed(1),
          onChanged: (value) {
            setState(() {
              minRating = value;
            });
            filterProducts(); // Async function
          },
        ),
      ],
    );
  }

  // ===========================================================
  // RESPONSIVE GRID VIEW
  // ===========================================================
  Widget _buildResponsiveGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;

        int crossAxisCount = 2;

        if (width > 1300) {
          crossAxisCount = 6;
        } else if (width > 1100) {
          crossAxisCount = 5;
        } else if (width > 900) {
          crossAxisCount = 4;
        } else if (width > 600) {
          crossAxisCount = 3;
        }

        return GridView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: filteredProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 14,
            childAspectRatio: 0.62,
          ),
          itemBuilder: (context, index) =>
              _buildProductItem(filteredProducts[index]),
        );
      },
    );
  }

  // ===========================================================
  // ADD TO CART DIALOG
  // ===========================================================
  void _showAddToCartDialog(BuildContext context, Product p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Header với nút đóng
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey[200]!),
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    "Chi tiết sản phẩm đã thêm",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Nội dung chi tiết
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ảnh sản phẩm
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        p.thumbnail.isNotEmpty
                            ? p.thumbnail
                            : (p.images.isNotEmpty ? p.images.first : ""),
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Container(
                          height: 200,
                          color: Colors.grey[300],
                          child: const Icon(
                            Icons.image_not_supported,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Tên sản phẩm
                    Text(
                      p.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Giá
                    Text(
                      "\$${p.price}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Rating
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          p.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (p.reviews.isNotEmpty)
                          Text(
                            " (${p.reviews.length} đánh giá)",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                      ],
                    ),
                    const Divider(height: 32),
                    // Thông tin chi tiết
                    const Text(
                      "Thông tin sản phẩm",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildInfoRow("Mô tả", p.description),
                    _buildInfoRow("Category", p.category),
                    const SizedBox(height: 16),
                    // Button xác nhận
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Đã thêm sản phẩm vào giỏ hàng!"),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Xác nhận",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================
  // PRODUCT CARD
  // ===========================================================
  Widget _buildProductItem(Product p) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(1, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              height: 150,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(10),
              child: Image.network(
                p.thumbnail.isNotEmpty ? p.thumbnail : (p.images.isNotEmpty ? p.images.first : ""),
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
              ),
            ),

            // Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TITLE FIXED LENGTH
                  Text(
                    p.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // PRICE
                  Text(
                    "\$${p.price}",
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.orange),
                      Text(" ${p.rating.toStringAsFixed(1)} "),
                      if (p.reviews.isNotEmpty)
                        Text(
                          "(${p.reviews.length})",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _showAddToCartDialog(context, p);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Thêm vào giỏ"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // HELPER METHODS
  // ===========================================================
  String _formatCategoryLabel(String category) {
    // Format category name để hiển thị đẹp hơn
    if (category.isEmpty) return category;
    
    // Capitalize first letter of each word
    List<String> words = category.split(' ');
    words = words.map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).toList();
    
    return words.join(' ');
  }
}

