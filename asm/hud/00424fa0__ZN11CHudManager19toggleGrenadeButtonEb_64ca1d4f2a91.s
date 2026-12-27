/* _ZN11CHudManager19toggleGrenadeButtonEb
 * CHudManager::toggleGrenadeButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11432
 * Address: 0x00424fa0  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 11432
 * Status: analysis listing
 */

00424fa0 <_ZN11CHudManager19toggleGrenadeButtonEb>:
  424fa0:	e3510000 	cmp	r1, #0	; 0x0
  424fa4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  424fa8:	e1a04000 	mov	r4, r0
  424fac:	0a00000a 	beq	424fdc <_ZN11CHudManager19toggleGrenadeButtonEb+0x3c>
  424fb0:	ebfff7a3 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  424fb4:	e3500000 	cmp	r0, #0	; 0x0
  424fb8:	1a000014 	bne	425010 <_ZN11CHudManager19toggleGrenadeButtonEb+0x70>
  424fbc:	e5943004 	ldr	r3, [r4, #4]
  424fc0:	e3a05080 	mov	r5, #128	; 0x80
  424fc4:	e3a04000 	mov	r4, #0	; 0x0
  424fc8:	e1c360d8 	ldrd	r6, [r3, #8]
  424fcc:	e1860004 	orr	r0, r6, r4
  424fd0:	e1871005 	orr	r1, r7, r5
  424fd4:	e1c300f8 	strd	r0, [r3, #8]
  424fd8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  424fdc:	e590308c 	ldr	r3, [r0, #140]
  424fe0:	e3e05080 	mvn	r5, #128	; 0x80
  424fe4:	e1a00003 	mov	r0, r3
  424fe8:	e5933000 	ldr	r3, [r3]
  424fec:	e1a0e00f 	mov	lr, pc
  424ff0:	e593f010 	ldr	pc, [r3, #16]
  424ff4:	e5943004 	ldr	r3, [r4, #4]
  424ff8:	e3e04000 	mvn	r4, #0	; 0x0
  424ffc:	e1c360d8 	ldrd	r6, [r3, #8]
  425000:	e0060004 	and	r0, r6, r4
  425004:	e0071005 	and	r1, r7, r5
  425008:	e1c300f8 	strd	r0, [r3, #8]
  42500c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425010:	e594308c 	ldr	r3, [r4, #140]
  425014:	e1a00003 	mov	r0, r3
  425018:	e5933000 	ldr	r3, [r3]
  42501c:	e1a0e00f 	mov	lr, pc
  425020:	e593f014 	ldr	pc, [r3, #20]
  425024:	eaffffe4 	b	424fbc <_ZN11CHudManager19toggleGrenadeButtonEb+0x1c>
