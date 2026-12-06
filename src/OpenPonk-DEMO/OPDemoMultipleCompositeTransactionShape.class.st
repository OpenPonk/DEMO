"
I am a diagram element representing a DEMO multiple composite transaction.
I manage the rendering details of its underlying Roassal shape, including its multiple square indicator and attached shapes.
"
Class {
	#name : 'OPDemoMultipleCompositeTransactionShape',
	#superclass : 'OPDemoMultipleTransactionShape',
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'rendering' }
OPDemoMultipleCompositeTransactionShape >> shapeFillColor [

	^ Color gray
]

{ #category : 'rendering' }
OPDemoMultipleCompositeTransactionShape >> squareBorderColor [

	^ Color black
]
