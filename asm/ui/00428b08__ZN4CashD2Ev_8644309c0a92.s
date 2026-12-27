/* _ZN4CashD2Ev
 * Cash::~Cash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16319
 * Address: 0x00428b08  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16319
 * Status: analysis listing
 */

00428b08 <_ZN4CashD2Ev>:
  428b08:	e59f2030 	ldr	r2, [pc, #48]	; 428b40 <_ZN4CashD2Ev+0x38>
  428b0c:	e59f3030 	ldr	r3, [pc, #48]	; 428b44 <_ZN4CashD2Ev+0x3c>
  428b10:	e08f2002 	add	r2, pc, r2
  428b14:	e92d4010 	push	{r4, lr}
  428b18:	e7923003 	ldr	r3, [r2, r3]
  428b1c:	e1a04000 	mov	r4, r0
  428b20:	e2832080 	add	r2, r3, #128	; 0x80
  428b24:	e580200c 	str	r2, [r0, #12]
  428b28:	e2832008 	add	r2, r3, #8	; 0x8
  428b2c:	e2833060 	add	r3, r3, #96	; 0x60
  428b30:	e880000c 	stm	r0, {r2, r3}
  428b34:	eb00263c 	bl	43242c <_ZN10HudElementD2Ev>
  428b38:	e1a00004 	mov	r0, r4
  428b3c:	e8bd8010 	pop	{r4, pc}
  428b40:	00a5c994 	.word	0x00a5c994
  428b44:	00002b74 	.word	0x00002b74
