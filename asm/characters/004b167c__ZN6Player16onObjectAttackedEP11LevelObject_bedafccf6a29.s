/* _ZN6Player16onObjectAttackedEP11LevelObject
 * Player::onObjectAttacked(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8447
 * Address: 0x004b167c  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 8447
 * Status: analysis listing
 */

004b167c <_ZN6Player16onObjectAttackedEP11LevelObject>:
  4b167c:	e59f30dc 	ldr	r3, [pc, #220]	; 4b1760 <_ZN6Player16onObjectAttackedEP11LevelObject+0xe4>
  4b1680:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b1684:	e79f5003 	ldr	r5, [pc, r3]
  4b1688:	e1a04001 	mov	r4, r1
  4b168c:	e5956000 	ldr	r6, [r5]
  4b1690:	e3560000 	cmp	r6, #0	; 0x0
  4b1694:	0a000022 	beq	4b1724 <_ZN6Player16onObjectAttackedEP11LevelObject+0xa8>
  4b1698:	e1a00006 	mov	r0, r6
  4b169c:	e1a01004 	mov	r1, r4
  4b16a0:	ebfe814d 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b16a4:	e3500000 	cmp	r0, #0	; 0x0
  4b16a8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4b16ac:	e594304c 	ldr	r3, [r4, #76]
  4b16b0:	e3a01000 	mov	r1, #0	; 0x0
  4b16b4:	e3a00002 	mov	r0, #2	; 0x2
  4b16b8:	e1c361d8 	ldrd	r6, [r3, #24]
  4b16bc:	e0062000 	and	r2, r6, r0
  4b16c0:	e0073001 	and	r3, r7, r1
  4b16c4:	e1921003 	orrs	r1, r2, r3
  4b16c8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4b16cc:	e5942050 	ldr	r2, [r4, #80]
  4b16d0:	e59f308c 	ldr	r3, [pc, #140]	; 4b1764 <_ZN6Player16onObjectAttackedEP11LevelObject+0xe8>
  4b16d4:	e79f3003 	ldr	r3, [pc, r3]
  4b16d8:	e1a01302 	lsl	r1, r2, #6
  4b16dc:	e5933010 	ldr	r3, [r3, #16]
  4b16e0:	e0412182 	sub	r2, r1, r2, lsl #3
  4b16e4:	e0833002 	add	r3, r3, r2
  4b16e8:	e5932028 	ldr	r2, [r3, #40]
  4b16ec:	e5933024 	ldr	r3, [r3, #36]
  4b16f0:	e1530002 	cmp	r3, r2
  4b16f4:	0a000006 	beq	4b1714 <_ZN6Player16onObjectAttackedEP11LevelObject+0x98>
  4b16f8:	e5933000 	ldr	r3, [r3]
  4b16fc:	e3530000 	cmp	r3, #0	; 0x0
  4b1700:	ba000003 	blt	4b1714 <_ZN6Player16onObjectAttackedEP11LevelObject+0x98>
  4b1704:	ebfb7e16 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1708:	e3a01007 	mov	r1, #7	; 0x7
  4b170c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b1710:	eafe8016 	b	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1714:	ebfb7e12 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1718:	e3a01005 	mov	r1, #5	; 0x5
  4b171c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b1720:	eafe8012 	b	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1724:	e59f103c 	ldr	r1, [pc, #60]	; 4b1768 <_ZN6Player16onObjectAttackedEP11LevelObject+0xec>
  4b1728:	e3a02085 	mov	r2, #133	; 0x85
  4b172c:	e3a03001 	mov	r3, #1	; 0x1
  4b1730:	e3a00080 	mov	r0, #128	; 0x80
  4b1734:	e08f1001 	add	r1, pc, r1
  4b1738:	ebfb6adb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b173c:	e1a06000 	mov	r6, r0
  4b1740:	ebfe7dd2 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b1744:	e5856000 	str	r6, [r5]
  4b1748:	e1a00006 	mov	r0, r6
  4b174c:	e1a01004 	mov	r1, r4
  4b1750:	ebfe8121 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b1754:	e3500000 	cmp	r0, #0	; 0x0
  4b1758:	1affffd3 	bne	4b16ac <_ZN6Player16onObjectAttackedEP11LevelObject+0x30>
  4b175c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b1760:	009d6a74 	.word	0x009d6a74
  4b1764:	009d73d0 	.word	0x009d73d0
  4b1768:	00878830 	.word	0x00878830
