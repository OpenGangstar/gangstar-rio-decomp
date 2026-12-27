/* _ZN20CCustomLowResFactoryD1Ev
 * CCustomLowResFactory::~CCustomLowResFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20678
 * Address: 0x00390fb8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomLowResFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20678
 * Status: analysis listing
 */

00390fb8 <_ZN20CCustomLowResFactoryD1Ev>:
  390fb8:	e59f3024 	ldr	r3, [pc, #36]	; 390fe4 <_ZN20CCustomLowResFactoryD1Ev+0x2c>
  390fbc:	e59f2024 	ldr	r2, [pc, #36]	; 390fe8 <_ZN20CCustomLowResFactoryD1Ev+0x30>
  390fc0:	e08f3003 	add	r3, pc, r3
  390fc4:	e92d4010 	push	{r4, lr}
  390fc8:	e7932002 	ldr	r2, [r3, r2]
  390fcc:	e1a04000 	mov	r4, r0
  390fd0:	e2822008 	add	r2, r2, #8	; 0x8
  390fd4:	e5802000 	str	r2, [r0]
  390fd8:	eb11f5df 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  390fdc:	e1a00004 	mov	r0, r4
  390fe0:	e8bd8010 	pop	{r4, pc}
  390fe4:	00af44e4 	.word	0x00af44e4
  390fe8:	000009e4 	.word	0x000009e4
