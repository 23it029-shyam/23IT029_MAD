import 'dart:io';

import 'dart:async';

final webBuildDir = 'build/web';
final port = 8080;

Future<void> main() async {
  var staticFiles = Directory(webBuildDir);
  if (!staticFiles.existsSync()) {
    print(
        "Error: Directory '$webBuildDir' not found. Did you run 'flutter build web'?");
    return;
  }

  var server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  print('Serving at http://localhost:$port');

  await for (HttpRequest request in server) {
    var path = request.uri.path;
    if (path == '/') path = '/index.html';

    // Basic security: prevent directory traversal
    if (path.contains('..')) {
      request.response.statusCode = HttpStatus.forbidden;
      request.response.close();
      continue;
    }

    var file = File('$webBuildDir$path');
    if (!await file.exists()) {
      // Create a fallback for SPA routing if needed (optional), but for now 404 is fine or redirect to index.html
      // For standard file serving:
      file = File(
          '$webBuildDir/index.html'); // Fallback to index.html for unknown routes in SPA?
      // Actually let's just 404 for missing assets, but serve index for routes?
      // Let's stick to simple file serving for now.
      if (!await file.exists()) {
        request.response.statusCode = HttpStatus.notFound;
        request.response.close();
        continue;
      }
    }

    // Set content type manually for basic types since we don't have mime package
    // or rely on browser sniffing (not ideal)
    // Let's rely on simple extension check
    var mimeType = 'text/plain';
    if (path.endsWith('.html'))
      mimeType = 'text/html';
    else if (path.endsWith('.js'))
      mimeType = 'application/javascript';
    else if (path.endsWith('.css'))
      mimeType = 'text/css';
    else if (path.endsWith('.png'))
      mimeType = 'image/png';
    else if (path.endsWith('.jpg'))
      mimeType = 'image/jpeg';
    else if (path.endsWith('.json'))
      mimeType = 'application/json';
    else if (path.endsWith('.ico')) mimeType = 'image/x-icon';

    request.response.headers.contentType = ContentType.parse(mimeType);
    await file.openRead().pipe(request.response);
  }
}
