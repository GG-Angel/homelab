all: infra apps

infra:
    kustomize build --enable-helm k8s/infra | kubectl apply --server-side -f -
    kubectl wait -n postgres --for=condition=Available deployment --all --timeout=300s

apps:
    kustomize build --enable-helm k8s/apps | kubectl apply --server-side -f -

app name:
    kustomize build --enable-helm k8s/apps/{{name}} | kubectl apply --server-side -f -
