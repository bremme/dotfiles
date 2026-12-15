DEFAULT_NAMESPACE=csf

function getCluster() {
  kubectl config current-context
}

# followEventListener <namespace> <event-listener>
function followEventListener() {
  local namespace=$1
  local eventListener=$2

  if [[ "$(getCluster)" != 'pax-so-tst' ]]; then
    pax-kubectl-login -c pax-so-tst
  fi

  kubectl -n "$namespace" logs -f "$(kubectl -n "$namespace" get pods -l eventlistener="$eventListener" -o jsonpath='{.items[0].metadata.name}')" | jq
}

# followGitTrigger [product]
function followGitTrigger() {
  local product=${1:-$DEFAULT_NAMESPACE}
  followEventListener "gaas-$product-ops" git-trigger
}

# followPactTrigger [product]
function followPactTrigger() {
  local product=${1:-$DEFAULT_NAMESPACE}
  followEventListener "gaas-$product-ops" pact-trigger
}

# followDeployment <namespace> <deployment>
function followDeployment() {
  local namespace=$1
  local deployment=$2
  kubectl -n "$namespace" -l app="$deployment" logs -f | tee >(grep -v "^{") | grep "^{" | jq 'select(.log.level == "ERROR" or .log.level == "WARNING")'
}

# getDeployment <namespace>
function getDeployment() {
  local namespace=$1
  kubectl -n "$namespace" get deployments
}
