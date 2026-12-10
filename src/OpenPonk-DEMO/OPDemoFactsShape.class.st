"
I am a diagram element representing a DEMO Fact Bank.
I manage the rendering of basic geometric shapes, multiple squares, and attached elements for creating its underlying Roassal shape.
"
Class {
	#name : 'OPDemoFactsShape',
	#superclass : 'OPDemoElementShape',
	#instVars : [
		'multipleSquare',
		'label_second'
	],
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'accessing' }
OPDemoFactsShape >> attachedCircle [
	^ multipleSquare 
]

{ #category : 'accessing' }
OPDemoFactsShape >> attachedShapes [

	^ super attachedShapes , {
		  label.
		  square.
		  label_second.
		  multipleSquare }
]

{ #category : 'accessing' }
OPDemoFactsShape >> attachedSquare [
	^ square 
]

{ #category : 'rendering' }
OPDemoFactsShape >> labelSecond [
	^ label_second 
]

{ #category : 'rendering' }
OPDemoFactsShape >> renderBasicShape [

	^ RSCircle new
		  size: 40;
		  color: self shapeFillColor;
		  border: (RSBorder new
				   color: self shapeBorderColor;
				   width: 1.5;
				   yourself);
		  yourself
]

{ #category : 'rendering' }
OPDemoFactsShape >> renderShapeDetails [

	super renderShapeDetails.
	label_second := RSLabel new
		                color: self diagramTheme textColor;
		                height: 11;
		                model: self;
		                yourself.
	self stickShape: label_second offset: -6 @ -30.
	label := self newTransactionLabelSized: nil offset: -8 @ 0.
	square := self newTransactionDiamondSized: 28 borderColor: self shapeBorderColor offset: -8 @ 0.
	multipleSquare := self newTransactionCircleSized: 40 color: self shapeFillColor offset: -8 @ 0.
	self canvas
		add: multipleSquare;
		add: square;
		add: label;
		add: label_second
]

{ #category : 'rendering' }
OPDemoFactsShape >> shapeFillColor [

	^ self diagramTheme secondarySurfaceColor
]

{ #category : 'rendering' }
OPDemoFactsShape >> updateRenderFromModel [

	label text: self modelElement name.
	label_second text: self modelElement labelFacts.
	super updateRenderFromModel.
	roassalShape signalUpdate
]

{ #category : 'rendering' }
OPDemoFactsShape >> updateShapeColorsFromTheme [

	super updateShapeColorsFromTheme.
	self roassalShape color: self shapeFillColor.
	multipleSquare
		color: self shapeFillColor;
		borderColor: self shapeBorderColor.
	square borderColor: self shapeBorderColor.
	label color: self diagramTheme textColor.
	label_second color: self diagramTheme textColor
]
