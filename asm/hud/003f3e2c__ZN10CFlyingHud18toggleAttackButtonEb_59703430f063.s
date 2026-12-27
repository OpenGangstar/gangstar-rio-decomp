/* _ZN10CFlyingHud18toggleAttackButtonEb
 * CFlyingHud::toggleAttackButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27732
 * Address: 0x003f3e2c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27732
 * Status: analysis listing
 */

003f3e2c <_ZN10CFlyingHud18toggleAttackButtonEb>:
  3f3e2c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3f3e30:	e5d03004 	ldrb	r3, [r0, #4]
  3f3e34:	e3530000 	cmp	r3, #0	; 0x0
  3f3e38:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f3e3c:	e3510000 	cmp	r1, #0	; 0x0
  3f3e40:	1a00000c 	bne	3f3e78 <_ZN10CFlyingHud18toggleAttackButtonEb+0x4c>
  3f3e44:	e5903010 	ldr	r3, [r0, #16]
  3f3e48:	e3e06801 	mvn	r6, #65536	; 0x10000
  3f3e4c:	e1c080d8 	ldrd	r8, [r0, #8]
  3f3e50:	e3e07000 	mvn	r7, #0	; 0x0
  3f3e54:	e0084006 	and	r4, r8, r6
  3f3e58:	e0095007 	and	r5, r9, r7
  3f3e5c:	e1c040f8 	strd	r4, [r0, #8]
  3f3e60:	e5933078 	ldr	r3, [r3, #120]
  3f3e64:	e1a00003 	mov	r0, r3
  3f3e68:	e5933000 	ldr	r3, [r3]
  3f3e6c:	e1a0e00f 	mov	lr, pc
  3f3e70:	e593f010 	ldr	pc, [r3, #16]
  3f3e74:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f3e78:	e5903010 	ldr	r3, [r0, #16]
  3f3e7c:	e3a06801 	mov	r6, #65536	; 0x10000
  3f3e80:	e1c080d8 	ldrd	r8, [r0, #8]
  3f3e84:	e3a07000 	mov	r7, #0	; 0x0
  3f3e88:	e1884006 	orr	r4, r8, r6
  3f3e8c:	e1895007 	orr	r5, r9, r7
  3f3e90:	e1c040f8 	strd	r4, [r0, #8]
  3f3e94:	e5933078 	ldr	r3, [r3, #120]
  3f3e98:	e1a00003 	mov	r0, r3
  3f3e9c:	e5933000 	ldr	r3, [r3]
  3f3ea0:	e1a0e00f 	mov	lr, pc
  3f3ea4:	e593f014 	ldr	pc, [r3, #20]
  3f3ea8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
