
String GetAllTypeMIMEhttpContent(String filename) {
  List<String> lexe = filename.split(".");
  String exet = lexe[lexe.length-1];
  print(exet);
  String contentType ="";
  if(exet=='aac'){
    contentType = 'audio/aac' ;
  }else if(exet=='abw'){
    contentType = 'application/x-abiword' ;
  }else if(exet=='arc'){
    contentType = 'application/x-freearc' ;
  }else if(exet=='avif'){
    contentType = 'image/avif' ;
  }else if(exet=='avi'){
    contentType = 'video/x-msvideo' ;
  }else if(exet=='azw'){
    contentType = 'application/vnd.amazon.ebook' ;
  }else if(exet=='bin'){
    contentType = 'application/octet-stream' ;
  }else if(exet=='bmp'){
    contentType = 'image/bmp' ;
  }else if(exet=='bz'){
    contentType = 'application/x-bzip' ;
  }else if(exet=='bz2'){
    contentType = 'application/x-bzip2' ;
  }else if(exet=='cda'){
    contentType = 'application/x-cdf' ;
  }else if(exet=='csh'){
    contentType = 'application/x-csh' ;
  }else if(exet=='css'){
    contentType = 'text/css' ;
  }else if(exet=='csv'){
    contentType = 'text/csv' ;
  }else if(exet=='doc'){
    contentType = 'application/msword' ;
  }else if(exet=='docx'){
    contentType = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document' ;
  }else if(exet=='eot'){
    contentType = 'application/vnd.ms-fontobject' ;
  }else if(exet=='epub'){
    contentType = 'application/epub+zip' ;
  }else if(exet=='gz'){
    contentType = 'application/gzip' ;
  }else if(exet=='gif'){
    contentType = 'image/gif' ;
  }else if(exet=='htm') {
    contentType = 'text/html';
  }else if(exet=='html'){
    contentType = 'text/html' ;
  }else if(exet=='ico') {
    contentType = 'image/vnd.microsoft.icon';
  }else if(exet=='ics'){
    contentType = 'text/calendar' ;
  }else if(exet=='jar') {
    contentType = 'application/java-archive';
  }else if(exet=='jpeg'){
    contentType = 'image/jpeg' ;
  }else if(exet=='jpg') {
    contentType = 'image/jpeg';
  }else if(exet=='js'){
    contentType = 'text/javascript' ;
  }else if(exet=='json') {
    contentType = 'application/json';
  }else if(exet=='jsonld'){
    contentType = 'application/ld+json' ;
  }else if(exet=='mid') {
    contentType = 'audio/midi';
  }else if(exet=='midi'){
    contentType = 'audio/x-midi' ;
  }else if(exet=='mjs') {
    contentType = 'text/javascript';
  }else if(exet=='mp3'){
    contentType = 'audio/mpeg' ;
  }else if(exet=='mp4') {
    contentType = 'video/mp4';
  }else if(exet=='mpeg'){
    contentType = 'video/mpeg' ;
  }else if(exet=='mpkg') {
    contentType = 'application/vnd.apple.installer+xml';
  }else if(exet=='odp'){
    contentType = 'application/vnd.oasis.opendocument.presentation' ;
  }else if(exet=='ods') {
    contentType = 'application/vnd.oasis.opendocument.spreadsheet';
  }else if(exet=='odt'){
    contentType = 'application/vnd.oasis.opendocument.text' ;
  }else if(exet=='oga') {
    contentType = 'audio/ogg';
  }else if(exet=='ogv'){
    contentType = 'video/ogg' ;
  }else if(exet=='ogx') {
    contentType = 'application/ogg';
  }else if(exet=='opus'){
    contentType = 'audio/opus' ;
  }else if(exet=='otf') {
    contentType = 'font/otf';
  }else if(exet=='png'){
    contentType = 'image/png' ;
  }else if(exet=='pdf') {
    contentType = 'application/pdf';
  }else if(exet=='php'){
    contentType = 'application/x-httpd-php' ;
  }else if(exet=='ppt') {
    contentType = 'application/vnd.ms-powerpoint';
  }else if(exet=='pptx'){
    contentType = 'application/vnd.openxmlformats-officedocument.presentationml.presentation' ;
  }else if(exet=='rar') {
    contentType = 'application/vnd.rar';
  }else if(exet=='rtf'){
    contentType = 'application/rtf' ;
  }else if(exet=='sh') {
    contentType = 'application/x-sh';
  }else if(exet=='svg'){
    contentType = 'image/svg+xml' ;
  }else if(exet=='tar') {
    contentType = 'application/x-tar';
  }else if(exet=='tif'){
    contentType = 'image/tiff' ;
  }else if(exet=='tiff') {
    contentType = 'image/tiff';
  }else if(exet=='ts'){
    contentType = 'video/mp2t' ;
  }else if(exet=='ttf') {
    contentType = 'font/ttf';
  }else if(exet=='txt'){
    contentType = 'text/plain' ;
  }else if(exet=='vsd') {
    contentType = 'application/vnd.visio';
  }else if(exet=='wav'){
    contentType = 'audio/wav' ;
  }else if(exet=='weba') {
    contentType = 'audio/webm';
  }else if(exet=='webm'){
    contentType = 'video/webm' ;
  }else if(exet=='webp') {
    contentType = 'image/webp';
  }else if(exet=='woff'){
    contentType = 'font/woff' ;
  }else if(exet=='woff2') {
    contentType = 'font/woff2';
  }else if(exet=='xhtml'){
    contentType = 'application/xhtml+xml' ;
  }else if(exet=='xls') {
    contentType = 'application/vnd.ms-excel';
  }else if(exet=='xlsx'){
    contentType = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' ;
  }else if(exet=='xml') {
    contentType = 'application/xml';
  }else if(exet=='xul'){
    contentType = 'application/vnd.mozilla.xul+xml' ;
  }else if(exet=='zip') {
    contentType = 'application/zip';
  }else if(exet=='3gp'){
    contentType = 'audio/3gpp' ;
  }else if(exet=='3g2') {
    contentType = 'audio/3gpp2';
  }else if(exet=='7z'){
    contentType = 'application/x-7z-compressed' ;
  }else  {
    contentType = 'application/non';
  }

  return contentType;
}