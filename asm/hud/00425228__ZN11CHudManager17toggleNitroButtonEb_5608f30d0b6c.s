/* _ZN11CHudManager17toggleNitroButtonEb
 * CHudManager::toggleNitroButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1184
 * Address: 0x00425228  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 1184
 * Status: analysis listing
 */

00425228 <_ZN11CHudManager17toggleNitroButtonEb>:
  425228:	e3510000 	cmp	r1, #0	; 0x0
  42522c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  425230:	e1a04000 	mov	r4, r0
  425234:	0a00000a 	beq	425264 <_ZN11CHudManager17toggleNitroButtonEb+0x3c>
  425238:	ebfff701 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  42523c:	e3500000 	cmp	r0, #0	; 0x0
  425240:	1a000014 	bne	425298 <_ZN11CHudManager17toggleNitroButtonEb+0x70>
  425244:	e5943004 	ldr	r3, [r4, #4]
  425248:	e3a05c02 	mov	r5, #512	; 0x200
  42524c:	e3a04000 	mov	r4, #0	; 0x0
  425250:	e1c360d8 	ldrd	r6, [r3, #8]
  425254:	e1860004 	orr	r0, r6, r4
  425258:	e1871005 	orr	r1, r7, r5
  42525c:	e1c300f8 	strd	r0, [r3, #8]
  425260:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425264:	e5903090 	ldr	r3, [r0, #144]
  425268:	e3e05c02 	mvn	r5, #512	; 0x200
  42526c:	e1a00003 	mov	r0, r3
  425270:	e5933000 	ldr	r3, [r3]
  425274:	e1a0e00f 	mov	lr, pc
  425278:	e593f010 	ldr	pc, [r3, #16]
  42527c:	e5943004 	ldr	r3, [r4, #4]
  425280:	e3e04000 	mvn	r4, #0	; 0x0
  425284:	e1c360d8 	ldrd	r6, [r3, #8]
  425288:	e0060004 	and	r0, r6, r4
  42528c:	e0071005 	and	r1, r7, r5
  425290:	e1c300f8 	strd	r0, [r3, #8]
  425294:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425298:	e5943090 	ldr	r3, [r4, #144]
  42529c:	e1a00003 	mov	r0, r3
  4252a0:	e5933000 	ldr	r3, [r3]
  4252a4:	e1a0e00f 	mov	lr, pc
  4252a8:	e593f014 	ldr	pc, [r3, #20]
  4252ac:	eaffffe4 	b	425244 <_ZN11CHudManager17toggleNitroButtonEb+0x1c>
