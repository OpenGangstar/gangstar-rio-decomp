/* _ZN10Checkpoint4showEv
 * Checkpoint::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30130
 * Address: 0x00486bf8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30130
 * Status: analysis listing
 */

00486bf8 <_ZN10Checkpoint4showEv>:
  486bf8:	e92d4010 	push	{r4, lr}
  486bfc:	e1a04000 	mov	r4, r0
  486c00:	ebfd136b 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  486c04:	e3500000 	cmp	r0, #0	; 0x0
  486c08:	0a000006 	beq	486c28 <_ZN10Checkpoint4showEv+0x30>
  486c0c:	e3a01000 	mov	r1, #0	; 0x0
  486c10:	e594c000 	ldr	ip, [r4]
  486c14:	e1a00004 	mov	r0, r4
  486c18:	e1a02001 	mov	r2, r1
  486c1c:	e3a03001 	mov	r3, #1	; 0x1
  486c20:	e1a0e00f 	mov	lr, pc
  486c24:	e59cf004 	ldr	pc, [ip, #4]
  486c28:	e5943034 	ldr	r3, [r4, #52]
  486c2c:	e1a01004 	mov	r1, r4
  486c30:	e5942008 	ldr	r2, [r4, #8]
  486c34:	e1a00003 	mov	r0, r3
  486c38:	e3822002 	orr	r2, r2, #2	; 0x2
  486c3c:	e5842008 	str	r2, [r4, #8]
  486c40:	e5933000 	ldr	r3, [r3]
  486c44:	e1a0e00f 	mov	lr, pc
  486c48:	e593f00c 	ldr	pc, [r3, #12]
  486c4c:	e59f3010 	ldr	r3, [pc, #16]	; 486c64 <_ZN10Checkpoint4showEv+0x6c>
  486c50:	e1a01004 	mov	r1, r4
  486c54:	e3a02000 	mov	r2, #0	; 0x0
  486c58:	e79f0003 	ldr	r0, [pc, r3]
  486c5c:	e8bd4010 	pop	{r4, lr}
  486c60:	ea055bfc 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  486c64:	00a01e4c 	.word	0x00a01e4c
