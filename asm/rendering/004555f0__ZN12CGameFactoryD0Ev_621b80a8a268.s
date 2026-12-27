/* _ZN12CGameFactoryD0Ev
 * CGameFactory::~CGameFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11684
 * Address: 0x004555f0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory; source candidate from embedded path
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Alias symbol indices: 11684
 * Status: analysis listing
 */

004555f0 <_ZN12CGameFactoryD0Ev>:
  4555f0:	e59f302c 	ldr	r3, [pc, #44]	; 455624 <_ZN12CGameFactoryD0Ev+0x34>
  4555f4:	e59f202c 	ldr	r2, [pc, #44]	; 455628 <_ZN12CGameFactoryD0Ev+0x38>
  4555f8:	e08f3003 	add	r3, pc, r3
  4555fc:	e92d4010 	push	{r4, lr}
  455600:	e7932002 	ldr	r2, [r3, r2]
  455604:	e1a04000 	mov	r4, r0
  455608:	e2822008 	add	r2, r2, #8	; 0x8
  45560c:	e5802000 	str	r2, [r0]
  455610:	eb0ee451 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  455614:	e1a00004 	mov	r0, r4
  455618:	ebfcdc11 	bl	38c664 <_ZdlPv>
  45561c:	e1a00004 	mov	r0, r4
  455620:	e8bd8010 	pop	{r4, pc}
  455624:	00a2feac 	.word	0x00a2feac
  455628:	000022c0 	.word	0x000022c0
