"
View model for DEMO source initiator (executor) links.
Handles model attachment logic between source and target elements and provides icons for the UI layer.
"
Class {
	#name : 'OPDemoSourceInitiatorLinkViewModel',
	#superclass : 'OPDemoLinkViewModel',
	#category : 'OpenPonk-DEMO-ViewModels',
	#package : 'OpenPonk-DEMO',
	#tag : 'ViewModels'
}

{ #category : 'accessing' }
OPDemoSourceInitiatorLinkViewModel class >> modelClass [ ^ OPDemoSourceInitiatorLink
]

{ #category : 'accessing' }
OPDemoSourceInitiatorLinkViewModel >> icon [ ^ OPDemoEditorIcons initiatorLink16Icon
]
