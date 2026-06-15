import 'package:flutter/material.dart';
import '../widgets/bilingual_text.dart';

class HangzhouDetailPage extends StatelessWidget {
  const HangzhouDetailPage({super.key});

  // 5个景点的双语数据（西湖/宋城/灵隐寺/河坊街/西溪湿地）
  static final List<Map<String, dynamic>> _scenicSpots = [
    {
      'nameZh': '西湖',
      'nameKo': '서호',
      'descZh': '世界文化遗产，三面云山一面城，淡妆浓抹总相宜，杭州的标志性景点。',
      'descKo': '세계문화유산으로, 세 면이 구름 낀 산으로 둘러싸이고 한 면이 도시와 마주하며 담백함과 화려함 모두 어울립니다. 항저우의 상징적인 관광지입니다.',
      'image': 'assets/images/west_lake.jpg',
    },
    {
      'nameZh': '宋城',
      'nameKo': '송성',
      'descZh': '再现宋代都市风貌的主题公园，《宋城千古情》演出享誉海内外。',
      'descKo': '송나라 도시 풍모를 재현한 테마파크로, <송성천고정> 공연은 국내외에서 명성을 떨치고 있습니다.',
      'image': 'assets/images/songcheng.jpg',
    },
    {
      'nameZh': '灵隐寺',
      'nameKo': '영은사',
      'descZh': '杭州历史最悠久的佛教名刹，背靠北高峰，面朝飞来峰，香火旺盛。',
      'descKo': '항저우에서 역사가 가장 오래된 불교 사찰로, 북고봉 뒤에 자리하고 비래봉을 마주하며 향불이 끊이지 않습니다.',
      'image': 'assets/images/lingyin_temple.jpg',
    },
    {
      'nameZh': '河坊街',
      'nameKo': '하방가',
      'descZh': '杭州著名的历史文化街区，汇聚了各类老字号商铺和特色小吃。',
      'descKo': '항저우의 유명한 역사문화 거리로, 각종 노포 상점과 특색 간식이 모여 있습니다.',
      'image': 'assets/images/hefang_street.jpg',
    },
    {
      'nameZh': '西溪湿地',
      'nameKo': '시시습지',
      'descZh': '国家5A级景区，有"一曲溪流一曲烟"的美誉，是城市中的天然氧吧。',
      'descKo': '국가 5A급 관광지로, "한 곡의 시냇물에 한 곡의 안개"라는 아름다운 명성을 지닌 도심 속 천연 산소바입니다.',
      'image': 'assets/images/xixi_wetland.jpg',
    },
  ];

  // 美食双语数据
  static final List<Map<String, String>> _foods = [
    {
      'nameZh': '西湖醋鱼',
      'nameKo': '서호초어',
      'descZh': '杭帮菜代表作，鱼肉鲜嫩，酸甜适口',
      'descKo': '항저우 요리의 대표작으로, 생선살이 연하고 부드러우며 새콤달콤한 맛이 일품입니다.'
    },
    {
      'nameZh': '龙井虾仁',
      'nameKo': '용정새우',
      'descZh': '明前龙井配鲜河虾，茶香清雅，虾仁弹嫩',
      'descKo': '청명 전 용정차와 신선한 강새우를 배합해 차 향이 청아하고 새우가 탄력 있고 부드럽습니다.'
    },
    {
      'nameZh': '片儿川',
      'nameKo': '편얼촨',
      'descZh': '杭州特色汤面，雪菜、笋片、瘦肉丝黄金搭配',
      'descKo': '항저우 특색 국수요리로, 갓무침, 죽순편, 저지방 돼지고기 채썬 것을 황금비율로 배합했습니다.'
    },
  ];

