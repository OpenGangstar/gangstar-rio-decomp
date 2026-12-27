/* _ZN4Item20removeAllPlacedItemsEv
 * Item::removeAllPlacedItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33138
 * Address: 0x0048ab88  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33138
 * Status: analysis listing
 */

0048ab88 <_ZN4Item20removeAllPlacedItemsEv>:
  48ab88:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  48ab8c:	e59f707c 	ldr	r7, [pc, #124]	; 48ac10 <_ZN4Item20removeAllPlacedItemsEv+0x88>
  48ab90:	e59f807c 	ldr	r8, [pc, #124]	; 48ac14 <_ZN4Item20removeAllPlacedItemsEv+0x8c>
  48ab94:	e08f7007 	add	r7, pc, r7
  48ab98:	e7973008 	ldr	r3, [r7, r8]
  48ab9c:	e5932004 	ldr	r2, [r3, #4]
  48aba0:	e5933000 	ldr	r3, [r3]
  48aba4:	e0632002 	rsb	r2, r3, r2
  48aba8:	e1b02122 	lsrs	r2, r2, #2
  48abac:	0a000014 	beq	48ac04 <_ZN4Item20removeAllPlacedItemsEv+0x7c>
  48abb0:	e3a06000 	mov	r6, #0	; 0x0
  48abb4:	e59fa05c 	ldr	sl, [pc, #92]	; 48ac18 <_ZN4Item20removeAllPlacedItemsEv+0x90>
  48abb8:	e1a04006 	mov	r4, r6
  48abbc:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  48abc0:	e2844001 	add	r4, r4, #1	; 0x1
  48abc4:	e1a00003 	mov	r0, r3
  48abc8:	e5933000 	ldr	r3, [r3]
  48abcc:	e1a0e00f 	mov	lr, pc
  48abd0:	e593f008 	ldr	pc, [r3, #8]
  48abd4:	e7975008 	ldr	r5, [r7, r8]
  48abd8:	e3a02000 	mov	r2, #0	; 0x0
  48abdc:	e797000a 	ldr	r0, [r7, sl]
  48abe0:	e5953000 	ldr	r3, [r5]
  48abe4:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  48abe8:	e1a06004 	mov	r6, r4
  48abec:	eb055110 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  48abf0:	e5952004 	ldr	r2, [r5, #4]
  48abf4:	e5953000 	ldr	r3, [r5]
  48abf8:	e0632002 	rsb	r2, r3, r2
  48abfc:	e1540142 	cmp	r4, r2, asr #2
  48ac00:	3affffed 	bcc	48abbc <_ZN4Item20removeAllPlacedItemsEv+0x34>
  48ac04:	e7972008 	ldr	r2, [r7, r8]
  48ac08:	e5823004 	str	r3, [r2, #4]
  48ac0c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  48ac10:	009fa910 	.word	0x009fa910
  48ac14:	0000496c 	.word	0x0000496c
  48ac18:	00003600 	.word	0x00003600
