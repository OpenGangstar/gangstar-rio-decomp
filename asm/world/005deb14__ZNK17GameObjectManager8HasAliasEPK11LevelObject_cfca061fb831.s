/* _ZNK17GameObjectManager8HasAliasEPK11LevelObject
 * GameObjectManager::HasAlias(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18286
 * Address: 0x005deb14  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 18286
 * Status: analysis listing
 */

005deb14 <_ZNK17GameObjectManager8HasAliasEPK11LevelObject>:
  5deb14:	e590309c 	ldr	r3, [r0, #156]
  5deb18:	e59000a0 	ldr	r0, [r0, #160]
  5deb1c:	ea000002 	b	5deb2c <_ZNK17GameObjectManager8HasAliasEPK11LevelObject+0x18>
  5deb20:	e5132004 	ldr	r2, [r3, #-4]
  5deb24:	e1520001 	cmp	r2, r1
  5deb28:	0a000004 	beq	5deb40 <_ZNK17GameObjectManager8HasAliasEPK11LevelObject+0x2c>
  5deb2c:	e1500003 	cmp	r0, r3
  5deb30:	e2833008 	add	r3, r3, #8	; 0x8
  5deb34:	1afffff9 	bne	5deb20 <_ZNK17GameObjectManager8HasAliasEPK11LevelObject+0xc>
  5deb38:	e3a00000 	mov	r0, #0	; 0x0
  5deb3c:	e12fff1e 	bx	lr
  5deb40:	e3a00001 	mov	r0, #1	; 0x1
  5deb44:	e12fff1e 	bx	lr
