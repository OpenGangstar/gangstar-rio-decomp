/* _ZN13CLightFactoryD0Ev
 * CLightFactory::~CLightFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32554
 * Address: 0x0045562c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32554
 * Status: analysis listing
 */

0045562c <_ZN13CLightFactoryD0Ev>:
  45562c:	e59f302c 	ldr	r3, [pc, #44]	; 455660 <_ZN13CLightFactoryD0Ev+0x34>
  455630:	e59f202c 	ldr	r2, [pc, #44]	; 455664 <_ZN13CLightFactoryD0Ev+0x38>
  455634:	e08f3003 	add	r3, pc, r3
  455638:	e92d4010 	push	{r4, lr}
  45563c:	e7932002 	ldr	r2, [r3, r2]
  455640:	e1a04000 	mov	r4, r0
  455644:	e2822008 	add	r2, r2, #8	; 0x8
  455648:	e5802000 	str	r2, [r0]
  45564c:	eb0ee442 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  455650:	e1a00004 	mov	r0, r4
  455654:	ebfcdc02 	bl	38c664 <_ZdlPv>
  455658:	e1a00004 	mov	r0, r4
  45565c:	e8bd8010 	pop	{r4, pc}
  455660:	00a2fe70 	.word	0x00a2fe70
  455664:	00000e78 	.word	0x00000e78
