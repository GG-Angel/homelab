bootstrap:
    kubectl apply -k k8s/bootstrap/argocd --server-side
    kubectl wait -n argocd --for=condition=Available deployment --all --timeout=300s
    kubectl apply -f k8s/bootstrap/root.yaml --server-side
