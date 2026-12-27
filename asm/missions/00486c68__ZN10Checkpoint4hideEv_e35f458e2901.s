/* _ZN10Checkpoint4hideEv
 * Checkpoint::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18428
 * Address: 0x00486c68  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18428
 * Status: analysis listing
 */

00486c68 <_ZN10Checkpoint4hideEv>:
  486c68:	e92d4010 	push	{r4, lr}
  486c6c:	e1a04000 	mov	r4, r0
  486c70:	ebfd134f 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  486c74:	e3500000 	cmp	r0, #0	; 0x0
  486c78:	0a000003 	beq	486c8c <_ZN10Checkpoint4hideEv+0x24>
  486c7c:	e5943000 	ldr	r3, [r4]
  486c80:	e1a00004 	mov	r0, r4
  486c84:	e1a0e00f 	mov	lr, pc
  486c88:	e593f008 	ldr	pc, [r3, #8]
  486c8c:	e5943034 	ldr	r3, [r4, #52]
  486c90:	e1a01004 	mov	r1, r4
  486c94:	e5942008 	ldr	r2, [r4, #8]
  486c98:	e1a00003 	mov	r0, r3
  486c9c:	e3c22002 	bic	r2, r2, #2	; 0x2
  486ca0:	e5842008 	str	r2, [r4, #8]
  486ca4:	e5933000 	ldr	r3, [r3]
  486ca8:	e1a0e00f 	mov	lr, pc
  486cac:	e593f00c 	ldr	pc, [r3, #12]
  486cb0:	e59f3010 	ldr	r3, [pc, #16]	; 486cc8 <_ZN10Checkpoint4hideEv+0x60>
  486cb4:	e1a01004 	mov	r1, r4
  486cb8:	e3a02001 	mov	r2, #1	; 0x1
  486cbc:	e79f0003 	ldr	r0, [pc, r3]
  486cc0:	e8bd4010 	pop	{r4, lr}
  486cc4:	ea055be3 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  486cc8:	00a01de8 	.word	0x00a01de8
