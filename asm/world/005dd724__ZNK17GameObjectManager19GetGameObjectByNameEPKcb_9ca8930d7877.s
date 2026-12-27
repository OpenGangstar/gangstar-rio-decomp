/* _ZNK17GameObjectManager19GetGameObjectByNameEPKcb
 * GameObjectManager::GetGameObjectByName(char const*, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28044
 * Address: 0x005dd724  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 28044
 * Status: analysis listing
 */

005dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>:
  5dd724:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5dd728:	e1a06002 	mov	r6, r2
  5dd72c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5dd730:	e1a05000 	mov	r5, r0
  5dd734:	e3a02001 	mov	r2, #1	; 0x1
  5dd738:	e280004c 	add	r0, r0, #76	; 0x4c
  5dd73c:	e1a03006 	mov	r3, r6
  5dd740:	e1a04001 	mov	r4, r1
  5dd744:	ebf7b300 	bl	3ca34c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  5dd748:	e2508000 	subs	r8, r0, #0	; 0x0
  5dd74c:	1a000033 	bne	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
  5dd750:	e285005c 	add	r0, r5, #92	; 0x5c
  5dd754:	e1a01004 	mov	r1, r4
  5dd758:	e3a02001 	mov	r2, #1	; 0x1
  5dd75c:	e1a03006 	mov	r3, r6
  5dd760:	ebf7b2f9 	bl	3ca34c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  5dd764:	e2508000 	subs	r8, r0, #0	; 0x0
  5dd768:	1a00002c 	bne	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
  5dd76c:	e285006c 	add	r0, r5, #108	; 0x6c
  5dd770:	e1a01004 	mov	r1, r4
  5dd774:	e3a02001 	mov	r2, #1	; 0x1
  5dd778:	e1a03006 	mov	r3, r6
  5dd77c:	ebf7b2f2 	bl	3ca34c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  5dd780:	e2508000 	subs	r8, r0, #0	; 0x0
  5dd784:	1a000025 	bne	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
  5dd788:	e285007c 	add	r0, r5, #124	; 0x7c
  5dd78c:	e1a01004 	mov	r1, r4
  5dd790:	e3a02001 	mov	r2, #1	; 0x1
  5dd794:	e1a03006 	mov	r3, r6
  5dd798:	ebf7b2eb 	bl	3ca34c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  5dd79c:	e2508000 	subs	r8, r0, #0	; 0x0
  5dd7a0:	1a00001e 	bne	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
  5dd7a4:	e1a03006 	mov	r3, r6
  5dd7a8:	e285008c 	add	r0, r5, #140	; 0x8c
  5dd7ac:	e1a01004 	mov	r1, r4
  5dd7b0:	e3a02001 	mov	r2, #1	; 0x1
  5dd7b4:	ebf7b2e4 	bl	3ca34c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  5dd7b8:	e2508000 	subs	r8, r0, #0	; 0x0
  5dd7bc:	1a000017 	bne	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
  5dd7c0:	e595009c 	ldr	r0, [r5, #156]
  5dd7c4:	e59530a0 	ldr	r3, [r5, #160]
  5dd7c8:	e0603003 	rsb	r3, r0, r3
  5dd7cc:	e1b031a3 	lsrs	r3, r3, #3
  5dd7d0:	0a000015 	beq	5dd82c <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x108>
  5dd7d4:	e1a03008 	mov	r3, r8
  5dd7d8:	e1a06008 	mov	r6, r8
  5dd7dc:	ea000004 	b	5dd7f4 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xd0>
  5dd7e0:	e595009c 	ldr	r0, [r5, #156]
  5dd7e4:	e59520a0 	ldr	r2, [r5, #160]
  5dd7e8:	e0602002 	rsb	r2, r0, r2
  5dd7ec:	e15601c2 	cmp	r6, r2, asr #3
  5dd7f0:	2a00000d 	bcs	5dd82c <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x108>
  5dd7f4:	e1a07183 	lsl	r7, r3, #3
  5dd7f8:	e1a01004 	mov	r1, r4
  5dd7fc:	e0800007 	add	r0, r0, r7
  5dd800:	e2866001 	add	r6, r6, #1	; 0x1
  5dd804:	eb1a439f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  5dd808:	e1a03006 	mov	r3, r6
  5dd80c:	e3500000 	cmp	r0, #0	; 0x0
  5dd810:	1afffff2 	bne	5dd7e0 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xbc>
  5dd814:	e595309c 	ldr	r3, [r5, #156]
  5dd818:	e0837007 	add	r7, r3, r7
  5dd81c:	e5978004 	ldr	r8, [r7, #4]
  5dd820:	e1a00008 	mov	r0, r8
  5dd824:	e28dd014 	add	sp, sp, #20	; 0x14
  5dd828:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5dd82c:	e3a05000 	mov	r5, #0	; 0x0
  5dd830:	e58d5004 	str	r5, [sp, #4]
  5dd834:	e58d5008 	str	r5, [sp, #8]
  5dd838:	e58d500c 	str	r5, [sp, #12]
  5dd83c:	ebfb8c1d 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  5dd840:	e28d1004 	add	r1, sp, #4	; 0x4
  5dd844:	ebfb81dd 	bl	4bdfc0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  5dd848:	e99d0a00 	ldmib	sp, {r9, fp}
  5dd84c:	e069b00b 	rsb	fp, r9, fp
  5dd850:	e1b0b14b 	asrs	fp, fp, #2
  5dd854:	0a000016 	beq	5dd8b4 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x190>
  5dd858:	e1a00004 	mov	r0, r4
  5dd85c:	ebf64b40 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5dd860:	e1a03005 	mov	r3, r5
  5dd864:	e1a0a000 	mov	sl, r0
  5dd868:	ea000001 	b	5dd874 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x150>
  5dd86c:	e155000b 	cmp	r5, fp
  5dd870:	0a00000f 	beq	5dd8b4 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x190>
  5dd874:	e7997103 	ldr	r7, [r9, r3, lsl #2]
  5dd878:	e1a01004 	mov	r1, r4
  5dd87c:	e2855001 	add	r5, r5, #1	; 0x1
  5dd880:	e59730bc 	ldr	r3, [r7, #188]
  5dd884:	e1a00003 	mov	r0, r3
  5dd888:	e513600c 	ldr	r6, [r3, #-12]
  5dd88c:	e15a0006 	cmp	sl, r6
  5dd890:	31a0200a 	movcc	r2, sl
  5dd894:	21a02006 	movcs	r2, r6
  5dd898:	ebf64d1d 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5dd89c:	e1a03005 	mov	r3, r5
  5dd8a0:	e3500000 	cmp	r0, #0	; 0x0
  5dd8a4:	1afffff0 	bne	5dd86c <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x148>
  5dd8a8:	e156000a 	cmp	r6, sl
  5dd8ac:	1affffee 	bne	5dd86c <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x148>
  5dd8b0:	e1a08007 	mov	r8, r7
  5dd8b4:	e3590000 	cmp	r9, #0	; 0x0
  5dd8b8:	0affffd8 	beq	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
  5dd8bc:	e1a00009 	mov	r0, r9
  5dd8c0:	e3a01000 	mov	r1, #0	; 0x0
  5dd8c4:	ebf6baad 	bl	38c380 <_Z10CustomFreePvi>
  5dd8c8:	eaffffd4 	b	5dd820 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0xfc>
