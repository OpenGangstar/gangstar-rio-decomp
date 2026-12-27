/* _ZN5RadioD0Ev
 * Radio::~Radio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28262
 * Address: 0x0041f2c8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28262
 * Status: analysis listing
 */

0041f2c8 <_ZN5RadioD0Ev>:
  41f2c8:	e59f2038 	ldr	r2, [pc, #56]	; 41f308 <_ZN5RadioD0Ev+0x40>
  41f2cc:	e59f3038 	ldr	r3, [pc, #56]	; 41f30c <_ZN5RadioD0Ev+0x44>
  41f2d0:	e08f2002 	add	r2, pc, r2
  41f2d4:	e92d4010 	push	{r4, lr}
  41f2d8:	e7923003 	ldr	r3, [r2, r3]
  41f2dc:	e1a04000 	mov	r4, r0
  41f2e0:	e283208c 	add	r2, r3, #140	; 0x8c
  41f2e4:	e580200c 	str	r2, [r0, #12]
  41f2e8:	e2832008 	add	r2, r3, #8	; 0x8
  41f2ec:	e283306c 	add	r3, r3, #108	; 0x6c
  41f2f0:	e880000c 	stm	r0, {r2, r3}
  41f2f4:	eb006ca5 	bl	43a590 <_ZN13SlideSelectorD2Ev>
  41f2f8:	e1a00004 	mov	r0, r4
  41f2fc:	ebfdb4d8 	bl	38c664 <_ZdlPv>
  41f300:	e1a00004 	mov	r0, r4
  41f304:	e8bd8010 	pop	{r4, pc}
  41f308:	00a661d4 	.word	0x00a661d4
  41f30c:	000040c0 	.word	0x000040c0
