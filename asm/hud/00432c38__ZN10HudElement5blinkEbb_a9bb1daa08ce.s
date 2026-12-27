/* _ZN10HudElement5blinkEbb
 * HudElement::blink(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14277
 * Address: 0x00432c38  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14277
 * Status: analysis listing
 */

00432c38 <_ZN10HudElement5blinkEbb>:
  432c38:	e92d4070 	push	{r4, r5, r6, lr}
  432c3c:	e5903000 	ldr	r3, [r0]
  432c40:	e1a04000 	mov	r4, r0
  432c44:	e1a05001 	mov	r5, r1
  432c48:	e1a06002 	mov	r6, r2
  432c4c:	e1a0e00f 	mov	lr, pc
  432c50:	e593f018 	ldr	pc, [r3, #24]
  432c54:	e3500000 	cmp	r0, #0	; 0x0
  432c58:	1a000001 	bne	432c64 <_ZN10HudElement5blinkEbb+0x2c>
  432c5c:	e3560000 	cmp	r6, #0	; 0x0
  432c60:	0a000005 	beq	432c7c <_ZN10HudElement5blinkEbb+0x44>
  432c64:	e3550000 	cmp	r5, #0	; 0x0
  432c68:	0a000003 	beq	432c7c <_ZN10HudElement5blinkEbb+0x44>
  432c6c:	e5943024 	ldr	r3, [r4, #36]
  432c70:	e3833010 	orr	r3, r3, #16	; 0x10
  432c74:	e5843024 	str	r3, [r4, #36]
  432c78:	e8bd8070 	pop	{r4, r5, r6, pc}
  432c7c:	e5943024 	ldr	r3, [r4, #36]
  432c80:	e3c33010 	bic	r3, r3, #16	; 0x10
  432c84:	e5843024 	str	r3, [r4, #36]
  432c88:	e8bd8070 	pop	{r4, r5, r6, pc}
