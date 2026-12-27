/* _ZN3NPC14notifyTargetedEbP9Character
 * NPC::notifyTargeted(bool, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30163
 * Address: 0x004a937c  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30163
 * Status: analysis listing
 */

004a937c <_ZN3NPC14notifyTargetedEbP9Character>:
  4a937c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4a9380:	e59f40e0 	ldr	r4, [pc, #224]	; 4a9468 <_ZN3NPC14notifyTargetedEbP9Character+0xec>
  4a9384:	e59f30e0 	ldr	r3, [pc, #224]	; 4a946c <_ZN3NPC14notifyTargetedEbP9Character+0xf0>
  4a9388:	e1a06000 	mov	r6, r0
  4a938c:	e08f4004 	add	r4, pc, r4
  4a9390:	e1a05001 	mov	r5, r1
  4a9394:	e1a07002 	mov	r7, r2
  4a9398:	e7948003 	ldr	r8, [r4, r3]
  4a939c:	e5983000 	ldr	r3, [r8]
  4a93a0:	e3130001 	tst	r3, #1	; 0x1
  4a93a4:	0a000014 	beq	4a93fc <_ZN3NPC14notifyTargetedEbP9Character+0x80>
  4a93a8:	e3550000 	cmp	r5, #0	; 0x0
  4a93ac:	058656f0 	streq	r5, [r6, #1776]
  4a93b0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4a93b4:	e5973000 	ldr	r3, [r7]
  4a93b8:	e1a00007 	mov	r0, r7
  4a93bc:	e1a0e00f 	mov	lr, pc
  4a93c0:	e593f164 	ldr	pc, [r3, #356]
  4a93c4:	ebfe8254 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4a93c8:	ebfe86fe 	bl	44afc8 <_ZN13WeaponManager13isMeleeWeaponEi>
  4a93cc:	e3500000 	cmp	r0, #0	; 0x0
  4a93d0:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  4a93d4:	e59f3094 	ldr	r3, [pc, #148]	; 4a9470 <_ZN3NPC14notifyTargetedEbP9Character+0xf4>
  4a93d8:	e7943003 	ldr	r3, [r4, r3]
  4a93dc:	e5933000 	ldr	r3, [r3]
  4a93e0:	e1570003 	cmp	r7, r3
  4a93e4:	0a00001b 	beq	4a9458 <_ZN3NPC14notifyTargetedEbP9Character+0xdc>
  4a93e8:	e59636f0 	ldr	r3, [r6, #1776]
  4a93ec:	e3530000 	cmp	r3, #0	; 0x0
  4a93f0:	0a000012 	beq	4a9440 <_ZN3NPC14notifyTargetedEbP9Character+0xc4>
  4a93f4:	e58676f0 	str	r7, [r6, #1776]
  4a93f8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4a93fc:	e1a00008 	mov	r0, r8
  4a9400:	ebfb1eac 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4a9404:	e3500000 	cmp	r0, #0	; 0x0
  4a9408:	0affffe6 	beq	4a93a8 <_ZN3NPC14notifyTargetedEbP9Character+0x2c>
  4a940c:	e59f3060 	ldr	r3, [pc, #96]	; 4a9474 <_ZN3NPC14notifyTargetedEbP9Character+0xf8>
  4a9410:	e794a003 	ldr	sl, [r4, r3]
  4a9414:	e1a0000a 	mov	r0, sl
  4a9418:	eb047b55 	bl	5c8174 <_ZN12EventManagerC1Ev>
  4a941c:	e1a00008 	mov	r0, r8
  4a9420:	ebfb1f52 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4a9424:	e59f304c 	ldr	r3, [pc, #76]	; 4a9478 <_ZN3NPC14notifyTargetedEbP9Character+0xfc>
  4a9428:	e1a0000a 	mov	r0, sl
  4a942c:	e7941003 	ldr	r1, [r4, r3]
  4a9430:	e59f3044 	ldr	r3, [pc, #68]	; 4a947c <_ZN3NPC14notifyTargetedEbP9Character+0x100>
  4a9434:	e7942003 	ldr	r2, [r4, r3]
  4a9438:	ebfb1d78 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4a943c:	eaffffd9 	b	4a93a8 <_ZN3NPC14notifyTargetedEbP9Character+0x2c>
  4a9440:	e5963000 	ldr	r3, [r6]
  4a9444:	e1a00006 	mov	r0, r6
  4a9448:	e3a0100a 	mov	r1, #10	; 0xa
  4a944c:	e1a0e00f 	mov	lr, pc
  4a9450:	e593f0d8 	ldr	pc, [r3, #216]
  4a9454:	eaffffe6 	b	4a93f4 <_ZN3NPC14notifyTargetedEbP9Character+0x78>
  4a9458:	e1a00007 	mov	r0, r7
  4a945c:	e1a01006 	mov	r1, r6
  4a9460:	eb002129 	bl	4b190c <_ZN6Player13onObjectAimedEP11LevelObject>
  4a9464:	eaffffdf 	b	4a93e8 <_ZN3NPC14notifyTargetedEbP9Character+0x6c>
  4a9468:	009dc118 	.word	0x009dc118
  4a946c:	000045cc 	.word	0x000045cc
  4a9470:	00003748 	.word	0x00003748
  4a9474:	000007b0 	.word	0x000007b0
  4a9478:	000039e0 	.word	0x000039e0
  4a947c:	00001838 	.word	0x00001838
