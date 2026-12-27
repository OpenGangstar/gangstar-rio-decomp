/* _ZN21CGameBillboardFactoryD0Ev
 * CGameBillboardFactory::~CGameBillboardFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29786
 * Address: 0x00495588  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameBillboardFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29786
 * Status: analysis listing
 */

00495588 <_ZN21CGameBillboardFactoryD0Ev>:
  495588:	e59f302c 	ldr	r3, [pc, #44]	; 4955bc <_ZN21CGameBillboardFactoryD0Ev+0x34>
  49558c:	e59f202c 	ldr	r2, [pc, #44]	; 4955c0 <_ZN21CGameBillboardFactoryD0Ev+0x38>
  495590:	e08f3003 	add	r3, pc, r3
  495594:	e92d4010 	push	{r4, lr}
  495598:	e7932002 	ldr	r2, [r3, r2]
  49559c:	e1a04000 	mov	r4, r0
  4955a0:	e2822008 	add	r2, r2, #8	; 0x8
  4955a4:	e5802000 	str	r2, [r0]
  4955a8:	eb0de46b 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  4955ac:	e1a00004 	mov	r0, r4
  4955b0:	ebfbdc2b 	bl	38c664 <_ZdlPv>
  4955b4:	e1a00004 	mov	r0, r4
  4955b8:	e8bd8010 	pop	{r4, pc}
  4955bc:	009eff14 	.word	0x009eff14
  4955c0:	00002358 	.word	0x00002358
