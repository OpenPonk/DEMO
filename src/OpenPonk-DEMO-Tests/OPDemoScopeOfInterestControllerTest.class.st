"
Unit tests for OPDemoScopeOfInterestController and its integration with diagram elements.
Verifies rendering logic and boundary constraints for the scope of interest.
"
Class {
	#name : 'OPDemoScopeOfInterestControllerTest',
	#superclass : 'OPDemoElementControllerTest',
	#category : 'OpenPonk-DEMO-Tests-Controllers',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Controllers'
}

{ #category : 'constants' }
OPDemoScopeOfInterestControllerTest class >> diagramElementClass [
	^ OPDemoScopeOfInterestShape 
]

{ #category : 'constants' }
OPDemoScopeOfInterestControllerTest >> controllerClass [
	^ OPDemoScopeOfInterestController 
]

{ #category : 'constants' }
OPDemoScopeOfInterestControllerTest >> modelClass [
	^ OPDemoScopeOfInterest 
]

{ #category : 'tests' }
OPDemoScopeOfInterestControllerTest >> testCreateUsingAddAsTarget [

	| theme |
	super testCreateUsingAddAsTarget.
	theme := controller diagramElement diagramTheme.
	self assert: controller roassalShape class identicalTo: RSBox.
	self assert: controller roassalShape color equals: Color transparent.
	self assert: controller roassalShape border color equals: theme mutedInkColor.
	self assert: controller roassalShape extent x equals: scopeOfInterestWidth + scopeOfInterestBorderSize.
	self assert: controller roassalShape extent y equals: scopeOfInterestHeight + scopeOfInterestBorderSize
]
