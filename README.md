<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=260&section=header&text=Archivo%20de%20empleados&desc=Bienvenidos%20usuarios%20a%20mi%20proyecto&fontSize=43&fontColor=ffffff&descSize=18&fontAlignY=38&descAlignY=58&animation=fadeIn"/>

<p align="justify">Este proyecto, llamado <b>archivo de empleados</b>, fue desarrollado en <b>PSeInt</b> como un ejercicio práctico para fortalecer la lógica de programación mediante la creación de un sistema de gestión de empleados desde la consola. El programa cuenta con un menú principal de ocho opciones que permite <b>registrar, editar, eliminar, buscar, listar y consultar los detalles de los empleados, además de mostrar estadísticas generales</b>. Cada empleado almacena información como el identificador, nombre, documento, cargo, departamento, salario, fecha de ingreso y estado. Para gestionar los registros, se utilizan ocho arreglos con una capacidad definida de <b>100 posiciones por arreglo</b>. Durante su desarrollo se aplicaron conceptos fundamentales de programación, como variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, además de procesos para buscar, modificar, eliminar y organizar registros. Los datos se mantienen en memoria durante la ejecución del programa, por lo que no se guardan automáticamente en un archivo permanente al finalizar la ejecución.</p>

<h2 align="center">⚙️ Funcionamiento del menú principal</h2>

### ➕ Registrar empleado

<p align="justify">La opción <b>1) registrar empleado</b> permite incorporar un nuevo empleado al sistema. Al comenzar el registro, el programa asigna automáticamente un identificador utilizando la variable <b>siguienteID</b>, cuyo valor inicial es <b>1</b>. Este identificador se almacena en el arreglo <b>id</b> en la posición correspondiente al siguiente registro disponible. Posteriormente, la variable <b>siguienteID</b> aumenta en uno y el programa muestra el ID asignado. A continuación, solicita el <b>nombre del empleado, documento, cargo, departamento, salario, fecha de ingreso y estado</b>, almacenando cada dato en su respectivo arreglo. Una vez introducida toda la información, incrementa la variable <b>totalEmpleados</b> en uno y muestra el mensaje <b>"empleado registrado correctamente."</b>. La asignación automática permite identificar a cada empleado mediante un ID independiente de la posición que ocupa en los arreglos. Sin embargo, el código actual no comprueba si se ha alcanzado la capacidad máxima de 100 posiciones antes de registrar un nuevo empleado.</p>

### ✏️ Editar empleado

<p align="justify">La opción <b>2) editar empleado</b> permite modificar la información de un empleado previamente registrado. Primero, el programa comprueba si la variable <b>totalEmpleados</b> es igual a <b>0</b>. Si no existen empleados registrados, muestra el mensaje <b>"no hay empleados registrados."</b>. En caso contrario, presenta los datos almacenados de todos los empleados, incluyendo su ID, nombre, documento, cargo, departamento, salario, fecha de ingreso y estado. Después, solicita el ID del empleado que se desea editar y almacena el valor introducido en la variable <b>idBuscar</b>. El programa inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b> y utiliza un ciclo <b>para</b> para recorrer los registros y comparar cada identificador con el ID solicitado. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>Verdadero</b> y solicita nuevamente todos los datos del empleado, actualizando directamente los valores almacenados en sus respectivos arreglos. Finalmente, muestra el mensaje <b>"empleado editado correctamente."</b>. Si el recorrido termina sin encontrar el ID solicitado, presenta el mensaje <b>"no se encontró un empleado con ese id."</b>. El identificador del empleado se conserva durante la edición, ya que esta operación únicamente modifica los demás datos almacenados.</p>

### 🗑️ Eliminar empleado

<p align="justify">La opción <b>3) eliminar empleado</b> permite eliminar un empleado mediante su identificador. Antes de comenzar, el programa comprueba si existen empleados registrados utilizando la variable <b>totalEmpleados</b>. Si no hay registros, muestra el mensaje <b>"no hay empleados registrados."</b>. Si existen empleados, presenta sus datos y solicita el ID del registro que se desea eliminar. A continuación, inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b> y recorre los arreglos para localizar el identificador seleccionado. Cuando encuentra una coincidencia, cambia la variable a <b>Verdadero</b>. Si el empleado no ocupa la última posición registrada, utiliza un ciclo <b>para</b> controlado por la variable <b>j</b>, desde la posición del empleado eliminado hasta <b>totalEmpleados - 1</b>. Durante este recorrido, copia los datos de la posición siguiente sobre la posición actual en los arreglos <b>id, empleado, documento, cargo, departamento, salario, fechaIngreso y estado</b>. De esta manera, los registros posteriores se desplazan una posición hacia atrás. Después, disminuye la variable <b>totalEmpleados</b> en uno y muestra el mensaje <b>"empleado eliminado correctamente."</b>. Si no encuentra el ID solicitado, presenta el mensaje <b>"no se encontró un empleado con ese id."</b>. Los identificadores de los empleados restantes se conservan, aunque sus posiciones dentro de los arreglos puedan cambiar.</p>

