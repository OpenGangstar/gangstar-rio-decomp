/* _ZN6Weapon4hideEv
 * Weapon::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17077
 * Address: 0x0044a258  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17077
 * Status: analysis listing
 */

0044a258 <_ZN6Weapon4hideEv>:
  44a258:	e92d4010 	push	{r4, lr}
  44a25c:	e1a04000 	mov	r4, r0
  44a260:	ebfffead 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a264:	e3500001 	cmp	r0, #1	; 0x1
  44a268:	08bd8010 	popeq	{r4, pc}
  44a26c:	e5943024 	ldr	r3, [r4, #36]
  44a270:	e3530000 	cmp	r3, #0	; 0x0
  44a274:	0a00001c 	beq	44a2ec <_ZN6Weapon4hideEv+0x94>
  44a278:	e1a00003 	mov	r0, r3
  44a27c:	e3a01000 	mov	r1, #0	; 0x0
  44a280:	e5933000 	ldr	r3, [r3]
  44a284:	e1a0e00f 	mov	lr, pc
  44a288:	e593f054 	ldr	pc, [r3, #84]
  44a28c:	e1a00004 	mov	r0, r4
  44a290:	ebfffecf 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44a294:	e3500000 	cmp	r0, #0	; 0x0
  44a298:	1a000006 	bne	44a2b8 <_ZN6Weapon4hideEv+0x60>
  44a29c:	e1a00004 	mov	r0, r4
  44a2a0:	ebfffe9d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a2a4:	e3500006 	cmp	r0, #6	; 0x6
  44a2a8:	18bd8010 	popne	{r4, pc}
  44a2ac:	e1a00004 	mov	r0, r4
  44a2b0:	e8bd4010 	pop	{r4, lr}
  44a2b4:	eafff10e 	b	4466f4 <_ZN6Weapon12stopVxnSoundEv>
  44a2b8:	e5943160 	ldr	r3, [r4, #352]
  44a2bc:	e3530000 	cmp	r3, #0	; 0x0
  44a2c0:	0a000013 	beq	44a314 <_ZN6Weapon4hideEv+0xbc>
  44a2c4:	e1a00003 	mov	r0, r3
  44a2c8:	e3a01000 	mov	r1, #0	; 0x0
  44a2cc:	e5933000 	ldr	r3, [r3]
  44a2d0:	e1a0e00f 	mov	lr, pc
  44a2d4:	e593f054 	ldr	pc, [r3, #84]
  44a2d8:	e1a00004 	mov	r0, r4
  44a2dc:	ebfffe8e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a2e0:	e3500006 	cmp	r0, #6	; 0x6
  44a2e4:	18bd8010 	popne	{r4, pc}
  44a2e8:	eaffffef 	b	44a2ac <_ZN6Weapon4hideEv+0x54>
  44a2ec:	e59f0048 	ldr	r0, [pc, #72]	; 44a33c <_ZN6Weapon4hideEv+0xe4>
  44a2f0:	e3a010a6 	mov	r1, #166	; 0xa6
  44a2f4:	e59f2044 	ldr	r2, [pc, #68]	; 44a340 <_ZN6Weapon4hideEv+0xe8>
  44a2f8:	e59f3044 	ldr	r3, [pc, #68]	; 44a344 <_ZN6Weapon4hideEv+0xec>
  44a2fc:	e08f0000 	add	r0, pc, r0
  44a300:	e08f2002 	add	r2, pc, r2
  44a304:	e08f3003 	add	r3, pc, r3
  44a308:	ebfc9c1c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44a30c:	e5943024 	ldr	r3, [r4, #36]
  44a310:	eaffffd8 	b	44a278 <_ZN6Weapon4hideEv+0x20>
  44a314:	e59f002c 	ldr	r0, [pc, #44]	; 44a348 <_ZN6Weapon4hideEv+0xf0>
  44a318:	e3a010a6 	mov	r1, #166	; 0xa6
  44a31c:	e59f2028 	ldr	r2, [pc, #40]	; 44a34c <_ZN6Weapon4hideEv+0xf4>
  44a320:	e59f3028 	ldr	r3, [pc, #40]	; 44a350 <_ZN6Weapon4hideEv+0xf8>
  44a324:	e08f0000 	add	r0, pc, r0
  44a328:	e08f2002 	add	r2, pc, r2
  44a32c:	e08f3003 	add	r3, pc, r3
  44a330:	ebfc9c12 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44a334:	e5943160 	ldr	r3, [r4, #352]
  44a338:	eaffffe1 	b	44a2c4 <_ZN6Weapon4hideEv+0x6c>
  44a33c:	008dfa98 	.word	0x008dfa98
  44a340:	008ecc70 	.word	0x008ecc70
  44a344:	008dfacc 	.word	0x008dfacc
  44a348:	008dfa70 	.word	0x008dfa70
  44a34c:	008ecc48 	.word	0x008ecc48
  44a350:	008dfaa4 	.word	0x008dfaa4
