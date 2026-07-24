Algoritmo archivo_de_empleados
	Definir opcion, totalEmpleados Como Entero
	Definir i, j Como Entero
	Definir idBuscar Como Entero
	Definir siguienteID Como Entero
	Definir encontrado Como Logico
	Definir id Como Entero
	Definir empleado Como Caracter
	Definir documento Como Caracter
	Definir cargo Como Caracter
	Definir departamento Como Caracter
	Definir salario Como Real
	Definir fechaIngreso Como Caracter
	Definir estado Como Caracter
	Dimension id[100]
	Dimension empleado[100]
	Dimension documento[100]
	Dimension cargo[100]
	Dimension departamento[100]
	Dimension salario[100]
	Dimension fechaIngreso[100]
	Dimension estado[100]
	totalEmpleados <- 0
	siguienteID <- 1
	//-----------------------------------------//
	//--|menu_principal_archivo_de_empleados|--//
	//-----------------------------------------//
	Repetir
		Escribir "menu principal archivo de empleados"
		Escribir "1) registrar empleado"
		Escribir "2) editar empleado"
		Escribir "3) eliminar empleado"
		Escribir "4) buscar empleado"
		Escribir "5) listar empleados"
		Escribir "6) ver detalles del empleado"
		Escribir "7) mostrar estadisticas"
		Escribir "8) salir"
		Escribir "seleccione una opcion:"
		Leer opcion
		Segun opcion Hacer
			//------------------------//
			//--|registrar_empleado|--//
			//------------------------//
			1:
				Escribir "registrar empleado"
				id[totalEmpleados+1] <- siguienteID
				siguienteID <- siguienteID + 1
				Escribir "id asignado: ", id[totalEmpleados+1]
				Escribir "ingrese el nombre del empleado:"
				Leer empleado[totalEmpleados+1]
				Escribir "ingrese el documento:"
				Leer documento[totalEmpleados+1]
				Escribir "ingrese el cargo:"
				Leer cargo[totalEmpleados+1]
				Escribir "ingrese el departamento:"
				Leer departamento[totalEmpleados+1]
				Escribir "ingrese el salario:"
				Leer salario[totalEmpleados+1]
				Escribir "ingrese la fecha de ingreso:"
				Leer fechaIngreso[totalEmpleados+1]
				Escribir "ingrese el estado (activo/inactivo):"
				Leer estado[totalEmpleados+1]
				totalEmpleados <- totalEmpleados + 1
				Escribir "empleado registrado correctamente."
			//---------------------//
			//--|editar_empleado|--//
			//---------------------//
			2:
				Escribir "editar empleado"
				Si totalEmpleados = 0 Entonces
					Escribir "no hay empleados registrados."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalEmpleados Hacer
						Escribir id[i], " | ", empleado[i], " | ", documento[i], " | ", cargo[i], " | ", departamento[i], " | ", salario[i], " | ", fechaIngreso[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id del empleado:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalEmpleados Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "ingrese el nuevo nombre del empleado:"
							Leer empleado[i]
							Escribir "ingrese el nuevo documento:"
							Leer documento[i]
							Escribir "ingrese el nuevo cargo:"
							Leer cargo[i]
							Escribir "ingrese el nuevo departamento:"
							Leer departamento[i]
							Escribir "ingrese el nuevo salario:"
							Leer salario[i]
							Escribir "ingrese la nueva fecha de ingreso:"
							Leer fechaIngreso[i]
							Escribir "ingrese el nuevo estado:"
							Leer estado[i]
							Escribir "empleado editado correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un empleado con ese id."
					FinSi
				FinSi
			//-----------------------//
			//--|eliminar_empleado|--//
			//-----------------------//
			3:
				Escribir "eliminar empleado"
				Si totalEmpleados = 0 Entonces
					Escribir "no hay empleados registrados."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalEmpleados Hacer
						Escribir id[i], " | ", empleado[i], " | ", documento[i], " | ", cargo[i], " | ", departamento[i], " | ", salario[i], " | ", fechaIngreso[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id del empleado:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalEmpleados Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalEmpleados Entonces
								Para j <- i Hasta totalEmpleados - 1 Hacer
									id[j] <- id[j+1]
									empleado[j] <- empleado[j+1]
									documento[j] <- documento[j+1]
									cargo[j] <- cargo[j+1]
									departamento[j] <- departamento[j+1]
									salario[j] <- salario[j+1]
									fechaIngreso[j] <- fechaIngreso[j+1]
									estado[j] <- estado[j+1]
								FinPara
							FinSi
							totalEmpleados <- totalEmpleados - 1
							Escribir "empleado eliminado correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un empleado con ese id."
					FinSi
				FinSi
			//---------------------//
			//--|buscar_empleado|--//
			//---------------------//
			4:
				Escribir "buscar empleado"
				Si totalEmpleados = 0 Entonces
					Escribir "no hay empleados registrados."
				SiNo
					Escribir "ingrese el id del empleado:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalEmpleados Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "datos encontrados"
							Escribir id[i], " | ", empleado[i], " | ", documento[i], " | ", cargo[i], " | ", departamento[i], " | ", salario[i], " | ", fechaIngreso[i], " | ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un empleado con ese id."
					FinSi
				FinSi
			//----------------------//
			//--|listar_empleados|--//
			//----------------------//
			5:
				Escribir "listar empleados"
				Si totalEmpleados = 0 Entonces
					Escribir "no hay empleados registrados."
				SiNo
					Escribir "datos registrados"
					Para i <- 1 Hasta totalEmpleados Hacer
						Escribir id[i], " | ", empleado[i], " | ", documento[i], " | ", cargo[i], " | ", departamento[i], " | ", salario[i], " | ", fechaIngreso[i], " | ", estado[i]
					FinPara
				FinSi
			//---------------------------//
			//--|ver_detalles_empleado|--//
			//---------------------------//
			6:
				Escribir "ver detalles del empleado"
				Si totalEmpleados = 0 Entonces
					Escribir "no hay empleados registrados."
				SiNo
					Escribir "ingrese el id del empleado:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalEmpleados Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "detalles del empleado"
							Escribir "id: ", id[i]
							Escribir "empleado: ", empleado[i]
							Escribir "documento: ", documento[i]
							Escribir "cargo: ", cargo[i]
							Escribir "departamento: ", departamento[i]
							Escribir "salario: ", salario[i]
							Escribir "fecha de ingreso: ", fechaIngreso[i]
							Escribir "estado: ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un empleado con ese id."
					FinSi
				FinSi
			//--------------------------//
			//--|mostrar_estadisticas|--//
			//--------------------------//
			7:
				Escribir "mostrar estadisticas"
				Si totalEmpleados = 0 Entonces
					Escribir "no hay empleados registrados."
				SiNo
					totalActivos <- 0
					totalInactivos <- 0
					Para i <- 1 Hasta totalEmpleados Hacer
						Si estado[i] = "activo" Entonces
							totalActivos <- totalActivos + 1
						SiNo
							totalInactivos <- totalInactivos + 1
						FinSi
					FinPara
					Escribir "estadistica general"
					Escribir "total de empleados: ", totalEmpleados
					Escribir "empleados activos: ", totalActivos
					Escribir "empleados inactivos: ", totalInactivos
				FinSi
			//------------------------------//
			//--|salir_del_menu_principal|--//
			//------------------------------//
			8:
				Escribir "gracias por utilizar archivo de empleados."
			De Otro Modo:
				Escribir "opcion no valida."
		FinSegun
	Hasta Que opcion = 8
FinAlgoritmo