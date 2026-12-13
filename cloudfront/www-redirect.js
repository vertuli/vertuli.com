// CloudFront Function (viewer-request): canonicalize www -> apex.
function handler(event) {
    var request = event.request;
    var host = request.headers.host.value;
    if (host === 'www.vertuli.com') {
        var parts = [];
        for (var key in request.querystring) {
            if (Object.prototype.hasOwnProperty.call(request.querystring, key)) {
                parts.push(key + '=' + request.querystring[key].value);
            }
        }
        var qs = parts.length > 0 ? '?' + parts.join('&') : '';
        return {
            statusCode: 301,
            statusDescription: 'Moved Permanently',
            headers: {
                'location': { 'value': 'https://vertuli.com' + request.uri + qs }
            }
        };
    }
    return request;
}
