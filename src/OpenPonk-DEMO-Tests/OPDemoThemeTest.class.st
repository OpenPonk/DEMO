"
Verifies OPDiagramTheme color mapping, transaction type border adaptation, and live theme switching with active selection across DEMO diagram shapes and links.
"
Class {
	#name : 'OPDemoThemeTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-DEMO-Tests-DiagramElements',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'DiagramElements'
}

{ #category : 'tests' }
OPDemoThemeTest >> testActorAndScopeShapesRenderAndSwitchThemeLiveIncludingSelection [

	| lightTheme darkTheme canvas diagram internalActor compositeActor scope internalShape compositeShape scopeShape internalSelectable scopeSelectable unrenderedActor |
	lightTheme := OPDiagramTheme light.
	darkTheme := OPDiagramTheme dark.
	canvas := RSCanvas new.
	canvas @ OPRSSelectableCanvas.
	diagram := OPOpenPonkDiagram new.
	diagram canvas: canvas.

	internalActor := OPDemoInternalActor named: (String cr join: #( 'A1' 'Sales' )).
	internalActor labelActor: 'Internal'.
	compositeActor := OPDemoCompositeActor named: 'CA1'.
	compositeActor labelActor: 'Composite'.
	scope := OPDemoScopeOfInterest named: 'Scope'.

	internalShape := (OPDemoInternalActorShape in: diagram)
		                 modelElement: internalActor;
		                 yourself.
	compositeShape := (OPDemoCompositeActorShape in: diagram)
		                  modelElement: compositeActor;
		                  yourself.
	scopeShape := (OPDemoScopeOfInterestShape in: diagram)
		              modelElement: scope;
		              yourself.

	unrenderedActor := OPDemoInternalActorShape forModelElement: (OPDemoInternalActor named: 'Unrendered').
	unrenderedActor updateRenderFromTheme.
	internalSelectable := nil.
	scopeSelectable := nil.

	OPDiagramTheme use: lightTheme during: [
			internalShape renderIn: canvas.
			compositeShape renderIn: canvas.
			scopeShape renderIn: canvas.

			self assert: internalShape roassalShape color equals: lightTheme surfaceColor.
			self assert: internalShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: internalShape labelFirst children first color equals: lightTheme textColor.
			self assert: internalShape labelFirst children second color equals: lightTheme textColor.
			self assert: internalShape labelSecond children first color equals: lightTheme textColor.

			self assert: compositeShape roassalShape color equals: lightTheme secondarySurfaceColor.
			self assert: compositeShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: compositeShape labelFirst children first color equals: lightTheme textColor.

			self assert: scopeShape roassalShape color equals: Color transparent.
			self assert: scopeShape roassalShape borderColor equals: lightTheme mutedInkColor.
			self assert: scopeShape labelFirst children first color equals: lightTheme textColor.

			internalSelectable := internalShape roassalShape propertyAt: OPRSSelectable.
			scopeSelectable := scopeShape roassalShape propertyAt: OPRSSelectable.
			internalSelectable announceHighlight: internalShape roassalShape source: canvas.
			scopeSelectable announceHighlight: scopeShape roassalShape source: canvas ].

	OPDiagramTheme use: darkTheme during: [
			diagram updateRenderFromTheme.

			self assert: internalShape roassalShape color equals: darkTheme surfaceColor.
			self assert: internalShape roassalShape borderColor equals: darkTheme selectionColor.
			self assert: internalShape labelFirst children first color equals: darkTheme textColor.
			self assert: internalShape labelFirst children second color equals: darkTheme textColor.
			self assert: internalShape labelSecond children first color equals: darkTheme textColor.

			self assert: compositeShape roassalShape color equals: darkTheme secondarySurfaceColor.
			self assert: compositeShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: compositeShape labelFirst children first color equals: darkTheme textColor.

			self assert: scopeShape roassalShape color equals: Color transparent.
			self assert: scopeShape roassalShape borderColor equals: darkTheme selectionColor.
			self assert: scopeShape labelFirst children first color equals: darkTheme textColor.

			internalSelectable announceUnHightlight: internalShape roassalShape source: canvas.
			scopeSelectable announceUnHightlight: scopeShape roassalShape source: canvas.
			self assert: internalShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: scopeShape roassalShape borderColor equals: darkTheme mutedInkColor ].

	OPDiagramTheme use: lightTheme during: [
			diagram updateRenderFromTheme.
			self assert: internalShape roassalShape color equals: lightTheme surfaceColor.
			self assert: internalShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: compositeShape roassalShape color equals: lightTheme secondarySurfaceColor.
			self assert: scopeShape roassalShape borderColor equals: lightTheme mutedInkColor.
			self assert: scopeShape labelFirst children first color equals: lightTheme textColor ]
]

{ #category : 'tests' }
OPDemoThemeTest >> testFactsAndLinkShapesRenderAndSwitchThemeLiveIncludingSelection [

	| lightTheme darkTheme canvas diagram actorModel transactionModel factsModel actorShape transactionShape factsShape sourceInitiatorShape waitingShape selfLoopShape unrenderedLink waitingSelectable |
	lightTheme := OPDiagramTheme light.
	darkTheme := OPDiagramTheme dark.
	canvas := RSCanvas new.
	canvas @ OPRSSelectableCanvas.
	diagram := OPOpenPonkDiagram new.
	diagram canvas: canvas.

	actorModel := OPDemoInternalActor named: 'A1'.
	transactionModel := OPDemoStandardInternalTransaction named: 'T1'.
	factsModel := OPDemoFacts named: 'F1'.
	factsModel labelFacts: 'Orders'.

	actorShape := (OPDemoInternalActorShape in: diagram)
		              modelElement: actorModel;
		              yourself.
	transactionShape := (OPDemoStandardInternalTransactionShape in: diagram)
		                    modelElement: transactionModel;
		                    yourself.
	factsShape := (OPDemoFactsShape in: diagram)
		              modelElement: factsModel;
		              yourself.
	sourceInitiatorShape := (OPDemoSourceInitiatorLinkShape in: diagram)
		                        modelElement: (OPDemoSourceInitiatorLink from: actorModel to: transactionModel named: 'exec');
		                        source: actorShape;
		                        target: transactionShape;
		                        yourself.
	waitingShape := (OPDemoWaitingLinkShape in: diagram)
		                modelElement: (OPDemoWaitingLink from: transactionModel to: actorModel named: 'wait');
		                source: transactionShape;
		                target: actorShape;
		                yourself.
	selfLoopShape := (OPDemoAccessLinkShape in: diagram)
		                 modelElement: (OPDemoAccessLink from: actorModel to: actorModel named: 'self');
		                 source: actorShape;
		                 target: actorShape;
		                 yourself.

	unrenderedLink := OPDemoAccessLinkShape forModelElement: (OPDemoAccessLink from: actorModel to: actorModel).
	unrenderedLink updateRenderFromTheme.
	waitingSelectable := nil.

	OPDiagramTheme use: lightTheme during: [
			actorShape renderIn: canvas.
			transactionShape renderIn: canvas.
			factsShape renderIn: canvas.
			sourceInitiatorShape renderIn: canvas.
			waitingShape renderIn: canvas.
			selfLoopShape renderIn: canvas.

			self assert: factsShape roassalShape color equals: lightTheme secondarySurfaceColor.
			self assert: factsShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: factsShape attachedCircle color equals: lightTheme secondarySurfaceColor.
			self assert: factsShape attachedCircle borderColor equals: lightTheme inkColor.
			self assert: factsShape attachedSquare borderColor equals: lightTheme inkColor.
			self assert: factsShape labelFirst color equals: lightTheme textColor.
			self assert: factsShape labelSecond color equals: lightTheme textColor.

			self assert: sourceInitiatorShape roassalShape color equals: lightTheme inkColor.
			self assert: sourceInitiatorShape roassalShape markerStart shape color equals: lightTheme inkColor.
			self assert: sourceInitiatorShape ownedElements first roassalShape color equals: lightTheme textColor.
			self assert: waitingShape roassalShape color equals: lightTheme inkColor.
			self assert: waitingShape roassalShape markerEnd shape color equals: lightTheme inkColor.
			self assert: selfLoopShape roassalShape color equals: lightTheme inkColor.

			waitingSelectable := waitingShape roassalShape propertyAt: OPRSSelectable.
			waitingSelectable announceHighlight: waitingShape roassalShape source: canvas ].

	OPDiagramTheme use: darkTheme during: [
			diagram updateRenderFromTheme.

			self assert: factsShape roassalShape color equals: darkTheme secondarySurfaceColor.
			self assert: factsShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: factsShape attachedCircle color equals: darkTheme secondarySurfaceColor.
			self assert: factsShape attachedCircle borderColor equals: darkTheme inkColor.
			self assert: factsShape attachedSquare borderColor equals: darkTheme inkColor.
			self assert: factsShape labelFirst color equals: darkTheme textColor.
			self assert: factsShape labelSecond color equals: darkTheme textColor.

			self assert: sourceInitiatorShape roassalShape color equals: darkTheme inkColor.
			self assert: sourceInitiatorShape roassalShape markerStart shape color equals: darkTheme inkColor.
			self assert: sourceInitiatorShape ownedElements first roassalShape color equals: darkTheme textColor.
			self assert: waitingShape roassalShape color equals: darkTheme selectionColor.
			self assert: waitingShape roassalShape markerEnd shape color equals: darkTheme selectionColor.
			self assert: selfLoopShape roassalShape color equals: darkTheme inkColor.

			waitingSelectable announceUnHightlight: waitingShape roassalShape source: canvas.
			self assert: waitingShape roassalShape color equals: darkTheme inkColor.
			self assert: waitingShape roassalShape markerEnd shape color equals: darkTheme inkColor ].

	OPDiagramTheme use: lightTheme during: [
			diagram updateRenderFromTheme.
			self assert: factsShape roassalShape color equals: lightTheme secondarySurfaceColor.
			self assert: factsShape labelSecond color equals: lightTheme textColor.
			self assert: sourceInitiatorShape roassalShape color equals: lightTheme inkColor.
			self assert: waitingShape roassalShape color equals: lightTheme inkColor.
			self assert: waitingShape ownedElements first roassalShape color equals: lightTheme textColor ]
]

{ #category : 'tests' }
OPDemoThemeTest >> testTransactionShapesAndTypesRenderAndSwitchThemeLiveIncludingSelection [

	| lightTheme darkTheme canvas diagram ontologicalModel informationalModel documentalModel materialModel standardInternalShape standardCompositeShape multipleInternalShape multipleCompositeShape materialSelectable |
	lightTheme := OPDiagramTheme light.
	darkTheme := OPDiagramTheme dark.
	canvas := RSCanvas new.
	canvas @ OPRSSelectableCanvas.
	diagram := OPOpenPonkDiagram new.
	diagram canvas: canvas.

	ontologicalModel := (OPDemoStandardInternalTransaction named: 'T1')
		                    type: 'Ontological';
		                    yourself.
	informationalModel := (OPDemoStandardCompositeTransaction named: 'CT1')
		                      type: 'Informational';
		                      yourself.
	documentalModel := (OPDemoMultipleInternalTransaction named: 'MT1')
		                   type: 'Documental';
		                   yourself.
	materialModel := (OPDemoMultipleCompositeTransaction named: 'MCT1')
		                 type: 'Material';
		                 yourself.

	standardInternalShape := (OPDemoStandardInternalTransactionShape in: diagram)
		                         modelElement: ontologicalModel;
		                         yourself.
	standardCompositeShape := (OPDemoStandardCompositeTransactionShape in: diagram)
		                          modelElement: informationalModel;
		                          yourself.
	multipleInternalShape := (OPDemoMultipleInternalTransactionShape in: diagram)
		                         modelElement: documentalModel;
		                         yourself.
	multipleCompositeShape := (OPDemoMultipleCompositeTransactionShape in: diagram)
		                          modelElement: materialModel;
		                          yourself.
	materialSelectable := nil.

	OPDiagramTheme use: lightTheme during: [
			standardInternalShape renderIn: canvas.
			standardCompositeShape renderIn: canvas.
			multipleInternalShape renderIn: canvas.
			multipleCompositeShape renderIn: canvas.

			self assert: standardInternalShape roassalShape color equals: lightTheme surfaceColor.
			self assert: standardInternalShape roassalShape borderColor equals: lightTheme inkColor.
			self assert: standardInternalShape labelFirst color equals: lightTheme textColor.
			self assert: standardInternalShape attachedSquare borderColor equals: Color red.

			self assert: standardCompositeShape roassalShape color equals: lightTheme secondarySurfaceColor.
			self assert: standardCompositeShape attachedSquare borderColor equals: Color green.

			self assert: multipleInternalShape roassalShape color equals: lightTheme surfaceColor.
			self assert: multipleInternalShape attachedCircle color equals: lightTheme surfaceColor.
			self assert: multipleInternalShape attachedCircle borderColor equals: lightTheme inkColor.
			self assert: multipleInternalShape attachedSquare borderColor equals: Color blue.

			self assert: multipleCompositeShape roassalShape color equals: lightTheme secondarySurfaceColor.
			self assert: multipleCompositeShape attachedCircle color equals: lightTheme secondarySurfaceColor.
			self assert: multipleCompositeShape attachedCircle borderColor equals: lightTheme inkColor.
			self assert: multipleCompositeShape attachedSquare borderColor equals: lightTheme inkColor.

			materialSelectable := multipleCompositeShape roassalShape propertyAt: OPRSSelectable.
			materialSelectable announceHighlight: multipleCompositeShape roassalShape source: canvas ].

	OPDiagramTheme use: darkTheme during: [
			diagram updateRenderFromTheme.

			self assert: standardInternalShape roassalShape color equals: darkTheme surfaceColor.
			self assert: standardInternalShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: standardInternalShape labelFirst color equals: darkTheme textColor.
			self assert: standardInternalShape attachedSquare borderColor equals: (darkTheme adaptStrokeColor: Color red).

			self assert: standardCompositeShape roassalShape color equals: darkTheme secondarySurfaceColor.
			self assert: standardCompositeShape roassalShape borderColor equals: darkTheme inkColor.
			self assert: standardCompositeShape attachedSquare borderColor equals: (darkTheme adaptStrokeColor: Color green).

			self assert: multipleInternalShape roassalShape color equals: darkTheme surfaceColor.
			self assert: multipleInternalShape attachedCircle color equals: darkTheme surfaceColor.
			self assert: multipleInternalShape attachedCircle borderColor equals: darkTheme inkColor.
			self assert: multipleInternalShape attachedSquare borderColor equals: (darkTheme adaptStrokeColor: Color blue).

			self assert: multipleCompositeShape roassalShape color equals: darkTheme secondarySurfaceColor.
			self assert: multipleCompositeShape roassalShape borderColor equals: darkTheme selectionColor.
			self assert: multipleCompositeShape attachedCircle color equals: darkTheme secondarySurfaceColor.
			self assert: multipleCompositeShape attachedCircle borderColor equals: darkTheme inkColor.
			self assert: multipleCompositeShape attachedSquare borderColor equals: darkTheme inkColor.
			self assert: materialModel typeColor equals: Color black.

			materialSelectable announceUnHightlight: multipleCompositeShape roassalShape source: canvas.
			self assert: multipleCompositeShape roassalShape borderColor equals: darkTheme inkColor ].

	OPDiagramTheme use: lightTheme during: [
			diagram updateRenderFromTheme.
			self assert: standardInternalShape attachedSquare borderColor equals: Color red.
			self assert: standardCompositeShape attachedSquare borderColor equals: Color green.
			self assert: multipleInternalShape attachedSquare borderColor equals: Color blue.
			self assert: multipleCompositeShape attachedSquare borderColor equals: lightTheme inkColor.
			self assert: multipleCompositeShape attachedCircle color equals: lightTheme secondarySurfaceColor ]
]
