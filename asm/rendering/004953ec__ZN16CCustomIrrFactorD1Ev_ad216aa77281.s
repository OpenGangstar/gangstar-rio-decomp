/* _ZN16CCustomIrrFactorD1Ev
 * CCustomIrrFactor::~CCustomIrrFactor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24869
 * Address: 0x004953ec  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24869
 * Status: analysis listing
 */

004953ec <_ZN16CCustomIrrFactorD1Ev>:
  4953ec:	e59f3024 	ldr	r3, [pc, #36]	; 495418 <_ZN16CCustomIrrFactorD1Ev+0x2c>
  4953f0:	e59f2024 	ldr	r2, [pc, #36]	; 49541c <_ZN16CCustomIrrFactorD1Ev+0x30>
  4953f4:	e08f3003 	add	r3, pc, r3
  4953f8:	e92d4010 	push	{r4, lr}
  4953fc:	e7932002 	ldr	r2, [r3, r2]
  495400:	e1a04000 	mov	r4, r0
  495404:	e2822008 	add	r2, r2, #8	; 0x8
  495408:	e5802000 	str	r2, [r0]
  49540c:	eb0e267f 	bl	81ee10 <_ZN6glitch11CIrrFactoryD2Ev>
  495410:	e1a00004 	mov	r0, r4
  495414:	e8bd8010 	pop	{r4, pc}
  495418:	009f00b0 	.word	0x009f00b0
  49541c:	000029b8 	.word	0x000029b8
