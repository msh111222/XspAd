import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LED Control',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: const Color(0xFF00D9FF),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 底部导航索引
  int _currentIndex = 0;
  
  // 设备连接状态
  bool isConnected = false;
  // 设备名称
  String deviceName = "";
  // 电量
  int battery = 87;
  
  // 字体编辑相关
  final TextEditingController _textController = TextEditingController();
  String selectedFont = 'Orbitron';
  double fontSize = 16;
  bool isBold = false;
  bool isItalic = false;
  bool isUnderline = false;
  bool isBlink = false;
  
  // 字体位置
  int horizontalOffset = 0;
  int verticalOffset = 0;
  
  // 亮度和颜色
  double brightness = 75;
  Color selectedColor = const Color(0xFF00D9FF);

  @override
  void initState() {
    super.initState();
    // 设置状态栏样式
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgroud.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 头部标题栏
              _buildHeader(),
              
              // 主要内容区域
              Expanded(
                child: _buildCurrentPage(),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // 根据索引构建当前页面
  Widget _buildCurrentPage() {
    switch (_currentIndex) {
      case 0:
        return _buildHomePage();
      case 1:
        return _buildScenesPage();
      case 2:
        return _buildTimerPage();
      case 3:
        return _buildProfilePage();
      default:
        return _buildHomePage();
    }
  }

  // 首页
  Widget _buildHomePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          // 设备状态卡片
          _buildDeviceStatusCard(),
          
          const SizedBox(height: 20),
          
          // 字体编辑卡片
          _buildTextEditorCard(),
        ],
      ),
    );
  }

  // 场景页面
  Widget _buildScenesPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.grid_view,
            color: const Color(0xFF00D9FF),
            size: 64,
          ),
          const SizedBox(height: 16),
          const Text(
            '场景管理',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '即将推出',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // 定时页面
  Widget _buildTimerPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.access_time,
            color: const Color(0xFF00D9FF),
            size: 64,
          ),
          const SizedBox(height: 16),
          const Text(
            '定时任务',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '即将推出',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // 我的页面
  Widget _buildProfilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person,
            color: const Color(0xFF00D9FF),
            size: 64,
          ),
          const SizedBox(height: 16),
          const Text(
            '个人中心',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '即将推出',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // 构建底部导航栏
  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.9),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF00D9FF).withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        selectedItemColor: const Color(0xFF00D9FF),
        unselectedItemColor: Colors.white.withOpacity(0.5),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '首页',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: '场景',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time_outlined),
            activeIcon: Icon(Icons.access_time),
            label: '定时',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: '我的',
          ),
        ],
      ),
    );
  }

  // 构建头部
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 左侧 - LED Control 标题
          Row(
            children: [
              Icon(
                Icons.flash_on,
                color: const Color(0xFF00D9FF),
                size: 28,
              ),
              const SizedBox(width: 8),
              const Text(
                'LED Control',
                style: TextStyle(
                  color: Color(0xFF00D9FF),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          // 右侧 - 设置和通知图标
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.settings_outlined,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () {
                  // TODO: 设置功能
                },
              ),
              IconButton(
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () {
                  // TODO: 通知功能
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 构建设备状态卡片
  Widget _buildDeviceStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFF00D9FF),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(16),
        color: Colors.black.withOpacity(0.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题行：设备状态 + 连接状态
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.developer_board,
                    color: const Color(0xFF00D9FF),
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    '设备状态',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              // 连接状态指示器
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isConnected 
                      ? Colors.green.withOpacity(0.2) 
                      : Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isConnected ? Colors.green : Colors.grey,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isConnected ? Colors.green : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isConnected ? '已连接' : '未连接',
                      style: TextStyle(
                        color: isConnected ? Colors.green : Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // 设备信息
          Row(
            children: [
              // 设备图标
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF00D9FF).withOpacity(0.3),
                      const Color(0xFF9D00FF).withOpacity(0.3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb,
                  color: Color(0xFF00D9FF),
                  size: 32,
                ),
              ),
              
              const SizedBox(width: 16),
              
              // 设备详情
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'LED',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      deviceName.isEmpty ? 'ID: ' : 'ID: $deviceName',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // 电量显示
                    Row(
                      children: [
                        const Text(
                          '电量: ',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '$battery%',
                          style: const TextStyle(
                            color: Colors.green,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.battery_charging_full,
                          color: Colors.green,
                          size: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 构建字体编辑卡片
  Widget _buildTextEditorCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFF00D9FF),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(16),
        color: Colors.black.withOpacity(0.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Row(
            children: [
              Icon(
                Icons.text_fields,
                color: const Color(0xFF00D9FF),
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                '字体编辑',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // 显示文本输入
          const Text(
            '显示文本',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _textController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: '输入要显示的文字...',
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          // 字体选择
          const Text(
            '字体选择',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '选择LED显示字体',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildFontButton('Orbitron', '科技感'),
              const SizedBox(width: 12),
              _buildFontButton('Roboto', '现代'),
              const SizedBox(width: 12),
              _buildFontButton('Monospace', '等宽'),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // 字体大小
          const Text(
            '字体大小',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '当前: ${fontSize.toInt()} px',
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: const Color(0xFF00D9FF),
              inactiveTrackColor: Colors.white.withOpacity(0.2),
              thumbColor: const Color(0xFF00D9FF),
              overlayColor: const Color(0xFF00D9FF).withOpacity(0.2),
            ),
            child: Slider(
              value: fontSize,
              min: 8,
              max: 48,
              onChanged: (value) {
                setState(() {
                  fontSize = value;
                });
              },
            ),
          ),
          
          const SizedBox(height: 20),
          
          // 字体样式
          const Text(
            '字体样式',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildStyleButton('B', isBold, () {
                setState(() => isBold = !isBold);
              }),
              const SizedBox(width: 8),
              _buildStyleButton('I', isItalic, () {
                setState(() => isItalic = !isItalic);
              }, isItalic: true),
              const SizedBox(width: 8),
              _buildStyleButton('U', isUnderline, () {
                setState(() => isUnderline = !isUnderline);
              }, isUnderline: true),
              const SizedBox(width: 8),
              _buildStyleButton('⚡', isBlink, () {
                setState(() => isBlink = !isBlink);
              }),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // 字体位置
          const Text(
            '字体位置',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          // 方向按钮
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  _buildPositionButton(Icons.arrow_upward, () {
                    setState(() {
                      if (verticalOffset < 50) {
                        verticalOffset += 1;
                      }
                    });
                  }),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildPositionButton(Icons.arrow_back, () {
                        setState(() {
                          if (horizontalOffset > -50) {
                            horizontalOffset -= 1;
                          }
                        });
                      }),
                      const SizedBox(width: 8),
                      _buildCenterButton(),
                      const SizedBox(width: 8),
                      _buildPositionButton(Icons.arrow_forward, () {
                        setState(() {
                          if (horizontalOffset < 50) {
                            horizontalOffset += 1;
                          }
                        });
                      }),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _buildPositionButton(Icons.arrow_downward, () {
                    setState(() {
                      if (verticalOffset > -50) {
                        verticalOffset -= 1;
                      }
                    });
                  }),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // 水平和垂直偏移
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '水平偏移',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: const Color(0xFF00D9FF),
                              inactiveTrackColor: Colors.white.withOpacity(0.2),
                              thumbColor: const Color(0xFF00D9FF),
                              overlayColor: const Color(0xFF00D9FF).withOpacity(0.2),
                              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                            ),
                            child: Slider(
                              value: horizontalOffset.toDouble(),
                              min: -50,
                              max: 50,
                              onChanged: (value) {
                                setState(() {
                                  horizontalOffset = value.toInt();
                                });
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 30,
                          child: Text(
                            '$horizontalOffset',
                            style: const TextStyle(
                              color: Color(0xFF00D9FF),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '垂直偏移',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: const Color(0xFF00D9FF),
                              inactiveTrackColor: Colors.white.withOpacity(0.2),
                              thumbColor: const Color(0xFF00D9FF),
                              overlayColor: const Color(0xFF00D9FF).withOpacity(0.2),
                              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                            ),
                            child: Slider(
                              value: verticalOffset.toDouble(),
                              min: -50,
                              max: 50,
                              onChanged: (value) {
                                setState(() {
                                  verticalOffset = value.toInt();
                                });
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 30,
                          child: Text(
                            '$verticalOffset',
                            style: const TextStyle(
                              color: Color(0xFF00D9FF),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // 亮度控制
          const Text(
            '亮度',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '当前: ${brightness.toInt()}%',
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: const Color(0xFF00D9FF),
                    inactiveTrackColor: Colors.white.withOpacity(0.2),
                    thumbColor: const Color(0xFF00D9FF),
                    overlayColor: const Color(0xFF00D9FF).withOpacity(0.2),
                  ),
                  child: Slider(
                    value: brightness,
                    min: 0,
                    max: 100,
                    onChanged: (value) {
                      setState(() {
                        brightness = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      selectedColor.withOpacity(brightness / 100),
                      selectedColor.withOpacity(brightness / 200),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: selectedColor.withOpacity(brightness / 100),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // 颜色选择
          const Text(
            '颜色选择',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildColorButton(Colors.white),
              _buildColorButton(const Color(0xFF00D9FF)),
              _buildColorButton(const Color(0xFF9D00FF)),
              _buildColorButton(const Color(0xFFFF00FF)),
              _buildColorButton(const Color(0xFF00FF00)),
              _buildColorButton(const Color(0xFFFF0000)),
              _buildColorButton(const Color(0xFFFF6600)),
              _buildColorButton(const Color(0xFFFFFF00)),
              _buildColorButton(const Color(0xFF0099FF)),
              _buildColorButton(const Color(0xFF00FF99)),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // 自定义颜色按钮
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: 打开颜色选择器
              },
              icon: const Icon(Icons.palette, size: 18),
              label: const Text('自定义颜色'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white70,
                side: BorderSide(color: Colors.white.withOpacity(0.3)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 构建字体按钮
  Widget _buildFontButton(String font, String subtitle) {
    final isSelected = selectedFont == font;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFont = font;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected 
                ? const Color(0xFF00D9FF).withOpacity(0.2)
                : Colors.white.withOpacity(0.05),
            border: Border.all(
              color: isSelected ? const Color(0xFF00D9FF) : Colors.white.withOpacity(0.2),
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                font,
                style: TextStyle(
                  color: isSelected ? const Color(0xFF00D9FF) : Colors.white,
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 构建样式按钮
  Widget _buildStyleButton(String label, bool isActive, VoidCallback onTap, {bool isItalic = false, bool isUnderline = false}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive 
                ? const Color(0xFF00D9FF).withOpacity(0.2)
                : Colors.white.withOpacity(0.05),
            border: Border.all(
              color: isActive ? const Color(0xFF00D9FF) : Colors.white.withOpacity(0.2),
              width: isActive ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isActive ? const Color(0xFF00D9FF) : Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
                decoration: isUnderline ? TextDecoration.underline : TextDecoration.none,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 构建位置按钮（可点击）
  Widget _buildPositionButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        splashColor: const Color(0xFF00D9FF).withOpacity(0.4),
        highlightColor: const Color(0xFF00D9FF).withOpacity(0.2),
        child: Ink(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }

  // 构建中心按钮（始终高亮，不可点击）
  Widget _buildCenterButton() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFF00D9FF).withOpacity(0.2),
        border: Border.all(
          color: const Color(0xFF00D9FF),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(
        Icons.center_focus_strong,
        color: Color(0xFF00D9FF),
        size: 24,
      ),
    );
  }

  // 构建颜色按钮
  Widget _buildColorButton(Color color) {
    final isSelected = selectedColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 3,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: color.withOpacity(0.5),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ] : null,
        ),
      ),
    );
  }
}