  // 路线双语数据
  static final List<Map<String, String>> _routes = [
    {
      'zh': '🗓 Day 1：断桥残雪 → 白堤 → 平湖秋月 → 孤山 → 岳王庙',
      'ko': '🗓 1일차: 단교잔설 → 백제 → 평호추월 → 고산 → 악왕묘'
    },
    {
      'zh': '🗓 Day 2：灵隐寺 → 飞来峰 → 龙井村 → 九溪烟树',
      'ko': '🗓 2일차: 영은사 → 비래봉 → 용정촌 → 구계연수'
    },
    {
      'zh': '🗓 Day 3：西溪湿地 → 河坊街 → 南宋御街 → 夜游钱塘江',
      'ko': '🗓 3일차: 시시습지 → 하방가 → 남송어가 → 야간 전당강 유람'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const BilingualText(
          zhText: '杭州 · 人间天堂',
          koText: '항저우 · 인간 천국',
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. 家乡地区介绍
            _buildSectionTitle('① 家乡地区介绍', '① 고향 지역 소개'),
            _buildInfoCard(
              BilingualText(
                zhText: '杭州，简称"杭"，古称临安、钱塘，是浙江省省会，长江三角洲中心城市之一。以秀丽的西湖山水著称于世，自古就有"上有天堂、下有苏杭"的美誉。灵隐古刹钟声悠远，西溪湿地鹭影婆娑，龙井茶园清香四溢，是一座将自然与人文完美交融的城市。',
                koText: '항저우는 줄여서 "항"이라고 하며, 예전에는 임안(臨安), 전당(錢塘)으로 불렸으며 저장성 성도이자 장강 삼각주 핵심 도시 중 하나입니다. 아름다운 서호 산수로 세계적으로 유명하며, 예로부터 "상유천당, 하유소항(위에는 천당이 있고 아래에는 소주와 항저우가 있다)"는 미명을 얻었습니다. 영은사의 깊은 종소리, 시시습지의 왜가리 그림자, 용정 차밭의 은은한 향기가 어우러진 자연과 인문이 완벽하게 융합된 도시입니다.',
              ),
            ),
            const SizedBox(height: 20),

            // 2. 5个代表景点
            _buildSectionTitle('② 代表旅游景点', '② 대표 관광 명소'),
            ..._scenicSpots.map((spot) => _buildSpotItem(spot)).toList(),
            const SizedBox(height: 20),

            // 3. 代表美食
            _buildSectionTitle('③ 代表美食', '③ 대표 음식'),
            _buildInfoCard(
              Column(
                children: _foods
                    .map((food) => Column(
                  children: [
                    _FoodItem(food: food),
                    if (_foods.last != food) const Divider(height: 1),
                  ],
                ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),

            // 4. 推荐旅行路线
            _buildSectionTitle('④ 推荐旅行路线', '④ 추천 여행 루트'),
            _buildInfoCard(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _routes
                    .map((route) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: BilingualText(
                    zhText: route['zh']!,
                    koText: route['ko']!,
                    zhStyle: const TextStyle(height: 1.5),
                    koStyle: const TextStyle(height: 1.5, fontSize: 13),
                  ),
                ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),

            // 5. AI使用内容
            _buildSectionTitle('⑤ AI使用内容', '⑤ AI 활용 내용'),
            _buildInfoCard(
              BilingualText(
                zhText: '本次开发中，使用AI编程助手完成了页面布局设计、Dart代码优化、杭州文旅文案生成等工作，大幅提升了开发效率，保证了内容的准确性与美观度。',
                koText: '본 개발 과정에서 AI 코딩 어시스턴트를 활용해 페이지 레이아웃 설계, Dart 코드 최적화, 항저우 문화관광 콘텐츠 생성 등을 수행했으며, 개발 효율을 크게 높이고 내용의 정확성과 심미성을 보장했습니다.',
                zhStyle: const TextStyle(fontSize: 14, height: 1.6, color: Color(0xFF555555)),
                koStyle: const TextStyle(fontSize: 13, height: 1.6, color: Color(0xFF555555)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // 景点列表项组件
  Widget _buildSpotItem(Map<String, dynamic> spot) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                spot['image'],
                width: 110,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 110,
                    height: 80,
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BilingualText(
                    zhText: spot['nameZh'],
                    koText: spot['nameKo'],
                    zhStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    koStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  BilingualText(
                    zhText: spot['descZh'],
                    koText: spot['descKo'],
                    zhStyle: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
                    koStyle: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 通用标题组件
  Widget _buildSectionTitle(String zh, String ko) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: BilingualText(
        zhText: zh,
        koText: ko,
        zhStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
        koStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.teal),
      ),
    );
  }

  // 通用卡片组件
  Widget _buildInfoCard(Widget child) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: Padding(padding: const EdgeInsets.all(14), child: child),
    );
  }
}

// 美食列表项组件
class _FoodItem extends StatelessWidget {
  final Map<String, String> food;

  const _FoodItem({required this.food});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Text('🍜', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BilingualText(
                  zhText: food['nameZh']!,
                  koText: food['nameKo']!,
                  zhStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  koStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                BilingualText(
                  zhText: food['descZh']!,
                  koText: food['descKo']!,
                  zhStyle: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  koStyle: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}