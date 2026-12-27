/* _ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE
 * Character::Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13139
 * Address: 0x00566740  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13139
 * Status: analysis listing
 */

00566740 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>:
  566740:	e92d4070 	push	{r4, r5, r6, lr}
  566744:	e1a05001 	mov	r5, r1
  566748:	e1a04000 	mov	r4, r0
  56674c:	ebf99171 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  566750:	e595304c 	ldr	r3, [r5, #76]
  566754:	e1a00004 	mov	r0, r4
  566758:	e3a01001 	mov	r1, #1	; 0x1
  56675c:	e5843678 	str	r3, [r4, #1656]
  566760:	e8bd4070 	pop	{r4, r5, r6, lr}
  566764:	eaf99db8 	b	3cde4c <_ZN11LevelObject11setTypeFlagEi>
