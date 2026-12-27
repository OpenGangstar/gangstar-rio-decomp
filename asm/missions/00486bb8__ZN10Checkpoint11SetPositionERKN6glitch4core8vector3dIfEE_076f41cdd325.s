/* _ZN10Checkpoint11SetPositionERKN6glitch4core8vector3dIfEE
 * Checkpoint::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11144
 * Address: 0x00486bb8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11144
 * Status: analysis listing
 */

00486bb8 <_ZN10Checkpoint11SetPositionERKN6glitch4core8vector3dIfEE>:
  486bb8:	e92d4070 	push	{r4, r5, r6, lr}
  486bbc:	e1a04000 	mov	r4, r0
  486bc0:	e1a05001 	mov	r5, r1
  486bc4:	eb010744 	bl	4c88dc <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>
  486bc8:	e5944024 	ldr	r4, [r4, #36]
  486bcc:	e3540000 	cmp	r4, #0	; 0x0
  486bd0:	08bd8070 	popeq	{r4, r5, r6, pc}
  486bd4:	e1a01005 	mov	r1, r5
  486bd8:	e1a00004 	mov	r0, r4
  486bdc:	e5943000 	ldr	r3, [r4]
  486be0:	e1a0e00f 	mov	lr, pc
  486be4:	e593f0a8 	ldr	pc, [r3, #168]
  486be8:	e1a00004 	mov	r0, r4
  486bec:	e3a01000 	mov	r1, #0	; 0x0
  486bf0:	e8bd4070 	pop	{r4, r5, r6, lr}
  486bf4:	ea084841 	b	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
