/* _ZN11LevelObject18switchFrameActionsEi
 * LevelObject::switchFrameActions(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5192
 * Address: 0x003cace0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 5192
 * Status: analysis listing
 */

003cace0 <_ZN11LevelObject18switchFrameActionsEi>:
  3cace0:	e92d4070 	push	{r4, r5, r6, lr}
  3cace4:	e590300c 	ldr	r3, [r0, #12]
  3cace8:	e1a04000 	mov	r4, r0
  3cacec:	e1a05001 	mov	r5, r1
  3cacf0:	e1a01000 	mov	r1, r0
  3cacf4:	e1a00003 	mov	r0, r3
  3cacf8:	e5933000 	ldr	r3, [r3]
  3cacfc:	e1a0e00f 	mov	lr, pc
  3cad00:	e593f008 	ldr	pc, [r3, #8]
  3cad04:	e1a01004 	mov	r1, r4
  3cad08:	e1a02005 	mov	r2, r5
  3cad0c:	e594000c 	ldr	r0, [r4, #12]
  3cad10:	e8bd4070 	pop	{r4, r5, r6, lr}
  3cad14:	ea084bcf 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
