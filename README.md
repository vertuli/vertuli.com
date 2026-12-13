# vertuli.com

Personal homepage. Static HTML served from S3 behind CloudFront (migrated off
Elastic Beanstalk in December 2026 after the Beanstalk environment was deleted).

## Layout

- `site/` — the whole website: `index.html`, `404.html`, styles, icons, headshot, resume.
- `cloudfront/www-redirect.js` — CloudFront Function source (viewer-request):
  301-redirects `www.vertuli.com` to the apex, preserving path and query string.
- `deploy.sh` — syncs `site/` to S3 and invalidates the CloudFront cache.

## Infrastructure

- S3 bucket `vertuli.com` (us-west-2, private, versioned) — origin.
- CloudFront distribution `E3CISBXCLJXYI3` (`djbd8vft359w8.cloudfront.net`) with
  Origin Access Control, alternates `vertuli.com` + `www.vertuli.com`, TLS cert
  in ACM us-east-1, default root object `index.html`.
- Route53 alias A records for apex and `www` → the distribution.

## Deploy

```sh
./deploy.sh
```
