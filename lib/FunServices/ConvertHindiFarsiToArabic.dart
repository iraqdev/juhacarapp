String replaceHindiToArabicNumber(String input) {
  const Arabic = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const farsi = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
  const Hindi = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

  int l=0;


  if(input.contains('۴')||input.contains('۵')||input.contains('۶')){
    l=1;
    print('l = $l');
  }
  Hindi.forEach((element) {if(input.contains(element)){
    l=2;
    print('l = $l');
  }});

  for (int i = 0; i < Arabic.length; i++) {
    input = input.replaceAll(l==1? farsi[i]:Hindi[i],Arabic[i]);
  }
  print(input);
  return input;
}
