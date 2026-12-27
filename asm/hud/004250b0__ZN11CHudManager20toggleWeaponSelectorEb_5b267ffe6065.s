/* _ZN11CHudManager20toggleWeaponSelectorEb
 * CHudManager::toggleWeaponSelector(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24134
 * Address: 0x004250b0  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 24134
 * Status: analysis listing
 */

004250b0 <_ZN11CHudManager20toggleWeaponSelectorEb>:
  4250b0:	e3510000 	cmp	r1, #0	; 0x0
  4250b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4250b8:	e1a04000 	mov	r4, r0
  4250bc:	0a00000a 	beq	4250ec <_ZN11CHudManager20toggleWeaponSelectorEb+0x3c>
  4250c0:	ebfff75f 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  4250c4:	e3500000 	cmp	r0, #0	; 0x0
  4250c8:	1a000014 	bne	425120 <_ZN11CHudManager20toggleWeaponSelectorEb+0x70>
  4250cc:	e5943004 	ldr	r3, [r4, #4]
  4250d0:	e3a05000 	mov	r5, #0	; 0x0
  4250d4:	e3a04c01 	mov	r4, #256	; 0x100
  4250d8:	e1c360d8 	ldrd	r6, [r3, #8]
  4250dc:	e1860004 	orr	r0, r6, r4
  4250e0:	e1871005 	orr	r1, r7, r5
  4250e4:	e1c300f8 	strd	r0, [r3, #8]
  4250e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4250ec:	e59030f8 	ldr	r3, [r0, #248]
  4250f0:	e3e05000 	mvn	r5, #0	; 0x0
  4250f4:	e1a00003 	mov	r0, r3
  4250f8:	e5933000 	ldr	r3, [r3]
  4250fc:	e1a0e00f 	mov	lr, pc
  425100:	e593f010 	ldr	pc, [r3, #16]
  425104:	e5943004 	ldr	r3, [r4, #4]
  425108:	e3e04c01 	mvn	r4, #256	; 0x100
  42510c:	e1c360d8 	ldrd	r6, [r3, #8]
  425110:	e0060004 	and	r0, r6, r4
  425114:	e0071005 	and	r1, r7, r5
  425118:	e1c300f8 	strd	r0, [r3, #8]
  42511c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425120:	e59430f8 	ldr	r3, [r4, #248]
  425124:	e1a00003 	mov	r0, r3
  425128:	e5933000 	ldr	r3, [r3]
  42512c:	e1a0e00f 	mov	lr, pc
  425130:	e593f014 	ldr	pc, [r3, #20]
  425134:	eaffffe4 	b	4250cc <_ZN11CHudManager20toggleWeaponSelectorEb+0x1c>
