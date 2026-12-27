/* _ZN14GameObjectListD2Ev
 * GameObjectList::~GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32061
 * Address: 0x003c9ef0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32061
 * Status: analysis listing
 */

003c9ef0 <_ZN14GameObjectListD2Ev>:
  3c9ef0:	e59f3024 	ldr	r3, [pc, #36]	; 3c9f1c <_ZN14GameObjectListD2Ev+0x2c>
  3c9ef4:	e59f2024 	ldr	r2, [pc, #36]	; 3c9f20 <_ZN14GameObjectListD2Ev+0x30>
  3c9ef8:	e08f3003 	add	r3, pc, r3
  3c9efc:	e92d4010 	push	{r4, lr}
  3c9f00:	e7932002 	ldr	r2, [r3, r2]
  3c9f04:	e1a04000 	mov	r4, r0
  3c9f08:	e2822008 	add	r2, r2, #8	; 0x8
  3c9f0c:	e5802000 	str	r2, [r0]
  3c9f10:	eb000017 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  3c9f14:	e1a00004 	mov	r0, r4
  3c9f18:	e8bd8010 	pop	{r4, pc}
  3c9f1c:	00abb5ac 	.word	0x00abb5ac
  3c9f20:	00000958 	.word	0x00000958
