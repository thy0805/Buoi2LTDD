import 'dart:io';

abstract class MonHoc {
  String maMonHoc;
  String tenMonHoc;
  int soTinChi;

  MonHoc(this.maMonHoc, this.tenMonHoc, this.soTinChi);

  double tinhDTB();

  String getDiemChu() {
    double dtb = tinhDTB();
    if (dtb >= 8.5) return 'A';
    if (dtb >= 7.0) return 'B';
    if (dtb >= 5.5) return 'C';
    if (dtb >= 4.0) return 'D';
    return 'F';
  }

  double getDiemHe4() {
    double dtb = tinhDTB();
    if (dtb >= 8.5) return 4.0;
    if (dtb >= 7.0) return 3.0;
    if (dtb >= 5.5) return 2.0;
    if (dtb >= 4.0) return 1.0;
    return 0.0;
  }

  void xuatThongTin() {
    print('Ma mon: $maMonHoc');
    print('Ten mon: $tenMonHoc');
    print('So tin chi: $soTinChi');
    print('Diem trung binh: ${tinhDTB().toStringAsFixed(2)}');
    print('Diem chu: ${getDiemChu()} (He 4: ${getDiemHe4()})');
  }
}

class MonLyThuyet extends MonHoc {
  double diemTieuLuan;
  double diemCuoiKy;

  MonLyThuyet(super.maMonHoc, super.tenMonHoc, super.soTinChi, this.diemTieuLuan, this.diemCuoiKy);

  @override
  double tinhDTB() {
    return diemTieuLuan * 0.3 + diemCuoiKy * 0.7;
  }

  @override
  void xuatThongTin() {
    print('--- MON LY THUYET ---');
    super.xuatThongTin();
    print('Diem tieu luan: $diemTieuLuan | Diem cuoi ky: $diemCuoiKy');
  }
}

class MonThucHanh extends MonHoc {
  double diemKT1;
  double diemKT2;
  double diemKT3;

  MonThucHanh(super.maMonHoc, super.tenMonHoc, super.soTinChi, this.diemKT1, this.diemKT2, this.diemKT3);

  @override
  double tinhDTB() {
    return (diemKT1 + diemKT2 + diemKT3) / 3;
  }

  @override
  void xuatThongTin() {
    print('--- MON THUC HANH ---');
    super.xuatThongTin();
    print('Diem KT: $diemKT1, $diemKT2, $diemKT3');
  }
}

class MonDoAn extends MonHoc {
  double diemGVHD;
  double diemGVPB;

  MonDoAn(super.maMonHoc, super.tenMonHoc, super.soTinChi, this.diemGVHD, this.diemGVPB);

  @override
  double tinhDTB() {
    return (diemGVHD + diemGVPB) / 2;
  }

  @override
  void xuatThongTin() {
    print('--- MON DO AN ---');
    super.xuatThongTin();
    print('Diem GVHD: $diemGVHD | Diem GVPB: $diemGVPB');
  }
}

