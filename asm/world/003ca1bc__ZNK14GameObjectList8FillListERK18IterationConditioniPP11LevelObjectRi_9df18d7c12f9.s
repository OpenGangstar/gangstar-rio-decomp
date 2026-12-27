/* _ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib
 * GameObjectList::FillList(IterationCondition const&, int, LevelObject**, int&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 534
 * Address: 0x003ca1bc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 534
 * Status: analysis listing
 */

003ca1bc <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib>:
  3ca1bc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3ca1c0:	e24dd010 	sub	sp, sp, #16	; 0x10
  3ca1c4:	e28d600c 	add	r6, sp, #12	; 0xc
  3ca1c8:	e1a07002 	mov	r7, r2
  3ca1cc:	e59d4030 	ldr	r4, [sp, #48]
  3ca1d0:	e1a09003 	mov	r9, r3
  3ca1d4:	e5dd5034 	ldrb	r5, [sp, #52]
  3ca1d8:	e3a03000 	mov	r3, #0	; 0x0
  3ca1dc:	e1a0a000 	mov	sl, r0
  3ca1e0:	e1a08001 	mov	r8, r1
  3ca1e4:	e5843000 	str	r3, [r4]
  3ca1e8:	e1a02005 	mov	r2, r5
  3ca1ec:	e1a03006 	mov	r3, r6
  3ca1f0:	ebffffb3 	bl	3ca0c4 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>
  3ca1f4:	e2502000 	subs	r2, r0, #0	; 0x0
  3ca1f8:	0a000013 	beq	3ca24c <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x90>
  3ca1fc:	e5943000 	ldr	r3, [r4]
  3ca200:	e1530007 	cmp	r3, r7
  3ca204:	0a000020 	beq	3ca28c <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0xd0>
  3ca208:	e3590000 	cmp	r9, #0	; 0x0
  3ca20c:	1a000003 	bne	3ca220 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x64>
  3ca210:	ea000013 	b	3ca264 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0xa8>
  3ca214:	e5943000 	ldr	r3, [r4]
  3ca218:	e1530007 	cmp	r3, r7
  3ca21c:	0a00001a 	beq	3ca28c <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0xd0>
  3ca220:	e7892103 	str	r2, [r9, r3, lsl #2]
  3ca224:	e1a0000a 	mov	r0, sl
  3ca228:	e594c000 	ldr	ip, [r4]
  3ca22c:	e1a01008 	mov	r1, r8
  3ca230:	e1a03005 	mov	r3, r5
  3ca234:	e28cc001 	add	ip, ip, #1	; 0x1
  3ca238:	e584c000 	str	ip, [r4]
  3ca23c:	e58d6000 	str	r6, [sp]
  3ca240:	ebffffbb 	bl	3ca134 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  3ca244:	e2502000 	subs	r2, r0, #0	; 0x0
  3ca248:	1afffff1 	bne	3ca214 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x58>
  3ca24c:	e3a00001 	mov	r0, #1	; 0x1
  3ca250:	e28dd010 	add	sp, sp, #16	; 0x10
  3ca254:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3ca258:	e5943000 	ldr	r3, [r4]
  3ca25c:	e1530007 	cmp	r3, r7
  3ca260:	0a000009 	beq	3ca28c <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0xd0>
  3ca264:	e2833001 	add	r3, r3, #1	; 0x1
  3ca268:	e1a0000a 	mov	r0, sl
  3ca26c:	e5843000 	str	r3, [r4]
  3ca270:	e1a01008 	mov	r1, r8
  3ca274:	e1a03005 	mov	r3, r5
  3ca278:	e58d6000 	str	r6, [sp]
  3ca27c:	ebffffac 	bl	3ca134 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  3ca280:	e2502000 	subs	r2, r0, #0	; 0x0
  3ca284:	1afffff3 	bne	3ca258 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x9c>
  3ca288:	eaffffef 	b	3ca24c <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x90>
  3ca28c:	e3a00000 	mov	r0, #0	; 0x0
  3ca290:	eaffffee 	b	3ca250 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x94>
