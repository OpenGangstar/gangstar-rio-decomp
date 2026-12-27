/* _ZN10BackgroundD2Ev
 * Background::~Background()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23655
 * Address: 0x00428458  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23655
 * Status: analysis listing
 */

00428458 <_ZN10BackgroundD2Ev>:
  428458:	e59f2030 	ldr	r2, [pc, #48]	; 428490 <_ZN10BackgroundD2Ev+0x38>
  42845c:	e59f3030 	ldr	r3, [pc, #48]	; 428494 <_ZN10BackgroundD2Ev+0x3c>
  428460:	e08f2002 	add	r2, pc, r2
  428464:	e92d4010 	push	{r4, lr}
  428468:	e7923003 	ldr	r3, [r2, r3]
  42846c:	e1a04000 	mov	r4, r0
  428470:	e2832080 	add	r2, r3, #128	; 0x80
  428474:	e580200c 	str	r2, [r0, #12]
  428478:	e2832008 	add	r2, r3, #8	; 0x8
  42847c:	e2833060 	add	r3, r3, #96	; 0x60
  428480:	e880000c 	stm	r0, {r2, r3}
  428484:	eb0027e8 	bl	43242c <_ZN10HudElementD2Ev>
  428488:	e1a00004 	mov	r0, r4
  42848c:	e8bd8010 	pop	{r4, pc}
  428490:	00a5d044 	.word	0x00a5d044
  428494:	00003c98 	.word	0x00003c98
