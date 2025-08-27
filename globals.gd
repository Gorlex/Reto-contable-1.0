extends Node

var questions = [
	{
		"text": "Desde el punto de vista tributario, los ingresos pueden realizarse o no realizarse; un tipo de ingresos sobre el cual se establecen diferencias son los ingresos por dividendos o participaciones en utilidades, las cuales corresponden a sus socios o accionistas personas naturales. En este caso, el ingreso para el socio o accionista se considera realizado, para efectos tributarios, en el periodo en que se:",
		"options": [
			"Reciban efectivamente",
			"Decrete la distribución",
			"Generen las utilidades de la empresa",
			"Distribuyan respecto a la renta no gravada"
		],
		"correct": 1
	},
	
	{
		"text": "Usted es el auditor financiero de una empresa familiar y el gerente le ofrece un viaje de turismo al exterior, durante 5 días, con todos los gastos pagos e incluso extensivo a su cónyuge y dos hijos, un mes antes de la presentación de su informe final
		De acuerdo con las normas colombianas, en especial el Decreto 0302 de 2015 incluido en el Decreto Único Reglamentario 2420 del mismo año, en cuanto a los principios éticos del contador público, es evidente una amenaza al principio de:",
		"options": [
			"Integridad",
			"Confidencialidad",
			"Objetividad",
			"Competencia"
		],
		"correct": 2
	},
	{
		"text": "En su proceso de registro de las operaciones celebradas por la organización, el sistema de contabilidad debe distinguir los conceptos que generan responsabilidades de carácter tributario para cumplir satisfactoriamente las disposiciones legales respectivas. Según la anterior definición, el impuesto a las ventas (IVA) representa para la empresa vendedora, en una prestación de un servicio cuyo precio es $100 c/u con IVA de la tarifa general, un:", 
		"options": [
			"Mayor valor del gasto",
			"Ingreso",
			"Mayor valor del activo",
			"Pasivo"
		],
		"correct": 3
	},
	
	{
		"text": "Una empresa tiene que facturar $2.500.000 para estar en equilibrio. Incurre en $1.000.000 por concepto de costos fijos totales y en $300 por costos variables unitarios. Su precio de venta unitario es $500. El gerente general de la empresa desea incrementar sus ingresos por ventas en $500.000 por encima del punto de equilibrio. 
				Si la empresa logra el incremento de ingresos por ventas esperado, la utilidad operacional de la empresa es:", 
		"options": [
			"$3.000.000",
			"$500.000", 
 			"$300.000",
			"$200.000",
		],
		"correct": 3
	},
	
	{
		"text": "Una empresa tiene activos fijos por valor de $120.000.000 que le representaron un índice de rotación de activos fijos (Ingresos ventas / Activos fijos) de 72 días. La gerencia solicita que para el próximo periodo el nivel de ventas se incremente en 50% y el índice de rotación de activos fijos sea de 60 días (año comercial de 360 dìas). 
				Por consiguiente, la inversión total en activos fijos el próximo periodo debe ser de:", 
		"options": [
			"$144.000.000",
			"$150.000.000", 
 			"$180.000.000",
			"$204.000.000",
		],
		"correct": 1
	},
	
	{
		"text": "Para financiar el mejoramiento tecnológico de la planta de producción una empresa obtiene un préstamo de $80.000.000. a un plazo de 5 años y una tasa de interés del 20% anual, para pagar en amortizaciones fijas de capital anuales. 
Simultáneamente con los abonos a capital paga los intereses también anuales. La cuota total de intereses y capital que debe pagar la empresa en el año 4 es de:", 
		"options": [
			"$28.800.000",
			"$25.600.000", 
 			"$22.400.000",
			"$19.200.000",
		],
		"correct": 2
	},
	
	{
		"text": "Una empresa posee la siguiente información: Costo total de producción: $10.000.000; Inventario inicial de productos terminados: $5.000.000. Inventario final de productos terminados: $7.000.000. Si los ingresos por ventas corresponden a $10.000.000 y los gastos operacionales a $1.000.000, entonces la utilidad operacional de la empresa es", 
		"options": [
			"$1.000.000",
			"$2.000.000", 
 			"$3.000.000",
			"$4.000.000",
		],
		"correct": 0
	},
	
	{
		"text": "Uno de los conceptos que afecta el resultado de las operaciones es la depreciación. Si una máquina cuesta $30.000.000 y produce 20.000 unidades, el valor de su depreciación por el método de unidades por producir después de fabricar 1.000 unidades sería:",
		 "options": [
			"$1.200.000",
			"$1.500.000", 
 			"$1.050.000",
			"$1.400.000",
		],
		"correct": 1
	}
	
	
]
var is_game_over := false
var current_question_index := 0

func next_question_data() -> Dictionary:
	if current_question_index >= questions.size():
		current_question_index = 0
	var q = questions[current_question_index]
	current_question_index += 1
	return q


var lives := 5:
	set(value):
		lives = value
		Events.lives_updated.emit(value)
		if lives <= 0 and not is_game_over:
			is_game_over = true
			Events.game_over.emit()

var score := 0:
	set(value):
		score = value
		Events.score_updated.emit(value)

var question := "":
	set(value):
		question = value
		Events.question_updated.emit(value)

func _ready() -> void:
	randomize()
