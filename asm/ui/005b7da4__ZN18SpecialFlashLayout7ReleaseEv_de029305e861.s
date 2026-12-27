/* _ZN18SpecialFlashLayout7ReleaseEv
 * SpecialFlashLayout::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17868
 * Address: 0x005b7da4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecialFlashLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17868
 * Status: analysis listing
 */

005b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>:
  5b7da4:	e92d4010 	push	{r4, lr}
  5b7da8:	e1a04000 	mov	r4, r0
  5b7dac:	e5900004 	ldr	r0, [r0, #4]
  5b7db0:	eb119450 	bl	a1cef8 <_ZN7gameswf8RenderFX14unloadTexturesEv>
  5b7db4:	e5943004 	ldr	r3, [r4, #4]
  5b7db8:	e1a00003 	mov	r0, r3
  5b7dbc:	e5933000 	ldr	r3, [r3]
  5b7dc0:	e1a0e00f 	mov	lr, pc
  5b7dc4:	e593f00c 	ldr	pc, [r3, #12]
  5b7dc8:	e5943004 	ldr	r3, [r4, #4]
  5b7dcc:	e3530000 	cmp	r3, #0	; 0x0
  5b7dd0:	0a000003 	beq	5b7de4 <_ZN18SpecialFlashLayout7ReleaseEv+0x40>
  5b7dd4:	e1a00003 	mov	r0, r3
  5b7dd8:	e5933000 	ldr	r3, [r3]
  5b7ddc:	e1a0e00f 	mov	lr, pc
  5b7de0:	e593f004 	ldr	pc, [r3, #4]
  5b7de4:	e3a03000 	mov	r3, #0	; 0x0
  5b7de8:	e5843004 	str	r3, [r4, #4]
  5b7dec:	e8bd8010 	pop	{r4, pc}
