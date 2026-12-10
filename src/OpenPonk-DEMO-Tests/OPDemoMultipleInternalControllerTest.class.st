"
Unit tests for OPDemoMultipleInternalTransactionController and its integration with diagram elements.
Verifies rendering and diagram interactions for multiple internal transactions.
"
Class {
	#name : 'OPDemoMultipleInternalControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoMultipleInternalControllerTest class >> diagramElementClass [
	^ OPDemoMultipleInternalTransactionShape
]

{ #category : 'constants' }
OPDemoMultipleInternalControllerTest >> controllerClass [
	^ OPDemoMultipleInternalTransactionController
]

{ #category : 'constants' }
OPDemoMultipleInternalControllerTest >> modelClass [
	^ OPDemoMultipleInternalTransaction
]

{ #category : 'tests' }
OPDemoMultipleInternalControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSCircle.
	self assert: controller roassalShape color equals: theme surfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller roassalShape extent y equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller diagramElement attachedSquare color equals: Color transparent.
	self assert: controller diagramElement attachedSquare border color equals: (theme adaptStrokeColor: Color red).
	self assert: controller diagramElement attachedCircle color equals: theme surfaceColor.
	self assert: controller diagramElement attachedCircle border color equals: theme inkColor
]
