/* _ZN16CCustomIrrFactorD0Ev
 * CCustomIrrFactor::~CCustomIrrFactor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33382
 * Address: 0x00495420  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33382
 * Status: analysis listing
 */

00495420 <_ZN16CCustomIrrFactorD0Ev>:
  495420:	e59f302c 	ldr	r3, [pc, #44]	; 495454 <_ZN16CCustomIrrFactorD0Ev+0x34>
  495424:	e59f202c 	ldr	r2, [pc, #44]	; 495458 <_ZN16CCustomIrrFactorD0Ev+0x38>
  495428:	e08f3003 	add	r3, pc, r3
  49542c:	e92d4010 	push	{r4, lr}
  495430:	e7932002 	ldr	r2, [r3, r2]
  495434:	e1a04000 	mov	r4, r0
  495438:	e2822008 	add	r2, r2, #8	; 0x8
  49543c:	e5802000 	str	r2, [r0]
  495440:	eb0e2672 	bl	81ee10 <_ZN6glitch11CIrrFactoryD2Ev>
  495444:	e1a00004 	mov	r0, r4
  495448:	ebfbdc85 	bl	38c664 <_ZdlPv>
  49544c:	e1a00004 	mov	r0, r4
  495450:	e8bd8010 	pop	{r4, pc}
  495454:	009f007c 	.word	0x009f007c
  495458:	000029b8 	.word	0x000029b8
