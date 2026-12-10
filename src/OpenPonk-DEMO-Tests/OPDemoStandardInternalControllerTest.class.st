"
Unit tests for OPDemoStandardInternalTransactionController and its integration with diagram elements.
Verifies rendering and diagram interactions for standard internal transactions.
"
Class {
	#name : 'OPDemoStandardInternalControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoStandardInternalControllerTest class >> diagramElementClass [
	^ OPDemoStandardInternalTransactionShape
]

{ #category : 'constants' }
OPDemoStandardInternalControllerTest >> controllerClass [
	^ OPDemoStandardInternalTransactionController
]

{ #category : 'constants' }
OPDemoStandardInternalControllerTest >> modelClass [
	^ OPDemoStandardInternalTransaction
]

{ #category : 'tests' }
OPDemoStandardInternalControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSCircle.
	self assert: controller roassalShape color equals: theme surfaceColor.
	self assert: controller roassalShape border color equals: theme inkColor.
	self assert: controller roassalShape extent x equals: transactionWidthHeight + transactionBorderSize.
	self assert: controller roassalShape extent y equals: transactionWidthHeight + transactionBorderSize
]
