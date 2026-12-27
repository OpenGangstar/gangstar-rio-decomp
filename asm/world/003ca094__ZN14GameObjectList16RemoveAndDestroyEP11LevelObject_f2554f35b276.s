/* _ZN14GameObjectList16RemoveAndDestroyEP11LevelObject
 * GameObjectList::RemoveAndDestroy(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29602
 * Address: 0x003ca094  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29602
 * Status: analysis listing
 */

003ca094 <_ZN14GameObjectList16RemoveAndDestroyEP11LevelObject>:
  3ca094:	e92d4070 	push	{r4, r5, r6, lr}
  3ca098:	e5903000 	ldr	r3, [r0]
  3ca09c:	e1a04001 	mov	r4, r1
  3ca0a0:	e1a0e00f 	mov	lr, pc
  3ca0a4:	e593f00c 	ldr	pc, [r3, #12]
  3ca0a8:	e5943000 	ldr	r3, [r4]
  3ca0ac:	e1a05000 	mov	r5, r0
  3ca0b0:	e1a00004 	mov	r0, r4
  3ca0b4:	e1a0e00f 	mov	lr, pc
  3ca0b8:	e593f020 	ldr	pc, [r3, #32]
  3ca0bc:	e1a00005 	mov	r0, r5
  3ca0c0:	e8bd8070 	pop	{r4, r5, r6, pc}
