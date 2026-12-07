Mahsulot rasmlarini ulash bo'yicha:

1. lib/main.dart faylini loyihangizdagi lib/main.dart bilan almashtiring.
2. Har bir mahsulot rasmini assets/products/ papkasiga joylang.
3. Rasmlarni quyidagi fayl nomlari bilan saqlang:

   iPhone_16_Pro_Max.jpg  -> product_01.jpg
   AirPods_Pro_2.jpg  -> product_02.jpg
   Pitaka_Case_5.jpg  -> product_03.jpg
   Samsung_S24_Ultra.jpg  -> product_04.jpg
   MacBook_Air_M3.jpg  -> product_05.jpg
   Apple_Watch_Ultra_2.jpg  -> product_06.jpg
   Sony_WH1000XM5.jpg  -> product_07.jpg
   Xiaomi_14T_Pro.jpg  -> product_08.jpg
   Lenovo_IdeaPad_Slim_5.jpg  -> product_09.jpg
   Apple_Mac_mini_M4.jpg  -> product_10.jpg
   Dyson_V15.jpg  -> product_11.jpg
   Samsung_55_TV.jpg  -> product_12.jpg
   Nike_Air_Max_270.jpg  -> product_13.jpg
   ZARVO_Oversize_Hudi.jpg  -> product_14.jpg
   Xiaomi_Robot_Vacuum_S10.jpg  -> product_15.jpg
   LED_Stol_Lampasi.jpg  -> product_16.jpg
   Dior_Sauvage_100ml.jpg  -> product_17.jpg
   Logitech_MX_Master_3S.jpg  -> product_18.jpg

4. pubspec.yaml ichidagi flutter: bo'limiga qo'shing:

flutter:
  assets:
    - assets/products/

Agar flutter: bo'limi mavjud bo'lsa, yangi bo'lim ochmang, faqat assets
qatorini mavjud flutter: ichiga qo'shing.

5. Terminalda flutter pub get buyrug'ini bajaring.

Har bir Product modelida alohida image yo'li bor. productThumb() shu rasmni
katalog, savat va mahsulot ko'rsatiladigan boshqa joylarda chiqaradi.
Rasm fayli hali qo'yilmagan bo'lsa, vaqtincha eski ikonka ko'rinadi.
