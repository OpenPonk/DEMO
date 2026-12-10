"
Unit tests for OPDemoMultipleCompositeTransactionController and its integration with diagram elements.
Verifies rendering and diagram interactions for multiple composite transactions.
"
Class {
	#name : 'OPDemoMultipleCompositeControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoMultipleCompositeControllerTest class >> diagramElementClass [
	^ OPDemoMultipleCompositeTransactionShape
]

{ #category : 'constants' }
OPDemoMultipleCompositeControllerTest >> controllerClass [
	^ OPDemoMultipleCompositeTransactionController
]

{ #category : 'constants' }
OPDemoMultipleCompositeControllerTest >> modelClass [
	^ OPDemoMultipleCompositeTransaction
]

{ #category : 'tests' }
OPDemoMultipleCompositeControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSCircle.
	self assert: controller roassalShape color equals: theme secondarySurfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller roassalShape extent y equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller diagramElement attachedSquare color equals: Color transparent.
	self assert: controller diagramElement attachedSquare border color equals: (theme adaptStrokeColor: Color red).
	self assert: controller diagramElement attachedCircle color equals: theme secondarySurfaceColor.
	self assert: controller diagramElement attachedCircle border color equals: theme inkColor
]
