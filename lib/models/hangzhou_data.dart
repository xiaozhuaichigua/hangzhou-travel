// lib/models/hangzhou_data.dart
class HangzhouData {
  // 家乡地区介绍
  static const String introduction = "杭州，简称“杭”，古称临安、钱塘，是浙江省省会。杭州以其秀美的自然风光和深厚的历史文化底蕴闻名于世，素有“人间天堂”的美誉。著名的西湖、灵隐寺、西溪湿地等景点每年吸引着成千上万的游客。";

  // 代表旅游景点
  static const List<Map<String, String>> attractions = [
    {"name": "西湖风景名胜区", "desc": "首批国家重点风景名胜区，世界文化遗产。"},
    {"name": "灵隐寺", "desc": "又名云林寺，背靠北高峰，面朝飞来峰。"},
    {"name": "西溪国家湿地公园", "desc": "国家5A级旅游景区，城市湿地典范。"},
  ];

  // 代表美食
  static const List<Map<String, String>> foods = [
    {"name": "西湖醋鱼", "desc": "杭帮菜的代表作，鱼肉鲜嫩酸甜。"},
    {"name": "龙井虾仁", "desc": "选用清明前后的龙井新茶与鲜河虾烹制。"},
    {"name": "片儿川", "desc": "杭州特色汤面，雪菜、笋片、瘦肉丝搭配。"},
  ];

  // 推荐旅行路线
  static const List<String> routes = [
    "Day 1: 断桥残雪 -> 白堤 -> 平湖秋月 -> 孤山 -> 岳庙",
    "Day 2: 灵隐寺 -> 飞来峰 -> 龙井村 -> 九溪烟树",
    "Day 3: 西溪湿地 -> 河坊街 -> 南宋御街"
  ];
}