### 🔎 Buscar empleado

<p align="justify">La opción <b>4) buscar empleado</b> permite localizar un empleado registrado utilizando su identificador. Primero, el programa comprueba si existen empleados almacenados. Si la variable <b>totalEmpleados</b> es igual a <b>0</b>, muestra el mensaje <b>"no hay empleados registrados."</b>. En caso contrario, solicita el ID del empleado que se desea buscar y almacena el valor en la variable <b>idBuscar</b>. A continuación, inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b> y utiliza un ciclo <b>para</b> para recorrer los registros desde la primera posición hasta <b>totalEmpleados</b>. En cada repetición, compara el identificador almacenado en <b>id[i]</b> con el valor introducido por el usuario. Cuando encuentra una coincidencia, cambia la variable <b>encontrado</b> a <b>Verdadero</b>, muestra el mensaje <b>"datos encontrados"</b> y presenta el ID, nombre, documento, cargo, departamento, salario, fecha de ingreso y estado del empleado. Si finaliza el recorrido sin encontrar coincidencias, muestra el mensaje <b>"no se encontró un empleado con ese id."</b>. Esta función permite consultar rápidamente los datos de un empleado sin necesidad de mostrar todos los registros.</p>

### 📋 Listar empleados

<p align="justify">La opción <b>5) listar empleados</b> permite visualizar todos los empleados registrados en el sistema. Antes de mostrar la información, el programa comprueba si la variable <b>totalEmpleados</b> es igual a <b>0</b>. Si no existen registros, presenta el mensaje <b>"no hay empleados registrados."</b>. Si hay empleados disponibles, muestra el encabezado <b>"datos registrados"</b> y utiliza un ciclo <b>para</b> para recorrer los arreglos desde la primera posición hasta el número total de empleados registrados. Durante cada repetición, presenta el identificador, nombre, documento, cargo, departamento, salario, fecha de ingreso y estado del empleado, separando los datos mediante el símbolo <b>|</b>. Esta función permite consultar de forma general todos los registros almacenados en memoria y facilita la revisión de la información sin tener que buscar cada empleado individualmente.</p>

### 📄 Ver detalles del empleado

<p align="justify">La opción <b>6) ver detalles del empleado</b> permite consultar la información completa de un empleado específico. Primero, el programa comprueba si existen empleados registrados. Si no hay registros, muestra el mensaje <b>"no hay empleados registrados."</b>. En caso contrario, solicita el ID del empleado que se desea consultar y almacena el valor en <b>idBuscar</b>. Después, inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b> y recorre los registros mediante un ciclo <b>para</b>, comparando los identificadores almacenados con el solicitado. Cuando encuentra una coincidencia, establece <b>encontrado</b> en <b>Verdadero</b> y muestra el encabezado <b>"detalles del empleado"</b>. A continuación, presenta cada dato en una línea independiente: <b>ID, empleado, documento, cargo, departamento, salario, fecha de ingreso y estado</b>. Si termina el recorrido sin encontrar el identificador, muestra el mensaje <b>"no se encontró un empleado con ese id."</b>. Esta opción permite consultar los datos individuales de un empleado de manera organizada y detallada.</p>

### 📊 Mostrar estadísticas

<p align="justify">La opción <b>7) mostrar estadísticas</b> permite consultar un resumen de los empleados registrados, clasificándolos según su estado. Primero, el programa comprueba si la variable <b>totalEmpleados</b> es igual a <b>0</b>. Si no existen empleados registrados, muestra el mensaje <b>"no hay empleados registrados."</b>. En caso contrario, inicializa las variables <b>totalActivos</b> y <b>totalInactivos</b> en cero. Después, utiliza un ciclo <b>para</b> para recorrer los registros y comprobar el contenido del arreglo <b>estado</b>. Si el valor de <b>estado[i]</b> es exactamente igual a <b>"activo"</b>, incrementa <b>totalActivos</b> en uno. En caso contrario, incrementa <b>totalInactivos</b> en uno. Al finalizar el recorrido, muestra el encabezado <b>"estadistica general"</b> y presenta el total de empleados registrados, la cantidad de empleados activos y la cantidad de empleados inactivos. Esta función permite obtener una visión general de la distribución de los empleados según su estado. La clasificación depende de que el valor almacenado coincida exactamente con la palabra <b>"activo"</b>; cualquier otro valor se contabiliza como inactivo.</p>

