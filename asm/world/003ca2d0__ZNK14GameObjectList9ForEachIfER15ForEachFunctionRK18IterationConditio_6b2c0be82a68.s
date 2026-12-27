/* _ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb
 * GameObjectList::ForEachIf(ForEachFunction&, IterationCondition const&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8983
 * Address: 0x003ca2d0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8983
 * Status: analysis listing
 */

003ca2d0 <_ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb>:
  3ca2d0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3ca2d4:	e3a0c000 	mov	ip, #0	; 0x0
  3ca2d8:	e24dd014 	sub	sp, sp, #20	; 0x14
  3ca2dc:	e1a06003 	mov	r6, r3
  3ca2e0:	e1a05002 	mov	r5, r2
  3ca2e4:	e1a04001 	mov	r4, r1
  3ca2e8:	e1a0300c 	mov	r3, ip
  3ca2ec:	e1a01002 	mov	r1, r2
  3ca2f0:	e1a02006 	mov	r2, r6
  3ca2f4:	e58dc00c 	str	ip, [sp, #12]
  3ca2f8:	e1a07000 	mov	r7, r0
  3ca2fc:	ebffff70 	bl	3ca0c4 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>
  3ca300:	e2508000 	subs	r8, r0, #0	; 0x0
  3ca304:	0a00000e 	beq	3ca344 <_ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb+0x74>
  3ca308:	e28da00c 	add	sl, sp, #12	; 0xc
  3ca30c:	e1a01008 	mov	r1, r8
  3ca310:	e1a00004 	mov	r0, r4
  3ca314:	e59d200c 	ldr	r2, [sp, #12]
  3ca318:	e5943000 	ldr	r3, [r4]
  3ca31c:	e1a0e00f 	mov	lr, pc
  3ca320:	e593f000 	ldr	pc, [r3]
  3ca324:	e1a02008 	mov	r2, r8
  3ca328:	e1a00007 	mov	r0, r7
  3ca32c:	e1a01005 	mov	r1, r5
  3ca330:	e1a03006 	mov	r3, r6
  3ca334:	e58da000 	str	sl, [sp]
  3ca338:	ebffff7d 	bl	3ca134 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  3ca33c:	e2508000 	subs	r8, r0, #0	; 0x0
  3ca340:	1afffff1 	bne	3ca30c <_ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb+0x3c>
  3ca344:	e28dd014 	add	sp, sp, #20	; 0x14
  3ca348:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
