/* _ZN8ThrowBarD1Ev
 * ThrowBar::~ThrowBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10694
 * Address: 0x0043bd24  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10694
 * Status: analysis listing
 */

0043bd24 <_ZN8ThrowBarD1Ev>:
  43bd24:	e59f2030 	ldr	r2, [pc, #48]	; 43bd5c <_ZN8ThrowBarD1Ev+0x38>
  43bd28:	e59f3030 	ldr	r3, [pc, #48]	; 43bd60 <_ZN8ThrowBarD1Ev+0x3c>
  43bd2c:	e08f2002 	add	r2, pc, r2
  43bd30:	e92d4010 	push	{r4, lr}
  43bd34:	e7923003 	ldr	r3, [r2, r3]
  43bd38:	e1a04000 	mov	r4, r0
  43bd3c:	e2832080 	add	r2, r3, #128	; 0x80
  43bd40:	e580200c 	str	r2, [r0, #12]
  43bd44:	e2832008 	add	r2, r3, #8	; 0x8
  43bd48:	e2833060 	add	r3, r3, #96	; 0x60
  43bd4c:	e880000c 	stm	r0, {r2, r3}
  43bd50:	ebffb954 	bl	42a2a8 <_ZN5GaugeD2Ev>
  43bd54:	e1a00004 	mov	r0, r4
  43bd58:	e8bd8010 	pop	{r4, pc}
  43bd5c:	00a49778 	.word	0x00a49778
  43bd60:	00003584 	.word	0x00003584
