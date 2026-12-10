"
Unit tests for OPDemoInternalActorController and its integration with diagram elements.
Verifies the rendering logic and diagram lifecycle for internal actors.
"
Class {
	#name : 'OPDemoInternalActorControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoInternalActorControllerTest class >> diagramElementClass [

	^ OPDemoInternalActorShape 
]

{ #category : 'constants' }
OPDemoInternalActorControllerTest >> controllerClass [
	^ OPDemoInternalActorController 
]

{ #category : 'constants' }
OPDemoInternalActorControllerTest >> modelClass [
	^ OPDemoInternalActor
]

{ #category : 'tests' }
OPDemoInternalActorControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSBox.
	self assert: controller roassalShape color equals: theme surfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: actorWidthHeight + actorBorderSize.
	self assert: controller roassalShape extent y equals: actorWidthHeight + actorBorderSize
]
