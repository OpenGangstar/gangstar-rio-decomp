/* _ZN8Tracking11getInstanceEv
 * Tracking::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18447
 * Address: 0x00390b7c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18447
 * Status: analysis listing
 */

00390b7c <_ZN8Tracking11getInstanceEv>:
  390b7c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  390b80:	e59f4068 	ldr	r4, [pc, #104]	; 390bf0 <_ZN8Tracking11getInstanceEv+0x74>
  390b84:	e59f3068 	ldr	r3, [pc, #104]	; 390bf4 <_ZN8Tracking11getInstanceEv+0x78>
  390b88:	e08f4004 	add	r4, pc, r4
  390b8c:	e7946003 	ldr	r6, [r4, r3]
  390b90:	e5963000 	ldr	r3, [r6]
  390b94:	e3130001 	tst	r3, #1	; 0x1
  390b98:	0a000002 	beq	390ba8 <_ZN8Tracking11getInstanceEv+0x2c>
  390b9c:	e59f5054 	ldr	r5, [pc, #84]	; 390bf8 <_ZN8Tracking11getInstanceEv+0x7c>
  390ba0:	e7940005 	ldr	r0, [r4, r5]
  390ba4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390ba8:	e1a00006 	mov	r0, r6
  390bac:	ebff80c1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  390bb0:	e3500000 	cmp	r0, #0	; 0x0
  390bb4:	0afffff8 	beq	390b9c <_ZN8Tracking11getInstanceEv+0x20>
  390bb8:	e59f5038 	ldr	r5, [pc, #56]	; 390bf8 <_ZN8Tracking11getInstanceEv+0x7c>
  390bbc:	e7947005 	ldr	r7, [r4, r5]
  390bc0:	e1a00007 	mov	r0, r7
  390bc4:	eb033170 	bl	45d18c <_ZN8TrackingC1Ev>
  390bc8:	e1a00006 	mov	r0, r6
  390bcc:	ebff8167 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  390bd0:	e59f3024 	ldr	r3, [pc, #36]	; 390bfc <_ZN8Tracking11getInstanceEv+0x80>
  390bd4:	e1a00007 	mov	r0, r7
  390bd8:	e7941003 	ldr	r1, [r4, r3]
  390bdc:	e59f301c 	ldr	r3, [pc, #28]	; 390c00 <_ZN8Tracking11getInstanceEv+0x84>
  390be0:	e7942003 	ldr	r2, [r4, r3]
  390be4:	ebff7f8d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  390be8:	e7940005 	ldr	r0, [r4, r5]
  390bec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390bf0:	00af491c 	.word	0x00af491c
  390bf4:	00003bb8 	.word	0x00003bb8
  390bf8:	000034a8 	.word	0x000034a8
  390bfc:	00002870 	.word	0x00002870
  390c00:	00001838 	.word	0x00001838
