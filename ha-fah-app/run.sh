#!/usr/bin/with-contenv bashio

CONFIG_PATH=/data/options.json

cat ${CONFIG_PATH}

CLIENT_PATH=/app/fah-client

echo "loading configurations"

ACCOUNT_TOKEN=$(bashio::config 'account_token')
MACHINE_NAME=$(bashio::config 'machine_name')

WORKING_DIR=/data/working_directory

echo "Creating working directory"

mkdir -p ${WORKING_DIR} || { echo "Failed to create working directory ${WORKING_DIR}!" >&2; exit 1;}
cd ${WORKING_DIR} || { echo "Failed to cd into ${WORKING_DIR}!" >&2; exit 1;}

echo "Starting Folding@Home client"

${CLIENT_PATH} \
    --log=/data/log/log.txt --log-rotate-dir=/data/log/ \
    --account-token="${ACCOUNT_TOKEN}" --machine_name="${MACHINE_NAME}"
