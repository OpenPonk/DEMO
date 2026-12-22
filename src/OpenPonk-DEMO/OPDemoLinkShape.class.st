"
I am an abstract diagram element (edge) representing a DEMO Link.
I manage the creation of the underlying Roassal shape for links, defining line rendering, head markers, and interactions.
"
Class {
	#name : 'OPDemoLinkShape',
	#superclass : 'OPEdge',
	#category : 'OpenPonk-DEMO-DiagramElements',
	#package : 'OpenPonk-DEMO',
	#tag : 'DiagramElements'
}

{ #category : 'initialization' }
OPDemoLinkShape >> createOwnedElementsWithoutController [

	self ownedElements ifNotEmpty: [ ^ self ].
	OPDemoLinkLabel in: self
]

{ #category : 'rendering' }
OPDemoLinkShape >> headMarker [

	^ nil
]

{ #category : 'rendering' }
OPDemoLinkShape >> isSourceActor [
	^ self source modelElement isKindOf: OPDemoActor
]

{ #category : 'rendering' }
OPDemoLinkShape >> renderBasicShape [

	| resultShape |
	resultShape := (self source = self target
		                ifTrue: [ OPRSBezier ]
		                ifFalse: [ OPRSPolyline ]) new
		               attachPoint: (RSBorderAttachPoint new offset: -10);
		               controlPointsController: OPRSDraggableCPController new;
		               addInteraction: OPRSDraggableControlPoints;
		               from: self source roassalShape;
		               to: self target roassalShape;
		               yourself.

	self isSourceActor
		ifTrue: [ resultShape markerStart: self headMarker ]
		ifFalse: [ resultShape markerEnd: self headMarker ].

	resultShape color: self diagramTheme inkColor.

	^ resultShape
]

{ #category : 'rendering' }
OPDemoLinkShape >> updateOwnRenderFromTheme [

	self updateStrokeColorFromTheme.
	super updateOwnRenderFromTheme
]

{ #category : 'rendering' }
OPDemoLinkShape >> updateStrokeColorFromTheme [

	self roassalShape color: self diagramTheme inkColor
]
