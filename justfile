all: infra apps

bootstrap:
    kubectl apply -k k8s/infra/argocd --server-side
    kubectl wait -n argocd --for=condition=Available deployment --all --timeout=300s
    kubectl apply -f k8s/root.yaml --server-side

infra:
    kustomize build --enable-helm k8s/infra | kubectl apply --server-side -f -
    kubectl wait -n postgres --for=condition=Available deployment --all --timeout=300s

apps:
    kustomize build --enable-helm k8s/apps | kubectl apply --server-side -f -

app name:
    kustomize build --enable-helm k8s/apps/{{name}} | kubectl apply --server-side -f -
