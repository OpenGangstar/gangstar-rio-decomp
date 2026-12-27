/* _ZN14Transformation13grabSceneNodeEiPPPvb
 * Transformation::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19013
 * Address: 0x004c8854  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19013
 * Status: analysis listing
 */

004c8854 <_ZN14Transformation13grabSceneNodeEiPPPvb>:
  4c8854:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4c8858:	e1a04000 	mov	r4, r0
  4c885c:	e24dd014 	sub	sp, sp, #20	; 0x14
  4c8860:	ebfc0f83 	bl	3cc674 <_ZN11LevelObject13grabSceneNodeEiPPPvb>
  4c8864:	e5945024 	ldr	r5, [r4, #36]
  4c8868:	e28d6004 	add	r6, sp, #4	; 0x4
  4c886c:	e5943000 	ldr	r3, [r4]
  4c8870:	e1a01004 	mov	r1, r4
  4c8874:	e1a00006 	mov	r0, r6
  4c8878:	e5952000 	ldr	r2, [r5]
  4c887c:	e59270a8 	ldr	r7, [r2, #168]
  4c8880:	e1a0e00f 	mov	lr, pc
  4c8884:	e593f06c 	ldr	pc, [r3, #108]
  4c8888:	e1a01006 	mov	r1, r6
  4c888c:	e1a00005 	mov	r0, r5
  4c8890:	e12fff37 	blx	r7
  4c8894:	e5952000 	ldr	r2, [r5]
  4c8898:	e5943000 	ldr	r3, [r4]
  4c889c:	e1a00004 	mov	r0, r4
  4c88a0:	e59240a0 	ldr	r4, [r2, #160]
  4c88a4:	e1a0e00f 	mov	lr, pc
  4c88a8:	e593f070 	ldr	pc, [r3, #112]
  4c88ac:	e1a01000 	mov	r1, r0
  4c88b0:	e1a00005 	mov	r0, r5
  4c88b4:	e12fff34 	blx	r4
  4c88b8:	e1a00005 	mov	r0, r5
  4c88bc:	e3a01000 	mov	r1, #0	; 0x0
  4c88c0:	eb07410e 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4c88c4:	e1a00005 	mov	r0, r5
  4c88c8:	e28dd014 	add	sp, sp, #20	; 0x14
  4c88cc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
