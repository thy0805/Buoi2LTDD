import 'dart:io';

abstract class PhongThue {
  String maSoPhong;
  int soNguoiO;
  int soDien;
  int soNuoc;

  PhongThue(this.maSoPhong, this.soNguoiO, this.soDien, this.soNuoc);

  double tinhTienPhong();

  void inThongTin() {
    print('Ma so phong: $maSoPhong');
    print('So nguoi o: $soNguoiO');
    print('So dien: $soDien');
    print('So nuoc: $soNuoc');
    print('Tien phong: ${tinhTienPhong()}');
  }
}

class PhongLoaiA extends PhongThue {
  int soNguoiThan;

  PhongLoaiA(super.maSoPhong, super.soNguoiO, super.soDien, super.soNuoc, this.soNguoiThan);

  @override
  double tinhTienPhong() {
    return (1400 + 2 * soDien + 8 * soNuoc + 50 * soNguoiThan).toDouble();
  }

  @override
  void inThongTin() {
    print('--- PHONG LOAI A ---');
    super.inThongTin();
    print('So nguoi than o lai: $soNguoiThan');
  }
}

class PhongLoaiB extends PhongThue {
  double giatUi;
  int soMay;

  PhongLoaiB(super.maSoPhong, super.soNguoiO, super.soDien, super.soNuoc, this.giatUi, this.soMay);

  @override
  double tinhTienPhong() {
    return 2000 + 2 * soDien + 8 * soNuoc + giatUi * 5 + soMay * 100;
  }

  @override
  void inThongTin() {
    print('--- PHONG LOAI B ---');
    super.inThongTin();
    print('Khoi luong giat ui: $giatUi kg');
    print('So may internet: $soMay');
  }
}

void main() {
  var file = File('phongthue.txt');
  if (!file.existsSync()) {
    print('Khong tim thay file phongthue.txt');
    return;
  }

  var lines = file.readAsLinesSync();
  var danhSach = <PhongThue>[];

  for (var line in lines) {
    if (line.trim().isEmpty) continue;
    var parts = line.split('#');
    var maSo = parts[0];
    if (maSo.startsWith('A')) {
      var soNguoi = int.parse(parts[1]);
      var soDien = int.parse(parts[2]);
      var soNuoc = int.parse(parts[3]);
      var soNguoiThan = int.parse(parts[4]);
      danhSach.add(PhongLoaiA(maSo, soNguoi, soDien, soNuoc, soNguoiThan));
    } else if (maSo.startsWith('B')) {
      var soNguoi = int.parse(parts[1]);
      var soDien = int.parse(parts[2]);
      var soNuoc = int.parse(parts[3]);
      var giatUi = double.parse(parts[4]);
      var soMay = int.parse(parts[5]);
      danhSach.add(PhongLoaiB(maSo, soNguoi, soDien, soNuoc, giatUi, soMay));
    }
  }

  print('=== DANH SACH PHONG THUE ===');
  for (var phong in danhSach) {
    phong.inThongTin();
    print('-------------------------');
  }

  print('\n=== PHONG CO SO NGUOI THUE > 2 ===');
  var phongHieuQua = danhSach.where((p) => p.soNguoiO > 2);
  for (var phong in phongHieuQua) {
    phong.inThongTin();
    print('-------------------------');
  }

  var tongTien = danhSach.fold<double>(0, (sum, p) => sum + p.tinhTienPhong());
  print('\nTong tien phong thu duoc: $tongTien');

  var danhSachSapXep = List<PhongThue>.from(danhSach);
  danhSachSapXep.sort((a, b) => b.soDien.compareTo(a.soDien));
  print('\n=== DANH SACH SAP XEP GIAM DAN THEO SO DIEN TIEU THU ===');
  for (var phong in danhSachSapXep) {
    print('Ma phong: ${phong.maSoPhong} - So dien: ${phong.soDien}');
  }

  print('\n=== DANH SACH PHONG LOAI A ===');
  var danhSachLoaiA = danhSach.whereType<PhongLoaiA>();
  for (var phong in danhSachLoaiA) {
    phong.inThongTin();
    print('-------------------------');
  }
}
