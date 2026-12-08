"
Stores and provides byte arrays for icons used in the DEMO CSD plugin. Utilized by ViewModels and the UI layer to visually represent DEMO elements.
"
Class {
	#name : 'OPDemoEditorIcons',
	#superclass : 'OPIcons',
	#category : 'OpenPonk-DEMO-Icons',
	#package : 'OpenPonk-DEMO',
	#tag : 'Icons'
}

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> accessLink16Icon [

	^ Form fromBinaryStream: self accessLink16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> accessLink16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAB7SURBVDhPxdM9DgFRGIXhh6AZ8ddhRGUZSrvQWI3CGiQqtqkZzak+o/A0k7ynmpt7+ZMdLhmrBrhinkPFNMM3WjwxzKFqj1nGii1OGasmuGOZQ8W4+46il6zx+OXAjlhlrNjgkLGqwQuLHCo+/9pEL2lx6+54L+e+DwPeI1MGW3diyysAAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> actor16Icon [

	^ Form fromBinaryStream: self actor16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> actor16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAERSURBVDhP1ZIxioNQEIY/F9FgJ9hskSZdELyDVinscgILIYV3yBVygHQWKXIOQbDbRmwMiIYgCJam8W21om+rZKv9ym/e/DMPRrEs68u2bYsXEEIAUFUVeJ53F28SRZH4kNNf5e8BP/95l18bJElCURSyBqCuax6Px8ItAsZx5Hq9cj6f5xqA2+1GEAQ0TbPwi4A8z7FtG8Mw6Pt+XmIYBoIgWDjkgMvlQlmWNE1DHMekacrxeCTLMrbbLaqqzp8DMJnn80nXdZxOJ4QQhGHI4XDAcRw0TVt2zZg2qKqK/X6PruusVit836dtWwzDmCav12tM05z3g+u6//0SZfEqymazue92u0+5IKMoiqxI05RvMa3NRoFm1BYAAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> compositeActor16Icon [

	^ Form fromBinaryStream: self compositeActor16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> compositeActor16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAE7SURBVDhPzZK/isJAHIS/jVFWCAjh4HKksrQSxNI38HH1EaysJKAWBgSJF8IGDEbwzxJzjcmRVIpX3NfN7PwGFkZIKT3btj94kTzPORwOsXBd93s8Hn/VA88wmUxCo26+yj8puN/v+L7PcrnkeDxSeKvVqp4HQClFlmVQFCwWCxzHodfrsd1uAYiiiCRJSNO0crzf75nP578FeZ5zuVywLAvDMOj3+wCEYchgMGCz2VQKHMeh2+2W2gAQQpRGEARcr1fiOGa9XqOU4nQ6MZvN2O12NBqNMgtgCiFwXRfP82i326Rpyvl8ZjgcYts2QRCglGI0GlUOC8ohaa3JsgwpJbfbjVarBY/Faa1LDaC1xjRNptPp75CazSZSSoBKWAhR0Tyyxbf/Zgfv8HaBsCzL73Q6n/WHZ0iSJPoBLqyIS5nc958AAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> compositeTransaction16Icon [

	^ Form fromBinaryStream: self compositeTransaction16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> compositeTransaction16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAATCAYAAACZZ43PAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAMkSURBVDhPzZNNT2MFFIaf+1Fa5LYl7Vh6KS1FmumAMLRkRqBmIokxcWcgJrM248LoH3Dp3sSNMXGniRtNTAxBNy6MiwLtGHAk0lb56Ce1tDilt+WC7b2tm4FU9Af4bM5ZnOc9OYsj8G9eDAaDb42Pjz8I1eujf7hc7VNdz2Qyme80TfsCaPYPC329EgqFPorFYo8mJiZEX7mMp1bDrmlsxWLo3S47OzvVeDz+XqvV+vpKkp5VRzQa/X51dfUNt9stjFYq3Do9ZXdujoqqsri1xUkgwGggMBQMBt/M5/OaruuJqwAhHA5/vrKy8rosy3grFUaqVXbn5gAwJek6pOzzMeR0CqqqvpZKpTZM08yKsiw/WF5efihJEiMnJ3grFX55Jl/RHhggubDA4tYWkmni9/ulpaWljwFRnJmZeVdVVcFTrTJaLvMkEvmHfEXbauWn+/dZ2txEMk1mZ2engFelaDT6adRqfc5fKvHz/Dz1eh1N0zBNk2KxiGEYKIpCt9vl3DCo+3wsJJM8vX2bXKFwIr7QbrsDhQI78/NcXFxwdnaGxWLBZrNhmiYejweAo6MjqtUqlzYb2/fuEdvYwOt2T4rPNxo8dbkAMAwDq9WKoigACIJAq9Xi8PAQv99/fc5fVis9QWBY12VxW1UvBtptxnM57HY77XabQqGAxWLB6XRit9uZnJxEkiQURUHo9VhMJHgSjZKHklir1TZ/C4cZvLwkkM8TDAYJhUKIoojX673eKssyt1wuFhMJdu/epSYI7O/vx8VUKvVZq9Uic+cOQ+fn+AuFa6kfoddjIZnk15kZWorC3t7eaafT+UbUNO2reDy+DZCensbebDJWLP6nnJqepmm302g0SCQSHwAXEtAtlUo/Dg4OPhwbGxuqeTz4i0UGOh2aDgdCr8dLjx+TmZpCczrRdZ21tbUvj4+P36fvF/48ODj4ttPpvKKq6siZz8d4Po9sGEyl0/weDtMYHqZYLJrr6+ufZLPZd4AuN74RYMDhcLwdiUQeeTye2ZdzOUtWVclCPZfL/ZBOpz80DCPZL9wM6McGeIFLoAaYNwf+H/wNiHVRQCacBmAAAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> demo16Icon [

	^ Form fromBinaryStream: self demo16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> demo16IconContents [

	^ 'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAB5ElEQVR4XmPAB1a6hQgxUAIOShst/f//PyNZmq/GpWhf17b7d0LXyZYsAx6VNvQ/Tcz4f83Obz7JmkNXhTJf7pnsc7+0JmlfVKy/fb09C0kGmHXaBAhX6/9lL9T/xZyu95c31TSeJAOi5xhtcJus91+1Vf8/0KD/bHnGe4nW3L7dXSF3jfbv9KVa/xPnav237tb7L1Ch/1e0xFGZKAP69plGt+9S/960TeV/0UqN/7Gztf7rtxp8ES6ziCKoGRTnFtNP9/jOOxxfuLIyqmRFYlzQ5JIo8dLVSdzp62aHrlrFjNcAtwU3zVwX3/7vOO/Gf8dZl/87TT3/X7ntxH+W8n3/mXK2/ufLXO6G14DwDfdnB6x+9D905b3/Uctu//ebe+2//eQL/8Ubj/xnLNjxnz174wqcmuv3v+SJ2f78U/yWp/9TNz7+H7/y/v/ghTf+u06/9F+3+/R/1rK9/1lytnzXqFgnjNWAzAMv4xL3vvmfu+f1/3SgIYlr7v8PX3zzv+fMy/+Ne8/+56o59J8pb/t/vrx1GVgNKD56R6z4wMsZebtffoMY8ABowK3/nrOu/DcCGsBbu/8TZ8GWXrmKpYJ4w6Fiy0PB3M2PQ1JX326IWHC912fG+RqrvoP+9lP282BTDwBpeuV836PqiwAAAABJRU5ErkJggg=='
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> facts16Icon [

	^ Form fromBinaryStream: self facts16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> facts16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAARCAYAAADUryzEAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAALVSURBVDhPxZNNbyp1FMZ/zJ8Z3utMSaGQ21ISmlYaXFCGJho2/QSYmHhduXHhpzDGxV27cWli7ua6N25cYdVVeVm0NFHSBAhDoeWlmfJaGMaFQu71C/iszuL8cp7zJI+Dd6UEg8FPk8nkJy6XK9Xtdt2qqtqNRsMKBAJ/Pj4+/mQYxg+AuQYc60GW5Q9yudyPZ2dn7wNUKhV2dnZwOp3EYjFub28ZjUYsFovOxcXF56Zp/gIg/oVT+Xz+N13XX6xWKyqVCtlslmAwyHA4xDRN4vE4fr+fwWDgPz09fVmv18uz2awmAUoul3tzcnLy3mKxoFwuk81mkSQJgHg8jmVZNJtN/H4/e3t7rFYr+fz8/DWwI1RVfZnP579crVaUy2V0XUcIsf4MAE3T6Pf7PD09EY1GaTQapFIpT6vVsoSu698cHBwcr2GH459Ylssltm1vnGiaRq/XYzwe4/V6EUJg23ZEHB8fv+p0Otr6crVaRZIkarUaiqLg8/m4ubnB4/Gwu7tLr9fj+fmZ8XiMoijbkmEYnkgkghACy7IYj8e0222CwSBer5dms0k4HN68s7+/j2EYLJdLZFlGpNPpz9xud3QymWwWnE4nHo+Hra0tVFXFtm1kWQagVCqRTCZxOByYpjmVWq3Wr4lEgul0urZFOBxme3t7k4fP50MIweXlJZlMhvv7e6LRKP1+/3epWq1+32w2rcPDQyaTCYZhbOyutVwuKRaL6LqOJEnMZjNGoxGlUuk7ATyMRiPf0dHRR6FQiE6nw3w+JxAIvANnMhmcTidXV1ckEgkKhcLPjUbjawEwGAwKw+HwMBaLpSKRCHd3d8znc7xe7wYWQnB9fY2maRSLxT+KxeLHwHzTBcARCoW+yGazXyUSiRfdbpeHhwfS6TTtdpt2u40Q4rFWq31br9dfAQveLtNbEsCHqqqmFEVx93o92+VyWdPp9C+gAMz+C/y/+hsxizk4ijttAwAAAABJRU5ErkJggg=='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> initiatorLink16Icon [

	^ Form fromBinaryStream: self initiatorLink16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> initiatorLink16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAABkSURBVDhP5c0xDoJQEATQF2lUaLQzoeIynsfbcBNOwUU8ghbQ/MJMKH7slJdssTPZLLvT4p5hrRYPHLOo0ZXjUxY1zr/1+Yoew7efRyxlblluOWTw4Z3Blib2C56YMeEV/T9aAbS1CttsblVCAAAAAElFTkSuQmCC'
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> initiatorLinkTarget16Icon [

	^ Form fromBinaryStream: self initiatorLinkTarget16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> initiatorLinkTarget16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAABmSURBVDhPrZLJDYAwDASHJjgUJQ6t0Am1AX3yCR+/LC/zzGqViZ2JPAYc/jBKBy5g9kGEAtzZsgEPsPkgwqe9+CBCVbTb0F59EGFXtJuyqjq0Uzf3MbDUm03RLn9op36YpA1wKuUXqCQMvBEMpNYAAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> multipleCompositeTransaction16Icon [

	^ Form fromBinaryStream: self multipleCompositeTransaction16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> multipleCompositeTransaction16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAARCAYAAADUryzEAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAL6SURBVDhPxZO9bxsFHIYfn89nO3Esx+fkXFvNNf4O1GqTqxKJgMqIInXIgrryDwBrx+4sTAgQAxJLJRakDhmCBCLq5tQoKBfXH/Enbt3EiRN/nc/2MUBKyj/AM73LI/1+r/TaeBtvOBz+JJFIPLg5GiUk07T/IQi2Wq02DAQCB/V6/cfT09MnwOhKsF2F+fn5jzY3N79fXV1d9He7REolTFHk5Y0btPx+dF0H4OTk5HBvb++haZoHAHYAWZYfbG9v/7SysjLn63aJFos8X1ujpShEikWmDgceVcWyLERRXIjFYg8LhcLT6XT62g4oW1tbP8fj8RnvxQXRQoHna2tXh9FSFGLFIhNRRFhYoNPpoCiK2+l0flAul78Vksnk5+l02ue9uCCWz78lX3GQThNuNPC320SjUcrlMuvr62mv1/uxfWNj4+uU1+uP5/Psaxrj8RibzcZ4PMayLARBAODV4iLxfB5TkmgMBgSDQXq9nt3+YTL55XvtNvuaRqPRoN/v0+l0KJVKiKKIx+Mhl8vhcDjoqCrxfJ6uZWF6PPR6PUlI1uuUIhEAhsMhoVCIQCCALMv4fD5KpRKKomBZFgCl5WVStRqj0QhBENzCs+XlwVK1iu/8nGAwSKVSod/vMzc3hyRJRCIRJEnC6XTi6XZJ5nL8kkrh8XgwDONP4bTd3vv9zh1ulcuETRNVVZFlGVmW3/w/MzNDYDoldXTEvqbR7XZxOBxUq9VfhWw2+9Xl5SXZu3e5dXyM7/z8Wv9/M9vrsaLrZDSNgWEgiiLVatXUdf0bu2EYudFotB6Px+OvQiFSR0cM3G4Ml+tf+fCQzL17TIFsNksikWBnZ+eLs7OzJ3aAZrP51DCM+6qq3nwdDvOOrtOfncU+mfDuP7I5mZDJZFhaWmJ3d/eHXC73KWC92QLgVFX1kaZpn0UjEd/7L14gjsf8dvs2x5UKzWYTl8tVz2azj1ut1neAxfUxXcMN3A8EAgkR7C9PTmxut3s4GAwOgGfA5L/C/8tfqqZDklf2yxoAAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> multipleTransaction16Icon [

	^ Form fromBinaryStream: self multipleTransaction16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> multipleTransaction16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAARCAYAAADUryzEAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAKwSURBVDhPxZLPS9t3GMdf33wbRg1sOqETGzCgRsdcQJBdh5DhLtXuYmHgYSj1JMPjjkNhO4tpsTSCrIkYBsVSBW+uMWluwYWuNC60tjoS86ME0ho1ft49ZHGYf2Cv0+fweT08z5u3xWU+Hhoa+mF0dPRGx7t3Xr1/b//lcFiJRKLq9XpT8Xj890wmswacNnnQ3d397dLSUu7k5ETa35eCQSkclp4/V61W09ramiKRiObm5p65XK4vL8k9PT03YrHYmSTp9Wvp/n1dEA5LL15IknZ3d7W+vq7V1dWS0+n8ouF/FgqF3kqS3ry5LDcIhaR0WpK0tbWlTCaj+fn5P4ErjI2N/WKMkQ4OpHv3mtX/ePBA2tuTJAWDQRWLRbnd7u/tmZmZpa+uX/+UzU2YmqJ2fs7x8TEAtm1jjMGyLPD5YGMDXC7+LpUYHBykUCjYDrdtd7OxAVNTYFmUy2XC4TBHR0dIYmFhAUn1Yycm4OlT3Ken5PN5PB6Pz+FKJMDvB8sCoL29Ha/XS61WI5VKMTAw0Miqjt+PKxajUqngdDqvOnJ+/zE7O/Dq1cWfzs5OPB4PPp8Pt9tdPwEgm4VHj8jevElHRwflcvkfR3pvb4eJCdjehv19AHp7ey+G9ff31x+5HDx8CLdvk81maWlpIRqN/kFXV9d3h4eHkjHS8rL08mVz/lI2K929KxmjUqmkSCSiaDR6CvQBWNPT05tnZ/UeaXm53sQGuZx0545kjIwxCgQCKhQKGhkZ+fViTeCT2dnZeKVSqW8SDNZLlc9LgYBkjKrVqhYXF5VMJjU+Pv4bYAP8mw4AHw0PD/80OTn54zd+f+u1x4+hWqV06xbbT56QTCZpbW09WFlZ+TmVSgUBNQ9ocBX4+vO+Pu8Vy7KfpdNWW1tbtVgspoA4cN4s/L98AIsd0ybSLMCyAAAAAElFTkSuQmCC'
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> scopeOfInterest16Icon [

	^ Form fromBinaryStream: self scopeOfInterest16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> scopeOfInterest16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAOCAYAAAAmL5yKAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAEXSURBVDhP3ZHBSsNAFEXPS9LRNEiKVbGCCCKCIOovuOwyv9nlkA9x4UJXIhUCSrEaImSkGTcvtmRRiksvzGbunPNmGGGZA6ABhsALsA/0gBroA4/AGfABxMAzQLAiOAJugBK4BgxwDlxpPwLmwFilAMiSZ6TCPWCqN5lpdwg8ABfAK/DWQuGSp6/Qp04OgG2FvfYDXQ746gqOgV19+ztwCmypdKDAiU5/aiHJ8/xWRCLnXADQNI0AVFXVC4LAJ0nyXZaliaKocc6FaZrWxpjmV2CtLURk7r137eaGEeBSrLXFYrEYZ1l21z2xLpPJJI3jeLb6jX/KPxCItbbw3md1Xd93y3UJw3DHGDMVa20BDEXEdw9tEPMDl1NQsZWXyIcAAAAASUVORK5CYII='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> transaction16Icon [

	^ Form fromBinaryStream: self transaction16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> transaction16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAH0SURBVDhPjZAxaBoBFIb/U4QmLneIgeN0DOUscQo0VziQBiHdNEuhKIVOcrj2ujuELgfJUcjirJDSTA5JU101ELEgcumQBjxwCEJu0fQE73Uwp+eFpP3Wx/fx3mOwTJBl2be5XO5DQhRfvajXV6zVVVxvbt622+16pVI5nE6nDZ8zZ11RlAvTNIkch2h/n6jfJ2o2iY6OiIio0+lQNpv9BoDzywlN026IaFl28URs26ZCofDTG1lRVfXyUdnFF7nfBBBF8aNlWU/LLr5zgsHga5RKpd//Jbt4Ivl8/ivz/fSU0oYB7O4C8TgAoNFowLIsSJIEnucxGAwQjUYRCoVmR7dagGni89XVbUA8O1uSASCVSiEcDoPneRARyuUybNuez7G1BcTjSPR6XOCZ4wCRyGLoodlsotvtQpIk/wgQBLDjMQK/dnaAgwNgPJ7PGIZBLBaDJElIJpMQBGGxPgCYJnB8jN729h00TRvSaES0t0c0Gvlf9pB+f/Zwx6FisfgDsixrk8lkJv8r4pFN0ySWZd8BwJqu60MiejrikYmIFEW5ABAEAHAc96ZWq02IHon4ZE3TbgCsL55yH9F1ffjgHI9sWRapqnoJIOF6zFIFWJNl+VMmk3n/cmMj8vzkBH8CARjpNFrn59fVavXQMIwvAO5c4S90dTn3en5qewAAAABJRU5ErkJggg=='
	
]

{ #category : 'accessing - icons' }
OPDemoEditorIcons class >> waitingLink16Icon [

	^ Form fromBinaryStream: self waitingLink16IconContents base64Decoded asByteArray readStream
]

{ #category : 'private - contents' }
OPDemoEditorIcons class >> waitingLink16IconContents [
	
	^'iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAACISURBVDhPxdCxDcIwEAXQl0AAQRQGoA4Su1CxABPQItFSsh77IJq4OQQ2oeBV1n1b5zv+pHo5FKiwwwE9jlDHWx/U2OKEewxLdFhhj00MS1zRYvLl6NZYxGKS28EU51gs1WGea/IurHEZZn3EMCctapQGNyxjUKIdvt7EoMRs6DzqcTJ67p88AdZMBviA8qqpAAAAAElFTkSuQmCC'
	
]
