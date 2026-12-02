import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailMakananController extends GetxController{
  late String namaMakanan;
  late String harga;
  late String deskripsi;
  late String gambar;

  TextEditingController txtProduk = TextEditingController();
  // Menghitung Total
  // Menghitung Jumlah Produk dari input
  // Hitung ppn 0.05 dari harga makanan
  // menghitung total harga makanan dengan ppn
  var hargaMakanan = 0.0.obs;
  var jumlahProduk = 0.obs;
  var total = 0.0.obs;
  var ppn = 0.05.obs;

  var diskon = 0.0.obs;
  var persentaseDiskon = 0.0.obs;

  var totalBayar = 0.0.obs;

  void hitungTotal(){
    jumlahProduk.value = int.parse(txtProduk.text);

    hargaMakanan.value = double.parse(harga) * jumlahProduk.value;


    // Menghitung diskon berdasarkan total belanja
    if (hargaMakanan.value >= 500000 &&
        hargaMakanan.value <= 750000) {
      persentaseDiskon.value = 2;
    } else if (hargaMakanan.value > 760000 &&
        hargaMakanan.value <= 1000000) {
      persentaseDiskon.value = 3;
    } else if (hargaMakanan.value > 1000000) {
      persentaseDiskon.value = 4;
    } else {
      persentaseDiskon.value = 0;
    }
    diskon.value = hargaMakanan.value * persentaseDiskon.value / 100;
    double hargaSetelahDiskon = hargaMakanan.value - diskon.value;

    ppn.value = hargaMakanan.value * 5 / 100;
    totalBayar.value = hargaSetelahDiskon + ppn.value;
    total.value = totalBayar.value;
  }

  @override
  void onInit(){
    super.onInit();
    namaMakanan = Get.arguments['namaMakanan'];
    harga = Get.arguments['harga'];
    deskripsi = Get.arguments['deskripsi'];
    gambar = Get.arguments['image'];
  }
}