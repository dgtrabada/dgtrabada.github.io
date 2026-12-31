*****************************
Ejercicios comandos MS-DOS
*****************************

Lee la teoría de :doc:`05_comandos_dos` y realiza los siguientes ejercicios.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-arbol-de-directorios-y-attrib"><summary>Ejercicio 1: árbol de directorios y attrib</summary>

* Crea el siguiente esquema de directorios:

  .. image:: imagenes/ej_arbol_esquema.png

* Si hacemos ``tree 1``:

  .. image:: imagenes/dos_ej01_tree.png

* Intercambia la carpeta **9** por la **4** como se indica en la figura:

  .. image:: imagenes/ej_arbol_intercambio.png

* Sube un **pantallazo**\ :sup:`1` del comando ``tree``.
* Utilizando el comando ``attrib`` haz que el directorio **4** sea oculto.
* Haz un ``tree 1`` y sube un **pantallazo**\ :sup:`2`. ¿Qué ha sucedido?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-informacion-del-sistema"><summary>Ejercicio 2: información del sistema</summary>

Responde a las siguientes preguntas y sube un pantallazo de cada una:

#. ¿Qué comando utilizarías para ver el nombre de tu usuario? **Pantallazo**\ :sup:`3`.
#. ¿Qué comando utilizarías para ver el nombre del equipo? **Pantallazo**\ :sup:`4`.
#. ¿Qué comando utilizarías para ver dónde está el directorio actual? **Pantallazo**\ :sup:`5`.
#. ¿Qué comando utilizarías para ver dónde está el directorio de tu usuario? **Pantallazo**\ :sup:`6`.
#. ¿Qué comando utilizarías para ver la versión del sistema operativo? **Pantallazo**\ :sup:`7`.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-redirecciones-y-borrado"><summary>Ejercicio 3: redirecciones y borrado</summary>

* Crea las carpetas:

  * **A_tu_nombre**
  * **B_tu_nombre**
  * **C_tu_nombre**
  * **D_tu_nombre**

* Haz un ``dir`` y redirecciónalo al archivo **DIR.txt**.
* Comprueba que se ha creado utilizando el comando ``type`` y el comando ``more``, y sube un **pantallazo**\ :sup:`8`.
* Crea una carpeta llamada **tu_apellido** dentro de la carpeta **D_tu_nombre**.
* Borra la carpeta **D_tu_nombre** sin que te pregunte si estás seguro. ¿Qué comando y opciones has utilizado para ello? Sube un **pantallazo**\ :sup:`9`.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-variables"><summary>Ejercicio 4: variables</summary>

* Crea una variable **a** que tenga el valor 5.
* Crea una variable **b** que tenga el valor 6.
* Crea una variable **str** que sea el texto ``a+b``, en este caso ``5+6``.
* Crea una variable **sum** que sea la suma de a + b, es decir, 11.
* Compruébalo con los siguientes comandos y sube un **pantallazo**\ :sup:`10`:

  .. code-block:: bat

     echo %a%
     echo %b%
     echo %str%
     echo %sum%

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
