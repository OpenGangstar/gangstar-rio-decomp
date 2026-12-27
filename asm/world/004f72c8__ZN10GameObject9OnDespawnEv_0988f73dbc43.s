/* _ZN10GameObject9OnDespawnEv
 * GameObject::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4971
 * Address: 0x004f72c8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 4971
 * Status: analysis listing
 */

004f72c8 <_ZN10GameObject9OnDespawnEv>:
  4f72c8:	e92d4010 	push	{r4, lr}
  4f72cc:	e1a04000 	mov	r4, r0
  4f72d0:	ebfb509d 	bl	3cb54c <_ZN11LevelObject9OnDespawnEv>
  4f72d4:	e3a01000 	mov	r1, #0	; 0x0
  4f72d8:	e1a00004 	mov	r0, r4
  4f72dc:	e5943000 	ldr	r3, [r4]
  4f72e0:	e1a0e00f 	mov	lr, pc
  4f72e4:	e593f13c 	ldr	pc, [r3, #316]
  4f72e8:	e5943000 	ldr	r3, [r4]
  4f72ec:	e1a00004 	mov	r0, r4
  4f72f0:	e1a0e00f 	mov	lr, pc
  4f72f4:	e593f0cc 	ldr	pc, [r3, #204]
  4f72f8:	e1a00004 	mov	r0, r4
  4f72fc:	ebfb51ac 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4f7300:	e3500000 	cmp	r0, #0	; 0x0
  4f7304:	08bd8010 	popeq	{r4, pc}
  4f7308:	e1a00004 	mov	r0, r4
  4f730c:	e5943000 	ldr	r3, [r4]
  4f7310:	e1a0e00f 	mov	lr, pc
  4f7314:	e593f008 	ldr	pc, [r3, #8]
  4f7318:	e8bd8010 	pop	{r4, pc}
