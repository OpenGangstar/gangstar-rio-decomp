/* _ZNK17GameObjectManager8GetAliasEPK11LevelObject
 * GameObjectManager::GetAlias(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6262
 * Address: 0x005debc4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 6262
 * Status: analysis listing
 */

005debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>:
  5debc4:	e590309c 	ldr	r3, [r0, #156]
  5debc8:	e59000a0 	ldr	r0, [r0, #160]
  5debcc:	ea000002 	b	5debdc <_ZNK17GameObjectManager8GetAliasEPK11LevelObject+0x18>
  5debd0:	e5132004 	ldr	r2, [r3, #-4]
  5debd4:	e1520001 	cmp	r2, r1
  5debd8:	0a000004 	beq	5debf0 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject+0x2c>
  5debdc:	e1500003 	cmp	r0, r3
  5debe0:	e2833008 	add	r3, r3, #8	; 0x8
  5debe4:	1afffff9 	bne	5debd0 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject+0xc>
  5debe8:	e3a00000 	mov	r0, #0	; 0x0
  5debec:	e12fff1e 	bx	lr
  5debf0:	e5130008 	ldr	r0, [r3, #-8]
  5debf4:	e12fff1e 	bx	lr
