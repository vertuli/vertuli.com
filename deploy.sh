#!/usr/bin/env bash
# Deploy site/ to S3 and invalidate the CloudFront cache.
set -euo pipefail

BUCKET="vertuli.com"
DISTRIBUTION_ID="E3CISBXCLJXYI3"
REGION="us-west-2"

cd "$(dirname "$0")"

aws s3 sync site/ "s3://$BUCKET" --delete --exclude '*~' --exclude '.*' --region "$REGION"

# s3 sync doesn't know .webmanifest; set its content type explicitly.
aws s3 cp "s3://$BUCKET/site.webmanifest" "s3://$BUCKET/site.webmanifest" \
  --metadata-directive REPLACE --content-type application/manifest+json \
  --cache-control max-age=86400 --region "$REGION"

aws cloudfront create-invalidation --distribution-id "$DISTRIBUTION_ID" --paths '/*' \
  --query 'Invalidation.[Id,Status]' --output text
