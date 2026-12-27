/* _ZN4CashD1Ev
 * Cash::~Cash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6164
 * Address: 0x00428b50  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6164
 * Status: analysis listing
 */

00428b50 <_ZN4CashD1Ev>:
  428b50:	e59f2030 	ldr	r2, [pc, #48]	; 428b88 <_ZN4CashD1Ev+0x38>
  428b54:	e59f3030 	ldr	r3, [pc, #48]	; 428b8c <_ZN4CashD1Ev+0x3c>
  428b58:	e08f2002 	add	r2, pc, r2
  428b5c:	e92d4010 	push	{r4, lr}
  428b60:	e7923003 	ldr	r3, [r2, r3]
  428b64:	e1a04000 	mov	r4, r0
  428b68:	e2832080 	add	r2, r3, #128	; 0x80
  428b6c:	e580200c 	str	r2, [r0, #12]
  428b70:	e2832008 	add	r2, r3, #8	; 0x8
  428b74:	e2833060 	add	r3, r3, #96	; 0x60
  428b78:	e880000c 	stm	r0, {r2, r3}
  428b7c:	eb00262a 	bl	43242c <_ZN10HudElementD2Ev>
  428b80:	e1a00004 	mov	r0, r4
  428b84:	e8bd8010 	pop	{r4, pc}
  428b88:	00a5c94c 	.word	0x00a5c94c
  428b8c:	00002b74 	.word	0x00002b74
