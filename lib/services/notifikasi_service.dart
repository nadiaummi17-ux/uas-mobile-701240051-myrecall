import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../models/jadwal.dart';

class NotifikasiService {
  NotifikasiService._internal();
  static final NotifikasiService instance = NotifikasiService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _siap = false;

  static const NotificationDetails _detail = NotificationDetails(
    android: AndroidNotificationDetails(
      'jadwal_belajar',
      'Pengingat belajar',
      channelDescription: 'Pengingat untuk mengulang materi',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  Future<void> init() async {
    if (_siap) return;
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Jakarta'));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(
      settings: const InitializationSettings(android: android),
    );
    _siap = true;
  }

  Future<bool> mintaIzin() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    final diizinkan = await android?.requestNotificationsPermission();
    return diizinkan ?? false;
  }

  tz.TZDateTime? _waktuBerikut(Jadwal j) {
    final w = j.waktu;
    var t = tz.TZDateTime(tz.local, w.year, w.month, w.day, w.hour, w.minute);
    final sekarang = tz.TZDateTime.now(tz.local);

    if (j.ulangMingguan) {
      while (!t.isAfter(sekarang)) {
        t = t.add(const Duration(days: 7));
      }
      return t;
    }
    return t.isAfter(sekarang) ? t : null;
  }

  Future<void> jadwalkan(Jadwal j) async {
    if (j.id == null || !j.aktif) return;
    final waktu = _waktuBerikut(j);
    if (waktu == null) return;

    await _plugin.zonedSchedule(
      id: j.id!,
      title: j.judul,
      body: 'Waktunya mengulang materi. Buka MyRecall.',
      scheduledDate: waktu,
      notificationDetails: _detail,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents:
          j.ulangMingguan ? DateTimeComponents.dayOfWeekAndTime : null,
    );
  }

  Future<void> batalkan(int id) async {
    await _plugin.cancel(id: id);
  }

  Future<void> tampilkanUji() async {
    await _plugin.show(
      id: 0,
      title: 'MyRecall',
      body: 'Notifikasi uji berhasil.',
      notificationDetails: _detail,
    );
  }
}