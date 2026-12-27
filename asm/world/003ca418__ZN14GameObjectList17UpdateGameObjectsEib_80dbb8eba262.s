/* _ZN14GameObjectList17UpdateGameObjectsEib
 * GameObjectList::UpdateGameObjects(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4224
 * Address: 0x003ca418  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4224
 * Status: analysis listing
 */

003ca418 <_ZN14GameObjectList17UpdateGameObjectsEib>:
  3ca418:	e92d4070 	push	{r4, r5, r6, lr}
  3ca41c:	e5903008 	ldr	r3, [r0, #8]
  3ca420:	e1a04001 	mov	r4, r1
  3ca424:	e3530000 	cmp	r3, #0	; 0x0
  3ca428:	08bd8070 	popeq	{r4, r5, r6, pc}
  3ca42c:	e3520000 	cmp	r2, #0	; 0x0
  3ca430:	0a000003 	beq	3ca444 <_ZN14GameObjectList17UpdateGameObjectsEib+0x2c>
  3ca434:	e5933014 	ldr	r3, [r3, #20]
  3ca438:	e3530000 	cmp	r3, #0	; 0x0
  3ca43c:	1afffffc 	bne	3ca434 <_ZN14GameObjectList17UpdateGameObjectsEib+0x1c>
  3ca440:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ca444:	e5935014 	ldr	r5, [r3, #20]
  3ca448:	e1a00003 	mov	r0, r3
  3ca44c:	e1a01004 	mov	r1, r4
  3ca450:	e5933000 	ldr	r3, [r3]
  3ca454:	e1a0e00f 	mov	lr, pc
  3ca458:	e593f0c0 	ldr	pc, [r3, #192]
  3ca45c:	e2553000 	subs	r3, r5, #0	; 0x0
  3ca460:	1afffff7 	bne	3ca444 <_ZN14GameObjectList17UpdateGameObjectsEib+0x2c>
  3ca464:	e8bd8070 	pop	{r4, r5, r6, pc}
