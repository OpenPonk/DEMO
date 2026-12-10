"
Unit tests for OPDemoFactsController and its integration with diagram elements.
Verifies the rendering logic and diagram lifecycle for fact banks.
"
Class {
	#name : 'OPDemoFactsControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoFactsControllerTest class >> diagramElementClass [
	^ OPDemoFactsShape
]

{ #category : 'constants' }
OPDemoFactsControllerTest >> controllerClass [
	^ OPDemoFactsController 
]

{ #category : 'constants' }
OPDemoFactsControllerTest >> modelClass [
	^ OPDemoFacts
]

{ #category : 'tests' }
OPDemoFactsControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSCircle.
	self assert: controller roassalShape color equals: theme secondarySurfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: factsHeightWidth + transactionBorderSize.
	self assert: controller roassalShape extent y equals: factsHeightWidth + transactionBorderSize.
	self assert: controller diagramElement attachedSquare color equals: Color transparent.
	self assert: controller diagramElement attachedSquare border color equals: theme inkColor.
	self assert: controller diagramElement attachedCircle color equals: theme secondarySurfaceColor.
	self assert: controller diagramElement attachedCircle border color equals: theme inkColor
]
