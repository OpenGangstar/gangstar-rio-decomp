/* _ZN21CHijackWithFadeFactoyD0Ev
 * CHijackWithFadeFactoy::~CHijackWithFadeFactoy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 316
 * Address: 0x004556f4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CHijackWithFadeFactoy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 316
 * Status: analysis listing
 */

004556f4 <_ZN21CHijackWithFadeFactoyD0Ev>:
  4556f4:	e59f302c 	ldr	r3, [pc, #44]	; 455728 <_ZN21CHijackWithFadeFactoyD0Ev+0x34>
  4556f8:	e59f202c 	ldr	r2, [pc, #44]	; 45572c <_ZN21CHijackWithFadeFactoyD0Ev+0x38>
  4556fc:	e08f3003 	add	r3, pc, r3
  455700:	e92d4010 	push	{r4, lr}
  455704:	e7932002 	ldr	r2, [r3, r2]
  455708:	e1a04000 	mov	r4, r0
  45570c:	e2822008 	add	r2, r2, #8	; 0x8
  455710:	e5802000 	str	r2, [r0]
  455714:	eb0ee410 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  455718:	e1a00004 	mov	r0, r4
  45571c:	ebfcdbd0 	bl	38c664 <_ZdlPv>
  455720:	e1a00004 	mov	r0, r4
  455724:	e8bd8010 	pop	{r4, pc}
  455728:	00a2fda8 	.word	0x00a2fda8
  45572c:	00000e78 	.word	0x00000e78
