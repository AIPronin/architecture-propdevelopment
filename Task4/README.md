# Инструкции

Выполнить скрипты:

```shell
./scripts/create_users.sh
```
```shell
./scripts/create_roles.sh
```
```shell
./scripts/bind_users.sh
```

Далее следует выполнять проверки, к примеру разработчик sales:developer может получить информацию по деплою только в своем неймспейсе:
```shell
kubectl auth can-i get deploy -n sales --as=system:serviceaccount:sales:developer 

kubectl auth can-i get deploy -n data --as=system:serviceaccount:sales:developer
```

Если нужно очистить залитые данные выполняем скрипты:
```shell
# Удаляем ClusterRoleBindings
kubectl delete clusterrolebinding devsecops-reader-binding
kubectl delete clusterrolebinding namespace-admin-binding
```
```shell
# Удаляем RoleBindings
kubectl delete rolebinding data-viewer-binding -n data
kubectl delete rolebinding sales-developer-binding -n sales
```
```shell
# Удаляем ClusterRoles
kubectl delete clusterrole devsecops-reader
kubectl delete clusterrole namespace-admin
kubectl delete role domain-admin
kubectl delete role domain-developer
```
```shell
# Удаляем все созданные namespace
kubectl delete namespace data
kubectl delete namespace finance
kubectl delete namespace platform
kubectl delete namespace sales
kubectl delete namespace tenant
``` 