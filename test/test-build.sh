#!/usr/bin/env bash
# Build the r8125-dkms package inside Docker and verify the kernel module
# ends up where DKMS puts it. Run from the repo root.

set -euo pipefail

cd -- "$( dirname -- "${BASH_SOURCE[0]}" )/.."

IMAGE_TAG=localhost/r8125-dkms-test

docker build -f test/Dockerfile.test -t "${IMAGE_TAG}" .

echo "Listing the verified module path inside the image:"
docker run --rm "${IMAGE_TAG}" bash -c  'find /usr/lib/modules -path "*updates/dkms/r8125*" -print'
