/* _ZN6CarBarD2Ev
 * CarBar::~CarBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22438
 * Address: 0x00428690  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22438
 * Status: analysis listing
 */

00428690 <_ZN6CarBarD2Ev>:
  428690:	e59f2030 	ldr	r2, [pc, #48]	; 4286c8 <_ZN6CarBarD2Ev+0x38>
  428694:	e59f3030 	ldr	r3, [pc, #48]	; 4286cc <_ZN6CarBarD2Ev+0x3c>
  428698:	e08f2002 	add	r2, pc, r2
  42869c:	e92d4010 	push	{r4, lr}
  4286a0:	e7923003 	ldr	r3, [r2, r3]
  4286a4:	e1a04000 	mov	r4, r0
  4286a8:	e2832080 	add	r2, r3, #128	; 0x80
  4286ac:	e580200c 	str	r2, [r0, #12]
  4286b0:	e2832008 	add	r2, r3, #8	; 0x8
  4286b4:	e2833060 	add	r3, r3, #96	; 0x60
  4286b8:	e880000c 	stm	r0, {r2, r3}
  4286bc:	eb0006f9 	bl	42a2a8 <_ZN5GaugeD2Ev>
  4286c0:	e1a00004 	mov	r0, r4
  4286c4:	e8bd8010 	pop	{r4, pc}
  4286c8:	00a5ce0c 	.word	0x00a5ce0c
  4286cc:	00003d00 	.word	0x00003d00
