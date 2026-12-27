/* _ZN14GameObjectList3AddEP11LevelObjectb
 * GameObjectList::Add(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23357
 * Address: 0x003c9fdc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23357
 * Status: analysis listing
 */

003c9fdc <_ZN14GameObjectList3AddEP11LevelObjectb>:
  3c9fdc:	e590c008 	ldr	ip, [r0, #8]
  3c9fe0:	e35c0000 	cmp	ip, #0	; 0x0
  3c9fe4:	05801008 	streq	r1, [r0, #8]
  3c9fe8:	0580100c 	streq	r1, [r0, #12]
  3c9fec:	05810034 	streq	r0, [r1, #52]
  3c9ff0:	012fff1e 	bxeq	lr
  3c9ff4:	e590200c 	ldr	r2, [r0, #12]
  3c9ff8:	eaffffff 	b	3c9ffc <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_>
