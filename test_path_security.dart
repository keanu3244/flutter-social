import 'package:path/path.dart' as path;

void main() {
  print('=== Path basename() Security Analysis ===\n');
  
  // The critical question: what does basename() actually return?
  
  print('Test 1: Does basename extract path traversal sequences?');
  var result = path.basename("../../../etc/passwd");
  print('  Input: "../../../etc/passwd"');
  print('  Output: "$result"');
  print('  Expected if vulnerable: "../../../etc/passwd"');
  print('  Safe behavior: "passwd"');
  print('  Verdict: ${result == "passwd" ? "SAFE - returns only filename" : "VULNERABLE"}');
  
  print('\n\nTest 2: Real-world ImagePicker scenario');
  // ImagePicker might return paths like:
  // iOS: /var/mobile/Containers/Data/Application/UUID/tmp/image_picker_XXXXX.jpg
  var iosPath = "/var/mobile/Containers/Data/Application/ABC/tmp/image_picker_123.jpg";
  var extracted = path.basename(iosPath);
  print('  iOS path: $iosPath');
  print('  basename: "$extracted"');
  print('  Contains /: ${extracted.contains("/")}');
  
  print('\n\nTest 3: After concatenation (the actual vulnerability check)');
  String baseDir = "/data/user/0/app/app_documents/chat_images";
  String fileName = '1234567890_${path.basename(iosPath)}';
  String targetPath = '$baseDir/$fileName';
  print('  Base directory: $baseDir');
  print('  Final path: $targetPath');
  print('  Does it escape baseDir? ${targetPath.contains("../") || targetPath.contains("..\\")}');
}