### 🚪 Salir del menú principal

<p align="justify">La opción <b>8) salir</b> permite finalizar la ejecución del programa. Cuando el usuario selecciona esta opción, la estructura <b>segun</b> ejecuta el bloque correspondiente y muestra el mensaje <b>"gracias por utilizar archivo de empleados."</b>. El menú principal se encuentra dentro de una estructura repetitiva <b>repetir ... hasta que</b>, cuya condición final es <b>opcion = 8</b>. Por lo tanto, cuando el usuario selecciona la opción 8, se cumple la condición de salida y finaliza el ciclo del menú principal. Las opciones del 1 al 7 permiten realizar las operaciones de gestión de empleados y consultar sus estadísticas antes de terminar la ejecución.</p>

<h2 align="center">🧠 Temas aplicados en el proyecto</h2>

### 📦 Variables

<p align="justify">En este proyecto se utilizan variables para controlar el menú principal, almacenar la cantidad de empleados registrados, asignar identificadores, localizar registros, recorrer los arreglos y comprobar si se encontró un empleado. También se utilizan variables para almacenar temporalmente los datos introducidos por el usuario y contadores para calcular las estadísticas de empleados activos e inactivos. Cada variable cumple una función específica dentro de las operaciones de gestión de empleados.</p>

🔢 **Opcion:** Almacena la opción seleccionada por el usuario en el menú principal.

📊 **TotalEmpleados:** Almacena la cantidad actual de empleados registrados y determina cuántas posiciones de los arreglos deben recorrerse.

🆔 **SiguienteID:** Controla la asignación automática de identificadores. Comienza en 1 y aumenta después de asignar cada nuevo ID.

🔎 **IdBuscar:** Almacena el identificador introducido por el usuario para buscar, editar, eliminar o consultar un empleado.

🔄 **I:** Funciona como contador en los ciclos `Para` utilizados para recorrer los registros y localizar empleados.

🔁 **J:** Controla el ciclo utilizado para desplazar los datos de los empleados posteriores durante la eliminación de un registro.

✅ **Encontrado:** Variable lógica que indica si se localizó un empleado con el identificador solicitado. Comienza en `Falso` y cambia a `Verdadero` cuando se encuentra una coincidencia.

🆔 **Id:** Arreglo que almacena los identificadores de los empleados registrados.

👤 **Empleado:** Variable utilizada como arreglo para almacenar los nombres de los empleados.

🪪 **Documento:** Variable utilizada como arreglo para almacenar los documentos de identificación.

💼 **Cargo:** Variable utilizada como arreglo para almacenar los cargos de los empleados.

🏢 **Departamento:** Variable utilizada como arreglo para almacenar los departamentos correspondientes.

💰 **Salario:** Variable utilizada como arreglo para almacenar los salarios de los empleados.

📅 **FechaIngreso:** Variable utilizada como arreglo para almacenar las fechas de ingreso.

📌 **Estado:** Variable utilizada como arreglo para almacenar el estado de cada empleado.

📈 **TotalActivos:** Contador que acumula la cantidad de empleados cuyo estado es exactamente igual a `"activo"`.

📉 **TotalInactivos:** Contador que acumula los empleados cuyo estado es diferente de `"activo"`.

### 🗃️ Arreglos

<p align="justify">En este proyecto se utilizan ocho arreglos relacionados entre sí para almacenar los datos de los empleados. Cada arreglo está definido con una capacidad de <b>100 posiciones</b> y utiliza el mismo índice para representar la información correspondiente a una misma persona. Por ejemplo, los datos del empleado ubicado en la posición <b>1</b> se encuentran distribuidos entre <b>id[1], empleado[1], documento[1], cargo[1], departamento[1], salario[1], fechaIngreso[1] y estado[1]</b>. Esta organización permite recorrer, buscar, modificar, mostrar y eliminar registros de manera ordenada. La variable <b>totalEmpleados</b> indica cuántas posiciones contienen registros activos durante la ejecución del programa.</p>

🆔 **Id[100]:** Almacena los identificadores numéricos asignados a los empleados.

👤 **Empleado[100]:** Almacena los nombres de los empleados registrados.

🪪 **Documento[100]:** Almacena los documentos de identificación de los empleados.

💼 **Cargo[100]:** Almacena los cargos desempeñados por los empleados.

🏢 **Departamento[100]:** Almacena los departamentos a los que pertenecen los empleados.