void main() {
  var danhSach = <MonHoc>[];

  var file = File('monhoc.txt');
  if (file.existsSync()) {
    var lines = file.readAsLinesSync();
    for (var line in lines) {
      if (line.trim().isEmpty) continue;
      var parts = line.split('#');
      var loai = parts[0];
      var ma = parts[1];
      var ten = parts[2];
      var tinChi = int.parse(parts[3]);
      if (loai == 'LT') {
        var tl = double.parse(parts[4]);
        var ck = double.parse(parts[5]);
        danhSach.add(MonLyThuyet(ma, ten, tinChi, tl, ck));
      } else if (loai == 'TH') {
        var d1 = double.parse(parts[4]);
        var d2 = double.parse(parts[5]);
        var d3 = double.parse(parts[6]);
        danhSach.add(MonThucHanh(ma, ten, tinChi, d1, d2, d3));
      } else if (loai == 'DA') {
        var hd = double.parse(parts[4]);
        var pb = double.parse(parts[5]);
        danhSach.add(MonDoAn(ma, ten, tinChi, hd, pb));
      }
    }
    print('Da doc ${danhSach.length} mon hoc tu file monhoc.txt.');
  }

  print('\n--- NHAP THEM MON HOC TU BAN PHIM ---');
  print('Nhap so luong mon hoc muon them:');
  var nStr = stdin.readLineSync() ?? '';
  var n = int.tryParse(nStr) ?? 0;
  for (var i = 0; i < n; i++) {
    print('\nNhap thong tin cho mon hoc thu ${i + 1}:');
    print('Chon loai mon hoc (1: Ly thuyet, 2: Thuc hanh, 3: Do an):');
    var loai = stdin.readLineSync() ?? '';
    print('Nhap ma mon hoc:');
    var ma = stdin.readLineSync() ?? '';
    print('Nhap ten mon hoc:');
    var ten = stdin.readLineSync() ?? '';
    print('Nhap so tin chi:');
    var tinChi = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (loai == '1') {
      print('Nhap diem tieu luan:');
      var tl = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem cuoi ky:');
      var ck = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      danhSach.add(MonLyThuyet(ma, ten, tinChi, tl, ck));
    } else if (loai == '2') {
      print('Nhap diem kiem tra 1:');
      var d1 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem kiem tra 2:');
      var d2 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem kiem tra 3:');
      var d3 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      danhSach.add(MonThucHanh(ma, ten, tinChi, d1, d2, d3));
    } else if (loai == '3') {
      print('Nhap diem GVHD:');
      var hd = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem GVPB:');
      var pb = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      danhSach.add(MonDoAn(ma, ten, tinChi, hd, pb));
    }
  }

  print('\n=== DANH SACH CAC MON HOC ===');
  for (var mon in danhSach) {
    mon.xuatThongTin();
    print('-------------------------');
  }

  var isSorted = true;
  for (var i = 0; i < danhSach.length - 1; i++) {
    if (danhSach[i].tenMonHoc.compareTo(danhSach[i + 1].tenMonHoc) > 0) {
      isSorted = false;
      break;
    }
  }
  if (isSorted) {
    print('Danh sach mon hoc DA duoc sap xep tang dan theo ten.');
  } else {
    print('Danh sach mon hoc CHUA duoc sap xep tang dan theo ten.');
  }

  var danhSachTinChi = List<MonHoc>.from(danhSach);
  danhSachTinChi.sort((a, b) => a.soTinChi.compareTo(b.soTinChi));
  print('\n=== DANH SACH SAP XEP TANG DAN THEO SO TIN CHI ===');
  for (var mon in danhSachTinChi) {
    print('Ten mon: ${mon.tenMonHoc} - So tin chi: ${mon.soTinChi}');
  }

  if (danhSach.isNotEmpty) {
    var maxTinChi = danhSach.map((e) => e.soTinChi).reduce((a, b) => a > b ? a : b);
    var monMaxTinChi = danhSach.where((e) => e.soTinChi == maxTinChi);
    print('\n=== CAC MON HOC CO SO TIN CHI CAO NHAT ($maxTinChi tin chi) ===');
    for (var mon in monMaxTinChi) {
      print('- ${mon.tenMonHoc}');
    }
  }

  print('\nNhap ten mon hoc bat ky de tim kiem:');
  var keyword = stdin.readLineSync() ?? '';
  var found = danhSach.where((e) => e.tenMonHoc.toLowerCase() == keyword.toLowerCase());
  if (found.isNotEmpty) {
    print('Tim thay mon hoc:');
    for (var mon in found) {
      mon.xuatThongTin();
      print('-------------------------');
    }
  } else {
    print('Khong tim thay mon hoc. Thuc hien them moi mon hoc vao cuoi danh sach:');
    print('Chon loai mon hoc (1: Ly thuyet, 2: Thuc hanh, 3: Do an):');
    var loai = stdin.readLineSync() ?? '';
    print('Nhap ma mon hoc:');
    var ma = stdin.readLineSync() ?? '';
    print('Nhap so tin chi:');
    var tinChi = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (loai == '1') {
      print('Nhap diem tieu luan:');
      var tl = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem cuoi ky:');
      var ck = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      danhSach.add(MonLyThuyet(ma, keyword, tinChi, tl, ck));
    } else if (loai == '2') {
      print('Nhap diem kiem tra 1:');
      var d1 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem kiem tra 2:');
      var d2 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem kiem tra 3:');
      var d3 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      danhSach.add(MonThucHanh(ma, keyword, tinChi, d1, d2, d3));
    } else if (loai == '3') {
      print('Nhap diem GVHD:');
      var hd = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      print('Nhap diem GVPB:');
      var pb = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
      danhSach.add(MonDoAn(ma, keyword, tinChi, hd, pb));
    }
    print('Da them mon hoc $keyword vao cuoi danh sach.');
  }

  if (danhSach.isNotEmpty) {
    var tongTinChi = danhSach.fold<int>(0, (sum, e) => sum + e.soTinChi);
    var trungBinh = tongTinChi / danhSach.length;
    print('\nSo tin chi trung binh cua cac mon hoc: ${trungBinh.toStringAsFixed(2)}');
  }
}
