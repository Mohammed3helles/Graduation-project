
class AdHelper2 {
  static const bool _testMode = false;

  static String get bannerAdUnited {
    if (_testMode) {
      return 'ca-app-pub-3940256099942544/6300978111';
    }
    return 'ca-app-pub-7100626584175165/8005332816';
  }
//Not retrying to fetch app settings  Ad failed to load : 3 ad failed to load:No fill.
  static String get interstitialAdUnited{
    if(_testMode){
      return 'ca-app-pub-3940256099942544/1033173712';
    }
    return 'ca-app-pub-7100626584175165/9506116749';
  }

}
