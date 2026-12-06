"
I am a diagram element representing a DEMO standard composite transaction.
I manage the rendering details and basic geometry of its underlying Roassal shape.
"
Class {
	#name : 'OPDemoStandardCompositeTransactionShape',
	#superclass : 'OPDemoTransactionShape',
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'rendering' }
OPDemoStandardCompositeTransactionShape >> shapeFillColor [

	^ Color gray
]

{ #category : 'rendering' }
OPDemoStandardCompositeTransactionShape >> squareBorderColor [

	^ Color black
]
