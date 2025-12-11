#!/bin/bash

set -eou pipefail

ARTIFACTORY_USER=$1
ARTIFACTORY_TOKEN=$2

echo "Configuring Artifactory credentials in gem tool"
mkdir -p ~/.gem
curl https://artifactory.stackadapt.dev/artifactory/api/gems/gems/api/v1/api_key.yaml -u $ARTIFACTORY_USER:$ARTIFACTORY_TOKEN > ~/.gem/credentials
chmod 0600 ~/.gem/credentials

echo "Building gem"
gem build polo.gemspec

echo "Publishing gem to Artifactory"
gem push polo-*.gem --host https://artifactory.stackadapt.dev/artifactory/api/gems/gems/