.class public final Laurabuyfix/OobeStrings;
.super Ljava/lang/Object;
.source "OobeStrings.java"


# static fields
.field private static final T:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mEw2A:Ljava/lang/reflect/Method;

.field private static mRm2E0:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 10
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/OobeStrings;->T:Ljava/util/Map;

    .line 15
    const-string v0, "brand"

    const-string v1, "MelodyMusic"

    invoke-static {v0, v1, v1, v1}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    const-string v0, "welcome_title"

    const-string v1, "\u6b22\u8fce\u4f7f\u7528"

    const-string v2, "Welcome"

    const-string v3, "\u3088\u3046\u3053\u305d"

    invoke-static {v0, v1, v2, v3}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    const-string v0, "Music, the way it was meant to be."

    const-string v4, "\u97f3\u697d\u3092\u3001\u3042\u308b\u3079\u304d\u59ff\u306b\u623b\u3059\u3002"

    const-string v5, "welcome_tagline"

    const-string v6, "\u628a\u97f3\u4e50\uff0c\u53d8\u56de\u5b83\u8be5\u6709\u7684\u6837\u5b50\u3002"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    const-string v0, "Continue"

    const-string v4, "\u7d9a\u3051\u308b"

    const-string v5, "continue"

    const-string v6, "\u7ee7\u7eed"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    const-string v0, "Back"

    const-string v4, "\u623b\u308b"

    const-string v5, "back"

    const-string v6, "\u8fd4\u56de"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    const-string v0, "Getting Ready"

    const-string v4, "\u306f\u3058\u3081\u306e\u6e96\u5099"

    const-string v5, "prep_title"

    const-string v6, "\u5e94\u7528\u9884\u5907\u5de5\u4f5c"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    const-string v0, "Android version"

    const-string v4, "Android \u30d0\u30fc\u30b8\u30e7\u30f3"

    const-string v5, "android_version"

    const-string v6, "Android \u7248\u672c"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    const-string v0, "Local audio access"

    const-string v4, "\u30ed\u30fc\u30ab\u30eb\u97f3\u58f0\u3078\u306e\u30a2\u30af\u30bb\u30b9"

    const-string v5, "audio_perm_title"

    const-string v6, "\u672c\u5730\u97f3\u9891\u8bfb\u53d6\u6743\u9650"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    const-string v0, "Media notifications"

    const-string v4, "\u30e1\u30c7\u30a3\u30a2\u901a\u77e5"

    const-string v5, "notif_perm_title"

    const-string v6, "\u5a92\u4f53\u901a\u77e5\u6743\u9650"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    const-string v0, "Granted"

    const-string v4, "\u8a31\u53ef\u6e08\u307f"

    const-string v5, "perm_granted"

    const-string v6, "\u5df2\u6388\u6743"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    const-string v0, "Tap to allow scanning and playing local lossless music (can be enabled later)"

    const-string v4, "\u30bf\u30c3\u30d7\u3057\u3066\u8a31\u53ef\u3059\u308b\u3068\u3001\u30ed\u30fc\u30ab\u30eb\u306e\u30ed\u30b9\u30ec\u30b9\u97f3\u697d\u3092\u30b9\u30ad\u30e3\u30f3\u3057\u3066\u518d\u751f\u3067\u304d\u307e\u3059\uff08\u5f8c\u304b\u3089\u3067\u3082\u8a2d\u5b9a\u3067\u304d\u307e\u3059\uff09"

    const-string v5, "audio_perm_hint"

    const-string v6, "\u70b9\u51fb\u6388\u6743\u4ee5\u626b\u63cf\u5e76\u64ad\u653e\u672c\u5730\u65e0\u635f\u97f3\u4e50\uff08\u53ef\u7a0d\u540e\u5f00\u542f\uff09"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v0, "Tap to allow playback controls and download notifications (can be enabled later)"

    const-string v4, "\u30bf\u30c3\u30d7\u3057\u3066\u8a31\u53ef\u3059\u308b\u3068\u3001\u518d\u751f\u30b3\u30f3\u30c8\u30ed\u30fc\u30eb\u3068\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u901a\u77e5\u3092\u8868\u793a\u3067\u304d\u307e\u3059\uff08\u5f8c\u304b\u3089\u3067\u3082\u8a2d\u5b9a\u3067\u304d\u307e\u3059\uff09"

    const-string v5, "notif_perm_hint"

    const-string v6, "\u70b9\u51fb\u6388\u6743\u4ee5\u663e\u793a\u64ad\u653e\u63a7\u5236\u4e0e\u4e0b\u8f7d\u901a\u77e5\uff08\u53ef\u7a0d\u540e\u5f00\u542f\uff09"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v0, "Language"

    const-string v4, "\u8a00\u8a9e"

    const-string v5, "language"

    const-string v6, "\u9009\u62e9\u8bed\u8a00"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    const-string v0, "Default music service"

    const-string v4, "\u65e2\u5b9a\u306e\u97f3\u697d\u30b5\u30fc\u30d3\u30b9"

    const-string v5, "music_service"

    const-string v6, "\u9ed8\u8ba4\u97f3\u4e50\u670d\u52a1"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v0, "Agreements & Notices"

    const-string v4, "\u898f\u7d04\u3068\u58f0\u660e"

    const-string v5, "agreements_title"

    const-string v6, "\u534f\u8bae\u4e0e\u58f0\u660e"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v0, "User Agreement"

    const-string v4, "\u5229\u7528\u898f\u7d04"

    const-string v5, "user_agreement"

    const-string v6, "\u7528\u6237\u534f\u8bae"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const-string v0, "Disclaimer"

    const-string v4, "\u514d\u8cac\u4e8b\u9805"

    const-string v5, "disclaimer"

    const-string v6, "\u514d\u8d23\u58f0\u660e"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v0, "Privacy Policy"

    const-string v4, "\u30d7\u30e9\u30a4\u30d0\u30b7\u30fc\u30dd\u30ea\u30b7\u30fc"

    const-string v5, "privacy"

    const-string v6, "\u9690\u79c1\u653f\u7b56"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    const-string v0, "I have read and agree to the User Agreement, Disclaimer and Privacy Policy, and understand the scope of MelodyMusic as a local and third-party music player and the related notes, and I agree to use the app under the terms above."

    const-string v4, "\u300c\u5229\u7528\u898f\u7d04\u300d\u300c\u514d\u8cac\u4e8b\u9805\u300d\u300c\u30d7\u30e9\u30a4\u30d0\u30b7\u30fc\u30dd\u30ea\u30b7\u30fc\u300d\u3092\u8aad\u307f\u3001\u540c\u610f\u3057\u307e\u3057\u305f\u3002MelodyMusic \u304c\u30ed\u30fc\u30ab\u30eb\u304a\u3088\u3073\u7b2c\u4e09\u8005\u97f3\u697d\u30d7\u30ec\u30fc\u30e4\u30fc\u3068\u3057\u3066\u306e\u5229\u7528\u7bc4\u56f2\u3068\u95a2\u9023\u8aac\u660e\u3092\u7406\u89e3\u3057\u3001\u4e0a\u8a18\u306e\u6761\u9805\u306b\u5f93\u3063\u3066\u672c\u30a2\u30d7\u30ea\u3092\u4f7f\u7528\u3057\u307e\u3059\u3002"

    const-string v5, "agreement_checkbox"

    const-string v6, "\u6211\u5df2\u9605\u8bfb\u5e76\u540c\u610f\u300a\u7528\u6237\u534f\u8bae\u300b\u300a\u514d\u8d23\u58f0\u660e\u300b\u53ca\u300a\u9690\u79c1\u653f\u7b56\u300b\uff0c\u4e86\u89e3 MelodyMusic \u4f5c\u4e3a\u672c\u5730\u4e0e\u7b2c\u4e09\u65b9\u97f3\u4e50\u64ad\u653e\u5668\u7684\u4f7f\u7528\u8303\u56f4\u4e0e\u76f8\u5173\u8bf4\u660e\uff0c\u81ea\u613f\u6309\u4e0a\u8ff0\u6761\u6b3e\u4f7f\u7528\u672c\u5e94\u7528\u3002"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    const-string v0, "Explore"

    const-string v4, "\u4e3b\u306a\u6a5f\u80fd"

    const-string v5, "features_title"

    const-string v6, "\u63a2\u7d22\u7279\u8272\u529f\u80fd"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const-string v0, "Thoughtfully crafted for listening"

    const-string v4, "\u8074\u304f\u4f53\u9a13\u306e\u305f\u3081\u306b\u4e01\u5be7\u306b\u4ed5\u4e0a\u3052\u307e\u3057\u305f"

    const-string v5, "features_subtitle"

    const-string v6, "\u4e3a\u8046\u542c\u4f53\u9a8c\u7cbe\u5fc3\u6253\u78e8"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const-string v0, "Swipe or tap the card to browse"

    const-string v4, "\u5de6\u53f3\u306b\u30b9\u30ef\u30a4\u30d7\u3059\u308b\u304b\u30bf\u30c3\u30d7\u3057\u3066\u5207\u308a\u66ff\u3048"

    const-string v5, "features_hint"

    const-string v6, "\u5de6\u53f3\u6ed1\u52a8\u6216\u8f7b\u70b9\u5361\u7247\u6d4f\u89c8\u5168\u90e8\u529f\u80fd"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v0, "On-device"

    const-string v4, "\u7aef\u672b\u5185\u30ea\u30a2\u30eb\u30bf\u30a4\u30e0\u5206\u96e2"

    const-string v5, "feat1_badge"

    const-string v6, "\u7aef\u4fa7\u5b9e\u65f6\u5206\u79bb"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string v0, "Vocal & Instrumental Split"

    const-string v4, "\u30dc\u30fc\u30ab\u30eb\u3068\u4f34\u594f\u306e\u5206\u96e2"

    const-string v5, "feat1_title"

    const-string v6, "\u4eba\u58f0\u4e0e\u4f34\u594f\u5206\u79bb"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    const-string v0, "Separate vocals and accompaniment in real time, entirely on your phone. Drag the control to keep vocals or pull out the instrumental."

    const-string v4, "\u30dc\u30fc\u30ab\u30eb\u3068\u4f34\u594f\u3092\u7aef\u672b\u5185\u3060\u3051\u3067\u30ea\u30a2\u30eb\u30bf\u30a4\u30e0\u306b\u5206\u96e2\u3002\u30b3\u30f3\u30c8\u30ed\u30fc\u30eb\u3092\u30c9\u30e9\u30c3\u30b0\u3057\u3066\u30dc\u30fc\u30ab\u30eb\u3092\u6b8b\u3059\u304b\u3001\u4f34\u594f\u3060\u3051\u3092\u62bd\u51fa\u3067\u304d\u307e\u3059\u3002"

    const-string v5, "feat1_desc"

    const-string v6, "\u5b9e\u65f6\u5206\u79bb\u4eba\u58f0\u4e0e\u4f34\u594f\uff0c\u5168\u90e8\u5728\u624b\u673a\u672c\u5730\u5b8c\u6210\uff0c\u62d6\u52a8\u63a7\u4ef6\u5373\u53ef\u4fdd\u7559\u4eba\u58f0\u6216\u63d0\u53d6\u4f34\u594f\u3002"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const-string v0, "Unified Library"

    const-string v4, "\u30e9\u30a4\u30d6\u30e9\u30ea\u7d71\u5408"

    const-string v5, "feat2_badge"

    const-string v6, "\u805a\u5408\u6536\u85cf"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const-string v0, "Three Services, One Library"

    const-string v4, "3\u3064\u306e\u30b5\u30fc\u30d3\u30b9\u306e\u66f2\u3092\u3072\u3068\u3064\u306b"

    const-string v5, "feat2_title"

    const-string v6, "\u4e09\u5e73\u53f0\u66f2\u5e93\u5408\u4e00"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    const-string v0, "QQ Music, NetEase Music and Kugou Lite online at once \u2014 favorites, playlists and search in one place."

    const-string v4, "QQ Music\u30fbNetEase Cloud Music\u30fbKugou \u306b\u540c\u6642\u306b\u30ed\u30b0\u30a4\u30f3\u3002\u304a\u6c17\u306b\u5165\u308a\u3001\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u3001\u691c\u7d22\u3092\u307e\u3068\u3081\u3066\u6271\u3048\u307e\u3059\u3002"

    const-string v5, "feat2_desc"

    const-string v6, "QQ\u97f3\u4e50\u3001\u7f51\u6613\u4e91\u97f3\u4e50\u3001\u9177\u72d7\u6982\u5ff5\u7248\u540c\u65f6\u5728\u7ebf\uff0c\u6536\u85cf\u3001\u6b4c\u5355\u4e0e\u641c\u7d22\u4e00\u6b21\u805a\u5408\u3002"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v0, "Just for You"

    const-string v4, "\u3042\u306a\u305f\u306e\u305f\u3081\u306b"

    const-string v5, "feat3_badge"

    const-string v6, "\u4e13\u5c5e\u9009\u6b4c"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string v0, "Private Radio"

    const-string v4, "\u30d7\u30e9\u30a4\u30d9\u30fc\u30c8\u30ec\u30c7\u30a3\u30aa"

    const-string v5, "feat3_title"

    const-string v6, "\u79c1\u4eba\u7535\u53f0"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v0, "Open Private Radio on the Heartbeat page and let the vinyl pick the next track."

    const-string v4, "\u30cf\u30fc\u30c8\u30d3\u30fc\u30c8\u30da\u30fc\u30b8\u306e\u30d7\u30e9\u30a4\u30d9\u30fc\u30c8\u30ec\u30c7\u30a3\u30aa\u3092\u958b\u3051\u3070\u3001\u30ec\u30b3\u30fc\u30c9\u304c\u6b21\u306e\u4e00\u66f2\u3092\u9078\u3093\u3067\u304f\u308c\u307e\u3059\u3002"

    const-string v5, "feat3_desc"

    const-string v6, "\u6253\u5f00\u5fc3\u52a8\u9875\u7684\u79c1\u4eba\u7535\u53f0\uff0c\u8ba9\u9ed1\u80f6\u66ff\u4f60\u51b3\u5b9a\u4e0b\u4e00\u9996\u3002"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v0, "Visual Beat"

    const-string v4, "\u30d3\u30b8\u30e5\u30a2\u30eb"

    const-string v5, "feat4_badge"

    const-string v6, "\u89c6\u89c9\u5f8b\u52a8"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v0, "Six Audio Visualizers"

    const-string v4, "6\u3064\u306e\u30aa\u30fc\u30c7\u30a3\u30aa\u30d3\u30b8\u30e5\u30a2\u30e9\u30a4\u30b6\u30fc"

    const-string v5, "feat4_title"

    const-string v6, "\u516d\u79cd\u97f3\u9891\u53ef\u89c6\u5316"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v0, "Rounded bars, LED grid, ring, vinyl, particles and curves \u2014 colors adapt to album art."

    const-string v4, "\u89d2\u4e38\u30d0\u30fc\u3001LED\u30b0\u30ea\u30c3\u30c9\u3001\u30ea\u30f3\u30b0\u3001\u30ec\u30b3\u30fc\u30c9\u3001\u30d1\u30fc\u30c6\u30a3\u30af\u30eb\u3001\u6ce2\u5f62\u3002\u30a2\u30fc\u30c8\u30ef\u30fc\u30af\u304b\u3089\u8272\u3092\u53d6\u308a\u307e\u3059\u3002"

    const-string v5, "feat4_desc"

    const-string v6, "\u5706\u89d2\u67f1\u3001LED \u65b9\u683c\u3001\u73af\u5f62\u5f8b\u52a8\u3001\u5531\u7247\u3001\u7c92\u5b50\u6d41\u4f53\u4e0e\u66f2\u7ebf\u6ce2\u5f62\uff0c\u968f\u5c01\u9762\u53d6\u8272\u800c\u53d8\u5316\u3002"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v0, "All Set!"

    const-string v4, "\u8a2d\u5b9a\u5b8c\u4e86\uff01"

    const-string v5, "complete_title"

    const-string v6, "\u8bbe\u7f6e\u5b8c\u6210\uff01"

    invoke-static {v5, v6, v0, v4}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v0, "complete_welcome"

    invoke-static {v0, v1, v2, v3}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v0, "Get Started"

    const-string v1, "\u306f\u3058\u3081\u308b"

    const-string v2, "start"

    const-string v3, "\u5f00\u59cb\u4f7f\u7528"

    invoke-static {v2, v3, v0, v1}, Laurabuyfix/OobeStrings;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 70
    sget-object v0, Laurabuyfix/OobeStrings;->T:Ljava/util/Map;

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static hostStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 108
    :try_start_0
    sget-object v0, Laurabuyfix/OobeStrings;->mRm2E0:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1e

    .line 109
    const-string v0, "rm2"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "e0"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/OobeStrings;->mRm2E0:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 112
    :cond_1e
    sget-object v0, Laurabuyfix/OobeStrings;->mRm2E0:Ljava/lang/reflect/Method;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 113
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_39

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_39

    check-cast p0, Ljava/lang/String;
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    return-object p0

    :catchall_39
    :cond_39
    return-object p1
