/* _ZN6CarBarD1Ev
 * CarBar::~CarBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30202
 * Address: 0x004286d8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30202
 * Status: analysis listing
 */

004286d8 <_ZN6CarBarD1Ev>:
  4286d8:	e59f2030 	ldr	r2, [pc, #48]	; 428710 <_ZN6CarBarD1Ev+0x38>
  4286dc:	e59f3030 	ldr	r3, [pc, #48]	; 428714 <_ZN6CarBarD1Ev+0x3c>
  4286e0:	e08f2002 	add	r2, pc, r2
  4286e4:	e92d4010 	push	{r4, lr}
  4286e8:	e7923003 	ldr	r3, [r2, r3]
  4286ec:	e1a04000 	mov	r4, r0
  4286f0:	e2832080 	add	r2, r3, #128	; 0x80
  4286f4:	e580200c 	str	r2, [r0, #12]
  4286f8:	e2832008 	add	r2, r3, #8	; 0x8
  4286fc:	e2833060 	add	r3, r3, #96	; 0x60
  428700:	e880000c 	stm	r0, {r2, r3}
  428704:	eb0006e7 	bl	42a2a8 <_ZN5GaugeD2Ev>
  428708:	e1a00004 	mov	r0, r4
  42870c:	e8bd8010 	pop	{r4, pc}
  428710:	00a5cdc4 	.word	0x00a5cdc4
  428714:	00003d00 	.word	0x00003d00
