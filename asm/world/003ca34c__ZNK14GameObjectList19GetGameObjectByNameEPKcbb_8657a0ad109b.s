/* _ZNK14GameObjectList19GetGameObjectByNameEPKcbb
 * GameObjectList::GetGameObjectByName(char const*, bool, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11811
 * Address: 0x003ca34c  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11811
 * Status: analysis listing
 */

003ca34c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>:
  3ca34c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3ca350:	e59f40b4 	ldr	r4, [pc, #180]	; 3ca40c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0xc0>
  3ca354:	e59fc0b4 	ldr	ip, [pc, #180]	; 3ca410 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0xc4>
  3ca358:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3ca35c:	e08f4004 	add	r4, pc, r4
  3ca360:	e1a05001 	mov	r5, r1
  3ca364:	e1a06003 	mov	r6, r3
  3ca368:	e1a0100d 	mov	r1, sp
  3ca36c:	e794c00c 	ldr	ip, [r4, ip]
  3ca370:	e3a03000 	mov	r3, #0	; 0x0
  3ca374:	e58d5004 	str	r5, [sp, #4]
  3ca378:	e28cc008 	add	ip, ip, #8	; 0x8
  3ca37c:	e58dc000 	str	ip, [sp]
  3ca380:	ebffff4f 	bl	3ca0c4 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>
  3ca384:	e3560000 	cmp	r6, #0	; 0x0
  3ca388:	e1a07000 	mov	r7, r0
  3ca38c:	0a000005 	beq	3ca3a8 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x5c>
  3ca390:	e3500000 	cmp	r0, #0	; 0x0
  3ca394:	0a000003 	beq	3ca3a8 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x5c>
  3ca398:	e590304c 	ldr	r3, [r0, #76]
  3ca39c:	e5933010 	ldr	r3, [r3, #16]
  3ca3a0:	e3530004 	cmp	r3, #4	; 0x4
  3ca3a4:	0a000002 	beq	3ca3b4 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x68>
  3ca3a8:	e1a00007 	mov	r0, r7
  3ca3ac:	e28dd00c 	add	sp, sp, #12	; 0xc
  3ca3b0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3ca3b4:	e5903000 	ldr	r3, [r0]
  3ca3b8:	e1a0e00f 	mov	lr, pc
  3ca3bc:	e593f098 	ldr	pc, [r3, #152]
  3ca3c0:	e3500000 	cmp	r0, #0	; 0x0
  3ca3c4:	0afffff7 	beq	3ca3a8 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x5c>
  3ca3c8:	e59f3044 	ldr	r3, [pc, #68]	; 3ca414 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0xc8>
  3ca3cc:	e1a01007 	mov	r1, r7
  3ca3d0:	e5976050 	ldr	r6, [r7, #80]
  3ca3d4:	e7944003 	ldr	r4, [r4, r3]
  3ca3d8:	e1a00004 	mov	r0, r4
  3ca3dc:	eb084c99 	bl	5dd648 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject>
  3ca3e0:	e1a01006 	mov	r1, r6
  3ca3e4:	e1a00004 	mov	r0, r4
  3ca3e8:	eb084c33 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  3ca3ec:	e1a01005 	mov	r1, r5
  3ca3f0:	e1a07000 	mov	r7, r0
  3ca3f4:	eb000d4e 	bl	3cd934 <_ZN11LevelObject7SetNameEPKc>
  3ca3f8:	e1a00004 	mov	r0, r4
  3ca3fc:	e1a01007 	mov	r1, r7
  3ca400:	e3a02000 	mov	r2, #0	; 0x0
  3ca404:	eb084e13 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  3ca408:	eaffffe6 	b	3ca3a8 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x5c>
  3ca40c:	00abb148 	.word	0x00abb148
  3ca410:	00000fa4 	.word	0x00000fa4
  3ca414:	00003600 	.word	0x00003600
