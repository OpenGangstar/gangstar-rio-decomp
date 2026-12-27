/* _ZN11CWalkingHud10showSprintEb
 * CWalkingHud::showSprint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14735
 * Address: 0x004269b8  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14735
 * Status: analysis listing
 */

004269b8 <_ZN11CWalkingHud10showSprintEb>:
  4269b8:	e3510000 	cmp	r1, #0	; 0x0
  4269bc:	e92d40d0 	push	{r4, r6, r7, lr}
  4269c0:	e1a04000 	mov	r4, r0
  4269c4:	0a00000b 	beq	4269f8 <_ZN11CWalkingHud10showSprintEb+0x40>
  4269c8:	e5903000 	ldr	r3, [r0]
  4269cc:	e1a0e00f 	mov	lr, pc
  4269d0:	e593f008 	ldr	pc, [r3, #8]
  4269d4:	e3500000 	cmp	r0, #0	; 0x0
  4269d8:	1a000013 	bne	426a2c <_ZN11CWalkingHud10showSprintEb+0x74>
  4269dc:	e1c460d8 	ldrd	r6, [r4, #8]
  4269e0:	e3a00000 	mov	r0, #0	; 0x0
  4269e4:	e3a01004 	mov	r1, #4	; 0x4
  4269e8:	e1862000 	orr	r2, r6, r0
  4269ec:	e1873001 	orr	r3, r7, r1
  4269f0:	e1c420f8 	strd	r2, [r4, #8]
  4269f4:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4269f8:	e5903010 	ldr	r3, [r0, #16]
  4269fc:	e593309c 	ldr	r3, [r3, #156]
  426a00:	e1a00003 	mov	r0, r3
  426a04:	e5933000 	ldr	r3, [r3]
  426a08:	e1a0e00f 	mov	lr, pc
  426a0c:	e593f010 	ldr	pc, [r3, #16]
  426a10:	e1c460d8 	ldrd	r6, [r4, #8]
  426a14:	e3e00000 	mvn	r0, #0	; 0x0
  426a18:	e3e01004 	mvn	r1, #4	; 0x4
  426a1c:	e0062000 	and	r2, r6, r0
  426a20:	e0073001 	and	r3, r7, r1
  426a24:	e1c420f8 	strd	r2, [r4, #8]
  426a28:	e8bd80d0 	pop	{r4, r6, r7, pc}
  426a2c:	e5943010 	ldr	r3, [r4, #16]
  426a30:	e593309c 	ldr	r3, [r3, #156]
  426a34:	e1a00003 	mov	r0, r3
  426a38:	e5933000 	ldr	r3, [r3]
  426a3c:	e1a0e00f 	mov	lr, pc
  426a40:	e593f014 	ldr	pc, [r3, #20]
  426a44:	eaffffe4 	b	4269dc <_ZN11CWalkingHud10showSprintEb+0x24>
