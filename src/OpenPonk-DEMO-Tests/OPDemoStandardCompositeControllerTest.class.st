"
Unit tests for OPDemoStandardCompositeTransactionController and its integration with diagram elements.
Verifies rendering and diagram interactions for standard composite transactions.
"
Class {
	#name : 'OPDemoStandardCompositeControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoStandardCompositeControllerTest class >> diagramElementClass [
	^ OPDemoStandardCompositeTransactionShape
]

{ #category : 'constants' }
OPDemoStandardCompositeControllerTest >> controllerClass [
	^ OPDemoStandardCompositeTransactionController
]

{ #category : 'constants' }
OPDemoStandardCompositeControllerTest >> modelClass [
	^ OPDemoStandardCompositeTransaction
]

{ #category : 'tests' }
OPDemoStandardCompositeControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSCircle.
	self assert: controller roassalShape color equals: theme secondarySurfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller roassalShape extent y equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller diagramElement attachedSquare color equals: Color transparent.
	self assert: controller diagramElement attachedSquare border color equals: (theme adaptStrokeColor: Color red)
]
