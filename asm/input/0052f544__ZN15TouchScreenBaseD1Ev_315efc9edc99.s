/* _ZN15TouchScreenBaseD1Ev
 * TouchScreenBase::~TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4831
 * Address: 0x0052f544  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4831
 * Status: analysis listing
 */

0052f544 <_ZN15TouchScreenBaseD1Ev>:
  52f544:	e59f3024 	ldr	r3, [pc, #36]	; 52f570 <_ZN15TouchScreenBaseD1Ev+0x2c>
  52f548:	e59f2024 	ldr	r2, [pc, #36]	; 52f574 <_ZN15TouchScreenBaseD1Ev+0x30>
  52f54c:	e08f3003 	add	r3, pc, r3
  52f550:	e92d4010 	push	{r4, lr}
  52f554:	e7932002 	ldr	r2, [r3, r2]
  52f558:	e1a04000 	mov	r4, r0
  52f55c:	e2822008 	add	r2, r2, #8	; 0x8
  52f560:	e5802000 	str	r2, [r0]
  52f564:	eb00000b 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  52f568:	e1a00004 	mov	r0, r4
  52f56c:	e8bd8010 	pop	{r4, pc}
  52f570:	00955f58 	.word	0x00955f58
  52f574:	000039f4 	.word	0x000039f4
