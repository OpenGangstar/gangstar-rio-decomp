/* _ZN17CCustomResFactoryD1Ev
 * CCustomResFactory::~CCustomResFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26786
 * Address: 0x00468060  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomResFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26786
 * Status: analysis listing
 */

00468060 <_ZN17CCustomResFactoryD1Ev>:
  468060:	e59f3024 	ldr	r3, [pc, #36]	; 46808c <_ZN17CCustomResFactoryD1Ev+0x2c>
  468064:	e59f2024 	ldr	r2, [pc, #36]	; 468090 <_ZN17CCustomResFactoryD1Ev+0x30>
  468068:	e08f3003 	add	r3, pc, r3
  46806c:	e92d4010 	push	{r4, lr}
  468070:	e7932002 	ldr	r2, [r3, r2]
  468074:	e1a04000 	mov	r4, r0
  468078:	e2822008 	add	r2, r2, #8	; 0x8
  46807c:	e5802000 	str	r2, [r0]
  468080:	eb0e99b5 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  468084:	e1a00004 	mov	r0, r4
  468088:	e8bd8010 	pop	{r4, pc}
  46808c:	00a1d43c 	.word	0x00a1d43c
  468090:	000009e4 	.word	0x000009e4
