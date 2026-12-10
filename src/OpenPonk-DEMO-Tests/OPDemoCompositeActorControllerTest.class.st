"
Unit tests for OPDemoCompositeActorController and its integration with diagram elements.
Verifies diagram interactions such as creation using target additions.
"
Class {
	#name : 'OPDemoCompositeActorControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoCompositeActorControllerTest class >> diagramElementClass [

	^ OPDemoCompositeActorShape 
]

{ #category : 'constants' }
OPDemoCompositeActorControllerTest >> controllerClass [
	^ OPDemoCompositeActorController 
]

{ #category : 'constants' }
OPDemoCompositeActorControllerTest >> modelClass [
	^ OPDemoCompositeActor
]

{ #category : 'tests' }
OPDemoCompositeActorControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSBox.
	self assert: controller roassalShape color equals: theme secondarySurfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: actorWidthHeight + actorBorderSize.
	self assert: controller roassalShape extent y equals: actorWidthHeight + actorBorderSize
]
