import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poolpack/bloc/get_detail_product_state.dart';
import 'package:poolpack/bloc/get_detail_product_cubit.dart';
import 'package:poolpack/models/product.dart';

class DetailProductScreen extends StatelessWidget {
  const DetailProductScreen({super.key});

  final String _imageBaseUrl = 'https://dligqml0naixs.cloudfront.net/uploads/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text("Detail Produk"),
        actions: [
          Row(
            children: [
              IconButton(icon: Icon(Icons.shopping_cart), onPressed: () {}),
              IconButton(icon: Icon(Icons.menu), onPressed: () {}),
            ],
          ),
        ],
      ),
      bottomNavigationBar: bottomNav(),
      body: BlocProvider(
        create: (_) => GetDetailProductCubit()..getProductDetail('tylban45'),
        child: BlocBuilder<GetDetailProductCubit, GetDetailProductState>(
          builder: (context, state) {
            if (state is GetDetailProductLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is GetDetailProductFailed) {
              return Text('Failed to get product details');
            }

            if (state is GetDetailProductLoaded) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    imageBanner(context, state.productPost.produk.fileProduks),
                    postDuration(),
                    listFileProduk(state.productPost.produk.fileProduks),
                    const SizedBox(height: 12),
                    titleProduk(state.productPost.produk.namaProduk),
                    const SizedBox(height: 12),
                    pricePerTag(),
                    const SizedBox(height: 12),
                    hasSold(),
                    const SizedBox(height: 12),
                    minimumOrderAmount(state.productPost.minOrder),
                    Divider(thickness: 3, color: Colors.grey[200]),
                    productVariant(state.productPost.produkVariantPosts),
                    const SizedBox(height: 12),
                    detailProduk(),
                    const SizedBox(height: 12),
                    description(state.productPost.produk.deskripsi),
                    Divider(thickness: 3, color: Colors.grey[200]),
                    packer(state.productPost.produk.packer.namaPacker),
                    Divider(thickness: 3, color: Colors.grey[200]),
                  ],
                ),
              );
            }

            return Container();
          },
        ),
      ),
    );
  }

  Widget imageBanner(BuildContext context, List<FileProduk> fileProduks) {
    final imageUrl = _imageBaseUrl + fileProduks[0].namaImg;

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.4,
      color: Colors.grey,
      child: Stack(
        children: [
          Image.network(
            imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ],
      ),
    );
  }

  Widget postDuration() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFFc75a02), const Color(0xFFd99102)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Postingan berakhir dalam",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          Row(
            children: [
              _durationCard('40', 'hari'),
              const SizedBox(width: 8),
              _durationCard('22', 'jam'),
              const SizedBox(width: 8),
              _durationCard('20', 'menit'),
              const SizedBox(width: 8),
              _durationCard('01', 'detik'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _durationCard(String title, String value) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          height: 36,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ),
        Positioned(
          top: -4,
          left: -4,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6e0c01),
              borderRadius: BorderRadius.circular(3),
            ),
            padding: EdgeInsets.symmetric(horizontal: 3),
            child: Text(
              value,
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
        ),
      ],
    );
  }

  Widget listFileProduk(List<FileProduk> fileProduks) {
    return SizedBox(
      height: 70,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, idx) => const SizedBox(width: 8),
        itemCount: fileProduks.length,
        itemBuilder: (context, idx) {
          final imageUrl = _imageBaseUrl + fileProduks[idx].namaImg;
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.orange, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            margin: EdgeInsets.all(8),
            child: Image.network(
              imageUrl,
              width: 70,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }

  Widget titleProduk(String namaProduk) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            namaProduk,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget pricePerTag() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.orange, width: 1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.brown),
                    child: Text(
                      "600 Yard",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1),
                      color: Colors.orange,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Rp 18.000",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.orange, width: 1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.brown),
                    child: Text(
                      "1200 Yard",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1),
                      color: Colors.orange,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Rp 18.000",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.orange, width: 1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.brown),
                    child: Text(
                      "2000 Yard",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1),
                      color: Colors.orange,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Rp 18.000",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget hasSold() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.amberAccent.withValues(alpha: 0.7),
      ),
      child: Text(
        "Terjual 0 yard",
        style: TextStyle(
          fontSize: 12,
          color: Colors.orange,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget minimumOrderAmount(String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text("Minimal ORder Quantity: $amount yard"),
    );
  }

  Widget productVariant(List<ProductVariantPost> productVariantPosts) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Pilhan Varian:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: productVariantPosts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 2,
              childAspectRatio: 2.5,
            ),
            itemBuilder: (context, index) {
              final variant = productVariantPosts[index];
              final image = _imageBaseUrl + variant.variantProduk.fotoVarProduk;
              return Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: true ? Colors.orange : Colors.grey,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  color: true
                      ? Colors.amberAccent.withValues(alpha: 0.3)
                      : Colors.white,
                ),
                margin: EdgeInsets.all(8),
                child: Row(
                  children: [
                    Image.network(
                      image,
                      height: 40,
                      width: 40,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: 3),
                    Expanded(
                      flex: 1,
                      child: Text(
                        variant.variantProduk.namaVarProduk,
                        style: TextStyle(
                          fontSize: 12,
                          color: true ? Colors.amberAccent : Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget detailProduk() {
    return Container(
      padding: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Detail Produk:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          _rowDetail("Material", "Polyster"),
          const SizedBox(height: 6),
          _rowDetail("Technique", "Tenuns"),
          const SizedBox(height: 6),
          _rowDetail("Gramasi", "Tenuns"),
          const SizedBox(height: 6),
          _rowDetail("Lebar", "150 Centimeter"),
        ],
      ),
    );
  }

  Widget _rowDetail(String label, String value) {
    return Row(
      children: [
        Expanded(flex: 1, child: Text(label)),
        Expanded(
          flex: 3,
          child: Text(
            ": $value",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget description(String desc) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Deskripsi",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(desc),
        ],
      ),
    );
  }

  Widget packer(String packerName) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Image.network(
            "https://picsum.photos/100/100",
            width: 48,
            height: 48,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(packerName),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.orange.withValues(alpha: 0.5),
                ),
                child: Text("Packer Premium"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget bottomNav() {
    return Container(
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
              border: Border.all(color: Colors.grey, width: 1),
            ),
            child: Icon(Icons.chat_bubble_outline),
          ),
          SizedBox(width: 4),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.amberAccent.withValues(alpha: 0.5),
            ),
            child: Text("Request Sample"),
          ),
          SizedBox(width: 4),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                border: Border.all(color: Colors.grey, width: 1),
              ),
              child: Text("Keranjang", textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }
}
