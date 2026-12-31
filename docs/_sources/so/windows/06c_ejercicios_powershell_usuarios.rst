*************************************************
Ejercicios PowerShell gestión de usuarios
*************************************************

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-crear-grupos-y-usuarios"><summary>Ejercicio 1: crear grupos y usuarios</summary>

Crea los siguientes grupos utilizando los comandos de PowerShell vistos en clase; ten en cuenta que tendrás que ejecutar PowerShell en modo administrador:

* **GPWS01**
* **GPWS02**

Ejecuta el comando que te muestra los grupos que hay y sube un **pantallazo**\ :sup:`1` en el que se vean los grupos que acabas de crear.

Crea los siguientes usuarios dentro de los grupos, con la contraseña **alumno**:

* GPWS01

  * **tunombre_gpws01_01**
  * **tunombre_gpws01_02**
  * **tunombre_gpws01_03**

* GPWS02

  * **tunombre_gpws02_01**
  * **tunombre_gpws02_02**
  * **tunombre_gpws02_03**

Sube un **pantallazo**\ :sup:`2` en el que aparezcan los miembros del grupo GPWS02.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-borrar-grupos"><summary>Ejercicio 2: borrar grupos</summary>

#. Borra el grupo **GPWS02**.

   * ¿Qué comando has utilizado?
   * ¿Qué sucede ahora si intentas listar los usuarios que pertenecen a este grupo?
   * ¿Han desaparecido los usuarios?

#. Incluye los usuarios dentro del grupo **Usuarios** para que puedan iniciar sesión de forma gráfica. Sube un **pantallazo**\ :sup:`3` donde se vean los usuarios del grupo Usuarios.

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   </style>

.. raw:: html

   <script>
   // al llegar por un enlace a un ejercicio, abre su desplegable
   (function () {
     function abrir() {
       var id = decodeURIComponent(location.hash.slice(1));
       var destino = id && document.getElementById(id);
       var d = destino && destino.closest('details');
       if (!d) { return; }
       while (d) { d.open = true; d = d.parentElement.closest('details'); }
       destino.scrollIntoView();
     }
     window.addEventListener('load', abrir);
     window.addEventListener('hashchange', abrir);
   })();
   // el título de cada ejercicio y entrega es su propio enlace: al abrirlo, la dirección del navegador apunta a él
   document.querySelectorAll('details.ejercicio[id] > summary, details.entrega[id] > summary').forEach(function (s) {
     var d = s.parentElement, a = document.createElement('a');
     a.href = '#' + d.id;
     while (s.firstChild) { a.appendChild(s.firstChild); }
     s.appendChild(a);
     s.addEventListener('click', function (e) {
       if (e.ctrlKey || e.metaKey || e.shiftKey) { return; }
       e.preventDefault();
       d.open = !d.open;
       if (d.open) { history.replaceState(null, '', '#' + d.id); }
       else if (location.hash === '#' + d.id) { history.replaceState(null, '', location.pathname + location.search); }
     });
   });
   </script>
