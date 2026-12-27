/* _ZNK14GameObjectList7ForEachER15ForEachFunctionb
 * GameObjectList::ForEach(ForEachFunction&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34197
 * Address: 0x003ca294  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34197
 * Status: analysis listing
 */

003ca294 <_ZNK14GameObjectList7ForEachER15ForEachFunctionb>:
  3ca294:	e92d4070 	push	{r4, r5, r6, lr}
  3ca298:	e5904008 	ldr	r4, [r0, #8]
  3ca29c:	e1a05001 	mov	r5, r1
  3ca2a0:	e3540000 	cmp	r4, #0	; 0x0
  3ca2a4:	08bd8070 	popeq	{r4, r5, r6, pc}
  3ca2a8:	e1a01004 	mov	r1, r4
  3ca2ac:	e5953000 	ldr	r3, [r5]
  3ca2b0:	e1a00005 	mov	r0, r5
  3ca2b4:	e3a02000 	mov	r2, #0	; 0x0
  3ca2b8:	e1a0e00f 	mov	lr, pc
  3ca2bc:	e593f000 	ldr	pc, [r3]
  3ca2c0:	e5944014 	ldr	r4, [r4, #20]
  3ca2c4:	e3540000 	cmp	r4, #0	; 0x0
  3ca2c8:	1afffff6 	bne	3ca2a8 <_ZNK14GameObjectList7ForEachER15ForEachFunctionb+0x14>
  3ca2cc:	e8bd8070 	pop	{r4, r5, r6, pc}
