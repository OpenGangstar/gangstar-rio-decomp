/* _ZN9HealthBarD1Ev
 * HealthBar::~HealthBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 924
 * Address: 0x00431b54  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 924
 * Status: analysis listing
 */

00431b54 <_ZN9HealthBarD1Ev>:
  431b54:	e59f2030 	ldr	r2, [pc, #48]	; 431b8c <_ZN9HealthBarD1Ev+0x38>
  431b58:	e59f3030 	ldr	r3, [pc, #48]	; 431b90 <_ZN9HealthBarD1Ev+0x3c>
  431b5c:	e08f2002 	add	r2, pc, r2
  431b60:	e92d4010 	push	{r4, lr}
  431b64:	e7923003 	ldr	r3, [r2, r3]
  431b68:	e1a04000 	mov	r4, r0
  431b6c:	e2832080 	add	r2, r3, #128	; 0x80
  431b70:	e580200c 	str	r2, [r0, #12]
  431b74:	e2832008 	add	r2, r3, #8	; 0x8
  431b78:	e2833060 	add	r3, r3, #96	; 0x60
  431b7c:	e880000c 	stm	r0, {r2, r3}
  431b80:	ebffe1c8 	bl	42a2a8 <_ZN5GaugeD2Ev>
  431b84:	e1a00004 	mov	r0, r4
  431b88:	e8bd8010 	pop	{r4, pc}
  431b8c:	00a53948 	.word	0x00a53948
  431b90:	00003d10 	.word	0x00003d10
