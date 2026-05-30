import 'dart:io';

String docDong() {
  var line = stdin.readLineSync();
  if (line == null) {
    exit(0);
  }
  return line;
}

abstract class HoaDon {
  String _maKhachHang = 'KH0000';
  String _tenKhachHang = 'Chua dat ten';
  int _soLuong = 1;
  double _giaBan = 1.0;

  HoaDon();

  HoaDon.dungThamSo(String maKhachHang, String tenKhachHang, int soLuong, double giaBan) {
    this.maKhachHang = maKhachHang;
    this.tenKhachHang = tenKhachHang;
    this.soLuong = soLuong;
    this.giaBan = giaBan;
  }

  String get maKhachHang => _maKhachHang;
  set maKhachHang(String value) {
    var val = value.trim();
    final regExp = RegExp(r'^KH\d{4}$');
    if (!regExp.hasMatch(val)) {
      throw ArgumentError('Ma khach hang phai co dinh dang KHxxxx (voi x la chu so)!');
    }
    _maKhachHang = val;
  }

  String get tenKhachHang => _tenKhachHang;
  set tenKhachHang(String value) {
    var val = value.trim();
    if (val.isEmpty) {
      throw ArgumentError('Ten khach hang khong duoc de trong!');
    }
    _tenKhachHang = val;
  }

  int get soLuong => _soLuong;
  set soLuong(int value) {
    if (value <= 0) {
      throw ArgumentError('So luong phai lon hon 0!');
    }
    _soLuong = value;
  }

  double get giaBan => _giaBan;
  set giaBan(double value) {
    if (value <= 0) {
      throw ArgumentError('Gia ban phai lon hon 0!');
    }
    _giaBan = value;
  }

  double tinhChietKhau();
  double tinhTroGia();

  double tinhVAT() {
    return 0.1 * soLuong * giaBan;
  }

  double tinhThanhTien() {
    return soLuong * giaBan - tinhChietKhau() + tinhVAT();
  }

  void nhapThongTin() {
    while (true) {
      try {
        print('Nhap ma khach hang (KHxxxx):');
        maKhachHang = docDong();
        break;
      } catch (e) {
        print('Loi: ${e.toString()} Vui long nhap lai!');
      }
    }

    while (true) {
      try {
        print('Nhap ten khach hang:');
        tenKhachHang = docDong();
        break;
      } catch (e) {
        print('Loi: ${e.toString()} Vui long nhap lai!');
      }
    }

    while (true) {
      try {
        print('Nhap so luong:');
        soLuong = int.tryParse(docDong()) ?? 0;
        break;
      } catch (e) {
        print('Loi: ${e.toString()} Vui long nhap lai!');
      }
    }

    while (true) {
      try {
        print('Nhap gia ban:');
        giaBan = double.tryParse(docDong()) ?? 0.0;
        break;
      } catch (e) {
        print('Loi: ${e.toString()} Vui long nhap lai!');
      }
    }
  }

  void xuatThongTin() {
    print('Ma khach hang: $maKhachHang');
    print('Ten khach hang: $tenKhachHang');
    print('So luong: $soLuong');
    print('Gia ban: $giaBan');
    print('Chiet khau: ${tinhChietKhau()}');
    print('Thue VAT: ${tinhVAT()}');
    print('Tro gia: ${tinhTroGia()}');
    print('Thanh tien: ${tinhThanhTien()}');
  }
}

class HoaDonCaNhan extends HoaDon {
  double khoangCach = 0.0;

  HoaDonCaNhan() : super();

  HoaDonCaNhan.dungThamSo(super.maKhachHang, super.tenKhachHang, super.soLuong, super.giaBan, this.khoangCach)
      : super.dungThamSo();

  @override
  double tinhChietKhau() {
    double ckSoLuong = 0.0;
    if (soLuong >= 3) {
      ckSoLuong = 0.05 * giaBan * soLuong;
    }
    double ckKhoangCach = 0.0;
    if (khoangCach < 10) {
      ckKhoangCach = 50000.0 * soLuong;
    }
    return ckSoLuong + ckKhoangCach;
  }

  @override
  double tinhTroGia() {
    double troGia = 0.02 * giaBan * soLuong;
    if (soLuong > 2) {
      troGia += 100000.0;
    }
    return troGia;
  }

  @override
  void nhapThongTin() {
    super.nhapThongTin();
    print('Nhap khoang cach giao hang (km):');
    khoangCach = double.tryParse(docDong()) ?? 0.0;
  }

  @override
  void xuatThongTin() {
    print('--- HOA DON KHACH HANG CA NHAN ---');
    super.xuatThongTin();
    print('Khoang cach: $khoangCach km');
  }
}

class HoaDonDaiLy extends HoaDon {
  int thoiGianHopTac = 0;

  HoaDonDaiLy() : super();

  HoaDonDaiLy.dungThamSo(super.maKhachHang, super.tenKhachHang, super.soLuong, super.giaBan, this.thoiGianHopTac)
      : super.dungThamSo();

  @override
  double tinhChietKhau() {
    double tyLe = 0.30;
    if (thoiGianHopTac > 5) {
      tyLe += (thoiGianHopTac - 5) * 0.01;
    }
    if (tyLe > 0.35) {
      tyLe = 0.35;
    }
    return tyLe * giaBan * soLuong;
  }

  @override
  double tinhTroGia() {
    return 0.0;
  }

  @override
  void nhapThongTin() {
    super.nhapThongTin();
    print('Nhap thoi gian hop tac (nam):');
    thoiGianHopTac = int.tryParse(docDong()) ?? 0;
  }

