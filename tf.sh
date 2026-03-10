#!/bin/bash

# vars and functions
export ENV=${ENV:-"dev"}
export ENV_DIR=${ENV_DIR:-"_vars"}
export TF_INIT_OPT="${TF_INIT_OPT:-"-reconfigure"}" # Always run init with -reconfigure
export TF_CMD="$(echo "$@" | awk '{print $1}')"

function tfGenBackend(){
  # Gen or overwrite _backend.tf
  cat > _backend.tf <<EOF
terraform {
  backend "gcs" {
    bucket = "${GCP_STATE_BUCKET_NAME}"
    prefix = "${ENV}/terraform/state"
  }
}
EOF

  if [ -f _backend.tf ]; then
    echo "=== Content of _backend.tf:"
    cat _backend.tf
  fi
}

function tfInit(){
  local _TF_INIT_OPT="${TF_INIT_OPT:-""}"

  tfGenBackend

  echo "=== Running terraform init ${_TF_INIT_OPT} ..."
  terraform init ${_TF_INIT_OPT}
}

function tfPrintCmd(){
  echo && echo "=== Running command: " && echo

  echo "terraform $@ \\"
  for FILE in $(ls "${ENV_DIR}"/${ENV}*.tfvars); do
    echo -e "\t -var-file=$FILE \\"
  done

  echo -e "\t# end\n"
}

function tfRunWithVars(){
  # Iterate over each .tfvars file and append it to the Terraform command
  for FILE in $(ls "${ENV_DIR}"/${ENV}*.tfvars); do
    TERRAFORM_COMMAND="$TERRAFORM_COMMAND -var-file=$FILE"
  done

  tfPrintCmd "$@" && \
  eval $TERRAFORM_COMMAND && \
  echo "=== You have just run the terraform ${TF_CMD}"
}

# Start from here

# Check if the specified folder exists
if [ ! -d "${ENV_DIR}" ]; then
  echo "Folder '${ENV_DIR}' does not exist"
  exit 1
fi

# Execute the Terraform command
TERRAFORM_COMMAND="terraform $@"

case ${TF_CMD} in
  plan|apply|destroy)
    tfRunWithVars $@
    ;;
  init)
    tfInit
    ;;
  *)
    echo "=== Your sub-command ${TF_CMD} is not supported by this script"
    ;;
esac