.end method

.method public static lang()Ljava/lang/String;
    .registers 6

    .line 77
    const-string v0, "ja"

    const-string v1, "en"

    const-string v2, "zh"

    :try_start_6
    sget-object v3, Laurabuyfix/OobeStrings;->mEw2A:Ljava/lang/reflect/Method;

    const/4 v4, 0x0

    if-nez v3, :cond_1d

    .line 78
    const-string v3, "ew2"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v5, "a"

    invoke-virtual {v3, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/OobeStrings;->mEw2A:Ljava/lang/reflect/Method;

    const/4 v5, 0x1

    .line 79
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 81
    :cond_1d
    sget-object v3, Laurabuyfix/OobeStrings;->mEw2A:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v4, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 82
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_3c

    .line 83
    check-cast v3, Ljava/lang/String;

    .line 84
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3b

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3b

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_39
    .catchall {:try_start_6 .. :try_end_39} :catchall_3c

    if-eqz v4, :cond_3c

    :cond_3b
    return-object v3

    .line 88
    :catchall_3c
    :cond_3c
    :try_start_3c
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_5c

    .line 90
    const-string v4, "aura.settings"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "language"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 91
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_59
    .catchall {:try_start_3c .. :try_end_59} :catchall_5c

    if-eqz v0, :cond_5c

    :cond_5b
    return-object v3

    :catchall_5c
    :cond_5c
    return-object v2
.end method

.method public static langNativeName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 119
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "English"

    return-object p0

    .line 120
    :cond_b
    const-string v0, "ja"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "\u65e5\u672c\u8a9e"

    return-object p0

    .line 121
    :cond_16
    const-string p0, "\u7b80\u4f53\u4e2d\u6587"

    return-object p0
.end method

.method public static sourceCodes()[Ljava/lang/String;
    .registers 4

    .line 131
    const-string v0, "kugou"

    const-string v1, "all"

    const-string v2, "netease"

    const-string v3, "qq"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static sourceLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 125
    const-string v0, "netease"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "netease_music"

    const-string v0, "\u7f51\u6613\u4e91\u97f3\u4e50"

    invoke-static {p0, v0}, Laurabuyfix/OobeStrings;->hostStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 126
    :cond_11
    const-string v0, "qq"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string p0, "qq_music"

    const-string v0, "QQ\u97f3\u4e50"

    invoke-static {p0, v0}, Laurabuyfix/OobeStrings;->hostStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 127
    :cond_22
    const-string v0, "kugou"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    const-string p0, "kugou_music"

    const-string v0, "\u9177\u72d7\u6982\u5ff5\u7248"

    invoke-static {p0, v0}, Laurabuyfix/OobeStrings;->hostStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 128
    :cond_33
    const-string p0, "all_cloud_sources"

    const-string v0, "\u5168\u90e8\uff08\u805a\u5408\uff09"

    invoke-static {p0, v0}, Laurabuyfix/OobeStrings;->hostStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static t(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 98
    sget-object v0, Laurabuyfix/OobeStrings;->T:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    if-nez p0, :cond_d

    .line 99
    const-string p0, ""

    return-object p0

    .line 100
    :cond_d
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v0

    .line 101
    const-string v1, "en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    .line 102
    :cond_1d
    const-string v1, "ja"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x2

    aget-object p0, p0, v0

    return-object p0

    :cond_29
    const/4 v0, 0x0

    .line 103
    aget-object p0, p0, v0

    return-object p0
.end method
