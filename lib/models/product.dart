class ProductDetailResponse {
  final bool status;
  final ProductPost data;
  final String message;

  ProductDetailResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory ProductDetailResponse.fromJson(Map<String, dynamic> json) {
    return ProductDetailResponse(
      status: json['status'] ?? false,
      data: ProductPost.fromJson(json['data'] ?? {}),
      message: json['message'] ?? '',
    );
  }
}

class ProductPost {
  final String produkPostId;
  final String produkId;
  final String skema;
  final String minOrder;
  final String? startDate;
  final String? endDate;
  final String statusData;
  final Produk produk;
  final List<ProductVariantPost> produkVariantPosts;

  ProductPost({
    required this.produkPostId,
    required this.produkId,
    required this.skema,
    required this.minOrder,
    this.startDate,
    this.endDate,
    required this.statusData,
    required this.produk,
    required this.produkVariantPosts,
  });

  factory ProductPost.fromJson(Map<String, dynamic> json) {
    return ProductPost(
      produkPostId: json['produk_post_id'] ?? '',
      produkId: json['produk_id'] ?? '',
      skema: json['skema'] ?? '',
      minOrder: json['min_order'] ?? '',
      startDate: json['start_date'],
      endDate: json['end_date'],
      statusData: json['status_data'] ?? '',
      produk: Produk.fromJson(json['Produk'] ?? {}),
      produkVariantPosts: (json['ProdukVariantPosts'] as List? ?? [])
          .map((v) => ProductVariantPost.fromJson(v))
          .toList(),
    );
  }
}

class Produk {
  final String produkId;
  final String namaProduk;
  final String deskripsi;
  final String tagging;
  final Packer packer;
  final SubKategori subKategori;
  final List<FileProduk> fileProduks;

  Produk({
    required this.produkId,
    required this.namaProduk,
    required this.deskripsi,
    required this.tagging,
    required this.packer,
    required this.subKategori,
    required this.fileProduks,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      produkId: json['produk_id'] ?? '',
      namaProduk: json['nama_produk'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      tagging: json['tagging'] ?? '',
      packer: Packer.fromJson(json['Packer'] ?? {}),
      subKategori: SubKategori.fromJson(json['SubKategori'] ?? {}),
      fileProduks: (json['FileProduks'] as List? ?? [])
          .map((f) => FileProduk.fromJson(f))
          .toList(),
    );
  }
}

class Packer {
  final String namaPacker;

  Packer({required this.namaPacker});

  factory Packer.fromJson(Map<String, dynamic> json) {
    return Packer(
      namaPacker: json['nama_packer'] ?? '',
    );
  }
}

class SubKategori {
  final String namaSub;
  final KategoriBisnis kategoriBisnis;

  SubKategori({required this.namaSub, required this.kategoriBisnis});

  factory SubKategori.fromJson(Map<String, dynamic> json) {
    return SubKategori(
      namaSub: json['nama_sub'] ?? '',
      kategoriBisnis: KategoriBisnis.fromJson(json['KategoriBisni'] ?? {}),
    );
  }
}

class KategoriBisnis {
  final String namaBisnis;

  KategoriBisnis({required this.namaBisnis});

  factory KategoriBisnis.fromJson(Map<String, dynamic> json) {
    return KategoriBisnis(
      namaBisnis: json['nama_bisnis'] ?? '',
    );
  }
}

class FileProduk {
  final String fileProdukId;
  final String namaImg;
  final int urutan;

  FileProduk({
    required this.fileProdukId,
    required this.namaImg,
    required this.urutan,
  });

  factory FileProduk.fromJson(Map<String, dynamic> json) {
    return FileProduk(
      fileProdukId: json['file_produk_id'] ?? '',
      namaImg: json['nama_img'] ?? '',
      urutan: json['urutan'] ?? 0,
    );
  }
}

class ProductVariantPost {
  final String variantPostId;
  final String? tier1;
  final String kuotaStock;
  final String satuan;
  final String minOrder;
  final VariantProduk variantProduk;

  ProductVariantPost({
    required this.variantPostId,
    this.tier1,
    required this.kuotaStock,
    required this.satuan,
    required this.minOrder,
    required this.variantProduk,
  });

  factory ProductVariantPost.fromJson(Map<String, dynamic> json) {
    return ProductVariantPost(
      variantPostId: json['variant_post_id'] ?? '',
      tier1: json['tier1'],
      kuotaStock: json['kuota_stock'] ?? '0',
      satuan: json['satuan'] ?? '',
      minOrder: json['min_order'] ?? '0',
      variantProduk: VariantProduk.fromJson(json['VariantProduk'] ?? {}),
    );
  }
}

class VariantProduk {
  final String varProdukId;
  final String namaVarProduk;
  final String fotoVarProduk;
  final double weightInKg;

  VariantProduk({
    required this.varProdukId,
    required this.namaVarProduk,
    required this.fotoVarProduk,
    required this.weightInKg,
  });

  factory VariantProduk.fromJson(Map<String, dynamic> json) {
    return VariantProduk(
      varProdukId: json['var_produk_id'] ?? '',
      namaVarProduk: json['nama_var_produk'] ?? '',
      fotoVarProduk: json['foto_var_produk'] ?? '',
      weightInKg: (json['weight_in_kg'] ?? 0.0).toDouble(),
    );
  }
}
