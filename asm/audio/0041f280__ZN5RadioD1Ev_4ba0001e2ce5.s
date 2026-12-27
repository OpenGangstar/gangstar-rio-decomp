/* _ZN5RadioD1Ev
 * Radio::~Radio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16730
 * Address: 0x0041f280  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16730
 * Status: analysis listing
 */

0041f280 <_ZN5RadioD1Ev>:
  41f280:	e59f2030 	ldr	r2, [pc, #48]	; 41f2b8 <_ZN5RadioD1Ev+0x38>
  41f284:	e59f3030 	ldr	r3, [pc, #48]	; 41f2bc <_ZN5RadioD1Ev+0x3c>
  41f288:	e08f2002 	add	r2, pc, r2
  41f28c:	e92d4010 	push	{r4, lr}
  41f290:	e7923003 	ldr	r3, [r2, r3]
  41f294:	e1a04000 	mov	r4, r0
  41f298:	e283208c 	add	r2, r3, #140	; 0x8c
  41f29c:	e580200c 	str	r2, [r0, #12]
  41f2a0:	e2832008 	add	r2, r3, #8	; 0x8
  41f2a4:	e283306c 	add	r3, r3, #108	; 0x6c
  41f2a8:	e880000c 	stm	r0, {r2, r3}
  41f2ac:	eb006cb7 	bl	43a590 <_ZN13SlideSelectorD2Ev>
  41f2b0:	e1a00004 	mov	r0, r4
  41f2b4:	e8bd8010 	pop	{r4, pc}
  41f2b8:	00a6621c 	.word	0x00a6621c
  41f2bc:	000040c0 	.word	0x000040c0
