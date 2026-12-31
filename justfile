all: infra apps

infra:
    kubectl apply -k k8s/infra --server-side
    kubectl wait -n postgres --for=condition=Available deployment --all --timeout=300s

apps:
    kustomize build --enable-helm k8s/apps | kubectl apply --server-side -f -

app name:
    kustomize build --enable-helm k8s/apps/{{name}} | kubectl apply --server-side -f -
