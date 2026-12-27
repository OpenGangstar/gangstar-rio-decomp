/* _ZN9HealthBarD2Ev
 * HealthBar::~HealthBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4058
 * Address: 0x00431b0c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4058
 * Status: analysis listing
 */

00431b0c <_ZN9HealthBarD2Ev>:
  431b0c:	e59f2030 	ldr	r2, [pc, #48]	; 431b44 <_ZN9HealthBarD2Ev+0x38>
  431b10:	e59f3030 	ldr	r3, [pc, #48]	; 431b48 <_ZN9HealthBarD2Ev+0x3c>
  431b14:	e08f2002 	add	r2, pc, r2
  431b18:	e92d4010 	push	{r4, lr}
  431b1c:	e7923003 	ldr	r3, [r2, r3]
  431b20:	e1a04000 	mov	r4, r0
  431b24:	e2832080 	add	r2, r3, #128	; 0x80
  431b28:	e580200c 	str	r2, [r0, #12]
  431b2c:	e2832008 	add	r2, r3, #8	; 0x8
  431b30:	e2833060 	add	r3, r3, #96	; 0x60
  431b34:	e880000c 	stm	r0, {r2, r3}
  431b38:	ebffe1da 	bl	42a2a8 <_ZN5GaugeD2Ev>
  431b3c:	e1a00004 	mov	r0, r4
  431b40:	e8bd8010 	pop	{r4, pc}
  431b44:	00a53990 	.word	0x00a53990
  431b48:	00003d10 	.word	0x00003d10
