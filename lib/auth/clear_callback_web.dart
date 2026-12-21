import 'dart:js_interop';

// Flutter's hash routing can leave the one-time code in the URL on reload.
@JS('window.history.replaceState')
external void _replace(JSAny? state, JSString title, JSString url);

void clearCallback() => _replace(null, ''.toJS, Uri.base.path.toJS);
