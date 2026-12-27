/* _ZN9Character7ReleaseEv
 * Character::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16370
 * Address: 0x005665e8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16370
 * Status: analysis listing
 */

005665e8 <_ZN9Character7ReleaseEv>:
  5665e8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5665ec:	e5905024 	ldr	r5, [r0, #36]
  5665f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5665f4:	e1a04000 	mov	r4, r0
  5665f8:	e3550000 	cmp	r5, #0	; 0x0
  5665fc:	0a000019 	beq	566668 <_ZN9Character7ReleaseEv+0x80>
  566600:	e5903438 	ldr	r3, [r0, #1080]
  566604:	e5952000 	ldr	r2, [r5]
  566608:	e3530000 	cmp	r3, #0	; 0x0
  56660c:	e5926070 	ldr	r6, [r2, #112]
  566610:	e58d3004 	str	r3, [sp, #4]
  566614:	0a000005 	beq	566630 <_ZN9Character7ReleaseEv+0x48>
  566618:	e5932000 	ldr	r2, [r3]
  56661c:	e3a01001 	mov	r1, #1	; 0x1
  566620:	e512000c 	ldr	r0, [r2, #-12]
  566624:	e2800004 	add	r0, r0, #4	; 0x4
  566628:	e0830000 	add	r0, r3, r0
  56662c:	ebf88183 	bl	386c40 <__aeabi_uwrite8+0x610>
  566630:	e1a00005 	mov	r0, r5
  566634:	e28d1004 	add	r1, sp, #4	; 0x4
  566638:	e12fff36 	blx	r6
  56663c:	e59d5004 	ldr	r5, [sp, #4]
  566640:	e3550000 	cmp	r5, #0	; 0x0
  566644:	0a000007 	beq	566668 <_ZN9Character7ReleaseEv+0x80>
  566648:	e5953000 	ldr	r3, [r5]
  56664c:	e3a01001 	mov	r1, #1	; 0x1
  566650:	e513700c 	ldr	r7, [r3, #-12]
  566654:	e0856007 	add	r6, r5, r7
  566658:	e2860004 	add	r0, r6, #4	; 0x4
  56665c:	ebf88185 	bl	386c78 <__aeabi_uwrite8+0x648>
  566660:	e3500000 	cmp	r0, #0	; 0x0
  566664:	0a00000c 	beq	56669c <_ZN9Character7ReleaseEv+0xb4>
  566668:	e5945848 	ldr	r5, [r4, #2120]
  56666c:	e3550000 	cmp	r5, #0	; 0x0
  566670:	0a000003 	beq	566684 <_ZN9Character7ReleaseEv+0x9c>
  566674:	e1a00005 	mov	r0, r5
  566678:	ebfb9edc 	bl	44e1f0 <_ZN12AIControllerD1Ev>
  56667c:	e1a00005 	mov	r0, r5
  566680:	ebf897f7 	bl	38c664 <_ZdlPv>
  566684:	e3a03000 	mov	r3, #0	; 0x0
  566688:	e1a00004 	mov	r0, r4
  56668c:	e5843848 	str	r3, [r4, #2120]
  566690:	ebf9911c 	bl	3cab08 <_ZN11LevelObject7ReleaseEv>
  566694:	e28dd00c 	add	sp, sp, #12	; 0xc
  566698:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  56669c:	e1a00006 	mov	r0, r6
  5666a0:	e7953007 	ldr	r3, [r5, r7]
  5666a4:	e1a0e00f 	mov	lr, pc
  5666a8:	e593f008 	ldr	pc, [r3, #8]
  5666ac:	e7953007 	ldr	r3, [r5, r7]
  5666b0:	e1a00006 	mov	r0, r6
  5666b4:	e1a0e00f 	mov	lr, pc
  5666b8:	e593f004 	ldr	pc, [r3, #4]
  5666bc:	eaffffe9 	b	566668 <_ZN9Character7ReleaseEv+0x80>
