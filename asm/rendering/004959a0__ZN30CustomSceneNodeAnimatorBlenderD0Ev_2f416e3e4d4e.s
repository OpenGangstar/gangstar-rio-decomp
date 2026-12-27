/* _ZN30CustomSceneNodeAnimatorBlenderD0Ev
 * CustomSceneNodeAnimatorBlender::~CustomSceneNodeAnimatorBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6881
 * Address: 0x004959a0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6881
 * Status: analysis listing
 */

004959a0 <_ZN30CustomSceneNodeAnimatorBlenderD0Ev>:
  4959a0:	e59f2048 	ldr	r2, [pc, #72]	; 4959f0 <_ZN30CustomSceneNodeAnimatorBlenderD0Ev+0x50>
  4959a4:	e59f3048 	ldr	r3, [pc, #72]	; 4959f4 <_ZN30CustomSceneNodeAnimatorBlenderD0Ev+0x54>
  4959a8:	e59f1048 	ldr	r1, [pc, #72]	; 4959f8 <_ZN30CustomSceneNodeAnimatorBlenderD0Ev+0x58>
  4959ac:	e08f2002 	add	r2, pc, r2
  4959b0:	e92d4010 	push	{r4, lr}
  4959b4:	e7923003 	ldr	r3, [r2, r3]
  4959b8:	e7921001 	ldr	r1, [r2, r1]
  4959bc:	e1a04000 	mov	r4, r0
  4959c0:	e28320d0 	add	r2, r3, #208	; 0xd0
  4959c4:	e5802004 	str	r2, [r0, #4]
  4959c8:	e2811004 	add	r1, r1, #4	; 0x4
  4959cc:	e283200c 	add	r2, r3, #12	; 0xc
  4959d0:	e28330ec 	add	r3, r3, #236	; 0xec
  4959d4:	e5802000 	str	r2, [r0]
  4959d8:	e5803054 	str	r3, [r0, #84]
  4959dc:	eb0d281f 	bl	7dfa60 <_ZN6glitch7collada25CSceneNodeAnimatorBlenderD2Ev>
  4959e0:	e1a00004 	mov	r0, r4
  4959e4:	ebfbdb1e 	bl	38c664 <_ZdlPv>
  4959e8:	e1a00004 	mov	r0, r4
  4959ec:	e8bd8010 	pop	{r4, pc}
  4959f0:	009efaf8 	.word	0x009efaf8
  4959f4:	00001afc 	.word	0x00001afc
  4959f8:	00004640 	.word	0x00004640
