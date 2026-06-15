import 'package:flutter/material.dart';
import '../widgets/bilingual_text.dart';
import 'hangzhou_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const BilingualText(
          zhText: '我的家乡旅行推荐',
          koText: '내 고향 여행 추천',
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 西湖本地图片
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/west_lake.jpg',
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),

            // 页面标题
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: BilingualText(
                zhText: '🏠 选择你的家乡',
                koText: '🏠 당신의 고향을 선택하세요',
                zhStyle: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: BilingualText(
                zhText: '点击卡片进入对应城市的旅游详情页',
                koText: '카드를 클릭하면 해당 도시의 여행 상세 페이지로 이동합니다',
                zhStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                koStyle: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 30),

            // 杭州入口卡片
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HangzhouDetailPage()),
                  );
                },
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Container(
                    width: 280,
                    padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text('🌸', style: TextStyle(fontSize: 48)),
                        SizedBox(height: 12),
                        BilingualText(
                          zhText: '杭  州',
                          koText: '항  저  우',
                          zhStyle: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFB71C1C)),
                          koStyle: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFB71C1C)),
                        ),
                        SizedBox(height: 6),
                        BilingualText(
                          zhText: '人间天堂 · 点击进入',
                          koText: '인간 천국 · 클릭하여 입장',
                          zhStyle: TextStyle(color: Colors.black54),
                          koStyle: TextStyle(color: Colors.black45, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}