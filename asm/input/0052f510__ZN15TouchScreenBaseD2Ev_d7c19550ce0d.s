/* _ZN15TouchScreenBaseD2Ev
 * TouchScreenBase::~TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6425
 * Address: 0x0052f510  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6425
 * Status: analysis listing
 */

0052f510 <_ZN15TouchScreenBaseD2Ev>:
  52f510:	e59f3024 	ldr	r3, [pc, #36]	; 52f53c <_ZN15TouchScreenBaseD2Ev+0x2c>
  52f514:	e59f2024 	ldr	r2, [pc, #36]	; 52f540 <_ZN15TouchScreenBaseD2Ev+0x30>
  52f518:	e08f3003 	add	r3, pc, r3
  52f51c:	e92d4010 	push	{r4, lr}
  52f520:	e7932002 	ldr	r2, [r3, r2]
  52f524:	e1a04000 	mov	r4, r0
  52f528:	e2822008 	add	r2, r2, #8	; 0x8
  52f52c:	e5802000 	str	r2, [r0]
  52f530:	eb000018 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  52f534:	e1a00004 	mov	r0, r4
  52f538:	e8bd8010 	pop	{r4, pc}
  52f53c:	00955f8c 	.word	0x00955f8c
  52f540:	000039f4 	.word	0x000039f4
