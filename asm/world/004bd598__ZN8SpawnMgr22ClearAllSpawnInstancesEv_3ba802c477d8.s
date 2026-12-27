/* _ZN8SpawnMgr22ClearAllSpawnInstancesEv
 * SpawnMgr::ClearAllSpawnInstances()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23183
 * Address: 0x004bd598  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23183
 * Status: analysis listing
 */

004bd598 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv>:
  4bd598:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bd59c:	e3a05000 	mov	r5, #0	; 0x0
  4bd5a0:	e1a07000 	mov	r7, r0
  4bd5a4:	e1a04000 	mov	r4, r0
  4bd5a8:	e1a06005 	mov	r6, r5
  4bd5ac:	e59430b4 	ldr	r3, [r4, #180]
  4bd5b0:	e59420b8 	ldr	r2, [r4, #184]
  4bd5b4:	e58460c0 	str	r6, [r4, #192]
  4bd5b8:	e0632002 	rsb	r2, r3, r2
  4bd5bc:	e1b02122 	lsrs	r2, r2, #2
  4bd5c0:	158430b8 	strne	r3, [r4, #184]
  4bd5c4:	e59430ac 	ldr	r3, [r4, #172]
  4bd5c8:	ea000007 	b	4bd5ec <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x54>
  4bd5cc:	e5133004 	ldr	r3, [r3, #-4]
  4bd5d0:	e1a00003 	mov	r0, r3
  4bd5d4:	e5933000 	ldr	r3, [r3]
  4bd5d8:	e1a0e00f 	mov	lr, pc
  4bd5dc:	e593f020 	ldr	pc, [r3, #32]
  4bd5e0:	e59430ac 	ldr	r3, [r4, #172]
  4bd5e4:	e2433004 	sub	r3, r3, #4	; 0x4
  4bd5e8:	e58430ac 	str	r3, [r4, #172]
  4bd5ec:	e59420a8 	ldr	r2, [r4, #168]
  4bd5f0:	e1520003 	cmp	r2, r3
  4bd5f4:	1afffff4 	bne	4bd5cc <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x34>
  4bd5f8:	e2855001 	add	r5, r5, #1	; 0x1
  4bd5fc:	e2844038 	add	r4, r4, #56	; 0x38
  4bd600:	e3550b01 	cmp	r5, #1024	; 0x400
  4bd604:	1affffe8 	bne	4bd5ac <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x14>
  4bd608:	e30e60a4 	movw	r6, #57508	; 0xe0a4
  4bd60c:	e30e50a0 	movw	r5, #57504	; 0xe0a0
  4bd610:	e7971006 	ldr	r1, [r7, r6]
  4bd614:	e7972005 	ldr	r2, [r7, r5]
  4bd618:	e0623001 	rsb	r3, r2, r1
  4bd61c:	e1b03123 	lsrs	r3, r3, #2
  4bd620:	0a00000c 	beq	4bd658 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0xc0>
  4bd624:	e3a04000 	mov	r4, #0	; 0x0
  4bd628:	e7923104 	ldr	r3, [r2, r4, lsl #2]
  4bd62c:	e2844001 	add	r4, r4, #1	; 0x1
  4bd630:	e2530000 	subs	r0, r3, #0	; 0x0
  4bd634:	0a000004 	beq	4bd64c <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0xb4>
  4bd638:	e5933000 	ldr	r3, [r3]
  4bd63c:	e1a0e00f 	mov	lr, pc
  4bd640:	e593f01c 	ldr	pc, [r3, #28]
  4bd644:	e7971006 	ldr	r1, [r7, r6]
  4bd648:	e7972005 	ldr	r2, [r7, r5]
  4bd64c:	e0623001 	rsb	r3, r2, r1
  4bd650:	e1540143 	cmp	r4, r3, asr #2
  4bd654:	3afffff3 	bcc	4bd628 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x90>
  4bd658:	e30e60ac 	movw	r6, #57516	; 0xe0ac
  4bd65c:	e30e50b0 	movw	r5, #57520	; 0xe0b0
  4bd660:	e7973006 	ldr	r3, [r7, r6]
  4bd664:	e7972005 	ldr	r2, [r7, r5]
  4bd668:	e0632002 	rsb	r2, r3, r2
  4bd66c:	e1b02122 	lsrs	r2, r2, #2
  4bd670:	0a00000b 	beq	4bd6a4 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x10c>
  4bd674:	e3a04000 	mov	r4, #0	; 0x0
  4bd678:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4bd67c:	e2844001 	add	r4, r4, #1	; 0x1
  4bd680:	e1a00003 	mov	r0, r3
  4bd684:	e5933000 	ldr	r3, [r3]
  4bd688:	e1a0e00f 	mov	lr, pc
  4bd68c:	e593f020 	ldr	pc, [r3, #32]
  4bd690:	e7973006 	ldr	r3, [r7, r6]
  4bd694:	e7972005 	ldr	r2, [r7, r5]
  4bd698:	e0632002 	rsb	r2, r3, r2
  4bd69c:	e1540142 	cmp	r4, r2, asr #2
  4bd6a0:	3afffff4 	bcc	4bd678 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0xe0>
  4bd6a4:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bd6a8:	e7971003 	ldr	r1, [r7, r3]
  4bd6ac:	e283300c 	add	r3, r3, #12	; 0xc
  4bd6b0:	e7972003 	ldr	r2, [r7, r3]
  4bd6b4:	e2433008 	sub	r3, r3, #8	; 0x8
  4bd6b8:	e7871003 	str	r1, [r7, r3]
  4bd6bc:	e283300c 	add	r3, r3, #12	; 0xc
  4bd6c0:	e7872003 	str	r2, [r7, r3]
  4bd6c4:	e3a03000 	mov	r3, #0	; 0x0
  4bd6c8:	e5873090 	str	r3, [r7, #144]
  4bd6cc:	e59f302c 	ldr	r3, [pc, #44]	; 4bd700 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x168>
  4bd6d0:	e79f3003 	ldr	r3, [pc, r3]
  4bd6d4:	e3530000 	cmp	r3, #0	; 0x0
  4bd6d8:	0a000003 	beq	4bd6ec <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x154>
  4bd6dc:	e1a00003 	mov	r0, r3
  4bd6e0:	e5933000 	ldr	r3, [r3]
  4bd6e4:	e1a0e00f 	mov	lr, pc
  4bd6e8:	e593f004 	ldr	pc, [r3, #4]
  4bd6ec:	e59f3010 	ldr	r3, [pc, #16]	; 4bd704 <_ZN8SpawnMgr22ClearAllSpawnInstancesEv+0x16c>
  4bd6f0:	e3a02000 	mov	r2, #0	; 0x0
  4bd6f4:	e08f3003 	add	r3, pc, r3
  4bd6f8:	e5832000 	str	r2, [r3]
  4bd6fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bd700:	00b70a98 	.word	0x00b70a98
  4bd704:	00b70a74 	.word	0x00b70a74
