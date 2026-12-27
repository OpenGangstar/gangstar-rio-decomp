/* _ZN14GameObjectList11InsertAfterEP11LevelObjectS1_
 * GameObjectList::InsertAfter(LevelObject*, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14268
 * Address: 0x003c9ffc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14268
 * Status: analysis listing
 */

003c9ffc <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_>:
  3c9ffc:	e5923014 	ldr	r3, [r2, #20]
  3ca000:	e3530000 	cmp	r3, #0	; 0x0
  3ca004:	15831010 	strne	r1, [r3, #16]
  3ca008:	15813014 	strne	r3, [r1, #20]
  3ca00c:	e5821014 	str	r1, [r2, #20]
  3ca010:	e5812010 	str	r2, [r1, #16]
  3ca014:	e590300c 	ldr	r3, [r0, #12]
  3ca018:	e1530002 	cmp	r3, r2
  3ca01c:	0580100c 	streq	r1, [r0, #12]
  3ca020:	e5810034 	str	r0, [r1, #52]
  3ca024:	e12fff1e 	bx	lr
