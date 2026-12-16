enum HttpMethod {
  get('GET'),
  post('POST'),
  put('PUT'),
  patch('PATCH'),
  delete('DELETE');

  const HttpMethod(this.label);

  final String label;

  static HttpMethod fromLabel(String value) {
    final normalized = value.trim().toUpperCase();
    return HttpMethod.values.firstWhere(
      (method) => method.label == normalized,
      orElse: () => HttpMethod.get,
    );
  }
}
