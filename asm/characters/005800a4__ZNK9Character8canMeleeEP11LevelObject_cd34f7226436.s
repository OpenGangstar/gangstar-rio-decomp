/* _ZNK9Character8canMeleeEP11LevelObject
 * Character::canMelee(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12351
 * Address: 0x005800a4  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12351
 * Status: analysis listing
 */

005800a4 <_ZNK9Character8canMeleeEP11LevelObject>:
  5800a4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5800a8:	e5d03554 	ldrb	r3, [r0, #1364]
  5800ac:	e1a04000 	mov	r4, r0
  5800b0:	e1a05001 	mov	r5, r1
  5800b4:	e3530000 	cmp	r3, #0	; 0x0
  5800b8:	1a000019 	bne	580124 <_ZNK9Character8canMeleeEP11LevelObject+0x80>
  5800bc:	e5903884 	ldr	r3, [r0, #2180]
  5800c0:	e3530000 	cmp	r3, #0	; 0x0
  5800c4:	0a000007 	beq	5800e8 <_ZNK9Character8canMeleeEP11LevelObject+0x44>
  5800c8:	e30038b8 	movw	r3, #2232	; 0x8b8
  5800cc:	e3a01000 	mov	r1, #0	; 0x0
  5800d0:	e18060d3 	ldrd	r6, [r0, r3]
  5800d4:	e3a00c01 	mov	r0, #256	; 0x100
  5800d8:	e0062000 	and	r2, r6, r0
  5800dc:	e0073001 	and	r3, r7, r1
  5800e0:	e3520c01 	cmp	r2, #256	; 0x100
  5800e4:	0a000010 	beq	58012c <_ZNK9Character8canMeleeEP11LevelObject+0x88>
  5800e8:	e5943000 	ldr	r3, [r4]
  5800ec:	e1a00004 	mov	r0, r4
  5800f0:	e1a0e00f 	mov	lr, pc
  5800f4:	e593f164 	ldr	pc, [r3, #356]
  5800f8:	ebfb2778 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  5800fc:	e3500000 	cmp	r0, #0	; 0x0
  580100:	13a00001 	movne	r0, #1	; 0x1
  580104:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  580108:	e5943000 	ldr	r3, [r4]
  58010c:	e1a00004 	mov	r0, r4
  580110:	e1a0e00f 	mov	lr, pc
  580114:	e593f164 	ldr	pc, [r3, #356]
  580118:	ebfb278d 	bl	449f54 <_ZNK6Weapon16isUseableInMeleeEv>
  58011c:	e3500000 	cmp	r0, #0	; 0x0
  580120:	1a000004 	bne	580138 <_ZNK9Character8canMeleeEP11LevelObject+0x94>
  580124:	e3a00000 	mov	r0, #0	; 0x0
  580128:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  58012c:	e3530000 	cmp	r3, #0	; 0x0
  580130:	1affffec 	bne	5800e8 <_ZNK9Character8canMeleeEP11LevelObject+0x44>
  580134:	eafffffa 	b	580124 <_ZNK9Character8canMeleeEP11LevelObject+0x80>
  580138:	e1a00004 	mov	r0, r4
  58013c:	e1a01005 	mov	r1, r5
  580140:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  580144:	eaffa4fc 	b	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
