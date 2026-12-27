/* _ZN10Checkpoint13grabSceneNodeEiPPPvb
 * Checkpoint::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15752
 * Address: 0x00486908  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15752
 * Status: analysis listing
 */

00486908 <_ZN10Checkpoint13grabSceneNodeEiPPPvb>:
  486908:	e92d4070 	push	{r4, r5, r6, lr}
  48690c:	eb0107d0 	bl	4c8854 <_ZN14Transformation13grabSceneNodeEiPPPvb>
  486910:	e1a04000 	mov	r4, r0
  486914:	eb08475c 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  486918:	e5903000 	ldr	r3, [r0]
  48691c:	e1530000 	cmp	r3, r0
  486920:	0a000012 	beq	486970 <_ZN10Checkpoint13grabSceneNodeEiPPPvb+0x68>
  486924:	e5935008 	ldr	r5, [r3, #8]
  486928:	e3a01000 	mov	r1, #0	; 0x0
  48692c:	e1a00005 	mov	r0, r5
  486930:	e5953000 	ldr	r3, [r5]
  486934:	e1a0e00f 	mov	lr, pc
  486938:	e593f034 	ldr	pc, [r3, #52]
  48693c:	e5953000 	ldr	r3, [r5]
  486940:	e1a00005 	mov	r0, r5
  486944:	e1a0e00f 	mov	lr, pc
  486948:	e593f044 	ldr	pc, [r3, #68]
  48694c:	e5903000 	ldr	r3, [r0]
  486950:	e1a05000 	mov	r5, r0
  486954:	e3530000 	cmp	r3, #0	; 0x0
  486958:	0a000006 	beq	486978 <_ZN10Checkpoint13grabSceneNodeEiPPPvb+0x70>
  48695c:	e1a00003 	mov	r0, r3
  486960:	e3a01001 	mov	r1, #1	; 0x1
  486964:	e5933000 	ldr	r3, [r3]
  486968:	e1a0e00f 	mov	lr, pc
  48696c:	e593f044 	ldr	pc, [r3, #68]
  486970:	e1a00004 	mov	r0, r4
  486974:	e8bd8070 	pop	{r4, r5, r6, pc}
  486978:	e59f0020 	ldr	r0, [pc, #32]	; 4869a0 <_ZN10Checkpoint13grabSceneNodeEiPPPvb+0x98>
  48697c:	e3a010a6 	mov	r1, #166	; 0xa6
  486980:	e59f201c 	ldr	r2, [pc, #28]	; 4869a4 <_ZN10Checkpoint13grabSceneNodeEiPPPvb+0x9c>
  486984:	e59f301c 	ldr	r3, [pc, #28]	; 4869a8 <_ZN10Checkpoint13grabSceneNodeEiPPPvb+0xa0>
  486988:	e08f0000 	add	r0, pc, r0
  48698c:	e08f2002 	add	r2, pc, r2
  486990:	e08f3003 	add	r3, pc, r3
  486994:	ebfbaa79 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  486998:	e5953000 	ldr	r3, [r5]
  48699c:	eaffffee 	b	48695c <_ZN10Checkpoint13grabSceneNodeEiPPPvb+0x54>
  4869a0:	008a340c 	.word	0x008a340c
  4869a4:	008b2c40 	.word	0x008b2c40
  4869a8:	008a3440 	.word	0x008a3440
