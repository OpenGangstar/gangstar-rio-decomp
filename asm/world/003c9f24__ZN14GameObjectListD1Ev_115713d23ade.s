/* _ZN14GameObjectListD1Ev
 * GameObjectList::~GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16522
 * Address: 0x003c9f24  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16522
 * Status: analysis listing
 */

003c9f24 <_ZN14GameObjectListD1Ev>:
  3c9f24:	e59f3024 	ldr	r3, [pc, #36]	; 3c9f50 <_ZN14GameObjectListD1Ev+0x2c>
  3c9f28:	e59f2024 	ldr	r2, [pc, #36]	; 3c9f54 <_ZN14GameObjectListD1Ev+0x30>
  3c9f2c:	e08f3003 	add	r3, pc, r3
  3c9f30:	e92d4010 	push	{r4, lr}
  3c9f34:	e7932002 	ldr	r2, [r3, r2]
  3c9f38:	e1a04000 	mov	r4, r0
  3c9f3c:	e2822008 	add	r2, r2, #8	; 0x8
  3c9f40:	e5802000 	str	r2, [r0]
  3c9f44:	eb00000a 	bl	3c9f74 <_ZN14GameObjectList5ClearEv>
  3c9f48:	e1a00004 	mov	r0, r4
  3c9f4c:	e8bd8010 	pop	{r4, pc}
  3c9f50:	00abb578 	.word	0x00abb578
  3c9f54:	00000958 	.word	0x00000958
