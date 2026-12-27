/* _ZN6Weapon12playVxnSoundEv
 * Weapon::playVxnSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11627
 * Address: 0x0044661c  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11627
 * Status: analysis listing
 */

0044661c <_ZN6Weapon12playVxnSoundEv>:
  44661c:	e59f30bc 	ldr	r3, [pc, #188]	; 4466e0 <_ZN6Weapon12playVxnSoundEv+0xc4>
  446620:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  446624:	e79f5003 	ldr	r5, [pc, r3]
  446628:	e24dd044 	sub	sp, sp, #68	; 0x44
  44662c:	e1a04000 	mov	r4, r0
  446630:	e5957000 	ldr	r7, [r5]
  446634:	e3570000 	cmp	r7, #0	; 0x0
  446638:	0a00001b 	beq	4466ac <_ZN6Weapon12playVxnSoundEv+0x90>
  44663c:	e5943050 	ldr	r3, [r4, #80]
  446640:	e3530050 	cmp	r3, #80	; 0x50
  446644:	0a000003 	beq	446658 <_ZN6Weapon12playVxnSoundEv+0x3c>
  446648:	e3a03001 	mov	r3, #1	; 0x1
  44664c:	e5c43159 	strb	r3, [r4, #345]
  446650:	e28dd044 	add	sp, sp, #68	; 0x44
  446654:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  446658:	e28d6034 	add	r6, sp, #52	; 0x34
  44665c:	e1a01004 	mov	r1, r4
  446660:	e1a00006 	mov	r0, r6
  446664:	e5943000 	ldr	r3, [r4]
  446668:	e1a0e00f 	mov	lr, pc
  44666c:	e593f06c 	ldr	pc, [r3, #108]
  446670:	e59f206c 	ldr	r2, [pc, #108]	; 4466e4 <_ZN6Weapon12playVxnSoundEv+0xc8>
  446674:	e28d5008 	add	r5, sp, #8	; 0x8
  446678:	e1a01007 	mov	r1, r7
  44667c:	e08f2002 	add	r2, pc, r2
  446680:	e1a03006 	mov	r3, r6
  446684:	e1a00005 	mov	r0, r5
  446688:	e3a0c001 	mov	ip, #1	; 0x1
  44668c:	e58dc000 	str	ip, [sp]
  446690:	eb003851 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  446694:	e2840e12 	add	r0, r4, #288	; 0x120
  446698:	e1a01005 	mov	r1, r5
  44669c:	eb1348b8 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4466a0:	e1a00005 	mov	r0, r5
  4466a4:	eb134853 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4466a8:	eaffffe6 	b	446648 <_ZN6Weapon12playVxnSoundEv+0x2c>
  4466ac:	eb132809 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4466b0:	e59f1030 	ldr	r1, [pc, #48]	; 4466e8 <_ZN6Weapon12playVxnSoundEv+0xcc>
  4466b4:	e30021df 	movw	r2, #479	; 0x1df
  4466b8:	e3a03001 	mov	r3, #1	; 0x1
  4466bc:	e08f1001 	add	r1, pc, r1
  4466c0:	e1a06000 	mov	r6, r0
  4466c4:	e3a00f56 	mov	r0, #344	; 0x158
  4466c8:	ebfd16f7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4466cc:	e1a01006 	mov	r1, r6
  4466d0:	e1a07000 	mov	r7, r0
  4466d4:	eb03e7cd 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4466d8:	e5857000 	str	r7, [r5]
  4466dc:	eaffffd6 	b	44663c <_ZN6Weapon12playVxnSoundEv+0x20>
  4466e0:	00a40954 	.word	0x00a40954
  4466e4:	008f0360 	.word	0x008f0360
  4466e8:	008e387c 	.word	0x008e387c
