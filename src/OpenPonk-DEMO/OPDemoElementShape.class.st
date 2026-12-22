"
I am an abstract diagram element (node) representing a DEMO element.
I define the base rules for displaying elements, creating the underlying Roassal shape, labels, and bounding boxes.
"
Class {
	#name : 'OPDemoElementShape',
	#superclass : 'OPBoundNode',
	#instVars : [
		'label',
		'square'
	],
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'rendering' }
OPDemoElementShape >> labelFirst [
	^ label
]

{ #category : 'rendering' }
OPDemoElementShape >> newTransactionCircleSized: aSize color: aColor offset: aPoint [

	| newCircle |
	newCircle := RSCircle new
		             size: aSize;
		             color: aColor;
		             model: self;
		             borderColor: self shapeBorderColor;
		             borderWidth: 1.5;
		             rotateByDegrees: 45;
		             yourself.
	self stickShape: newCircle offset: aPoint.
	^ newCircle
]

{ #category : 'rendering' }
OPDemoElementShape >> newTransactionDiamondSized: aSize borderColor: aColor offset: aPoint [

	| newDiamond |
	newDiamond := RSBox new
		              size: aSize;
		              color: Color transparent;
		              model: self;
		              borderColor: aColor;
		              borderWidth: 1.5;
		              rotateByDegrees: 45;
		              yourself.
	self stickShape: newDiamond offset: aPoint.
	^ newDiamond
]

{ #category : 'rendering' }
OPDemoElementShape >> newTransactionLabelSized: aFontSizeOrNil offset: aPoint [

	| newLabel |
	newLabel := RSLabel new
		            color: self diagramTheme textColor;
		            bold;
		            height: 11;
		            model: self;
		            yourself.
	aFontSizeOrNil ifNotNil: [ :fontSize | newLabel fontSize: fontSize ].
	self stickShape: newLabel offset: aPoint.
	^ newLabel
]

{ #category : 'interactions' }
OPDemoElementShape >> selectableInteraction [

	^ OPRSSelectable highlightBorderColorBlue
]

{ #category : 'rendering' }
OPDemoElementShape >> shapeBorderColor [

	^ self diagramTheme inkColor
]

{ #category : 'rendering' }
OPDemoElementShape >> stickShape: aShape offset: aPoint [

	RSLocation new
		offset: aPoint;
		stick: aShape on: self roassalShape
]

{ #category : 'rendering' }
OPDemoElementShape >> updateBorderColorFromTheme [

	self roassalShape borderColor: self shapeBorderColor
]

{ #category : 'rendering' }
OPDemoElementShape >> updateMultilineLabel: aComposite withText: anObject fontSize: anInteger bold: aBoolean [

	| rawString textLines |
	aComposite children copy do: [ :each | aComposite removeShape: each ].
	rawString := anObject ifNil: [ '' ] ifNotNil: [ :object | object asString ].
	textLines := rawString lines.
	textLines ifEmpty: [ textLines := #( '' ) ].
	aComposite addAll: (textLines collect: [ :eachLine |
				 | lineLabel |
				 lineLabel := RSLabel new
					              text: eachLine;
					              color: self diagramTheme textColor;
					              fontSize: anInteger;
					              yourself.
				 aBoolean ifTrue: [ lineLabel bold ].
				 lineLabel ]).
	RSVerticalLineLayout new
		alignCenter;
		verticalGap: 2;
		on: aComposite children.
	aComposite adjustToChildren
]

{ #category : 'rendering' }
OPDemoElementShape >> updateOwnRenderFromTheme [

	self updateShapeColorsFromTheme.
	super updateOwnRenderFromTheme
]

{ #category : 'rendering' }
OPDemoElementShape >> updateShapeColorsFromTheme [

	self updateBorderColorFromTheme
]