💰 **Salario[100]:** Almacena los salarios de los empleados utilizando valores de tipo real.

📅 **FechaIngreso[100]:** Almacena las fechas de ingreso de los empleados como datos de tipo carácter.

📌 **Estado[100]:** Almacena los estados de los empleados, como activo o inactivo.

### 🔀 Estructuras condicionales

<p align="justify">En este proyecto se utilizan las estructuras <b>si</b> y <b>sino</b> para comprobar si existen empleados registrados antes de ejecutar determinadas operaciones, comparar los identificadores introducidos con los almacenados, determinar si se encontró un empleado y decidir cómo contabilizar los estados durante el cálculo de estadísticas. Estas condiciones permiten que el programa responda de manera diferente según el estado de los registros y el resultado de cada operación. Por ejemplo, la condición <b>totalEmpleados = 0</b> permite detectar cuándo no hay empleados registrados, mientras que <b>id[i] = idBuscar</b> permite localizar al empleado solicitado. En las estadísticas, la condición <b>estado[i] = "activo"</b> determina si un empleado se suma al contador de activos o al de inactivos.</p>

### 🔄 Estructuras repetitivas

<p align="justify">En este proyecto se utilizan los ciclos <b>para</b> y <b>repetir ... hasta que</b> para controlar las operaciones y recorrer los registros almacenados. Los ciclos <b>para</b> permiten mostrar los empleados, buscar identificadores, modificar datos, consultar información detallada y calcular estadísticas. Durante la eliminación, también se utiliza un ciclo <b>para</b> controlado por la variable <b>j</b> para desplazar los datos posteriores una posición hacia atrás en todos los arreglos. Por otro lado, el ciclo <b>repetir ... hasta que</b> mantiene activo el menú principal para que el usuario pueda seleccionar distintas operaciones. La ejecución del menú finaliza cuando la variable <b>opcion</b> toma el valor <b>8</b>.</p>

### 🎯 Estructura según

<p align="justify">El programa utiliza la estructura <b>segun</b> para evaluar el valor almacenado en la variable <b>opcion</b> y ejecutar el bloque de instrucciones correspondiente. Cada caso representa una funcionalidad del sistema: <b>registrar empleado, editar empleado, eliminar empleado, buscar empleado, listar empleados, ver detalles del empleado, mostrar estadísticas y salir</b>. Además, se utiliza el bloque <b>de otro modo</b> para mostrar el mensaje <b>"opcion no valida."</b> cuando el valor introducido no coincide con ninguna de las opciones definidas. Esta estructura permite organizar las distintas funcionalidades del programa dentro de un único menú principal.</p>

### 🔢 Dimensionamiento de arreglos

<p align="justify">El programa utiliza la instrucción <b>dimension</b> para definir la capacidad de los ocho arreglos que almacenan la información de los empleados. Cada arreglo dispone de <b>100 posiciones</b>, de modo que la estructura está preparada para almacenar hasta 100 registros si se respeta su capacidad definida. La cantidad de empleados registrados se controla mediante la variable <b>totalEmpleados</b>, que comienza en cero y aumenta después de cada registro. Las operaciones recorren las posiciones comprendidas entre <b>1</b> y <b>totalEmpleados</b>. Sin embargo, el código actual no incorpora una comprobación que impida superar las 100 posiciones, por lo que la capacidad definida no está protegida mediante una validación de registro.</p>

### 🔄 Reorganización de registros

<p align="justify">Cuando se elimina un empleado, el programa utiliza un ciclo <b>para</b> que comienza en la posición del registro seleccionado y llega hasta <b>totalEmpleados - 1</b>. En cada repetición, los datos de la posición siguiente se copian sobre la posición actual en los ocho arreglos: <b>id, empleado, documento, cargo, departamento, salario, fechaIngreso y estado</b>. De esta manera, los empleados posteriores ocupan las posiciones anteriores sin dejar espacios vacíos entre los registros activos. Después del desplazamiento, la variable <b>totalEmpleados</b> disminuye en uno. Los identificadores originales no se modifican durante este proceso, ya que cada ID se almacena como un dato independiente de la posición que ocupa el empleado en los arreglos.</p>

<h2 align="center">¿Cómo se implementaron las operaciones CRUD en el proyecto?</h2>

