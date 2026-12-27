/* _ZN12CGameFactoryD1Ev
 * CGameFactory::~CGameFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23247
 * Address: 0x004555bc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory; source candidate from embedded path
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Alias symbol indices: 23247
 * Status: analysis listing
 */

004555bc <_ZN12CGameFactoryD1Ev>:
  4555bc:	e59f3024 	ldr	r3, [pc, #36]	; 4555e8 <_ZN12CGameFactoryD1Ev+0x2c>
  4555c0:	e59f2024 	ldr	r2, [pc, #36]	; 4555ec <_ZN12CGameFactoryD1Ev+0x30>
  4555c4:	e08f3003 	add	r3, pc, r3
  4555c8:	e92d4010 	push	{r4, lr}
  4555cc:	e7932002 	ldr	r2, [r3, r2]
  4555d0:	e1a04000 	mov	r4, r0
  4555d4:	e2822008 	add	r2, r2, #8	; 0x8
  4555d8:	e5802000 	str	r2, [r0]
  4555dc:	eb0ee45e 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  4555e0:	e1a00004 	mov	r0, r4
  4555e4:	e8bd8010 	pop	{r4, pc}
  4555e8:	00a2fee0 	.word	0x00a2fee0
  4555ec:	000022c0 	.word	0x000022c0
