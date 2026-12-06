"
I am an abstract diagram element representing a DEMO transaction.
I manage the basic rendering logic and attached shape components for creating the underlying Roassal shape of transaction nodes.
"
Class {
	#name : 'OPDemoTransactionShape',
	#superclass : 'OPDemoElementShape',
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'rendering' }
OPDemoTransactionShape >> addTransactionDetailsTo: aCanvas [

	aCanvas
		add: label;
		add: square
]

{ #category : 'accessing' }
OPDemoTransactionShape >> attachedShapes [

	^ super attachedShapes , {
		  label.
		  square }
]

{ #category : 'rendering' }
OPDemoTransactionShape >> attachedSquare [
	^ square 
]

{ #category : 'rendering' }
OPDemoTransactionShape >> detailsOffset [

	^ 0 @ 0
]

{ #category : 'rendering' }
OPDemoTransactionShape >> renderBasicShape [

	^ RSCircle new
		  size: 70;
		  color: self shapeFillColor;
		  border: (RSBorder new
				   color: Color black;
				   width: 1.5;
				   yourself);
		  yourself
]

{ #category : 'rendering' }
OPDemoTransactionShape >> renderShapeDetails [

	super renderShapeDetails.
	label := self newTransactionLabelSized: 17 offset: self detailsOffset.
	square := self newTransactionDiamondSized: 50 borderColor: self squareBorderColor offset: self detailsOffset.
	self addTransactionDetailsTo: self canvas
]

{ #category : 'rendering' }
OPDemoTransactionShape >> shapeFillColor [

	^ Color white
]

{ #category : 'rendering' }
OPDemoTransactionShape >> squareBorderColor [

	^ Color red
]

{ #category : 'rendering' }
OPDemoTransactionShape >> updateRenderFromModel [

	label text: self modelElement name.
	square borderColor: self modelElement typeColor .
	"square borderColor: (self modelElement isFinal
			 ifTrue: [ Color black ]
			 ifFalse: [ Color transparent ])."
	super updateRenderFromModel.
	roassalShape signalUpdate
]
