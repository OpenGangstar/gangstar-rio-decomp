/* _ZN20CCustomLowResFactoryD0Ev
 * CCustomLowResFactory::~CCustomLowResFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32104
 * Address: 0x00390fec  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomLowResFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32104
 * Status: analysis listing
 */

00390fec <_ZN20CCustomLowResFactoryD0Ev>:
  390fec:	e59f302c 	ldr	r3, [pc, #44]	; 391020 <_ZN20CCustomLowResFactoryD0Ev+0x34>
  390ff0:	e59f202c 	ldr	r2, [pc, #44]	; 391024 <_ZN20CCustomLowResFactoryD0Ev+0x38>
  390ff4:	e08f3003 	add	r3, pc, r3
  390ff8:	e92d4010 	push	{r4, lr}
  390ffc:	e7932002 	ldr	r2, [r3, r2]
  391000:	e1a04000 	mov	r4, r0
  391004:	e2822008 	add	r2, r2, #8	; 0x8
  391008:	e5802000 	str	r2, [r0]
  39100c:	eb11f5d2 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  391010:	e1a00004 	mov	r0, r4
  391014:	ebffed92 	bl	38c664 <_ZdlPv>
  391018:	e1a00004 	mov	r0, r4
  39101c:	e8bd8010 	pop	{r4, pc}
  391020:	00af44b0 	.word	0x00af44b0
  391024:	000009e4 	.word	0x000009e4
