/* _ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_
 * CCustomCuller::notifyHierarchyChanged(glitch::scene::ISceneNode*, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3563
 * Address: 0x00467078  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 3563
 * Status: analysis listing
 */

00467078 <_ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_>:
  467078:	e92d4070 	push	{r4, r5, r6, lr}
  46707c:	e5903014 	ldr	r3, [r0, #20]
  467080:	e1a05002 	mov	r5, r2
  467084:	e1a04000 	mov	r4, r0
  467088:	e3530000 	cmp	r3, #0	; 0x0
  46708c:	e3a02001 	mov	r2, #1	; 0x1
  467090:	e1a06001 	mov	r6, r1
  467094:	e5c02028 	strb	r2, [r0, #40]
  467098:	0a000006 	beq	4670b8 <_ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_+0x40>
  46709c:	e1a00003 	mov	r0, r3
  4670a0:	e1a01006 	mov	r1, r6
  4670a4:	e1a02005 	mov	r2, r5
  4670a8:	e5933000 	ldr	r3, [r3]
  4670ac:	e1a0e00f 	mov	lr, pc
  4670b0:	e593f018 	ldr	pc, [r3, #24]
  4670b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4670b8:	e59f0020 	ldr	r0, [pc, #32]	; 4670e0 <_ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_+0x68>
  4670bc:	e3a010a6 	mov	r1, #166	; 0xa6
  4670c0:	e59f201c 	ldr	r2, [pc, #28]	; 4670e4 <_ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_+0x6c>
  4670c4:	e59f301c 	ldr	r3, [pc, #28]	; 4670e8 <_ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_+0x70>
  4670c8:	e08f0000 	add	r0, pc, r0
  4670cc:	e08f2002 	add	r2, pc, r2
  4670d0:	e08f3003 	add	r3, pc, r3
  4670d4:	ebfc28a9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4670d8:	e5943014 	ldr	r3, [r4, #20]
  4670dc:	eaffffee 	b	46709c <_ZN13CCustomCuller22notifyHierarchyChangedEPN6glitch5scene10ISceneNodeES3_+0x24>
  4670e0:	008c2ccc 	.word	0x008c2ccc
  4670e4:	008d3078 	.word	0x008d3078
  4670e8:	008c2d00 	.word	0x008c2d00
