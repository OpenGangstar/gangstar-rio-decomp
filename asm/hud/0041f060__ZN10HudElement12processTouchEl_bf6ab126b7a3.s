/* _ZN10HudElement12processTouchEl
 * HudElement::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2553
 * Address: 0x0041f060  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2553
 * Status: analysis listing
 */

0041f060 <_ZN10HudElement12processTouchEl>:
  41f060:	e92d4010 	push	{r4, lr}
  41f064:	e5903000 	ldr	r3, [r0]
  41f068:	e1a04000 	mov	r4, r0
  41f06c:	e1a0e00f 	mov	lr, pc
  41f070:	e593f018 	ldr	pc, [r3, #24]
  41f074:	e3500000 	cmp	r0, #0	; 0x0
  41f078:	08bd8010 	popeq	{r4, pc}
  41f07c:	e5943000 	ldr	r3, [r4]
  41f080:	e1a00004 	mov	r0, r4
  41f084:	e1a0e00f 	mov	lr, pc
  41f088:	e593f020 	ldr	pc, [r3, #32]
  41f08c:	e3500000 	cmp	r0, #0	; 0x0
  41f090:	05943024 	ldreq	r3, [r4, #36]
  41f094:	03833002 	orreq	r3, r3, #2	; 0x2
  41f098:	05843024 	streq	r3, [r4, #36]
  41f09c:	e8bd8010 	pop	{r4, pc}
