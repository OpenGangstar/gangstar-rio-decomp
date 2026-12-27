/* _ZNK9Character8canBurstEv
 * Character::canBurst() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16820
 * Address: 0x005795c0  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16820
 * Status: analysis listing
 */

005795c0 <_ZNK9Character8canBurstEv>:
  5795c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5795c4:	e59059d8 	ldr	r5, [r0, #2520]
  5795c8:	e1a04000 	mov	r4, r0
  5795cc:	e3550000 	cmp	r5, #0	; 0x0
  5795d0:	159009e0 	ldrne	r0, [r0, #2528]
  5795d4:	0a000040 	beq	5796dc <_ZNK9Character8canBurstEv+0x11c>
  5795d8:	e3500000 	cmp	r0, #0	; 0x0
  5795dc:	1a000004 	bne	5795f4 <_ZNK9Character8canBurstEv+0x34>
  5795e0:	e59439dc 	ldr	r3, [r4, #2524]
  5795e4:	e3530000 	cmp	r3, #0	; 0x0
  5795e8:	1a00001a 	bne	579658 <_ZNK9Character8canBurstEv+0x98>
  5795ec:	e1a00003 	mov	r0, r3
  5795f0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5795f4:	e59f2124 	ldr	r2, [pc, #292]	; 579720 <_ZNK9Character8canBurstEv+0x160>
  5795f8:	e3073abc 	movw	r3, #31420	; 0x7abc
  5795fc:	e3403001 	movt	r3, #1	; 0x1
  579600:	e79f2002 	ldr	r2, [pc, r2]
  579604:	e5922000 	ldr	r2, [r2]
  579608:	e7923003 	ldr	r3, [r2, r3]
  57960c:	e593301c 	ldr	r3, [r3, #28]
  579610:	e1a00003 	mov	r0, r3
  579614:	e5933000 	ldr	r3, [r3]
  579618:	e1a0e00f 	mov	lr, pc
  57961c:	e593f010 	ldr	pc, [r3, #16]
  579620:	e59429e0 	ldr	r2, [r4, #2528]
  579624:	e59439d8 	ldr	r3, [r4, #2520]
  579628:	e0823003 	add	r3, r2, r3
  57962c:	e1530000 	cmp	r3, r0
  579630:	8affffea 	bhi	5795e0 <_ZNK9Character8canBurstEv+0x20>
  579634:	e1a00004 	mov	r0, r4
  579638:	ebffffc4 	bl	579550 <_ZNK9Character20calculateBurstLengthEv>
  57963c:	e3a03000 	mov	r3, #0	; 0x0
  579640:	e58439e0 	str	r3, [r4, #2528]
  579644:	e58409dc 	str	r0, [r4, #2524]
  579648:	ebf8454c 	bl	38ab80 <_ZN11Application7getTimeEv>
  57964c:	e59439dc 	ldr	r3, [r4, #2524]
  579650:	e58409d8 	str	r0, [r4, #2520]
  579654:	eaffffe2 	b	5795e4 <_ZNK9Character8canBurstEv+0x24>
  579658:	e59f30c4 	ldr	r3, [pc, #196]	; 579724 <_ZNK9Character8canBurstEv+0x164>
  57965c:	e3075abc 	movw	r5, #31420	; 0x7abc
  579660:	e3405001 	movt	r5, #1	; 0x1
  579664:	e79f6003 	ldr	r6, [pc, r3]
  579668:	e5963000 	ldr	r3, [r6]
  57966c:	e7933005 	ldr	r3, [r3, r5]
  579670:	e593301c 	ldr	r3, [r3, #28]
  579674:	e1a00003 	mov	r0, r3
  579678:	e5933000 	ldr	r3, [r3]
  57967c:	e1a0e00f 	mov	lr, pc
  579680:	e593f010 	ldr	pc, [r3, #16]
  579684:	e59429dc 	ldr	r2, [r4, #2524]
  579688:	e59439d8 	ldr	r3, [r4, #2520]
  57968c:	e0823003 	add	r3, r2, r3
  579690:	e1530000 	cmp	r3, r0
  579694:	83a03001 	movhi	r3, #1	; 0x1
  579698:	8affffd3 	bhi	5795ec <_ZNK9Character8canBurstEv+0x2c>
  57969c:	e1a00004 	mov	r0, r4
  5796a0:	e3a07000 	mov	r7, #0	; 0x0
  5796a4:	ebffffb7 	bl	579588 <_ZNK9Character18calculateBurstWaitEv>
  5796a8:	e58479dc 	str	r7, [r4, #2524]
  5796ac:	e58409e0 	str	r0, [r4, #2528]
  5796b0:	e5963000 	ldr	r3, [r6]
  5796b4:	e7933005 	ldr	r3, [r3, r5]
  5796b8:	e593301c 	ldr	r3, [r3, #28]
  5796bc:	e1a00003 	mov	r0, r3
  5796c0:	e5933000 	ldr	r3, [r3]
  5796c4:	e1a0e00f 	mov	lr, pc
  5796c8:	e593f010 	ldr	pc, [r3, #16]
  5796cc:	e1a03007 	mov	r3, r7
  5796d0:	e58409d8 	str	r0, [r4, #2520]
  5796d4:	e1a00003 	mov	r0, r3
  5796d8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5796dc:	ebf7df81 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5796e0:	e0803fa0 	add	r3, r0, r0, lsr #31
  5796e4:	e2033001 	and	r3, r3, #1	; 0x1
  5796e8:	e0433fa0 	sub	r3, r3, r0, lsr #31
  5796ec:	e3530000 	cmp	r3, #0	; 0x0
  5796f0:	da000004 	ble	579708 <_ZNK9Character8canBurstEv+0x148>
  5796f4:	e1a00004 	mov	r0, r4
  5796f8:	ebffffa2 	bl	579588 <_ZNK9Character18calculateBurstWaitEv>
  5796fc:	e58459dc 	str	r5, [r4, #2524]
  579700:	e58409e0 	str	r0, [r4, #2528]
  579704:	eaffffb3 	b	5795d8 <_ZNK9Character8canBurstEv+0x18>
  579708:	e1a00004 	mov	r0, r4
  57970c:	ebffff8f 	bl	579550 <_ZNK9Character20calculateBurstLengthEv>
  579710:	e58459e0 	str	r5, [r4, #2528]
  579714:	e1a03000 	mov	r3, r0
  579718:	e58409dc 	str	r0, [r4, #2524]
  57971c:	eaffffb0 	b	5795e4 <_ZNK9Character8canBurstEv+0x24>
  579720:	00910684 	.word	0x00910684
  579724:	00910620 	.word	0x00910620
