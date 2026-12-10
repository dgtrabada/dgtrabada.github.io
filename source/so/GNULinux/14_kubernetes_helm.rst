***************************************************************
Caso práctico: Helm, observabilidad y almacenamiento de objetos
***************************************************************

Este caso **no continúa** el clúster del :doc:`caso anterior <14_kubernetes_k3s>`: se empieza con las máquinas limpias y se vuelve a montar lo necesario. Ya lo has hecho una vez; ahora se trata de hacerlo sabiendo para qué sirve cada pieza. Lo que cambia es la forma de trabajar. Hasta ahora hemos escrito los YAML a mano y hemos mirado el clúster con ``kubectl`` y ``k9s``, que enseña lo que pasa **ahora mismo**. Un administrador de verdad hace otras dos cosas: **instala software empaquetado** en lugar de escribirlo, y **guarda el histórico** de lo que ha pasado para poder mirarlo después.

Vídeo de ayuda: `Helm, observabilidad y almacenamiento de objetos <https://mediateca.educa.madrid.org/video/c8ij3fri8ika4nk1>`__.

Punto de partida
================

Parte de las cuatro máquinas limpias, **compute-0-0** … **compute-0-3**, tal como quedan en el :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`, con el reenvío del puerto 30080 en compute-0-0.

Todo lo que necesita el caso se monta aquí mismo, con los comandos ya en su versión buena y sin los tropiezos del caso anterior. Si quieres repasar por qué es cada cosa, está explicado en :ref:`El clúster`, :ref:`Publicar con un nombre: el Ingress`, :ref:`Una imagen propia: Dockerfile, ConfigMap y Secret` y :ref:`Almacenamiento persistente`.

El **servidor** en compute-0-0, ya en la red interna (comprueba con ``ip a`` que tu tarjeta interna se llama **enp0s8**):

.. code-block:: bash

  root@compute-0-0:~# curl -sfL https://get.k3s.io | \
    INSTALL_K3S_EXEC="--node-ip 172.16.0.10 --flannel-iface enp0s8" sh -

Al instalarse, k3s se lleva por delante el **masquerade**, y sin él los agentes no pueden descargarse el instalador. Se recupera así:

.. code-block:: bash

  root@compute-0-0:~# systemctl restart nftables
  root@compute-0-0:~# nft list table ip nat | grep masquerade
    oifname "enp0s3" ip saddr 172.16.0.0/16 masquerade

Los tres **agentes**, desde compute-0-0 por ssh:

.. code-block:: bash

  root@compute-0-0:~# for n in compute-0-1 compute-0-2 compute-0-3; do
      ssh -n $n "curl -fL https://get.k3s.io | \
        K3S_URL=https://172.16.0.10:6443 \
        K3S_TOKEN='$(cat /var/lib/rancher/k3s/server/node-token)' sh -"
    done

La variable ``KUBECONFIG``, que necesitan k9s y Helm, y **k9s** para tener una segunda terminal mirando el clúster:

.. code-block:: bash

  root@compute-0-0:~# echo 'export KUBECONFIG=/etc/rancher/k3s/k3s.yaml' >> ~/.bashrc
  root@compute-0-0:~# bash
  root@compute-0-0:~# curl -sL https://github.com/derailed/k9s/releases/latest/download/k9s_linux_amd64.deb -o /tmp/k9s.deb
  root@compute-0-0:~# apt install -y /tmp/k9s.deb

Si arrancas k9s ahora **no vas a ver nada**: arranca en el *namespace* ``default``, que todavía está vacío, y la lista de Pods sale en blanco. No es que la variable ``KUBECONFIG`` esté mal; si lo estuviera, el contexto, el clúster y el usuario saldrían como ``n/a``. Pulsa ``0`` para ver todos los *namespaces* y aparecerán los Pods de ``kube-system``.

Y el nombre ``web-tunombre.local`` en el ``/etc/hosts`` de **los cuatro nodos**:

.. code-block:: bash

  root@compute-0-0:~# echo "172.16.0.10 web-tunombre.local" >> /etc/hosts
  root@compute-0-0:~# for n in compute-0-1 compute-0-2 compute-0-3; do
      ssh -n $n 'echo "172.16.0.10 web-tunombre.local" >> /etc/hosts'
    done

  root@compute-0-0:~# curl -s http://web-tunombre.local
  404 page not found

Ese **404** es lo que tiene que salir: el nombre se resuelve y Traefik contesta en el puerto 80, pero todavía no hay ninguna regla de Ingress que lleve ese nombre a una aplicación. La pondrá Helm. Si sale ``Could not resolve host``, falla el ``/etc/hosts``; si sale ``Connection refused``, falla Traefik.

La **imagen propia**. Kubernetes no construye imágenes, así que se instala Docker en compute-0-0 y se crean estos ficheros, cada uno con exactamente lo que se ve aquí, ni una línea más:

.. code-block:: bash

  root@compute-0-0:~# apt install -y docker.io
  root@compute-0-0:~# mkdir -p imagen/privado

  imagen/
  ├── Dockerfile
  ├── index.html.template
  ├── default.conf
  ├── 20-titulo.sh
  └── privado/
      └── index.html

``imagen/index.html.template``:

.. code-block:: html

  <!DOCTYPE html>
  <html>
  <head><title>${TITULO}</title></head>
  <body>
    <h1>${TITULO}</h1>
    <p>Imagen propia de tunombre construida con Dockerfile</p>
    <p><a href="/privado/">Zona privada</a></p>
  </body>
  </html>

``imagen/privado/index.html``:

.. code-block:: html

  <!DOCTYPE html>
  <html>
  <head><title>Zona privada</title></head>
  <body>
    <h1>Has acertado la clave</h1>
  </body>
  </html>

``imagen/default.conf``:

.. code-block:: nginx

  server {
      listen 80;
      root /usr/share/nginx/html;
      index index.html;

      location /privado/ {
          auth_basic "Zona privada";
          auth_basic_user_file /etc/nginx/.htpasswd;
      }
  }

``imagen/20-titulo.sh``:

.. code-block:: bash

  #!/bin/sh
  # la imagen nginx ejecuta al arrancar todo lo que encuentre en /docker-entrypoint.d/
  envsubst "\$TITULO" < /plantilla/index.html.template > /usr/share/nginx/html/index.html
  htpasswd -bc /etc/nginx/.htpasswd "$USUARIO" "$CLAVE"

``imagen/Dockerfile``:

.. code-block:: docker

  FROM nginx:alpine
  # envsubst viene en gettext; htpasswd, en apache2-utils
  RUN apk add --no-cache gettext apache2-utils
  ENV TITULO="sin titulo" USUARIO="nadie" CLAVE="sin clave"
  COPY index.html.template /plantilla/index.html.template
  COPY privado /usr/share/nginx/html/privado
  COPY default.conf /etc/nginx/conf.d/default.conf
  COPY 20-titulo.sh /docker-entrypoint.d/20-titulo.sh
  RUN chmod +x /docker-entrypoint.d/20-titulo.sh

Se construye y se lleva al containerd de **los cuatro nodos**, porque k3s no usa Docker y cada nodo tiene su propio almacén. El ``.tar`` se queda en ``/root``: hará falta otra vez al final, cuando se añada un nodo.

.. code-block:: bash

  root@compute-0-0:~# docker build -t web-tunombre:1.0 imagen/
  root@compute-0-0:~# docker save web-tunombre:1.0 -o web-tunombre-1.0.tar
  root@compute-0-0:~# k3s ctr images import web-tunombre-1.0.tar
  root@compute-0-0:~# for n in 1 2 3; do
    scp web-tunombre-1.0.tar 172.16.0.1$n:/root/
    ssh 172.16.0.1$n "k3s ctr images import /root/web-tunombre-1.0.tar"
  done

El **NFS**: el servidor en compute-0-0, el cliente en los agentes y el directorio exportado a la red interna:

.. code-block:: bash

  root@compute-0-0:~# apt install -y nfs-kernel-server
  root@compute-0-0:~# for n in 1 2 3; do ssh -n 172.16.0.1$n "apt install -y nfs-common"; done
  root@compute-0-0:~# mkdir -p /srv/tunombre && chmod 777 /srv/tunombre
  root@compute-0-0:~# echo "/srv/tunombre 172.16.0.0/16(rw,sync,no_subtree_check,no_root_squash)" >> /etc/exports
  root@compute-0-0:~# exportfs -ra && exportfs -v
  /srv/tunombre 	172.16.0.0/16(sync,wdelay,hide,no_subtree_check,sec=sys,rw,secure,no_root_squash,no_all_squash)

Y el **PersistentVolume** y el **PersistentVolumeClaim** que lo ofrecen al clúster, en ``nfs-tunombre.yml``:

.. code-block:: yaml

  apiVersion: v1
  kind: PersistentVolume
  metadata:
    name: pv-tunombre
  spec:
    capacity:
      storage: 1Gi
    accessModes:
      - ReadWriteMany
    persistentVolumeReclaimPolicy: Retain
    storageClassName: nfs-tunombre
    nfs:
      server: 172.16.0.10
      path: /srv/tunombre
  ---
  apiVersion: v1
  kind: PersistentVolumeClaim
  metadata:
    name: pvc-tunombre
  spec:
    accessModes:
      - ReadWriteMany
    storageClassName: nfs-tunombre
    resources:
      requests:
        storage: 1Gi

.. code-block:: bash

  root@compute-0-0:~# kubectl apply -f nfs-tunombre.yml
  persistentvolume/pv-tunombre created
  persistentvolumeclaim/pvc-tunombre created

Lo que **no** tienes que crear es la aplicación: ni el Deployment, ni el Service, ni el Ingress, ni el ConfigMap, ni el Secret. Esos cinco objetos los va a instalar Helm de una vez, y esa es la comparación que buscamos.

**(0,5 puntos)** Antes de seguir, comprueba que el punto de partida está completo: los cuatro nodos, la imagen en los cuatro containerd, que la imagen **funciona** (se prueba con Docker, sin Kubernetes de por medio), que un agente puede escribir en el NFS, el PV y el PVC enlazados, y que todavía no hay aplicación. Sube un **pantallazo**\ :sup:`1` con la salida de estos comandos, que tiene que ser como esta:

.. code-block:: bash

  root@compute-0-0:~# kubectl get nodes
  NAME          STATUS   ROLES           AGE   VERSION
  compute-0-0   Ready    control-plane   61m   v1.37.2+k3s1
  compute-0-1   Ready    <none>          58m   v1.37.2+k3s1
  compute-0-2   Ready    <none>          57m   v1.37.2+k3s1
  compute-0-3   Ready    <none>          57m   v1.37.2+k3s1

  root@compute-0-0:~# for n in 0 1 2 3; do
      echo -n "compute-0-$n: "; ssh 172.16.0.1$n "k3s ctr images ls | grep -c web-tunombre"
    done
  compute-0-0: 1
  compute-0-1: 1
  compute-0-2: 1
  compute-0-3: 1

  root@compute-0-0:~# docker run -d --name prueba -p 8080:80 -e TITULO="Prueba" web-tunombre:1.0
  df3d108ffc4984a06d52f8b641293c0bb2c56046e4ecbd2561feaeb39e93890d
  root@compute-0-0:~# curl -s localhost:8080 | grep tunombre
    <p>Imagen propia de tunombre construida con Dockerfile</p>
  root@compute-0-0:~# docker rm -f prueba
  prueba

  root@compute-0-0:~# ssh compute-0-1 "mount -t nfs 172.16.0.10:/srv/tunombre /mnt && touch /mnt/desde-compute-0-1 && umount /mnt"
  root@compute-0-0:~# ls /srv/tunombre
  desde-compute-0-1

  root@compute-0-0:~# kubectl get pv,pvc
  NAME                           CAPACITY   ACCESS MODES   RECLAIM POLICY   STATUS   CLAIM                  STORAGECLASS
  persistentvolume/pv-tunombre   1Gi        RWX            Retain           Bound    default/pvc-tunombre   nfs-tunombre

  NAME                                 STATUS   VOLUME        CAPACITY   ACCESS MODES   STORAGECLASS
  persistentvolumeclaim/pvc-tunombre   Bound    pv-tunombre   1Gi        RWX            nfs-tunombre

  root@compute-0-0:~# kubectl get deployments,ingress
  No resources found in default namespace.

Este último tiene que salir **vacío**. Si te aparece un Ingress ``web-tunombre`` es que has aplicado el ``ingress-tunombre.yml`` del caso anterior al poner el nombre en el ``/etc/hosts``; bórralo con ``kubectl delete ingress web-tunombre``, porque Helm se niega a crear un objeto que ya existe y no es suyo, y el ``helm install`` fallaría con ``exists and cannot be imported into the current release``.

Si el ``curl`` no devuelve nada, mira qué ha pasado con ``docker logs prueba`` antes del ``docker rm``: casi siempre es que se ha colado algo en ``20-titulo.sh``. Si el ``mount`` del agente se queda parado o da ``access denied by server``, el NFS de compute-0-0 no está exportando: repasa ``/etc/exports`` y ``exportfs -ra``; si da ``bad option``, al agente le falta ``nfs-common``.

Los ficheros de este caso los guardamos en un directorio propio:

.. code-block:: bash

  root@compute-0-0:~# mkdir ~/09 && cd ~/09

Sobre ese punto de partida vamos a montar tres piezas:

* **Helm**, el gestor de paquetes de Kubernetes: lo que ``apt`` es a Ubuntu.
* **Prometheus y Grafana**, para ver el clúster con gráficas y con histórico.
* **MinIO**, un almacén de objetos compatible con S3, y una copia de seguridad automática del NFS contra él.

Helm, el gestor de paquetes de Kubernetes
=========================================

Instalar una aplicación en Kubernetes escribiendo los YAML a mano funciona con tres objetos, como los nuestros. Con treinta, no. **Helm** empaqueta todos los objetos de una aplicación en un **chart**, con los valores configurables sacados a un fichero aparte, y lo instala de una vez. Tres palabras que hay que tener claras:

* **chart**: el paquete, con las plantillas de todos los objetos.
* **values**: los valores que rellenan las plantillas (el ``values.yaml``).
* **release**: una instalación concreta de un chart en el clúster, con su nombre y su historial.

Es la misma idea que un paquete ``.deb``, sus ficheros de configuración y el paquete ya instalado en la máquina.

.. code-block:: bash

  root@compute-0-0:~# curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
  Downloading https://get.helm.sh/helm-v3.22.0-linux-amd64.tar.gz
  Verifying checksum... Done.
  Preparing to install helm into /usr/local/bin
  helm installed into /usr/local/bin/helm

  root@compute-0-0:~# helm version
  version.BuildInfo{Version:"v3.22.0", GitCommit:"144ca65f8501...", GoVersion:"go1.26.8"}

``helm version`` contesta sin tocar el clúster, así que **parece** que ya está todo. En cuanto le pides algo de verdad, no:

.. code-block:: bash

  root@compute-0-0:~# helm list
  Error: Kubernetes cluster unreachable: Get "http://localhost:8080/version": dial tcp 127.0.0.1:8080: connect: connection refused

Helm, igual que k9s, **no es el binario de k3s** y no sabe dónde están las credenciales: al no encontrar un kubeconfig prueba la dirección por defecto de Kubernetes, que en k3s no escucha nadie. Lo arregla la misma variable que pusimos para k9s, así que si la dejaste en el ``~/.bashrc`` no hay nada que hacer; si no, es una línea:

.. code-block:: bash

  root@compute-0-0:~# echo 'export KUBECONFIG=/etc/rancher/k3s/k3s.yaml' >> ~/.bashrc
  root@compute-0-0:~# source ~/.bashrc

  root@compute-0-0:~# helm list
  NAME	NAMESPACE	REVISION	UPDATED	STATUS	CHART	APP VERSION

La lista sale vacía, pero ya contesta. Aunque hay más de lo que parece, y se ve pidiendo **todos** los *namespaces*:

.. code-block:: bash

  root@compute-0-0:~# helm list -A
  NAME          NAMESPACE     REVISION  STATUS     CHART                        APP VERSION
  traefik       kube-system   1         deployed   traefik-40.1.4+up40.1.0      v3.7.1
  traefik-crd   kube-system   1         deployed   traefik-crd-40.1.4+up40.1.0  v3.7.1

**k3s ya estaba usando Helm sin decírnoslo**: aquellos dos Pods ``helm-install-traefik`` que salían como ``Completed`` en ``kube-system`` desde el primer día eran exactamente esto, la instalación del Ingress con un chart.

Nuestra aplicación como chart propio
====================================

Antes de instalar paquetes de otros, empaquetamos el nuestro: así se ve qué hay dentro de un chart. ``helm create`` deja un esqueleto de ejemplo del que nos quedamos con la estructura:

.. code-block:: bash

  root@compute-0-0:~/09# helm create web-tunombre-chart
  Creating web-tunombre-chart

  root@compute-0-0:~/09# tree web-tunombre-chart/
  web-tunombre-chart/
  ├── charts
  ├── Chart.yaml
  ├── templates
  │   ├── deployment.yaml
  │   ├── _helpers.tpl
  │   ├── hpa.yaml
  │   ├── httproute.yaml
  │   ├── ingress.yaml
  │   ├── NOTES.txt
  │   ├── serviceaccount.yaml
  │   ├── service.yaml
  │   └── tests
  │       └── test-connection.yaml
  └── values.yaml

Lo que nos interesa son tres sitios: ``Chart.yaml`` (el nombre y la versión del paquete), ``values.yaml`` (los valores) y ``templates/`` (los YAML, con huecos). Las plantillas de ejemplo que trae son mucho más complicadas de lo que necesitamos, así que las borramos y ponemos las nuestras, que son **exactamente los ficheros del caso anterior** con los valores sustituidos por huecos:

.. code-block:: bash

  root@compute-0-0:~/09# rm -rf web-tunombre-chart/templates/* web-tunombre-chart/charts

``web-tunombre-chart/Chart.yaml``:

.. code-block:: yaml

  apiVersion: v2
  name: web-tunombre
  description: La aplicacion web del caso practico anterior, empaquetada como chart
  type: application
  version: 0.1.0
  appVersion: "1.0"

``web-tunombre-chart/values.yaml``:

.. code-block:: yaml

  replicaCount: 4

  image:
    repository: web-tunombre
    tag: "1.0"
    pullPolicy: IfNotPresent

  titulo: "Hola, soy tunombre"
  usuario: "tunombre"
  clave: "MiClaveSecreta"

  service:
    nodePort: 30080

  ingress:
    host: web-tunombre.local

  nfs:
    claimName: pvc-tunombre

En ``templates/`` van cinco ficheros —``configmap.yaml``, ``secret.yaml``, ``deployment.yaml``, ``service.yaml`` e ``ingress.yaml``—, los mismos objetos del caso anterior. Los dos pequeños enseñan la idea entera:

``web-tunombre-chart/templates/configmap.yaml``:

.. code-block:: yaml

  apiVersion: v1
  kind: ConfigMap
  metadata:
    name: {{ .Release.Name }}-config
  data:
    titulo: {{ .Values.titulo | quote }}
    usuario: {{ .Values.usuario | quote }}

``web-tunombre-chart/templates/secret.yaml``:

.. code-block:: yaml

  apiVersion: v1
  kind: Secret
  metadata:
    name: {{ .Release.Name }}-secret
  type: Opaque
  stringData:
    clave: {{ .Values.clave | quote }}

Y el Deployment, que es el de siempre con los valores sacados fuera:

``web-tunombre-chart/templates/deployment.yaml``:

.. code-block:: yaml

  apiVersion: apps/v1
  kind: Deployment
  metadata:
    name: {{ .Release.Name }}
  spec:
    replicas: {{ .Values.replicaCount }}
    selector:
      matchLabels:
        app: {{ .Release.Name }}
    template:
      metadata:
        labels:
          app: {{ .Release.Name }}
      spec:
        containers:
          - name: nginx
            image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
            imagePullPolicy: {{ .Values.image.pullPolicy }}
            ports:
              - containerPort: 80
            env:
              - name: TITULO
                valueFrom:
                  configMapKeyRef:
                    name: {{ .Release.Name }}-config
                    key: titulo
              - name: USUARIO
                valueFrom:
                  configMapKeyRef:
                    name: {{ .Release.Name }}-config
                    key: usuario
              - name: CLAVE
                valueFrom:
                  secretKeyRef:
                    name: {{ .Release.Name }}-secret
                    key: clave
            volumeMounts:
              - name: datos
                mountPath: /datos
        volumes:
          - name: datos
            persistentVolumeClaim:
              claimName: {{ .Values.nfs.claimName }}

El Service y el Ingress, igual:

``web-tunombre-chart/templates/service.yaml``:

.. code-block:: yaml

  apiVersion: v1
  kind: Service
  metadata:
    name: {{ .Release.Name }}
  spec:
    type: NodePort
    selector:
      app: {{ .Release.Name }}
    ports:
      - port: 80
        targetPort: 80
        nodePort: {{ .Values.service.nodePort }}

``web-tunombre-chart/templates/ingress.yaml``:

.. code-block:: yaml

  apiVersion: networking.k8s.io/v1
  kind: Ingress
  metadata:
    name: {{ .Release.Name }}
  spec:
    rules:
      - host: {{ .Values.ingress.host }}
        http:
          paths:
            - path: /
              pathType: Prefix
              backend:
                service:
                  name: {{ .Release.Name }}
                  port:
                    number: 80

``{{ .Values.algo }}`` es un valor del ``values.yaml`` y ``{{ .Release.Name }}`` el nombre que le damos al instalar. El ``| quote`` pone las comillas por nosotros. Eso es lo que convierte un YAML escrito para un nombre concreto en algo **reutilizable**.

Dos comprobaciones antes de tocar el clúster. ``helm lint`` revisa el paquete y ``helm template`` enseña el YAML ya montado, que es como se depura un chart:

.. code-block:: bash

  root@compute-0-0:~/09# helm lint web-tunombre-chart
  ==> Linting web-tunombre-chart
  [INFO] Chart.yaml: icon is recommended

  1 chart(s) linted, 0 chart(s) failed

  root@compute-0-0:~/09# helm template prueba web-tunombre-chart | head -20
  ---
  # Source: web-tunombre/templates/secret.yaml
  apiVersion: v1
  kind: Secret
  metadata:
    name: prueba-secret
  type: Opaque
  stringData:
    clave: "MiClaveSecreta"
  ---
  # Source: web-tunombre/templates/configmap.yaml
  apiVersion: v1
  kind: ConfigMap
  metadata:
    name: prueba-config
  data:
    titulo: "Hola, soy tunombre"
    usuario: "tunombre"

Fíjate en que al llamar a la *release* ``prueba``, **todos** los objetos han pasado a llamarse ``prueba-...``. Eso es lo que permite instalar el mismo chart dos veces en el mismo clúster sin que choquen.

En el clúster no hay nada de la aplicación, solo el PersistentVolume y el PVC del punto de partida, que el chart usa pero **no crea**. Lo instalamos:

.. code-block:: bash

  root@compute-0-0:~/09# helm install web-tunombre ./web-tunombre-chart
  NAME: web-tunombre
  LAST DEPLOYED: Mon Sep 21 15:42:30 2026
  NAMESPACE: default
  STATUS: deployed
  REVISION: 1
  TEST SUITE: None

  root@compute-0-0:~/09# helm list
  NAME          NAMESPACE  REVISION  STATUS    CHART               APP VERSION
  web-tunombre  default    1         deployed  web-tunombre-0.1.0  1.0

  root@compute-0-0:~/09# kubectl get pods -l app=web-tunombre \
      -o custom-columns=ESTADO:.status.phase,NODO:.spec.nodeName --no-headers | sort | uniq -c
        1 Running compute-0-0
        1 Running compute-0-1
        1 Running compute-0-2
        1 Running compute-0-3

  root@compute-0-0:~/09# curl -s http://web-tunombre.local | head -6
  <!DOCTYPE html>
  <html>
  <head><title>Hola, soy tunombre</title></head>
  <body>
    <h1>Hola, soy tunombre</h1>
    <p>Imagen propia de tunombre construida con Dockerfile</p>

Y la **zona privada**, que es la que demuestra que el Secret del chart ha llegado al contenedor. Sin usuario y contraseña, o con una contraseña equivocada, nginx contesta **401**; con el usuario y la clave del ``values.yaml``, sale la página:

.. code-block:: bash

  root@compute-0-0:~/09# curl -s -o /dev/null -w "%{http_code}\n" http://web-tunombre.local/privado/
  401
  root@compute-0-0:~/09# curl -s -o /dev/null -w "%{http_code}\n" -u tunombre:otracosa http://web-tunombre.local/privado/
  401
  root@compute-0-0:~/09# curl -s -u tunombre:MiClaveSecreta http://web-tunombre.local/privado/
  <!DOCTYPE html>
  <html>
  <head><title>Zona privada</title></head>
  <body>
    <h1>Has acertado la clave</h1>
  </body>
  </html>

Si con la clave buena también sale 401, el Secret no se ha creado con lo que pensabas: ``helm get values web-tunombre --all`` enseña los valores con los que se instaló de verdad.

Cinco objetos, un comando, y la página de tu imagen propia. Y ahora lo importante: **todo lo que hicimos a mano en el caso anterior, Helm lo hace sobre el paquete entero**, no objeto a objeto.

.. code-block:: bash

  root@compute-0-0:~/09# helm upgrade web-tunombre ./web-tunombre-chart --set replicaCount=8
  Release "web-tunombre" has been upgraded. Happy Helming!
  NAME: web-tunombre
  REVISION: 2
  STATUS: deployed

  root@compute-0-0:~/09# kubectl get pods --no-headers | wc -l
  8

  root@compute-0-0:~/09# helm rollback web-tunombre 1
  Rollback was a success! Happy Helming!

  root@compute-0-0:~/09# kubectl get pods --no-headers | wc -l
  4

  root@compute-0-0:~/09# helm history web-tunombre
  REVISION  UPDATED                   STATUS      CHART               DESCRIPTION
  1         Mon Sep 21 15:42:30 2026  superseded  web-tunombre-0.1.0  Install complete
  2         Mon Sep 21 15:42:53 2026  superseded  web-tunombre-0.1.0  Upgrade complete
  3         Mon Sep 21 15:43:12 2026  deployed    web-tunombre-0.1.0  Rollback to 1

Ejecuta estos comandos; en el último, con el usuario y la clave que hayas puesto en el ``values.yaml``:

.. code-block:: bash

  kubectl get nodes
  for n in 0 1 2 3; do
    echo -n "compute-0-$n: "; ssh 172.16.0.1$n "k3s ctr images ls | grep -c web-tunombre"
  done
  docker run -d --name prueba -p 8080:80 -e TITULO="Prueba" web-tunombre:1.0
  curl -s localhost:8080 | grep tunombre
  ssh compute-0-1 "mount -t nfs 172.16.0.10:/srv/tunombre /mnt && touch /mnt/desde-compute-0-1 && umount /mnt"
  ls /srv/tunombre
  kubectl get pv,pvc
  kubectl get deployments,ingress
  helm list
  helm history web-tunombre
  curl -s -u tunombre:MiClaveSecreta http://web-tunombre.local/privado/ | grep clave
  docker rm -f prueba

**(1 punto)** Sube un **pantallazo**\ :sup:`2` con su salida en el terminal y, al lado, el navegador del anfitrión en ``http://<ip-del-anfitrión>:30080``, con la página y la zona privada, como este:

.. image:: imagenes/helm_navegador_privado.png

Tiene que verse lo que está recuadrado en rojo: los comandos en el terminal y, en el navegador, la dirección con el puerto 30080, la página con tu nombre y *Has acertado la clave*, que sale al entrar en *Zona privada* con **el usuario y la clave que hayas puesto en el** ``values.yaml``.

Y contesta debajo: después del ``rollback`` a la revisión 1, ¿por qué ``helm history`` dice que estás en la **revisión 3** y no en la 1?

.. list-table::
  :header-rows: 1

  * - A mano (caso anterior)
    - Con Helm
  * - ``kubectl apply -f`` de tres ficheros
    - ``helm install web-tunombre ./web-tunombre-chart``
  * - ``kubectl scale deployment --replicas=8``
    - ``helm upgrade --set replicaCount=8``
  * - ``kubectl rollout undo``
    - ``helm rollback web-tunombre 1``
  * - ``kubectl get all`` y deducir qué hay
    - ``helm list`` y ``helm history``
  * - editar el YAML
    - cambiar un valor del ``values.yaml``

La diferencia no es escribir menos: es que el ``rollback`` de Helm devuelve **la aplicación entera** —Deployment, ConfigMap, Secret, Service e Ingress— a como estaba, mientras que ``kubectl rollout undo`` solo deshace el Deployment. Fíjate además en que el rollback **es la revisión 3**, no vuelve a la 1: el historial nunca se reescribe, solo crece.

Un chart ajeno: MinIO
======================

**MinIO** es un almacén de **objetos** compatible con la API S3 de Amazon: en vez de ficheros y directorios como el NFS, guarda objetos dentro de *buckets*, y se habla con él por HTTP. Es lo que hay por dentro de muchas copias de seguridad y de casi cualquier aplicación que guarde imágenes o documentos, y es la pieza que más se parece a lo que luego encontraréis en la nube.

Lo instalamos **sin escribir un solo YAML**, que es de lo que se trata:

.. code-block:: bash

  root@compute-0-0:~/09# helm repo add minio https://charts.min.io/
  "minio" has been added to your repositories

  root@compute-0-0:~/09# helm repo update
  Update Complete. ⎈Happy Helming!⎈

  root@compute-0-0:~/09# helm search repo minio
  NAME         CHART VERSION  APP VERSION                  DESCRIPTION
  minio/minio  5.4.0          RELEASE.2024-12-18T13-15-44Z  High Performance Object Storage

Antes de instalar nada conviene mirar **qué se puede configurar**, que es el equivalente a leer el fichero de configuración de un paquete de Debian:

.. code-block:: bash

  root@compute-0-0:~/09# helm show values minio/minio | head -40

Ahí se ve, entre otras cosas, que el chart está pensado para un servidor de verdad:

.. code-block:: yaml

  mode: distributed   ## other supported values are "standalone"
  replicas: 16
  resources:
    requests:
      memory: 16Gi

.. warning::

  **16 Gi de memoria y 16 réplicas** por defecto. Si instalas el chart tal cual, el Pod se queda en ``Pending`` para siempre y ``kubectl describe`` dirá que ningún nodo tiene memoria suficiente. Es el error más habitual al usar un chart ajeno por primera vez: los valores por defecto son los del fabricante, no los tuyos.

Y hay un segundo problema, este más reciente: **MinIO ya no publica sus imágenes**. Desde finales de 2025, las de ``quay.io/minio`` y ``docker.io/minio`` piden cuenta, así que el chart tal cual se queda con los Pods en ``ImagePullBackOff``. Usamos las de **pgsty**, una versión mantenida por la comunidad que se construye a partir del mismo código y tiene los programas en el mismo sitio: basta con cambiar la imagen en los valores.

Nuestros valores van en un fichero propio, ``minio-values.yaml``, en lugar de encadenar diez ``--set``:

.. code-block:: yaml

  image:
    repository: docker.io/pgsty/minio
    tag: RELEASE.2026-08-04T00-00-00Z
  mcImage:
    repository: docker.io/pgsty/mc
    tag: RELEASE.2026-11-12T00-00-00Z

  mode: standalone
  replicas: 1

  rootUser: "tunombre"
  rootPassword: "MiClaveSecreta"

  persistence:
    enabled: true
    size: 5Gi

  resources:
    requests:
      memory: 512Mi

  consoleIngress:
    enabled: true
    hosts:
      - minio-tunombre.local

  # la consola, ademas, por un puerto fijo de los nodos, para verla desde el anfitrion
  consoleService:
    type: NodePort
    nodePort: 32001

.. code-block:: bash

  root@compute-0-0:~/09# kubectl create namespace minio
  namespace/minio created

  root@compute-0-0:~/09# helm install minio minio/minio -n minio -f minio-values.yaml
  NAME: minio
  NAMESPACE: minio
  STATUS: deployed
  REVISION: 1

  root@compute-0-0:~/09# kubectl get all,pvc -n minio
  NAME                         READY   STATUS    RESTARTS   AGE
  pod/minio-5bb5cf69fd-b7cjc   1/1     Running   0          59s

  NAME                    TYPE        CLUSTER-IP      PORT(S)          AGE
  service/minio           ClusterIP   10.43.209.10    9000/TCP         59s
  service/minio-console   NodePort    10.43.141.196   9001:32001/TCP   59s

  NAME                    READY   UP-TO-DATE   AVAILABLE   AGE
  deployment.apps/minio   1/1     1            1           59s

  NAME                          STATUS   VOLUME                     CAPACITY   ACCESS MODES   STORAGECLASS
  persistentvolumeclaim/minio   Bound    pvc-c391c89e-9701-4a87...  5Gi        RWO            local-path

Fíjate en lo que ha aparecido sin haberlo escrito: un Deployment, **dos** Services (uno para la API en el 9000 y otro para la consola web en el 9001), un Ingress, un Secret con las credenciales y un **PersistentVolumeClaim**. El PVC lo ha resuelto ``local-path``, el almacenamiento por defecto de k3s del que hablamos al final del caso anterior, así que **los datos viven en el disco del nodo donde haya caído el Pod**.

El nombre nuevo hay que añadirlo al ``/etc/hosts`` de todos los nodos. Ojo con el bucle: compute-0-0 no puede entrar por ssh en sí mismo, así que el primero se hace en local:

.. code-block:: bash

  root@compute-0-0:~/09# echo "172.16.0.10 minio-tunombre.local grafana-tunombre.local" >> /etc/hosts
  root@compute-0-0:~/09# for n in 1 2 3; do
      ssh -n 172.16.0.1$n "echo '172.16.0.10 minio-tunombre.local grafana-tunombre.local' >> /etc/hosts"
    done

  root@compute-0-0:~/09# kubectl get ingress -A
  NAMESPACE   NAME            CLASS     HOSTS                  ADDRESS                                           PORTS
  default     web-tunombre    traefik   web-tunombre.local     172.16.0.10,172.16.0.11,172.16.0.12,172.16.0.13   80
  minio       minio-console   traefik   minio-tunombre.local   172.16.0.10,172.16.0.11,172.16.0.12,172.16.0.13   80

  root@compute-0-0:~/09# curl -s -o /dev/null -w "%{http_code}\n" http://minio-tunombre.local
  200

El mismo Traefik reparte ahora dos aplicaciones distintas por el puerto 80 según el nombre que se pida, que es justo lo que decíamos al montar el Ingress.

Ese nombre solo lo entienden los nodos. Para ver la consola desde el **navegador del anfitrión** está el ``consoleService`` de tipo NodePort del ``minio-values.yaml``, igual que el 30080 de nuestra web: añade en la tarjeta **NAT** de compute-0-0 un reenvío del **32001 del anfitrión al 32001** del invitado (IP del invitado 10.0.2.10) y entra en ``http://<ip-del-anfitrión>:32001`` con el ``rootUser`` y el ``rootPassword`` del ``minio-values.yaml``.

MinIO arranca **vacío**: el *bucket* donde irá la copia de seguridad, ``backup-tunombre``, **lo tienes que crear tú**. Se puede con el ratón desde la consola web (*Create Bucket*), o desde la línea de órdenes con ``mc``, el cliente de MinIO, que viene dentro de la propia imagen. Como el Pod tiene un nombre que cambia en cada despliegue, lo cómodo es entrar por el Deployment:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl -n minio exec deploy/minio -- \
      mc alias set local http://localhost:9000 tunombre MiClaveSecreta
  Added `local` successfully.

  root@compute-0-0:~/09# kubectl -n minio exec deploy/minio -- mc mb local/backup-tunombre
  Bucket created successfully `local/backup-tunombre`.

  root@compute-0-0:~/09# kubectl -n minio exec deploy/minio -- mc ls local
  [2026-09-21 15:45:21 UTC]     0B backup-tunombre/

Al refrescar la consola aparece en *Buckets*. Para comprobar que se puede guardar algo dentro, entra en ``backup-tunombre`` desde la consola y sube con *Upload* una imagen cualquiera llamada **tunombre.jpeg** (con tu nombre). Después mira desde el terminal que está en el bucket:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl -n minio exec deploy/minio -- mc ls local/backup-tunombre
  [2026-11-26 19:33:22 UTC] 252KiB STANDARD tunombre.jpeg

**(0,5 puntos)** Sube un **pantallazo**\ :sup:`3` con la consola y, debajo, la salida de ese comando, como este:

.. image:: imagenes/helm_minio_consola.png

Tiene que verse lo que está recuadrado en rojo: la dirección con el puerto 32001, el bucket ``backup-tunombre`` con tu fichero dentro y el ``mc ls`` que lo lista desde el terminal.

El resto del bucket lo llenará la copia de seguridad del final. Ojo si reinstalas MinIO: ``helm uninstall`` borra también su PVC, y con él todos los buckets, así que habría que volver a crearlo.

Observabilidad: Prometheus y Grafana
====================================

Hasta ahora, para ver cuánto gasta el clúster teníamos dos herramientas: ``kubectl top nodes``, que saca la CPU y la memoria de cada nodo, y **k9s**, que con ``:nodes`` enseña lo mismo refrescándose solo:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl top nodes
  root@compute-0-0:~/09# k9s

Las dos enseñan lo que pasa **en este instante**, y en cuanto cambia el número, el anterior se pierde. Cuando un nodo se cayó durante la noche, o cuando hay que explicar por qué a las once se quedó todo lento, hace falta **histórico**, y eso son dos programas: **Prometheus**, que va preguntando cada poco a todo el clúster y guarda los números, y **Grafana**, que los pinta.

Montarlos a mano son decenas de objetos. Aquí es donde Helm deja de ser una comodidad:

.. code-block:: bash

  root@compute-0-0:~/09# helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
  root@compute-0-0:~/09# helm repo update

``monitor-values.yaml``:

.. code-block:: yaml

  # k3s ejecuta el plano de control dentro de un unico proceso: estos componentes
  # no existen como servicios sueltos y el chart los daria por caidos
  kubeControllerManager:
    enabled: false
  kubeScheduler:
    enabled: false
  kubeEtcd:
    enabled: false
  kubeProxy:
    enabled: false

  alertmanager:
    enabled: false

  prometheus:
    prometheusSpec:
      retention: 2d
      # para que recoja tambien los ServiceMonitor de otros charts, como el de MinIO
      serviceMonitorSelectorNilUsesHelmValues: false
      resources:
        requests:
          memory: 400Mi

  grafana:
    adminPassword: "MiClaveSecreta"
    ingress:
      enabled: true
      hosts:
        - grafana-tunombre.local
    # ademas, por un puerto fijo de los nodos, para verlo desde el anfitrion
    service:
      type: NodePort
      nodePort: 30300

.. code-block:: bash

  root@compute-0-0:~/09# kubectl create namespace monitoring
  namespace/monitoring created

  root@compute-0-0:~/09# helm install monitor prometheus-community/kube-prometheus-stack \
      -n monitoring -f monitor-values.yaml
  NAME: monitor
  NAMESPACE: monitoring
  STATUS: deployed
  REVISION: 1

Tarda varios minutos, porque son bastantes imágenes. Al acabar:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl get pods -n monitoring -o wide
  NAME                                                   READY   STATUS    NODE
  monitor-grafana-946bd9ff6-dv86j                        3/3     Running   compute-0-1
  monitor-kube-prometheus-st-operator-585c879bb6-tm58w   1/1     Running   compute-0-1
  monitor-kube-state-metrics-657db597d-s4cf8             1/1     Running   compute-0-2
  monitor-prometheus-node-exporter-626mt                 1/1     Running   compute-0-1
  monitor-prometheus-node-exporter-7kw2p                 1/1     Running   compute-0-3
  monitor-prometheus-node-exporter-bgp6d                 1/1     Running   compute-0-2
  monitor-prometheus-node-exporter-nn7cb                 1/1     Running   compute-0-0
  prometheus-monitor-kube-prometheus-st-prometheus-0     2/2     Running   compute-0-2

Un solo comando ha dejado funcionando cuatro cosas distintas:

* **Prometheus**, que guarda los números (y es un ``StatefulSet``: por eso acaba en ``-0``).
* **Grafana**, que los pinta.
* **node-exporter**, un ``DaemonSet``: **una copia en cada nodo**, igual que el ``svclb`` de Traefik, porque los datos de una máquina solo se pueden recoger desde dentro de esa máquina.
* **kube-state-metrics**, que traduce a números el estado de los objetos de Kubernetes: cuántos Pods hay, cuántos esperados, cuántos reiniciados.

Y un quinto que no es un servicio sino un **operador**: el ``prometheus-operator`` es quien ha creado a Prometheus a partir de un objeto de configuración. Los operadores son la forma en que Kubernetes se amplía a sí mismo.

.. warning::

  Los cuatro ``enabled: false`` del principio del ``values.yaml`` no son un capricho. El chart está pensado para una instalación con **kubeadm**, donde ``kube-scheduler``, ``kube-controller-manager``, ``etcd`` y ``kube-proxy`` son procesos separados con su propio puerto de métricas. **k3s los ejecuta todos dentro de un único binario**, así que esos puertos no existen y Prometheus los marcaría como ``DOWN`` para siempre, con el panel lleno de rojo sin que nada esté roto.

Quién está contestando y quién no se mira en la propia página de Prometheus (*Status → Target health*), o desde la línea de órdenes:

.. code-block:: bash

  root@compute-0-0:~/09# IP=$(kubectl get svc -n monitoring monitor-kube-prometheus-st-prometheus \
      -o jsonpath='{.spec.clusterIP}')
  root@compute-0-0:~/09# curl -s "http://$IP:9090/api/v1/targets?state=any" | \
      python3 -c 'import sys,json; d=json.load(sys.stdin)["data"]["activeTargets"]; [print(t["health"], t["labels"].get("job"), t["scrapeUrl"]) for t in d]'
  up apiserver https://172.16.0.10:6443/metrics
  up coredns http://10.42.0.55:9153/metrics
  up kubelet https://172.16.0.10:10250/metrics
  up kubelet https://172.16.0.10:10250/metrics/cadvisor
  up kubelet https://172.16.0.10:10250/metrics/probes
  up kubelet https://172.16.0.11:10250/metrics
  ...
  up kubelet https://172.16.0.13:10250/metrics/probes
  up kube-state-metrics http://10.42.2.58:8080/metrics
  up monitor-grafana http://10.42.1.53:3000/metrics
  up node-exporter http://172.16.0.10:9100/metrics
  up node-exporter http://172.16.0.11:9100/metrics
  up node-exporter http://172.16.0.12:9100/metrics
  up node-exporter http://172.16.0.13:9100/metrics

Son veinticuatro destinos y ninguno caído. Aquí se ve algo que no se aprecia en ningún otro sitio: Prometheus **va a buscar** los datos, uno por uno, a direcciones que ha descubierto solo. Nadie le ha dado una lista. Y fíjate en que hay un ``node-exporter`` por máquina y tres destinos de ``kubelet`` por máquina: si añades un nodo, aparecen los suyos sin tocar nada.

.. note::

  En máquinas justas de memoria puede aparecer el ``apiserver`` en ``down`` con un ``context deadline exceeded``: no es un fallo de configuración, es que el servidor de la API ha tardado más de lo que Prometheus espera. Suele recuperarse solo en la siguiente pasada.

Grafana se entra por su nombre, con el usuario ``admin`` y la clave del ``values.yaml``:

.. code-block:: bash

  root@compute-0-0:~/09# curl -s -o /dev/null -w "%{http_code}\n" http://grafana-tunombre.local
  302

El 302 es la redirección a la pantalla de entrada. Ese nombre, igual que el de MinIO, solo lo entienden los nodos; desde el **navegador del anfitrión** se entra por el NodePort del ``monitor-values.yaml``: añade en la tarjeta **NAT** de compute-0-0 un reenvío del **30300 del anfitrión al 30300** del invitado (IP del invitado 10.0.2.10) y entra en ``http://<ip-del-anfitrión>:30300``, con el usuario ``admin`` y la clave del ``monitor-values.yaml``.

Y no hay que dibujar ningún panel, porque el chart trae **veinticuatro** cuadros de mando ya hechos, cada uno en un ConfigMap:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl get configmaps -n monitoring -l grafana_dashboard=1 --no-headers | wc -l
  24

Abre **Kubernetes / Compute Resources / Pod**, elige arriba el namespace ``default`` y uno de los Pods de ``web-tunombre``, y mándale algo de tráfico a la web para que se note en la gráfica de CPU:

.. code-block:: bash

  root@compute-0-0:~/09# for i in $(seq 1 2000); do curl -s http://web-tunombre.local > /dev/null; done

**(0,5 puntos)** Sube un **pantallazo**\ :sup:`4` con el cuadro, como este:

.. image:: imagenes/helm_grafana_pod.png

Tiene que verse lo que está recuadrado en rojo: la dirección con el puerto 30300, el cuadro *Kubernetes / Compute Resources / Pod*, uno de tus Pods de ``web-tunombre`` y el pico de CPU mientras le llegaba el tráfico. Los números serán otros: nginx sirve una página tan pequeña que gasta muy poco.

**(0,5 puntos)** Después abre **Node Exporter / Nodes** y elige en *Instance* uno de los nodos: es la CPU, la memoria, el disco y la red de esa máquina, que recoge su ``node-exporter``. Sube un **pantallazo**\ :sup:`5`, como este:

.. image:: imagenes/helm_grafana_nodo.png

Tiene que verse lo que está recuadrado en rojo: el cuadro, la instancia y las gráficas de CPU, memoria, disco y red de ese nodo. Si cambias el periodo a *Last 6 hours*, verás que las gráficas **empiezan cuando instalaste Prometheus**: antes no había nadie guardando los datos, así que de esas horas no hay nada.

Ahora, con Grafana delante, repite los dos experimentos del caso anterior. Pon arriba a la derecha el periodo en *Last 15 minutes* y el refresco en *10s*.

**Escalar a ocho copias.** Abre **Kubernetes / Compute Resources / Namespace (Pods)** con el namespace ``default`` y sube el número de copias:

.. code-block:: bash

  root@compute-0-0:~/09# helm upgrade web-tunombre ./web-tunombre-chart --set replicaCount=8

**(0,5 puntos)** En uno o dos minutos aparecen las líneas de los cuatro Pods nuevos en las gráficas de CPU y de memoria: cada gráfica tiene **una línea por Pod**, con su nombre en la leyenda de la derecha, y las tablas de abajo pasan a tener ocho filas. Sube un **pantallazo**\ :sup:`6` en el que se vean los ocho, como este:

.. image:: imagenes/helm_grafana_ocho.png

Tiene que verse lo que está recuadrado en rojo: el cuadro, el namespace ``default`` y, en las leyendas de *CPU Usage* y de *Memory Usage*, los **ocho** Pods ``web-tunombre-…``. Los cuatro paneles de arriba salen en *No data* porque nuestro chart no pone ``requests`` ni ``limits`` a los contenedores, y esos paneles calculan el porcentaje sobre ellos.

Después vuelve a cuatro con ``helm upgrade web-tunombre ./web-tunombre-chart``.

**Apagar un nodo entero.** Abre **Node Exporter / Nodes**, elige en *Instance* ``172.16.0.13:9100`` (compute-0-3) y apágalo:

.. code-block:: bash

  root@compute-0-0:~/09# ssh compute-0-3 poweroff

**(0,5 puntos)** Espera **cuatro o cinco minutos** y vuelve a arrancarlo desde VirtualBox. Cuando sus gráficas vuelvan a tener línea, sube un **pantallazo**\ :sup:`7` en el que se vea el **hueco** del rato que estuvo apagado, como este:

.. image:: imagenes/helm_grafana_caida.png

Tiene que verse lo que está recuadrado en rojo: el cuadro, la instancia ``172.16.0.13:9100`` y el **corte** en las gráficas, aquí entre las 18:39 y las 18:45. Fíjate también en que, al volver, la memoria usada es menor que antes: la máquina ha arrancado de cero y todavía no ha llenado las cachés. La gráfica de *CPU Usage* tarda un par de minutos más en reaparecer, porque calcula la media sobre varios puntos seguidos.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Después de subir el pantallazo, **llama al profesor** y enséñale en Grafana el hueco de compute-0-3.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. note::

  Antes de apagar el nodo, mira con ``kubectl get pods -n monitoring -o wide`` dónde están Grafana y Prometheus, y elige uno donde no esté ninguno de los dos. Si apagas el de **Grafana**, la página se queda colgada hasta que el nodo vuelve o Kubernetes lo recrea en otro nodo, pasados unos cinco minutos. Si apagas el de **Prometheus**, no se mueve: es un ``StatefulSet``, y Kubernetes no crea su copia en otro nodo mientras no esté seguro de que la vieja ha muerto, así que espera a que el nodo vuelva. Durante ese rato no se guarda nada de **ningún** nodo. El sistema que vigila también puede caerse; por eso en producción Prometheus se monta con varias copias o fuera del clúster que vigila.

La diferencia con ``kubectl top nodes`` y k9s es que esto **queda grabado**: dentro de una hora seguirán ahí el pico de CPU, el escalón de las ocho copias y el hueco del nodo apagado, y esa es justo la información con la que se explica algo que pasó cuando nadie estaba mirando.

Las métricas de MinIO
======================

Una **métrica** es un número que se mide cada poco tiempo y se guarda con su hora: "a las 18:40 MinIO gastaba 210 MiB de memoria", "a las 18:41, 212"... Prometheus las va recogiendo de todo el clúster y Grafana las dibuja. Sirven para cuatro cosas:

* **Ver qué pasó cuando nadie miraba**, como el hueco del nodo apagado, que sigue en la gráfica una hora después.
* **Avisar antes de que algo se rompa**: si la copia de seguridad va llenando el disco de MinIO, la gráfica del espacio libre baja día a día y se ve cuándo se llenará, antes de que las copias empiecen a fallar.
* **Encontrar la causa de un problema**: si una noche falla la copia, el contador de peticiones rechazadas de MinIO dice si fue él quien dijo que no, por ejemplo por una clave mal puesta.
* **Decidir con datos**: con las ocho copias de nginx a la vista se sabe cuánto gasta cada una y cuántas caben en un nodo, en lugar de calcularlo a ojo.

Los registros (*logs*) cuentan **qué** ha pasado; las métricas, **cuánto** y **cuándo**.

Un sistema de monitorización sirve de poco si solo mira al propio Kubernetes. MinIO publica sus números él solo, sin ningún programa intermedio; solo hay que decirle a Prometheus que vaya a buscarlos, y eso se hace con un objeto **ServiceMonitor**, que es lo que el chart de MinIO sabe crear:

.. code-block:: yaml

  # se añade al minio-values.yaml
  metrics:
    serviceMonitor:
      enabled: true
      includeNode: true

.. warning::

  Hacen falta **las dos líneas**. La plantilla del chart empieza con ``{{- if and .Values.metrics.serviceMonitor.enabled .Values.metrics.serviceMonitor.includeNode }}``, así que con solo ``enabled: true`` no se crea nada, sin ningún error y sin ninguna pista. Cuando un chart ajeno "no hace caso" a un valor, la respuesta está en su plantilla: ``helm pull minio/minio --untar`` la descarga para poder leerla.

.. code-block:: bash

  root@compute-0-0:~/09# helm upgrade minio minio/minio -n minio -f minio-values.yaml
  REVISION: 4
  STATUS: deployed

  root@compute-0-0:~/09# kubectl get servicemonitors -A | grep minio
  minio   minio   5s

Un minuto después, Prometheus ya lo está recogiendo, y tiene datos. ``$IP`` es la dirección interna del Service de Prometheus (una ``10.43.x.x``), **no** la de un nodo: si has abierto otra terminal desde el apartado de observabilidad, vuelve a sacarla:

.. code-block:: bash

  root@compute-0-0:~/09# IP=$(kubectl get svc -n monitoring monitor-kube-prometheus-st-prometheus \
      -o jsonpath='{.spec.clusterIP}')
  root@compute-0-0:~/09# echo $IP
  10.43.152.38

  root@compute-0-0:~/09# curl -s "http://$IP:9090/api/v1/targets?state=any" | \
      python3 -c 'import sys,json; d=json.load(sys.stdin)["data"]["activeTargets"]; [print(t["health"], t["labels"].get("job"), t["scrapeUrl"]) for t in d if t["labels"].get("job")=="minio"]'
  up minio http://10.42.2.53:9000/minio/v2/metrics/node

  root@compute-0-0:~/09# curl -s --data-urlencode 'query=count({job="minio"})' "http://$IP:9090/api/v1/query"
  {"status":"success","data":{"resultType":"vector","result":[{"metric":{},"value":[...,"168"]}]}}

168 series distintas sobre MinIO, sin tocar la configuración de Prometheus. Así es como crece un sistema de monitorización de verdad: cada cosa nueva que se instala **se apunta sola**.

Para verlas en Grafana no hace falta ningún cuadro de mando; se le pregunta directamente a Prometheus desde **Explore**:

#. En el menú de la izquierda, **Explore**, y arriba, como origen de datos, **Prometheus**.
#. Cada consulta tiene un recuadro con un interruptor **Builder / Code** en su esquina derecha. Ponlo en **Code**: el recuadro pasa a ser un campo de texto donde se escribe la consulta.
#. Escribe ``minio_node_drive_used_bytes`` y pulsa **Run query** (arriba a la derecha) o ``Mayús+Intro``. Es el espacio que ocupa MinIO en su disco.
#. Arriba, el periodo en *Last 15 minutes* o *Last 30 minutes*.

Para que se mueva hay que meterle datos al bucket: sube varios ficheros grandes, de unas decenas de MB, desde la consola de MinIO al bucket ``backup-tunombre``, y bórralos después. Cada subida es un **escalón hacia arriba** y cada borrado, uno **hacia abajo**. Tardan uno o dos minutos en aparecer, porque MinIO no recalcula el espacio usado al instante.

**(0,5 puntos)** Sube un **pantallazo**\ :sup:`8` con la consulta y sus escalones, como este:

.. image:: imagenes/helm_grafana_minio.png

Tiene que verse lo que está recuadrado en rojo: *Explore* con Prometheus, el modo **Code**, la consulta y los escalones que suben y bajan. Las etiquetas del eje salen todas como ``5.16 Bil`` porque Grafana redondea a miles de millones de bytes y los cambios son de unos pocos megas; si escribes ``minio_node_drive_used_bytes / 1e6``, la gráfica sale en megas y se leen mejor.

Copia de seguridad del NFS contra MinIO
=======================================

Cerramos el círculo. En la tarea de **cron y systemd** montamos copias de seguridad que se ejecutaban en una máquina: si esa máquina estaba apagada a su hora, esa noche no había copia. Aquí la copia la mantiene el clúster: un **CronJob** es un Job que se lanza según un horario, y lo arranca **cualquier nodo que esté vivo**.

Lo que copiamos es el NFS ``/srv/tunombre`` del punto de partida, que ya tenemos en el ``pvc-tunombre``, contra el bucket de MinIO. La herramienta es ``mc mirror``, y las credenciales **no van escritas en el YAML**: van en un Secret, como aprendimos con la clave de la página.

``/root/09/backup-tunombre.yml``:

.. code-block:: yaml

  apiVersion: v1
  kind: Secret
  metadata:
    name: minio-credenciales
  type: Opaque
  stringData:
    usuario: "tunombre"
    clave: "MiClaveSecreta"
  ---
  apiVersion: batch/v1
  kind: CronJob
  metadata:
    name: backup-tunombre
  spec:
    schedule: "*/5 * * * *"
    jobTemplate:
      spec:
        template:
          spec:
            restartPolicy: OnFailure
            containers:
              - name: mc
                image: docker.io/pgsty/mc:RELEASE.2026-11-12T00-00-00Z
                env:
                  - name: USUARIO
                    valueFrom:
                      secretKeyRef:
                        name: minio-credenciales
                        key: usuario
                  - name: CLAVE
                    valueFrom:
                      secretKeyRef:
                        name: minio-credenciales
                        key: clave
                command:
                  - sh
                  - -c
                  - |
                    echo "copia desde $HOSTNAME el $(date)" > /datos/ultima-copia.txt
                    mc alias set destino http://minio.minio.svc.cluster.local:9000 "$USUARIO" "$CLAVE"
                    mc mirror --overwrite /datos destino/backup-tunombre
                volumeMounts:
                  - name: datos
                    mountPath: /datos
            volumes:
              - name: datos
                persistentVolumeClaim:
                  claimName: pvc-tunombre

Tres detalles que dan más guerra de la que parece:

* La imagen es ``docker.io/pgsty/mc``, la misma que pusimos en ``mcImage`` del ``minio-values.yaml``. Las oficiales, ``quay.io/minio/mc`` y ``minio/mc``, contestan ``unauthorized`` o ``pull access denied`` y el Pod se queda en ``ImagePullBackOff``.
* Dentro de esa imagen **no existe el mandato ``hostname``** (es una imagen mínima, sin las herramientas de siempre), así que se usa la variable ``$HOSTNAME``, que Kubernetes ya deja puesta con el nombre del Pod.
* La dirección de MinIO es ``minio.minio.svc.cluster.local``, es decir *servicio.namespace*``.svc.cluster.local``, el nombre que le da **coredns**, el DNS interno que vimos en ``kube-system`` al montar el clúster. Dentro del clúster nadie usa direcciones IP.

El ``schedule`` es **el mismo formato de cinco campos de crontab** que ya conoces. Lo que cambia es quién lo ejecuta.

.. code-block:: bash

  root@compute-0-0:~/09# kubectl apply -f backup-tunombre.yml
  secret/minio-credenciales created
  cronjob.batch/backup-tunombre created

  root@compute-0-0:~/09# kubectl get cronjob
  NAME              SCHEDULE      SUSPEND   ACTIVE   LAST SCHEDULE   AGE
  backup-tunombre   */5 * * * *   False     0        <none>          1s

Esperar cinco minutos a ver si funciona es incómodo. Se puede lanzar una ejecución **a mano**, a partir del mismo CronJob, sin tocar el horario:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl create job prueba-backup --from=cronjob/backup-tunombre
  job.batch/prueba-backup created

  root@compute-0-0:~/09# kubectl logs job/prueba-backup
  Added `destino` successfully.
  `/datos/desde-compute-0-1` -> `destino/backup-tunombre/desde-compute-0-1`
  `/datos/ultima-copia.txt` -> `destino/backup-tunombre/ultima-copia.txt`
  ┌───────┬─────────────┬──────────┬────────────┐
  │ Total │ Transferred │ Duration │ Speed      │
  │ 64 B  │ 64 B        │ 00m00s   │ 1.99 KiB/s │
  └───────┴─────────────┴──────────┴────────────┘

Dejándolo un rato, las ejecuciones aparecen solas cada cinco minutos, cada una con su Job y su Pod:

.. code-block:: bash

  root@compute-0-0:~/09# kubectl get jobs
  NAME                       STATUS     COMPLETIONS   DURATION   AGE
  backup-tunombre-29934620   Complete   1/1           4s         6m15s
  backup-tunombre-29934625   Complete   1/1           4s         75s
  prueba-backup              Complete   1/1           4s         8m35s

  root@compute-0-0:~/09# cat /srv/tunombre/ultima-copia.txt
  copia desde backup-tunombre-29934625-kgk2n el Mon Nov 30 22:25:01 UTC 2026

  root@compute-0-0:~/09# kubectl -n minio exec deploy/minio -- \
      mc alias set local http://localhost:9000 tunombre MiClaveSecreta
  Added `local` successfully.

  root@compute-0-0:~/09# kubectl -n minio exec deploy/minio -- mc ls local/backup-tunombre
  [2026-11-30 22:17:42 UTC]     0B STANDARD desde-compute-0-1
  [2026-11-26 19:33:22 UTC] 252KiB STANDARD tunombre.jpeg
  [2026-11-30 22:25:01 UTC]    75B STANDARD ultima-copia.txt

``ultima-copia.txt`` está en los dos sitios: en el NFS, que es un directorio de compute-0-0, y dentro del bucket, que es un objeto guardado en el disco de otro nodo; y el nombre del Pod que hay dentro dice qué ejecución lo escribió. Al lado siguen ``tunombre.jpeg``, que subiste a mano, y ``desde-compute-0-1``, el fichero de la prueba del NFS del punto de partida. Cada ejecución tarda unos segundos; solo la primera tarda más, porque el nodo se tiene que descargar la imagen de ``mc``.

Y la prueba que de verdad importa, la que en la tarea de cron no se podía hacer: que el nodo donde se ejecutó la última copia **deje de estar disponible** y la siguiente salga igual, en otra máquina, sin que nadie toque nada.

#. Mira en qué nodo se ejecutó la última copia (la columna ``NODE`` de la última línea) y dónde está MinIO:

   .. code-block:: bash

     root@compute-0-0:~/09# kubectl get pods -o wide | grep backup-tunombre
     root@compute-0-0:~/09# kubectl get pods -A -o wide | grep minio

#. Saca ese nodo del reparto con ``cordon``, como en :ref:`Mantenimiento del clúster`: sigue encendido, pero el planificador ya no le manda ningún Pod nuevo (aquí, compute-0-2):

   .. code-block:: bash

     root@compute-0-0:~/09# kubectl cordon compute-0-2

#. Deja ``kubectl get pods -w`` mirando: el ``-w`` va sacando cada cambio según ocurre. Como mucho en cinco minutos aparece la copia siguiente, y el planificador la manda a **otro** nodo. Cuando termine, sal con ``Ctrl-C`` y mira ``ultima-copia.txt``, que tiene que llevar el nombre de ese Pod nuevo:

   .. code-block:: bash

     root@compute-0-0:~/09# kubectl get pods -o wide -w | grep backup-tunombre
     backup-tunombre-29934630-rq5rt   0/1   Completed           0   5m43s   10.42.2.26   compute-0-2
     backup-tunombre-29934635-vdkxr   0/1   Completed           0   43s     10.42.2.27   compute-0-2
     backup-tunombre-29934640-cbtjv   0/1   Pending             0   0s      <none>       <none>
     backup-tunombre-29934640-cbtjv   0/1   Pending             0   0s      <none>       compute-0-1
     backup-tunombre-29934640-cbtjv   0/1   ContainerCreating   0   0s      <none>       compute-0-1
     backup-tunombre-29934640-cbtjv   1/1   Running             0   1s      10.42.1.22   compute-0-1
     backup-tunombre-29934640-cbtjv   0/1   Completed           0   2s      10.42.1.22   compute-0-1
     ^C

     root@compute-0-0:~/09# cat /srv/tunombre/ultima-copia.txt
     copia desde backup-tunombre-29934640-cbtjv el Mon Nov 30 22:40:01 UTC 2026

   Las copias anteriores se hicieron en compute-0-2; la primera después del ``cordon`` nace sin nodo (``Pending``, ``<none>``) y el planificador la manda a compute-0-1, desde donde escribe en MinIO, que sigue en compute-0-2. Las que ya estaban en compute-0-2 se quedan: ``cordon`` solo afecta a lo nuevo.

   **(1 punto)** Antes de devolver el nodo, sube un **pantallazo**\ :sup:`9` de ese terminal. Tienen que verse tres cosas: el ``kubectl get nodes`` con el nodo en ``Ready,SchedulingDisabled``; las líneas de la **copia nueva**, desde ``Pending`` hasta ``Completed``, en un nodo **distinto** del que has sacado; y el ``cat`` de ``ultima-copia.txt`` con el nombre de **ese mismo Pod** y la hora. Que coincidan el nombre del Pod y el de la copia es lo que demuestra que la hizo otra máquina.

#. Devuélvelo al reparto:

   .. code-block:: bash

     root@compute-0-0:~/09# kubectl uncordon compute-0-2

.. note::

  ¿Por qué ``cordon`` y no apagarlo? Porque es muy probable que la copia se haya ejecutado en el mismo nodo donde está **MinIO**. Si lo apagas, la copia siguiente arranca en otra máquina, pero **falla**: no tiene adónde escribir. MinIO guarda sus datos en un volumen ``local-path``, en el disco de un solo nodo, y ese nodo se convierte en un **punto único de fallo**, igual que pasaba con Prometheus. En producción, MinIO se monta con varios nodos y varios discos para que la caída de uno no lo deje sin servicio.

Un nodo nuevo en un clúster que ya tiene cosas
==============================================

Merece la pena añadir un nodo **ahora**, con el clúster lleno, y ver qué se apaña solo y qué no. Creamos una quinta máquina, **compute-0-4**, clon enlazado de **MV Ubuntu Server** con 4 GB de memoria y la tarjeta en "Red interna" : 172.16.0.14/16. Para poder llamarla por su nombre desde compute-0-0, como a las demás, la añadimos a su ``/etc/hosts`` (si no la tienes ya), y la unimos con el mismo comando de siempre, lanzado desde compute-0-0:

.. code-block:: bash

  root@compute-0-0:~# echo "172.16.0.14 compute-0-4" >> /etc/hosts

  root@compute-0-0:~# ssh -n compute-0-4 "curl -fL https://get.k3s.io | \
      K3S_URL=https://172.16.0.10:6443 \
      K3S_TOKEN='$(cat /var/lib/rancher/k3s/server/node-token)' sh -"
  [INFO]  systemd: Enabling k3s-agent unit
  [INFO]  systemd: Starting k3s-agent

  root@compute-0-0:~# kubectl get nodes
  NAME          STATUS   ROLES           AGE     VERSION
  compute-0-0   Ready    control-plane   6d22h   v1.36.4+k3s1
  compute-0-1   Ready    <none>          6d22h   v1.36.4+k3s1
  compute-0-2   Ready    <none>          6d22h   v1.36.4+k3s1
  compute-0-3   Ready    <none>          6d22h   v1.36.4+k3s1
  compute-0-4   Ready    <none>          54s     v1.36.4+k3s1

**Lo que se arregla solo**, sin que nadie lo pida:

* el **DaemonSet** de node-exporter le pone su copia y Prometheus empieza a recogerlo;
* el **svclb** de Traefik hace lo mismo, y los tres Ingress pasan a anunciar cinco direcciones.

Se ve pidiendo los Pods de ese nodo:

.. code-block:: bash

  root@compute-0-0:~# kubectl get pods -A -o wide --field-selector spec.nodeName=compute-0-4

**(0,5 puntos)** Y en Grafana: en **Node Exporter / Nodes**, el desplegable *Instance* tiene ahora un nodo más, ``172.16.0.14:9100``, sin haber tocado Prometheus. Abre dos pestañas, una con un nodo de los de siempre y otra con compute-0-4, y sube un **pantallazo**\ :sup:`10` con las dos, como este:

.. image:: imagenes/helm_grafana_nodo_nuevo.png

Tiene que verse lo que está recuadrado en rojo: las dos instancias y, en la de compute-0-4, el momento en que **nacen** sus gráficas, que es cuando se unió al clúster. Es lo contrario del hueco del pantallazo 7: allí la línea se cortaba; aquí empieza.

**Lo que no** se arregla solo es nuestra aplicación: en compute-0-4 no hay **ningún** Pod de ``web-tunombre``. El planificador solo decide dónde va un Pod **cuando se crea**, y los que ya estaban funcionando en los otros cuatro nodos se quedan donde están. Kubernetes no los mueve para repartir la carga.

Para que la aplicación use el nodo nuevo hay que **recrear los Pods**, pero antes hay que preparar el nodo, porque le faltan justo las dos cosas que tuviste que preparar en el punto de partida:

* La **imagen propia** no está en su containerd, porque cada nodo tiene su propio almacén: hay que llevársela con ``scp`` e importarla con ``k3s ctr images import``, como hicimos con los demás.
* El **cliente de NFS** tampoco está: sin ``nfs-common`` el Pod se quedaría en ``ContainerCreating`` con el ``exit status 32`` de la sección de almacenamiento persistente.

.. code-block:: bash

  root@compute-0-0:~# scp web-tunombre-1.0.tar compute-0-4:/root/
  root@compute-0-0:~# ssh compute-0-4 "k3s ctr images import /root/web-tunombre-1.0.tar"
  root@compute-0-0:~# ssh compute-0-4 "k3s ctr images ls | grep web-tunombre"
  root@compute-0-0:~# ssh compute-0-4 "apt install -y nfs-common"

Ahora sí, recreamos los Pods. ``rollout restart`` crea Pods nuevos uno a uno y va borrando los viejos, sin cortar el servicio, y como son nuevos el planificador ya cuenta con compute-0-4:

.. code-block:: bash

  root@compute-0-0:~# kubectl rollout restart deployment/web-tunombre
  deployment.apps/web-tunombre restarted

  root@compute-0-0:~# kubectl rollout status deployment/web-tunombre
  deployment "web-tunombre" successfully rolled out

  root@compute-0-0:~# kubectl get pods -o wide

Por defecto el planificador **tiende** a repartir las réplicas entre los nodos, pero no lo garantiza: a compute-0-4 le puede tocar una, dos o, alguna vez, ninguna. Si hay que asegurar el reparto, el Deployment admite ``topologySpreadConstraints``, que impiden que un nodo tenga más réplicas que otro.

Esa es la diferencia entre lo que **Kubernetes** mantiene —los Pods, los servicios, la monitorización— y lo que sigue siendo **administración de sistemas** de toda la vida: los paquetes y las imágenes de cada máquina. Un nodo recién añadido está en el clúster desde el primer minuto, pero no sirve para todo hasta que alguien lo prepara. En un sistema de verdad eso se resuelve con un registro de imágenes y con el Ansible de la tarea 08.


Deshacer lo instalado
======================

.. warning::

  **No lo ejecutes**: este apartado es para cuando ya no necesites el clúster. ``helm uninstall`` no se puede deshacer, y con MinIO se van también el bucket y las copias. Si quieres probarlo, haz antes una instantánea de las máquinas.

Todo lo que ha entrado por Helm sale por Helm, que es otra de las razones de usarlo: no hay que acordarse de qué objetos creó cada cosa.

.. code-block:: bash

  root@compute-0-0:~/09# helm list -A
  NAME          NAMESPACE     REVISION  STATUS    CHART                         APP VERSION
  minio         minio         4         deployed  minio-5.4.0                   RELEASE.2024-12-18T13-15-44Z
  monitor       monitoring    1         deployed  kube-prometheus-stack-91.4.1  v0.94.0
  traefik       kube-system   1         deployed  traefik-40.1.4+up40.1.0       v3.7.1
  traefik-crd   kube-system   1         deployed  traefik-crd-40.1.4+up40.1.0   v3.7.1
  web-tunombre  default       3         deployed  web-tunombre-0.1.0            1.0

  root@compute-0-0:~/09# helm uninstall monitor -n monitoring
  root@compute-0-0:~/09# helm uninstall minio -n minio
  root@compute-0-0:~/09# helm uninstall web-tunombre

Los dos ``traefik`` de la lista **no se tocan**: son de k3s, y si los quitas te quedas sin Ingress.

.. note::

  ``helm uninstall`` borra todo lo que creó el chart, **incluido el PersistentVolumeClaim de MinIO**: con él se van el bucket y las copias de seguridad, y una reinstalación empieza vacía. Prometheus, tal como está en el ``monitor-values.yaml``, ni siquiera tiene PVC: guarda los datos en un directorio del propio Pod, que desaparece con él. Lo que **no** borra ``helm uninstall`` son los *namespaces* que creaste con ``kubectl create namespace``; esos se quitan a mano con ``kubectl delete namespace minio monitoring``. Y ``pvc-tunombre``, el NFS del punto de partida, no es de ningún chart, así que tampoco se toca.
