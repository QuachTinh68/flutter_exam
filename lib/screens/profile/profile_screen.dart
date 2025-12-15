import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/widgets/base_scaffold.dart';

class ProfileScreen extends StatefulWidget {
  final String accessToken;

  const ProfileScreen({required this.accessToken, Key? key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? user;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchUserInfo();
  }

  Future<void> fetchUserInfo() async {
    try {
      final response = await http.get(
        Uri.parse("https://dummyjson.com/auth/me"),
        headers: {"Authorization": "Bearer ${widget.accessToken}"},
      );

      if (response.statusCode == 200) {
        setState(() {
          user = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          error = "Token không hợp lệ hoặc đã hết hạn.";
          isLoading = false;
        });
      }
    } catch (e) {
      error = "Không thể kết nối API!";
    }
  }

  Widget buildLeftPanel() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 55,
              backgroundImage: NetworkImage(
                "https://dummyjson.com/icon/${user!['username']}/128",
              ),
            ),
            const SizedBox(height: 12),

            Text(
              "${user!['firstName']} ${user!['lastName']}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "@${user!['username']}",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.purple.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "ADMIN",
                style: TextStyle(
                  color: Colors.purple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person, color: Colors.grey.shade700),
                const SizedBox(width: 8),
                Text("${user!['gender']} | ${user!['age']} tuổi"),
              ],
            ),

            const SizedBox(height: 5),
            Text("Nhóm máu: ${user!['bloodGroup']}"),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                    ),
                    icon: const Icon(Icons.email),
                    label: const Text("Gửi Email"),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.call),
                    label: const Text("Gọi điện"),
                    onPressed: () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.2,
              ),
              children: [
                statItem("Chiều cao", "${user!['height']} cm"),
                statItem("Cân nặng", "${user!['weight']} kg"),
                statItem("Mắt", user!['eyeColor']),
                statItem(
                  "Tóc",
                  "${user!['hair']['color']} / ${user!['hair']['type']}",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget statItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget buildCard(String title, Widget content) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            content,
          ],
        ),
      ),
    );
  }

  /// PANEL PHẢI — BỌC SCROLLVIEW ĐỂ KHÔNG BỊ TRÀN
  Widget buildRightPanel() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            buildCard(
              "Thông tin cơ bản",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoRow("Họ khai sinh", user!["maidenName"]),
                  infoRow("Sinh ngày", user!["birthDate"]),
                  infoRow("Đại học", user!["university"]),
                  infoRow(
                    "Địa chỉ",
                    "${user!['address']['address']}, ${user!['address']['city']}",
                  ),
                ],
              ),
            ),
            buildCard(
              "Công việc",
              Column(
                children: [
                  infoRow("Công ty", user!['company']['name']),
                  infoRow("Chức vụ", user!['company']['title']),
                  infoRow("Phòng ban", user!['company']['department']),
                ],
              ),
            ),
            buildCard(
              "Tài chính",
              Column(
                children: [
                  infoRow("Loại thẻ", user!['bank']['cardType']),
                  infoRow(
                    "Số thẻ",
                    "**** **** **** ${user!['bank']['cardNumber'].toString().substring(12)}",
                  ),
                  infoRow("Tiền tệ", user!['bank']['currency']),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Wallet: ${user!['crypto']['wallet'].substring(0, 8)}...",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.copy),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            buildCard(
              "Bảo mật",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoRow("IP", user!['ip']),
                  infoRow("MAC", user!['macAddress']),
                  infoRow(
                    "SSN",
                    "***-**-${user!['ssn'].substring(user!['ssn'].length - 4)}",
                  ),
                  infoRow("Password", "********"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(width: 140, child: Text(title)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return BaseScaffold(
        title: "Hồ sơ cá nhân",
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (error != null) {
      return BaseScaffold(
        title: "Hồ sơ cá nhân",
        body: Center(
          child: Text(
            error!,
            style: const TextStyle(color: Colors.red, fontSize: 18),
          ),
        ),
      );
    }

    return BaseScaffold(
      title: "Hồ sơ cá nhân",
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, size) {
            bool isWide = size.maxWidth > 900;

            if (isWide) {
              /// MÀN RỘNG → 2 CỘT
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: size.maxWidth * 0.28,
                    child: buildLeftPanel(),
                  ),
                  const SizedBox(width: 20),
                  buildRightPanel(),
                ],
              );
            }

            /// MOBILE TABLET
            return ListView(
              children: [
                buildLeftPanel(),
                const SizedBox(height: 20),
                buildRightPanel(),
              ],
            );
          },
        ),
      ),
    );
  }
}