<p align="justify">Las operaciones <b>CRUD</b> se implementaron mediante las opciones del menú principal para gestionar los registros de los empleados. La operación <b>crear (Create)</b> corresponde a la opción <b>registrar empleado</b>, donde se asigna un identificador y se introducen los datos de un nuevo registro. La operación <b>leer (Read)</b> se realiza mediante las opciones <b>buscar empleado, listar empleados y ver detalles del empleado</b>, que permiten consultar los registros almacenados. La operación <b>actualizar (Update)</b> corresponde a <b>editar empleado</b>, donde se localiza un empleado mediante su ID y se modifican sus datos. Finalmente, la operación <b>eliminar (Delete)</b> corresponde a <b>eliminar empleado</b>, que elimina el registro seleccionado y desplaza los datos posteriores para mantener organizados los arreglos. Estas operaciones utilizan variables, arreglos, estructuras condicionales y ciclos repetitivos para administrar la información almacenada temporalmente durante la ejecución del programa.</p>

<h2 align="center">Diagrama de flujo del proyecto</h2>

<img src="./archivo_de_empleados.png" alt="Diagrama de flujo de archivo de empleados" width="100%">

<h2 align="center">🛡️ Validaciones del programa</h2>

### 📭 No existen empleados registrados

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar, listar, ver detalles y mostrar estadísticas</b>. El programa comprueba si la variable <b>totalEmpleados</b> es igual a <b>0</b>. Si no existen registros, muestra el mensaje <b>"no hay empleados registrados."</b> y no ejecuta el resto de la operación seleccionada. Esta comprobación evita realizar búsquedas, modificaciones, eliminaciones o consultas sobre registros cuando la lista de empleados está vacía.</p>

### 🔎 Empleado no encontrado

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar y ver detalles del empleado</b>. El programa inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b> y recorre los registros para comparar el identificador de cada empleado con el valor almacenado en <b>idBuscar</b>. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>Verdadero</b> y ejecuta la operación correspondiente. Si finaliza el recorrido sin encontrar el ID solicitado, muestra el mensaje <b>"no se encontró un empleado con ese id."</b>. Esta comprobación permite informar al usuario cuando el identificador introducido no corresponde a ninguno de los empleados registrados.</p>

### ⚠️ Opción no válida

<p align="justify">Esta comprobación se encuentra en el bloque <b>de otro modo</b> de la estructura <b>segun</b>. Cuando el usuario introduce un valor que no coincide con las opciones definidas del <b>1</b> al <b>8</b>, el programa muestra el mensaje <b>"opcion no valida."</b>. Esta respuesta informa que la selección introducida no corresponde a ninguna de las operaciones disponibles en el menú principal.</p>

### 📌 Clasificación de empleados por estado

<p align="justify">Esta comprobación se utiliza en la opción <b>7) mostrar estadísticas</b>. El programa recorre los empleados registrados y compara el contenido de cada posición del arreglo <b>estado</b> con el texto <b>"activo"</b>. Si ambos valores coinciden exactamente, incrementa el contador <b>totalActivos</b>; en caso contrario, incrementa <b>totalInactivos</b>. Esta clasificación permite calcular las cantidades mostradas en las estadísticas. Sin embargo, el código actual no verifica que el usuario introduzca únicamente los estados <b>"activo"</b> o <b>"inactivo"</b>, por lo que cualquier otro valor se contabiliza como inactivo.</p>

### ⚠️ Capacidad de los arreglos

<p align="justify">Los arreglos del programa están dimensionados para <b>100 posiciones</b>. Sin embargo, en el código actual no existe una condición que compruebe si <b>totalEmpleados</b> ha alcanzado el límite antes de registrar un nuevo empleado. Por tanto, aunque la capacidad definida es de 100 posiciones, el programa no impide explícitamente que se intente almacenar un registro adicional. Esta característica corresponde al funcionamiento actual del código y no debe confundirse con una validación de capacidad máxima ya implementada.</p>

<h2 align="center">🎯 Objetivo del proyecto</h2>

<p align="justify">El objetivo principal de este proyecto es fortalecer la <b>lógica de programación</b> mediante el desarrollo de un sistema de gestión de empleados en <b>PSeInt</b>. A través de su construcción se busca aplicar los conocimientos adquiridos sobre variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, integrándolos para resolver un problema de manera organizada. Además, el proyecto permite comprender cómo registrar, consultar, modificar y eliminar información, asignar identificadores automáticamente, organizar los registros después de una eliminación y obtener estadísticas a partir de los datos almacenados. De esta manera, constituye una base para comprender el funcionamiento de los sistemas de gestión de información y desarrollar aplicaciones más completas utilizando otros lenguajes y tecnologías.</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=110&section=footer&text=%C2%A9%202026%20%7C%20L%C3%B3gica%20de%20programaci%C3%B3n%20hecha%20en%20PSeInt%20%7C%20Archivo%20de%20empleados&fontSize=14&fontColor=FFFFFF&fontAlignY=87.5"/>