/* _ZN11LevelObject10NewAndLoadERKN7Structs15GameObjectBasicEb
 * LevelObject::NewAndLoad(Structs::GameObjectBasic const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22598
 * Address: 0x003ca7b0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 22598
 * Status: analysis listing
 */

003ca7b0 <_ZN11LevelObject10NewAndLoadERKN7Structs15GameObjectBasicEb>:
  3ca7b0:	e92d4070 	push	{r4, r5, r6, lr}
  3ca7b4:	e1a05000 	mov	r5, r0
  3ca7b8:	e1a00001 	mov	r0, r1
  3ca7bc:	ebffff42 	bl	3ca4cc <_ZN11LevelObject3NewEb>
  3ca7c0:	e1a01005 	mov	r1, r5
  3ca7c4:	e3a02000 	mov	r2, #0	; 0x0
  3ca7c8:	e1a04000 	mov	r4, r0
  3ca7cc:	eb000151 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  3ca7d0:	e1a00004 	mov	r0, r4
  3ca7d4:	e5943000 	ldr	r3, [r4]
  3ca7d8:	e1a0e00f 	mov	lr, pc
  3ca7dc:	e593f03c 	ldr	pc, [r3, #60]
  3ca7e0:	e1a00004 	mov	r0, r4
  3ca7e4:	e8bd8070 	pop	{r4, r5, r6, pc}
