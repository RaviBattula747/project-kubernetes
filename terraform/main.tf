resource "azurerm_resource_group" "devRg"{
    name = "rg-dev-prj-01"
    location = "South India"
}

# https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/

//  sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
//  curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64
//  sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64
//  sudo apt update
//  sudo apt install ca-certificates curl
//  sudo install -m 0755 -d /etc/apt/keyrings
//  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
//  sudo chmod a+r /etc/apt/keyrings/docker.asc
// # Add the repository to Apt sources:
//  sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
//  Types: deb
//  URIs: https://download.docker.com/linux/ubuntu
//  Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
//  Components: stable
//  Signed-By: /etc/apt/keyrings/docker.asc
//  EOF
//  sudo apt update
//  sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
//  sudo groupadd docker
//  sudo usermod -aG docker $USER
//  minikube start --driver=docker
//  minikube config set driver docker
//  minikube start
//  kubectl get pods

// curl https://raw.githubusercontent.com/helm/helm/master/scripts/get-helm-3 | bash
// sudo mv /usr/local/bin/helm /usr/bin/helm
// helm version

// when the authorization occurs during helm push do -
// az login --tenant "76a2ae5a-9f00-4f6b-95ed-5d33d77c4d61" --scope "https://management.core.windows.net//.default"
// in the agent, if the credentials have MFA enabled pipeline cannot control that, do manually.

// apiVersion: apps/v1
// kind: Deployment
// metadata:
//  name: nginx-deployment
//  labels:
//    app: my-app
// spec:
//  replicas: 3
//  selector:
//    matchLabels:
//      app: my-app
//  template:
//    metadata:
//      labels:
//        app: my-app
//    spec:
//      containers:
//      - name: esther-container
//        image: esther.azurecr.io/ester:124
//        ports:
//        - containerPort: 80