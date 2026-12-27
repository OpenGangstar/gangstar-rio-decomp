/* _ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi
 * SpawnMgr::GetCopMetatypeArray(SpawnType::Enum, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19966
 * Address: 0x004bd4e4  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19966
 * Status: analysis listing
 */

004bd4e4 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi>:
  4bd4e4:	e3510000 	cmp	r1, #0	; 0x0
  4bd4e8:	e92d4070 	push	{r4, r5, r6, lr}
  4bd4ec:	0a00000d 	beq	4bd528 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0x44>
  4bd4f0:	e3510001 	cmp	r1, #1	; 0x1
  4bd4f4:	00822082 	addeq	r2, r2, r2, lsl #1
  4bd4f8:	00800102 	addeq	r0, r0, r2, lsl #2
  4bd4fc:	08bd8070 	popeq	{r4, r5, r6, pc}
  4bd500:	e3510005 	cmp	r1, #5	; 0x5
  4bd504:	0a000007 	beq	4bd528 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0x44>
  4bd508:	e59f5074 	ldr	r5, [pc, #116]	; 4bd584 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0xa0>
  4bd50c:	e08f5005 	add	r5, pc, r5
  4bd510:	e5956000 	ldr	r6, [r5]
  4bd514:	e2166001 	ands	r6, r6, #1	; 0x1
  4bd518:	0a000006 	beq	4bd538 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0x54>
  4bd51c:	e59f0064 	ldr	r0, [pc, #100]	; 4bd588 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0xa4>
  4bd520:	e08f0000 	add	r0, pc, r0
  4bd524:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bd528:	e0822082 	add	r2, r2, r2, lsl #1
  4bd52c:	e0800102 	add	r0, r0, r2, lsl #2
  4bd530:	e2800048 	add	r0, r0, #72	; 0x48
  4bd534:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bd538:	e1a00005 	mov	r0, r5
  4bd53c:	ebface5d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4bd540:	e3500000 	cmp	r0, #0	; 0x0
  4bd544:	0afffff4 	beq	4bd51c <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0x38>
  4bd548:	e59f403c 	ldr	r4, [pc, #60]	; 4bd58c <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0xa8>
  4bd54c:	e1a00005 	mov	r0, r5
  4bd550:	e08f4004 	add	r4, pc, r4
  4bd554:	e5846008 	str	r6, [r4, #8]
  4bd558:	e5846000 	str	r6, [r4]
  4bd55c:	e5846004 	str	r6, [r4, #4]
  4bd560:	ebfacf02 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4bd564:	e59f3024 	ldr	r3, [pc, #36]	; 4bd590 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0xac>
  4bd568:	e1a00004 	mov	r0, r4
  4bd56c:	e79f1003 	ldr	r1, [pc, r3]
  4bd570:	e59f301c 	ldr	r3, [pc, #28]	; 4bd594 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi+0xb0>
  4bd574:	e79f2003 	ldr	r2, [pc, r3]
  4bd578:	ebfacd28 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4bd57c:	e1a00004 	mov	r0, r4
  4bd580:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bd584:	00b70c60 	.word	0x00b70c60
  4bd588:	00b70ff4 	.word	0x00b70ff4
  4bd58c:	00b70fc4 	.word	0x00b70fc4
  4bd590:	009c9fb8 	.word	0x009c9fb8
  4bd594:	009c9768 	.word	0x009c9768
