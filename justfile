bootstrap:
    kubectl apply -k k8s/infra/argocd/core --server-side
    kubectl wait -n argocd --for=condition=Available deployment --all --timeout=300s
    kubectl apply -f k8s/root.yaml --server-side
