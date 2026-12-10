"
Verifies per-theme caching, icon provider lookup, and dark-theme luminance adaptation for all DEMO editor icons.
"
Class {
	#name : 'OPDemoEditorIconsTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-DEMO-Tests-Icons',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'Icons'
}

{ #category : 'helpers' }
OPDemoEditorIconsTest >> alphaValuesOf: aForm [

	| form32 width height values |
	form32 := aForm asFormOfDepth: 32.
	form32 unhibernate.
	width := form32 width.
	height := form32 height.
	values := ByteArray new: width * height.
	1 to: values size do: [ :index | values at: index put: ((form32 bits at: index) bitShift: -24) ].
	^ values
]

{ #category : 'helpers' }
OPDemoEditorIconsTest >> averageOpaqueLuminanceOf: aForm [

	| form32 bits opaqueCount luminanceSum |
	form32 := aForm asFormOfDepth: 32.
	form32 unhibernate.
	bits := form32 bits.
	opaqueCount := 0.
	luminanceSum := 0.0.
	1 to: bits size do: [ :index |
			| pixel alpha |
			pixel := bits at: index.
			alpha := pixel bitShift: -24.
			alpha > 16 ifTrue: [
					| red green blue |
					red := ((pixel bitShift: -16) bitAnd: 255) / 255.0.
					green := ((pixel bitShift: -8) bitAnd: 255) / 255.0.
					blue := (pixel bitAnd: 255) / 255.0.
					opaqueCount := opaqueCount + 1.
					luminanceSum := luminanceSum + (Color r: red g: green b: blue) luminance ] ].
	opaqueCount = 0 ifTrue: [ ^ 0.0 ].
	^ luminanceSum / opaqueCount
]

{ #category : 'running' }
OPDemoEditorIconsTest >> tearDown [

	OPIcons resetIcons.
	super tearDown
]

{ #category : 'tests' }
OPDemoEditorIconsTest >> testAllIconsCachePerThemeAndAdaptInDarkThemes [

	| iconSelectors monochromeLinkSelectors lightForms |
	iconSelectors := #( #accessLink16Icon #actor16Icon #compositeActor16Icon #compositeTransaction16Icon #demo16Icon #facts16Icon
	                    #initiatorLink16Icon #initiatorLinkTarget16Icon #multipleCompositeTransaction16Icon
	                    #multipleTransaction16Icon #scopeOfInterest16Icon #transaction16Icon #waitingLink16Icon ).
	monochromeLinkSelectors := #( #accessLink16Icon #initiatorLink16Icon #initiatorLinkTarget16Icon #waitingLink16Icon ).
	lightForms := Dictionary new.
	OPIconThemeAdapter useUITheme: PharoLightTheme new during: [
			OPIcons resetIcons.
			iconSelectors do: [ :selector |
					| firstForm secondForm |
					firstForm := OPDemoEditorIcons perform: selector.
					secondForm := OPDemoEditorIcons perform: selector.
					self assert: firstForm isForm description: (String streamContents: [ :stream |
								 stream nextPutAll: 'OPDemoEditorIcons>>#'.
								 stream nextPutAll: selector asString.
								 stream nextPutAll: ' must return a Form' ]).
					self assert: secondForm identicalTo: firstForm.
					lightForms at: selector put: firstForm ] ].

	{
		PharoDarkTheme new.
		DarkBlueTheme new } do: [ :darkTheme |
			OPIconThemeAdapter useUITheme: darkTheme during: [
					iconSelectors do: [ :selector |
							| lightForm darkForm cachedDarkForm lightAlphas darkAlphas minLuminance |
							lightForm := lightForms at: selector.
							darkForm := OPDemoEditorIcons perform: selector.
							cachedDarkForm := OPDemoEditorIcons perform: selector.
							self assert: cachedDarkForm identicalTo: darkForm.
							self assert: darkForm extent equals: lightForm extent.
							lightAlphas := self alphaValuesOf: lightForm.
							darkAlphas := self alphaValuesOf: darkForm.
							1 to: lightAlphas size do: [ :index |
							(lightAlphas at: index) = 0 ifTrue: [ self assert: (darkAlphas at: index) equals: 0 ] ].
							minLuminance := (monochromeLinkSelectors includes: selector)
								                ifTrue: [ 0.65 ]
								                ifFalse: [ 0.55 ].
							self assert: (self averageOpaqueLuminanceOf: darkForm) > minLuminance description: (String streamContents: [ :stream |
										 stream nextPutAll: 'Dark-adapted OPDemoEditorIcons>>#'.
										 stream nextPutAll: selector asString.
										 stream nextPutAll: ' must achieve luminance above '.
										 stream print: minLuminance ]) ] ] ]
]

{ #category : 'tests' }
OPDemoEditorIconsTest >> testInheritsFromOPIconsAndResolvesThroughIconProvider [

	| expectedSelectors provider |
	expectedSelectors := #( #accessLink16Icon #actor16Icon #compositeActor16Icon #compositeTransaction16Icon
	                        #demo16Icon #facts16Icon #initiatorLink16Icon #initiatorLinkTarget16Icon #multipleCompositeTransaction16Icon
	                        #multipleTransaction16Icon #scopeOfInterest16Icon #transaction16Icon #waitingLink16Icon ).
	self assert: OPDemoEditorIcons superclass identicalTo: OPIcons.
	self assertCollection: OPDemoEditorIcons iconSelectors hasSameElements: expectedSelectors.
	provider := OPIconProvider new.
	OPIconThemeAdapter useUITheme: PharoDarkTheme new during: [
			| resolvedIcon |
			resolvedIcon := provider iconNamed: #demo16Icon ifAbsent: [ nil ].
			self assert: resolvedIcon isForm description: 'OPIconProvider must resolve OPDemoEditorIcons selectors'.
			self assert: resolvedIcon identicalTo: OPDemoEditorIcons demo16Icon ]
]
