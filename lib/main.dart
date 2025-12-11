import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Cairo',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final String name = "أفنان";
  final int age = 23;
  final String employmentStatus = "تعليم جامعي";

  @override
  Widget build(BuildContext context) {
    final pages = [
      SmartProfile(name: name, age: age, employmentStatus: employmentStatus),
      const UpcomingNeeds(),
      SmartNotifications(employmentStatus: employmentStatus),
      const NearbyServicesPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "ملفي"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "احتياجاتي"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "الإشعارات"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "الخريطة"),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        leading: Icon(icon, color: Colors.teal, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: onTap,
      ),
    );
  }
}

class SmartProfile extends StatelessWidget {
  final String name;
  final int age;
  final String employmentStatus;

  const SmartProfile({
    super.key,
    required this.name,
    required this.age,
    required this.employmentStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الملف الشخصي الذكي")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.teal,
                    child: Icon(Icons.person, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("أهلاً بك، $name", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text("العمر: $age • $employmentStatus", style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.article_outlined),
                    label: const Text("ملفك الشخصي الذكي"),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text("مقترحة لك", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ServiceCard(
            title: "حجز جواز السفر",
            subtitle: "خدمة جديدة: احجز موعدك الآن",
            icon: Icons.book_online,
            onTap: () {
            },
          ),
          ServiceCard(
            title: "تجديد تسجيل المركبة",
            subtitle: "تذكير: تسجيل مركبتك على وشك الانتهاء",
            icon: Icons.directions_car,
            onTap: () {
            },
          ),
          const SizedBox(height: 24),
          Text("الخدمات", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),

          // كل الخدمات الحكومية (زر شكلي)
          ServiceCard(
            title: "كل الخدمات الحكومية",
            subtitle: "استعرض جميع الخدمات المتاحة",
            icon: Icons.account_balance,
            onTap: () {
              // لا يوجد تنقل
            },
          ),

          // المواعيد
          ServiceCard(
            title: "المواعيد",
            subtitle: "إدارة حجوزاتك القادمة",
            icon: Icons.event,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AppointmentsPage()),
              );
            },
          ),

          // خدمات بالقرب منك
          ServiceCard(
            title: "خدمات بالقرب منك",
            subtitle: "اعثر على المراكز القريبة",
            icon: Icons.place,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NearbyServicesPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class UpcomingNeeds extends StatelessWidget {
  final List<Map<String, dynamic>> tasks = const [
    {
      "title": "تجديد رخصة سير المركبة",
      "status": "عاجل",
      "subtitle": "تنتهي خلال 15 يوم",
      "action": "تجديد الآن"
    },
    {
      "title": "تجديد جواز السفر",
      "status": "قادم",
      "subtitle": "ينتهي خلال 45 يوم",
      "action": "تجديد الآن"
    },
    {
      "title": "دورة التطوير المهني",
      "status": "اقتراح",
      "subtitle": "بناءً على ملفك الوظيفي",
      "action": "عرض الدورات"
    },
    {
      "title": "سداد فاتورة الكهرباء",
      "status": "مكتمل",
      "subtitle": "تم السداد في 15 مايو",
      "action": "عرض التفاصيل"
    },
  ];

  const UpcomingNeeds({super.key});

  IconData getStatusIcon(String status) {
    switch (status) {
      case "عاجل":
        return Icons.warning;
      case "قادم":
        return Icons.schedule;
      case "اقتراح":
        return Icons.lightbulb;
      case "مكتمل":
        return Icons.check_circle;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("احتياجاتي القادمة")),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          final icon = getStatusIcon(task["status"]);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 5,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade300, Colors.teal.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(icon, color: Colors.teal),
                ),
                title: Text(
                  task["title"],
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                subtitle: Text(
                  task["subtitle"],
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(task["action"]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class SmartNotifications extends StatelessWidget {
  final String employmentStatus;

  const SmartNotifications({super.key, required this.employmentStatus});

  List<Map<String, String>> generateNotifications() {
    switch (employmentStatus) {
      case "تعليم جامعي":
        return [
          {"title": "📚 برنامج التدريب التعاوني", "subtitle": "أنت مؤهل للتقديم بناءً على حالتك كطالبة"},
          {"title": "📅 التقويم الأكاديمي", "subtitle": "اطلع على مواعيد الفصل الدراسي الحالي"},
          {"title": "📝 معادلة الشهادة", "subtitle": "تابع حالة طلبك من وزارة التعليم"},
        ];
      case "عاطل":
        return [
          {"title": "✅ دعم ساند", "subtitle": "تحقق من أهليتك الآن"},
          {"title": "📄 تحديث السيرة الذاتية", "subtitle": "ارفع ملفك الوظيفي على المنصة"},
        ];
      case "موظف":
        return [
          {"title": "💼 تحديث بيانات الأجر", "subtitle": "تم تحديث بياناتك الوظيفية"},
          {"title": "📄 شهادة راتبك", "subtitle": "حمّل النسخة الجديدة الآن"},
        ];
      default:
        return [
          {"title": "🔔 لا توجد إشعارات حالياً", "subtitle": ""}
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifications = generateNotifications();

    return Scaffold(
      appBar: AppBar(title: const Text("الإشعارات")),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.notifications, color: Colors.teal),
              title: Text(item["title"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item["subtitle"]!),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
    );
  }
}

// صفحة المواعيد مع تبويبات
class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("المواعيد"),
          bottom: const TabBar(
            labelColor: Colors.teal,
            tabs: [
              Tab(text: "المواعيد القادمة"),
              Tab(text: "المواعيد السابقة"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            UpcomingAppointmentsTab(),
            PastAppointmentsTab(),
          ],
        ),
      ),
    );
  }
}

class UpcomingAppointmentsTab extends StatelessWidget {
  const UpcomingAppointmentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final appointments = [
      {
        "title": "تجديد جواز السفر",
        "date": "الأحد، 25 أغسطس 2026",
        "time": "10:30 صباحاً",
        "location": "إدارة مرور الرياض",
        "status": "مؤكد"
      },
      {
        "title": "مراجعة الأحوال المدنية",
        "date": "الثلاثاء، 27 أغسطس 2026",
        "time": "02:00 مساءً",
        "location": "مكتب الأحوال المدنية بالملز",
        "status": "مؤكد"
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final item = appointments[index];
        return AppointmentCard(item: item);
      },
    );
  }
}

class PastAppointmentsTab extends StatelessWidget {
  const PastAppointmentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final appointments = [
      {
        "title": "إصدار رخصة قيادة",
        "date": "الخميس، 15 أغسطس 2024",
        "time": "09:00 صباحاً",
        "location": "مدرسة دلة لتعليم القيادة",
        "status": "مكتمل"
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final item = appointments[index];
        return AppointmentCard(item: item);
      },
    );
  }
}

class AppointmentCard extends StatelessWidget {
  final Map<String, String> item;

  const AppointmentCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isCompleted = item["status"] == "مكتمل";
    final statusColor = isCompleted ? Colors.grey : Colors.teal;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(Icons.event, color: statusColor, size: 30),
        title: Text(item["title"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${item["date"]} - ${item["time"]}"),
            Text(item["location"]!),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(item["status"]!, style: TextStyle(color: statusColor)),
        ),
        onTap: () {},
      ),
    );
  }
}

// صفحة الخريطة - المراكز القريبة
class NearbyServicesPage extends StatelessWidget {
  const NearbyServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LatLng center = const LatLng(24.4672, 39.6111); // المدينة المنورة كمثال

    final Set<Marker> markers = {
      Marker(
        markerId: const MarkerId("center"),
        position: center,
        infoWindow: const InfoWindow(title: "موقعي الحالي"),
      ),
      Marker(
        markerId: const MarkerId("gov1"),
        position: const LatLng(24.4700, 39.6150),
        infoWindow: const InfoWindow(title: "مركز الخدمات الحكومية الشامل"),
      ),
      Marker(
        markerId: const MarkerId("gov2"),
        position: const LatLng(24.4650, 39.6100),
        infoWindow: const InfoWindow(title: "مكتب الخدمة المتميزة"),
      ),
      Marker(
        markerId: const MarkerId("gov3"),
        position: const LatLng(24.4685, 39.6135),
        infoWindow: const InfoWindow(title: "مؤسسة الإجراء السريع"),
      ),
    };

    return Scaffold(
      appBar: AppBar(title: const Text("الخريطة - المراكز القريبة")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: center,
          zoom: 14,
        ),
        markers: markers,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomControlsEnabled: true,
      ),
    );
  }
}
