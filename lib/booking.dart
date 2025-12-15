import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/base_scaffold.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      title: 'Hotel Booking',
      body: myBody(),
    );
  }

  Widget myBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            block(),
            block2(),
            block3(),
            block5(),
            blockHotelCard2(),
            blockHotelCard3(),
            blockHotelCard2(),
          ],
        ),
      ),
    );
  }

  Widget block() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(12.0),

        border: Border.all(color: Colors.orange, width: 3),
      ),
      child: Row(
        children: [
          Icon(Icons.arrow_back_ios, size: 20.0, color: Colors.black87),
          SizedBox(width: 10),

          Expanded(
            child: Text(
              "Xung quanh vị trí hiện tại   23 thg 10 – 24 thg 10",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget block2() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],

        border: Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              Icon(Icons.swap_vert),
              SizedBox(width: 8),
              Text("Sắp xếp"),
            ],
          ),
          Row(
            children: [
              Icon(Icons.filter_list),
              SizedBox(width: 8),
              Text("Lọc"),
            ],
          ),
          Row(
            children: [
              Icon(Icons.map_outlined),
              SizedBox(width: 8),
              Text("Bản đồ"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Text("757 chỗ nghĩ", style: TextStyle(fontSize: 20));
  }

  Widget block4() {
    return Text(
      "Saved Places",
      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    );
  }

  Widget block5() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageWithTag(),

          Expanded(child: _buildDetailsColumn()),
        ],
      ),
    );
  }

  Widget _buildImageWithTag() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
          child: Container(
            width: 140,
            height: 200,
            child: Image.asset(
              'assets/images/a1.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 50,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),
        ),

        Positioned(
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.green[700]),
            child: Text(
              "Bao bữa sáng",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Hàm tạo cột thông tin chi tiết (đã sửa)
  Widget _buildDetailsColumn() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start, // Căn trái cho các mục trên
        children: [
          // Dòng 1: Tên khách sạn và icon Trái tim
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "aNhill Boutique",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.favorite_border, color: Colors.grey[700], size: 24),
            ],
          ),
          SizedBox(height: 4),

          // Dòng 2: 5 ngôi sao
          _buildStarRating(),
          SizedBox(height: 6),

          // Dòng 3: Đánh giá (9,5 Xuất sắc...)
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.blue[900],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  "9,5",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Xuất sắc",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              SizedBox(width: 4),
              Text("· 95 đánh giá", style: TextStyle(color: Colors.grey[600])),
            ],
          ),
          SizedBox(height: 8),

          // Dòng 4: Vị trí
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: Colors.grey[700]),
              SizedBox(width: 4),
              Text(
                "Huế · Cách bạn 0,6km",
                style: TextStyle(color: Colors.grey[700], fontSize: 13),
              ),
            ],
          ),
          SizedBox(height: 10),

          // --- PHẦN ĐÃ SỬA ---
          // 1. Dùng Align để đẩy toàn bộ khối này sang phải
          Align(
            alignment: Alignment.centerRight,
            child: Column(
              // 2. Dùng crossAxisAlignment.end để căn phải chữ BÊN TRONG khối
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "1 suite riêng tư: 1 giường",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  "US\$109",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Đã bao gồm thuế và phí",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarRating() {
    return Row(
      children: List.generate(5, (index) {
        return Icon(Icons.star, color: Colors.yellow, size: 18);
      }),
    );
  }

  // Hàm mới tạo widget card "An Nam Hue Boutique"
  Widget blockHotelCard2() {
    return Container(
      // Dùng Container để tạo viền, bóng đổ và bo góc
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1), // Màu bóng mờ
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2), // Hướng đổ bóng
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PHẦN 1: HÌNH ẢNH (BÊN TRÁI)
          _buildImageWithTag2(), // Dùng hàm helper 2
          // PHẦN 2: THÔNG TIN (BÊN PHẢI)
          Expanded(
            child: _buildDetailsColumn2(), // Dùng hàm helper 2
          ),
        ],
      ),
    );
  }

  // Hàm tạo phần hình ảnh cho card 2
  Widget _buildImageWithTag2() {
    // Dùng Stack để xếp chồng tag lên trên ảnh
    return Stack(
      children: [
        // Dùng ClipRRect để bo góc cho ảnh
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
          child: Container(
            width: 140, // Đặt chiều rộng cố định cho ảnh
            height: 180, // Chiều cao (có thể điều chỉnh)
            child: Image.asset(
              'assets/images/a2.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 50,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),
        ),

        // Tag "Bao bữa sáng"
        Positioned(
          right: 0, // Cách lề trên 10
          left: 0, // Cách lề trái 10
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green[700], // Màu xanh lá đậm
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              "Bao bữa sáng",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Hàm tạo cột thông tin chi tiết cho card 2
  Widget _buildDetailsColumn2() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Căn trái tất cả
        children: [
          // Dòng 1: Tên khách sạn và icon Trái tim
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "An Nam Hue Boutique", // <<< Sửa text
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis, // Chống tràn chữ
                ),
              ),
              Icon(Icons.favorite_border, color: Colors.grey[700], size: 24),
            ],
          ),
          // Card này không có 5 ngôi sao vàng, nên ta bỏ
          SizedBox(height: 6),

          // Dòng 3: Đánh giá (9,2 Tuyệt hảo...)
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.blue[900], // Màu xanh đậm
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  "9,2", // <<< Sửa text
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Tuyệt hảo", // <<< Sửa text
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              SizedBox(width: 4),
              Text(
                "· 34 đánh giá",
                style: TextStyle(color: Colors.grey[600]),
              ), // <<< Sửa text
            ],
          ),
          SizedBox(height: 8),

          // Dòng 4: Vị trí
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: Colors.grey[700]),
              SizedBox(width: 4),
              Text(
                "Cư Chánh · Cách bạn 0,9km", // <<< Sửa text
                style: TextStyle(color: Colors.grey[700], fontSize: 13),
              ),
            ],
          ),
          SizedBox(height: 10),

          // Dòng 5, 6, 7 (Căn phải)
          Align(
            alignment: Alignment.centerRight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "1 phòng khách sạn: 1 giường", // <<< Sửa text
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  "US\$20", // <<< Sửa text
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Đã bao gồm thuế và phí",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Hàm mới tạo widget card "Huế Jade Hill Villa"
  Widget blockHotelCard3() {
    return Container(
      // Dùng Container để tạo viền, bóng đổ và bo góc
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PHẦN 1: HÌNH ẢNH (BÊN TRÁI)
          _buildImageWithTag3(), // Dùng hàm helper 3
          // PHẦN 2: THÔNG TIN (BÊN PHẢI)
          Expanded(
            child: _buildDetailsColumn3(), // Dùng hàm helper 3
          ),
        ],
      ),
    );
  }

  // Hàm tạo phần hình ảnh cho card 3
  // Card này không có tag, nên chúng ta không cần dùng Stack
  Widget _buildImageWithTag3() {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
      ),
      child: Container(
        width: 140, // Đặt chiều rộng cố định cho ảnh
        height: 250, // Chiều cao (tăng lên để cân đối với cột text)
        child: Image.asset(
          'assets/images/a3.jpg',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(
                Icons.image_not_supported,
                size: 50,
                color: Colors.grey,
              ),
            );
          },
        ),
      ),
    );
  }

  // Hàm tạo cột thông tin chi tiết cho card 3
  // Hàm tạo cột thông tin chi tiết cho card 3 (đã sửa để căn phải)
  Widget _buildDetailsColumn3() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start, // Căn trái cho các mục ở trên
        children: [
          // Dòng 1: Tên khách sạn và icon Trái tim
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "Huế Jade Hill Villa",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.favorite_border, color: Colors.grey[700], size: 24),
            ],
          ),
          SizedBox(height: 4),

          // Dòng 2: Thông tin host
          Text(
            "Được quản lý bởi một host cá nhân",
            style: TextStyle(color: Colors.grey[700], fontSize: 13),
          ),
          SizedBox(height: 6),

          // Dòng 3: Đánh giá
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.blue[900],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  "8,0",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Rất tốt",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(width: 4),
              Text("· 1 đánh giá", style: TextStyle(color: Colors.grey[600])),
            ],
          ),
          SizedBox(height: 8),

          // Dòng 4: Vị trí
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: Colors.grey[700]),
              SizedBox(width: 4),
              Text(
                "Cư Chánh · Cách bạn 1,3km",
                style: TextStyle(color: Colors.grey[700], fontSize: 13),
              ),
            ],
          ),
          SizedBox(height: 10),

          // --- PHẦN ĐÃ SỬA ĐỂ CĂN PHẢI ---

          // 1. Bọc toàn bộ khối bằng Align để đẩy sang phải
          Align(
            alignment: Alignment.centerRight,
            child: Column(
              // 2. Dùng crossAxisAlignment.end để căn phải nội dung bên trong
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Dòng 5: Chi tiết biệt thự
                Text(
                  "1 biệt thự nguyên căn – 1.000 m²",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "4 giường · 3 phòng ngủ · 1 phòng khách · 3 phòng tắm",
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                ),
                SizedBox(height: 8),

                // Dòng 6: Giá
                Text(
                  "US\$285",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Đã bao gồm thuế và phí",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                SizedBox(height: 8),

                // Dòng 7: Text màu đỏ
                Text(
                  "Chỉ còn 1 căn với giá này trên Booking.com",
                  style: TextStyle(color: Colors.red[700], fontSize: 13),
                ),
                SizedBox(height: 4),

                // Dòng 8: Text có dấu check
                // Dùng MainAxisSize.min để Row co lại, cho phép Column căn phải nó
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check, color: Colors.green[700], size: 18),
                    SizedBox(width: 4),
                    Text(
                      "Không cần thanh toán trước",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
