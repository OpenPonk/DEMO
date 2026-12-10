"
Abstract shape for DEMO multiple-transaction elements rendering an additional offset background circle behind the transaction diamond and label.
"
Class {
	#name : 'OPDemoMultipleTransactionShape',
	#superclass : 'OPDemoTransactionShape',
	#instVars : [
		'multipleSquare'
	],
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'rendering' }
OPDemoMultipleTransactionShape >> addTransactionDetailsTo: aCanvas [

	multipleSquare := self newTransactionCircleSized: 70 color: self shapeFillColor offset: self detailsOffset.
	aCanvas
		add: multipleSquare;
		add: square;
		add: label
]

{ #category : 'accessing' }
OPDemoMultipleTransactionShape >> attachedCircle [

	^ multipleSquare
]

{ #category : 'accessing' }
OPDemoMultipleTransactionShape >> attachedShapes [

	^ super attachedShapes , { multipleSquare }
]

{ #category : 'rendering' }
OPDemoMultipleTransactionShape >> detailsOffset [

	^ -10 @ 0
]

{ #category : 'rendering' }
OPDemoMultipleTransactionShape >> updateShapeColorsFromTheme [

	super updateShapeColorsFromTheme.
	multipleSquare
		color: self shapeFillColor;
		borderColor: self shapeBorderColor
]
