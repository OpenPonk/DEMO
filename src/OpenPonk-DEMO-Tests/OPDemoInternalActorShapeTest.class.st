"
Unit tests for OPDemoInternalActorShape.
Verifies the lifecycle and structural properties of internal actor diagram elements.
"
Class {
	#name : 'OPDemoInternalActorShapeTest',
	#superclass : 'OPDemoShapeTest',
	#category : 'OpenPonk-DEMO-Tests-DiagramElements',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'DiagramElements'
}

{ #category : 'instance creation' }
OPDemoInternalActorShapeTest >> modelClass [
	^ OPDemoInternalActor
]

{ #category : 'hooks' }
OPDemoInternalActorShapeTest >> shapeClass [
	^ OPDemoInternalActorShape 
]

{ #category : 'hooks' }
OPDemoInternalActorShapeTest >> testAdd [
	shape modelElement: OPDemoInternalActor new.
	shape renderBasicShapeIn: canvas.
	self
		assertCollection: canvas nodes asSet
		equals:
			({ shape } asSet , shape ownedElements collect:
				 #roassalShape)
]

{ #category : 'tests' }
OPDemoInternalActorShapeTest >> testIdLabelReturnsToCenterWhenMovingActorAfterRemovingTransaction [

	| demoModel actorModel transactionModel project projectController demoDiagramController actorShape |
	demoModel := OPDemo named: 'Remove Inner Transaction Test'.
	actorModel := OPDemoInternalActor named: 'A2'.
	transactionModel := OPDemoStandardInternalTransaction named: 'T7'.
	demoModel add: actorModel.
	actorModel add: transactionModel.
	project := OPProject named: 'DEMO Actor Remove Test'.
	project addModel: demoModel.
	projectController := OPProjectController forProject: project.
	demoDiagramController := OPDemoController new.
	demoDiagramController projectController: projectController.
	projectController addDiagramController: demoDiagramController.
	demoDiagramController
		canvasPresenter: OPHeadlessCanvasPresenter new;
		diagramElement: (OPOpenPonkDiagram forModelElement: demoModel);
		model: demoModel.
	demoDiagramController showAllElements.

	actorShape := (demoDiagramController controllerForModel: actorModel) diagramElement.
	self
		assert: actorShape labelFirst position y < (actorShape roassalShape position y - 15.0)
		description: 'Actor with an inner transaction should initially place ID label near the top'.

	(demoDiagramController controllerForModel: transactionModel) removeControllerAndModel.
	actorShape roassalShape translateTo: 300 @ 300.

	self assert: actorShape labelFirst position y closeTo: 300.0 precision: 1.0
]

{ #category : 'tests' }
OPDemoInternalActorShapeTest >> testIdLabelStaysAtTopWhenMovingActorAfterAddingTransaction [

	| demoModel project projectController demoDiagramController actorController transactionController actorShape |
	demoModel := OPDemo named: 'Self Activation Test'.
	project := OPProject named: 'DEMO Actor Test'.
	project addModel: demoModel.
	projectController := OPProjectController forProject: project.
	demoDiagramController := OPDemoController new.
	demoDiagramController projectController: projectController.
	projectController addDiagramController: demoDiagramController.
	demoDiagramController
		canvasPresenter: OPHeadlessCanvasPresenter new;
		diagramElement: (OPOpenPonkDiagram forModelElement: demoModel);
		model: demoModel.

	actorController := OPDemoInternalActorController new.
	demoDiagramController addAsTargetFor: actorController.
	actorShape := actorController diagramElement.
	actorShape roassalShape translateTo: 200 @ 200.
	self assert: actorShape labelFirst position y closeTo: 200.0 precision: 1.0.

	transactionController := OPDemoStandardInternalTransactionController new.
	actorController addAsTargetFor: transactionController.
	actorShape roassalShape translateTo: 250 @ 250.

	self
		assert: actorShape labelFirst position y < 230.0
		description: 'Actor ID label must remain near the top edge after adding a transaction and dragging the actor'.

	actorShape roassalShape extent: 160 @ 160.
	self
		assert: actorShape labelFirst position y < (actorShape roassalShape position y - 40.0)
		description: 'Actor ID label must remain near the top edge after resizing an actor with an inner transaction'
]

{ #category : 'hooks' }
OPDemoInternalActorShapeTest >> testRemove [

	shape modelElement: OPDemoInternalActor new.
	self assertEmpty: canvas nodes.
	shape renderBasicShapeIn: canvas.
	self denyEmpty: canvas nodes.
	shape remove.
	self assertEmpty: canvas nodes
]
