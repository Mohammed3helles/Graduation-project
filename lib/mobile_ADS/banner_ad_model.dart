import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'adHelper.dart';


class AdBanners extends StatefulWidget {
  const AdBanners({Key? key}) : super(key: key);

  @override
  State<AdBanners> createState() => _AdBannersState();
}

class _AdBannersState extends State<AdBanners> {
  late BannerAd bannerAd;
  bool _isAdReady = false;
  final AdSize _adSize = AdSize.banner;

  void _createBannerAd() {
    bannerAd = BannerAd(
        size: _adSize,
        adUnitId: AdHelper2.bannerAdUnited,
        listener: BannerAdListener(onAdLoaded: (ad) {
          setState(() {
            _isAdReady = true;
          });
        }, onAdFailedToLoad: (ad, error) {
          log('ad failed to load:${error.message}');
        }),
        request: const AdRequest());
    bannerAd.load();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _createBannerAd();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    bannerAd.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _isAdReady?Container(
      width: _adSize.width.toDouble(),
      height: _adSize.height.toDouble(),
      alignment: Alignment.center,
      child:AdWidget(ad: bannerAd,) ,
    ):const SizedBox();
  }
}
