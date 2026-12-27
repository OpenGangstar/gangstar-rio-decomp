/* _ZN11CWalkingHud9showGetupEb
 * CWalkingHud::showGetup(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7981
 * Address: 0x00426a48  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7981
 * Status: analysis listing
 */

00426a48 <_ZN11CWalkingHud9showGetupEb>:
  426a48:	e3510000 	cmp	r1, #0	; 0x0
  426a4c:	e92d40d0 	push	{r4, r6, r7, lr}
  426a50:	e1a04000 	mov	r4, r0
  426a54:	0a00000b 	beq	426a88 <_ZN11CWalkingHud9showGetupEb+0x40>
  426a58:	e5903000 	ldr	r3, [r0]
  426a5c:	e1a0e00f 	mov	lr, pc
  426a60:	e593f008 	ldr	pc, [r3, #8]
  426a64:	e3500000 	cmp	r0, #0	; 0x0
  426a68:	1a000013 	bne	426abc <_ZN11CWalkingHud9showGetupEb+0x74>
  426a6c:	e1c460d8 	ldrd	r6, [r4, #8]
  426a70:	e3a00000 	mov	r0, #0	; 0x0
  426a74:	e3a01040 	mov	r1, #64	; 0x40
  426a78:	e1862000 	orr	r2, r6, r0
  426a7c:	e1873001 	orr	r3, r7, r1
  426a80:	e1c420f8 	strd	r2, [r4, #8]
  426a84:	e8bd80d0 	pop	{r4, r6, r7, pc}
  426a88:	e5903010 	ldr	r3, [r0, #16]
  426a8c:	e5933088 	ldr	r3, [r3, #136]
  426a90:	e1a00003 	mov	r0, r3
  426a94:	e5933000 	ldr	r3, [r3]
  426a98:	e1a0e00f 	mov	lr, pc
  426a9c:	e593f010 	ldr	pc, [r3, #16]
  426aa0:	e1c460d8 	ldrd	r6, [r4, #8]
  426aa4:	e3e00000 	mvn	r0, #0	; 0x0
  426aa8:	e3e01040 	mvn	r1, #64	; 0x40
  426aac:	e0062000 	and	r2, r6, r0
  426ab0:	e0073001 	and	r3, r7, r1
  426ab4:	e1c420f8 	strd	r2, [r4, #8]
  426ab8:	e8bd80d0 	pop	{r4, r6, r7, pc}
  426abc:	e5943010 	ldr	r3, [r4, #16]
  426ac0:	e5933088 	ldr	r3, [r3, #136]
  426ac4:	e1a00003 	mov	r0, r3
  426ac8:	e5933000 	ldr	r3, [r3]
  426acc:	e1a0e00f 	mov	lr, pc
  426ad0:	e593f014 	ldr	pc, [r3, #20]
  426ad4:	eaffffe4 	b	426a6c <_ZN11CWalkingHud9showGetupEb+0x24>
