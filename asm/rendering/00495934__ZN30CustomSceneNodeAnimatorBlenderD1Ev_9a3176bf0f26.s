/* _ZN30CustomSceneNodeAnimatorBlenderD1Ev
 * CustomSceneNodeAnimatorBlender::~CustomSceneNodeAnimatorBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 496
 * Address: 0x00495934  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 496
 * Status: analysis listing
 */

00495934 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev>:
  495934:	e59f2040 	ldr	r2, [pc, #64]	; 49597c <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x48>
  495938:	e59f3040 	ldr	r3, [pc, #64]	; 495980 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x4c>
  49593c:	e59f1040 	ldr	r1, [pc, #64]	; 495984 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x50>
  495940:	e08f2002 	add	r2, pc, r2
  495944:	e92d4010 	push	{r4, lr}
  495948:	e7923003 	ldr	r3, [r2, r3]
  49594c:	e7921001 	ldr	r1, [r2, r1]
  495950:	e1a04000 	mov	r4, r0
  495954:	e28320d0 	add	r2, r3, #208	; 0xd0
  495958:	e5802004 	str	r2, [r0, #4]
  49595c:	e2811004 	add	r1, r1, #4	; 0x4
  495960:	e283200c 	add	r2, r3, #12	; 0xc
  495964:	e28330ec 	add	r3, r3, #236	; 0xec
  495968:	e5802000 	str	r2, [r0]
  49596c:	e5803054 	str	r3, [r0, #84]
  495970:	eb0d283a 	bl	7dfa60 <_ZN6glitch7collada25CSceneNodeAnimatorBlenderD2Ev>
  495974:	e1a00004 	mov	r0, r4
  495978:	e8bd8010 	pop	{r4, pc}
  49597c:	009efb64 	.word	0x009efb64
  495980:	00001afc 	.word	0x00001afc
  495984:	00004640 	.word	0x00004640
