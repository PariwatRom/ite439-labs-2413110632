// L02/practice/02_future.dart — พิมพ์ตามสไลด์ 34, 39
// Future · async / await · try / catch
// รัน: dart run L02\practice\02_future.dart

Future<List<String>> fetchNames() async { // async: ข้างในมี await
  await Future.delayed(const Duration(seconds: 2)); // รอ 2 วินาที
  return ['เมาส์', 'แล็ปท็อป', 'คีย์บอร์ด'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try { // ลองทำ
    if (shouldFail) {
      throw Exception('เครือข่ายขัดข้อง'); // โยน error (จำลองเน็ตหลุด)
    }
    final items = await fetchNames();
    return 'โหลดสำเร็จ: ${items.length} รายการ';
  } catch (e) { // จับ error · e คือ error ที่จับได้
    return 'โหลดไม่สำเร็จ: $e';
  }
}

void main() async {
  // สไลด์ 34
  print('เริ่มโหลด...');
  final names = await fetchNames(); // await: รอแล้วหยิบของออกจากกล่อง
  print(names);
  print('โหลดเสร็จ');

  // สไลด์ 39
  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}