  @override
  void xuatThongTin() {
    print('--- HOA DON DAI LY CAP 1 ---');
    super.xuatThongTin();
    print('Thoi gian hop tac: $thoiGianHopTac nam');
  }
}

class HoaDonCongTy extends HoaDon {
  int soNhanVien = 0;

  HoaDonCongTy() : super();

  HoaDonCongTy.dungThamSo(super.maKhachHang, super.tenKhachHang, super.soLuong, super.giaBan, this.soNhanVien)
      : super.dungThamSo();

  @override
  double tinhChietKhau() {
    double tyLe = 0.0;
    if (soNhanVien > 5000) {
      tyLe = 0.07;
    } else if (soNhanVien > 1000) {
      tyLe = 0.05;
    }
    return tyLe * giaBan * soLuong;
  }

  @override
  double tinhTroGia() {
    return 120000.0 * soLuong;
  }

  @override
  void nhapThongTin() {
    super.nhapThongTin();
    print('Nhap so luong nhan vien:');
    soNhanVien = int.tryParse(docDong()) ?? 0;
  }

  @override
  void xuatThongTin() {
    print('--- HOA DON CONG TY ---');
    super.xuatThongTin();
    print('So luong nhan vien: $soNhanVien');
  }
}

class QuanLyHoaDon {
  List<HoaDon> danhSach = [];

  void nhapDanhSach() {
    print('Nhap so luong hoa don muon nhap:');
    var n = int.tryParse(docDong()) ?? 0;
    for (var i = 0; i < n; i++) {
      print('\n--- NHAP HOA DON THU ${i + 1} ---');
      print('Chon loai khach hang (1: Ca nhan, 2: Dai ly, 3: Cong ty):');
      var loai = docDong();
      HoaDon hd;
      if (loai == '2') {
        hd = HoaDonDaiLy();
      } else if (loai == '3') {
        hd = HoaDonCongTy();
      } else {
        hd = HoaDonCaNhan();
      }
      hd.nhapThongTin();
      danhSach.add(hd);
    }
  }

  void xuatDanhSach() {
    print('\n=== DANH SACH HOA DON ===');
    for (var hd in danhSach) {
      hd.xuatThongTin();
      print('-------------------------');
    }
  }

  double tinhTongThanhTien() {
    return danhSach.fold(0.0, (sum, hd) => sum + hd.tinhThanhTien());
  }

  double tinhTongTroGia() {
    return danhSach.fold(0.0, (sum, hd) => sum + hd.tinhTroGia());
  }

  void inKhachHangMuaNhieuNhat() {
    if (danhSach.isEmpty) {
      print('Danh sach trong!');
      return;
    }
    var maxSoLuong = danhSach.map((e) => e.soLuong).reduce((a, b) => a > b ? a : b);
    var dsMax = danhSach.where((e) => e.soLuong == maxSoLuong);
    print('\n=== KHACH HANG MUA NHIEU NHAT ($maxSoLuong san pham) ===');
    for (var hd in dsMax) {
      print('Ten: ${hd.tenKhachHang} (Ma: ${hd.maKhachHang})');
    }
  }

  double tinhTongChietKhauCongTy() {
    double sum = 0.0;
    for (var hd in danhSach) {
      if (hd is HoaDonCongTy) {
        sum += hd.tinhChietKhau();
      }
    }
    return sum;
  }

  void sapXepDanhSach() {
    danhSach.sort((a, b) {
      var cmp = a.soLuong.compareTo(b.soLuong);
      if (cmp != 0) return cmp;
      return b.tinhThanhTien().compareTo(a.tinhThanhTien());
    });
  }

  void timKiemTheoMa(String ma) {
    var found = danhSach.where((e) => e.maKhachHang == ma);
    if (found.isEmpty) {
      print('Khach hang la');
    } else {
      print('\n=== HOA DON CUA KHACH HANG $ma ===');
      for (var hd in found) {
        hd.xuatThongTin();
        print('-------------------------');
      }
    }
  }
}

void main() {
  var ql = QuanLyHoaDon();
  while (true) {
    print('\n======= QUAN LY HOA DON CONG TY ABC =======');
    print('1. Nhap danh sach hoa don');
    print('2. Xuat danh sach hoa don');
    print('3. Tinh tong thanh tien cua tat ca cac hoa don');
    print('4. Tinh tong tien tro gia cua hang ho tro');
    print('5. Tim khach hang mua nhieu nhat');
    print('6. Tinh tong chiet khau cho khach hang cong ty');
    print('7. Sap xep danh sach hoa don');
    print('8. Xuat hoa don cua khach hang theo ma');
    print('0. Thoat');
    print('Chon chuc nang:');
    var chon = docDong();
    if (chon == '1') {
      ql.nhapDanhSach();
    } else if (chon == '2') {
      ql.xuatDanhSach();
    } else if (chon == '3') {
      print('Tong thanh tien: ${ql.tinhTongThanhTien()}');
    } else if (chon == '4') {
      print('Tong tien tro gia: ${ql.tinhTongTroGia()}');
    } else if (chon == '5') {
      ql.inKhachHangMuaNhieuNhat();
    } else if (chon == '6') {
      print('Tong chiet khau cho khach hang cong ty: ${ql.tinhTongChietKhauCongTy()}');
    } else if (chon == '7') {
      ql.sapXepDanhSach();
      print('Da sap xep danh sach.');
      ql.xuatDanhSach();
    } else if (chon == '8') {
      print('Nhap ma khach hang muon tim:');
      var ma = docDong();
      ql.timKiemTheoMa(ma);
    } else if (chon == '0') {
      break;
    }
  }
}
