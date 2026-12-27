/* _ZN17CCustomResFactoryD0Ev
 * CCustomResFactory::~CCustomResFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1972
 * Address: 0x00468094  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomResFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1972
 * Status: analysis listing
 */

00468094 <_ZN17CCustomResFactoryD0Ev>:
  468094:	e59f302c 	ldr	r3, [pc, #44]	; 4680c8 <_ZN17CCustomResFactoryD0Ev+0x34>
  468098:	e59f202c 	ldr	r2, [pc, #44]	; 4680cc <_ZN17CCustomResFactoryD0Ev+0x38>
  46809c:	e08f3003 	add	r3, pc, r3
  4680a0:	e92d4010 	push	{r4, lr}
  4680a4:	e7932002 	ldr	r2, [r3, r2]
  4680a8:	e1a04000 	mov	r4, r0
  4680ac:	e2822008 	add	r2, r2, #8	; 0x8
  4680b0:	e5802000 	str	r2, [r0]
  4680b4:	eb0e99a8 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  4680b8:	e1a00004 	mov	r0, r4
  4680bc:	ebfc9168 	bl	38c664 <_ZdlPv>
  4680c0:	e1a00004 	mov	r0, r4
  4680c4:	e8bd8010 	pop	{r4, pc}
  4680c8:	00a1d408 	.word	0x00a1d408
  4680cc:	000009e4 	.word	0x000009e4
