#!/bin/bash

set -xe

if [ ! -d "${CI_PROJECT_DIR}/public/coverage" ]; then
  exit 1
fi

cd ${CI_PROJECT_DIR}/public

zip -rqq coverage.zip coverage

ssh -T -o StrictHostKeyChecking=no root@${COVERAGE_SERVER}

scp coverage.zip root@${COVERAGE_SERVER}:${COVERAGE_PATH}
ssh -T -o StrictHostKeyChecking=no root@${COVERAGE_SERVER} rm -rf ${COVERAGE_PATH}/current
ssh -T -o StrictHostKeyChecking=no root@${COVERAGE_SERVER} unzip -qq -o ${COVERAGE_PATH}/coverage.zip -d current
