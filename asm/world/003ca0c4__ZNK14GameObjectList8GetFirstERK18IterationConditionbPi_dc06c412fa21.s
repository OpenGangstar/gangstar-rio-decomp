/* _ZNK14GameObjectList8GetFirstERK18IterationConditionbPi
 * GameObjectList::GetFirst(IterationCondition const&, bool, int*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11486
 * Address: 0x003ca0c4  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11486
 * Status: analysis listing
 */

003ca0c4 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>:
  3ca0c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3ca0c8:	e1a05001 	mov	r5, r1
  3ca0cc:	e5901008 	ldr	r1, [r0, #8]
  3ca0d0:	e1a04000 	mov	r4, r0
  3ca0d4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3ca0d8:	e1a07002 	mov	r7, r2
  3ca0dc:	e3510000 	cmp	r1, #0	; 0x0
  3ca0e0:	e1a06003 	mov	r6, r3
  3ca0e4:	01a00001 	moveq	r0, r1
  3ca0e8:	0a00000f 	beq	3ca12c <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi+0x68>
  3ca0ec:	e5953000 	ldr	r3, [r5]
  3ca0f0:	e3560000 	cmp	r6, #0	; 0x0
  3ca0f4:	01a02006 	moveq	r2, r6
  3ca0f8:	e1a00005 	mov	r0, r5
  3ca0fc:	15962000 	ldrne	r2, [r6]
  3ca100:	e5933000 	ldr	r3, [r3]
  3ca104:	e12fff33 	blx	r3
  3ca108:	e3500000 	cmp	r0, #0	; 0x0
  3ca10c:	15940008 	ldrne	r0, [r4, #8]
  3ca110:	1a000005 	bne	3ca12c <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi+0x68>
  3ca114:	e5942008 	ldr	r2, [r4, #8]
  3ca118:	e1a00004 	mov	r0, r4
  3ca11c:	e1a01005 	mov	r1, r5
  3ca120:	e1a03007 	mov	r3, r7
  3ca124:	e58d6000 	str	r6, [sp]
  3ca128:	eb000001 	bl	3ca134 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  3ca12c:	e28dd00c 	add	sp, sp, #12	; 0xc
  3ca130:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
