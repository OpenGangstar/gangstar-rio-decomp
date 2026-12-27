/* _ZN13Update2Debugs10onSetValueERKSs
 * Update2Debugs::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26533
 * Address: 0x003a34c8  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Update2Debugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26533
 * Status: analysis listing
 */

003a34c8 <_ZN13Update2Debugs10onSetValueERKSs>:
  3a34c8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3a34cc:	e1a06000 	mov	r6, r0
  3a34d0:	e1a00001 	mov	r0, r1
  3a34d4:	e59f113c 	ldr	r1, [pc, #316]	; 3a3618 <_ZN13Update2Debugs10onSetValueERKSs+0x150>
  3a34d8:	e59f413c 	ldr	r4, [pc, #316]	; 3a361c <_ZN13Update2Debugs10onSetValueERKSs+0x154>
  3a34dc:	e08f1001 	add	r1, pc, r1
  3a34e0:	eb232c68 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a34e4:	e08f4004 	add	r4, pc, r4
  3a34e8:	e3500000 	cmp	r0, #0	; 0x0
  3a34ec:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a34f0:	e300011d 	movw	r0, #285	; 0x11d
  3a34f4:	eb047502 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a34f8:	e5d68059 	ldrb	r8, [r6, #89]
  3a34fc:	e5d6705a 	ldrb	r7, [r6, #90]
  3a3500:	e2505000 	subs	r5, r0, #0	; 0x0
  3a3504:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a3508:	e5953008 	ldr	r3, [r5, #8]
  3a350c:	e3570000 	cmp	r7, #0	; 0x0
  3a3510:	13833080 	orrne	r3, r3, #128	; 0x80
  3a3514:	03c33080 	biceq	r3, r3, #128	; 0x80
  3a3518:	e5853008 	str	r3, [r5, #8]
  3a351c:	e595304c 	ldr	r3, [r5, #76]
  3a3520:	e5d33020 	ldrb	r3, [r3, #32]
  3a3524:	e3530000 	cmp	r3, #0	; 0x0
  3a3528:	0a00002b 	beq	3a35dc <_ZN13Update2Debugs10onSetValueERKSs+0x114>
  3a352c:	e5d6305b 	ldrb	r3, [r6, #91]
  3a3530:	e3530000 	cmp	r3, #0	; 0x0
  3a3534:	0a000028 	beq	3a35dc <_ZN13Update2Debugs10onSetValueERKSs+0x114>
  3a3538:	e59f00e0 	ldr	r0, [pc, #224]	; 3a3620 <_ZN13Update2Debugs10onSetValueERKSs+0x158>
  3a353c:	e1a01005 	mov	r1, r5
  3a3540:	e3e02000 	mvn	r2, #0	; 0x0
  3a3544:	e3a03000 	mov	r3, #0	; 0x0
  3a3548:	e7940000 	ldr	r0, [r4, r0]
  3a354c:	eb08eb67 	bl	5de2f0 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC>
  3a3550:	e5903000 	ldr	r3, [r0]
  3a3554:	e1a0a000 	mov	sl, r0
  3a3558:	e1a0e00f 	mov	lr, pc
  3a355c:	e593f17c 	ldr	pc, [r3, #380]
  3a3560:	e59f30bc 	ldr	r3, [pc, #188]	; 3a3624 <_ZN13Update2Debugs10onSetValueERKSs+0x15c>
  3a3564:	e7943003 	ldr	r3, [r4, r3]
  3a3568:	e5931000 	ldr	r1, [r3]
  3a356c:	eb02ac4a 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  3a3570:	e59a3008 	ldr	r3, [sl, #8]
  3a3574:	e3570000 	cmp	r7, #0	; 0x0
  3a3578:	13833080 	orrne	r3, r3, #128	; 0x80
  3a357c:	03c33080 	biceq	r3, r3, #128	; 0x80
  3a3580:	e3580000 	cmp	r8, #0	; 0x0
  3a3584:	e58a3008 	str	r3, [sl, #8]
  3a3588:	1a00001d 	bne	3a3604 <_ZN13Update2Debugs10onSetValueERKSs+0x13c>
  3a358c:	e5d63058 	ldrb	r3, [r6, #88]
  3a3590:	e3530000 	cmp	r3, #0	; 0x0
  3a3594:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a3598:	e595304c 	ldr	r3, [r5, #76]
  3a359c:	e3a01000 	mov	r1, #0	; 0x0
  3a35a0:	e3a00002 	mov	r0, #2	; 0x2
  3a35a4:	e1c361d8 	ldrd	r6, [r3, #24]
  3a35a8:	e0062000 	and	r2, r6, r0
  3a35ac:	e0073001 	and	r3, r7, r1
  3a35b0:	e1921003 	orrs	r1, r2, r3
  3a35b4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a35b8:	e5953000 	ldr	r3, [r5]
  3a35bc:	e1a00005 	mov	r0, r5
  3a35c0:	e1a0e00f 	mov	lr, pc
  3a35c4:	e593f17c 	ldr	pc, [r3, #380]
  3a35c8:	e59f3054 	ldr	r3, [pc, #84]	; 3a3624 <_ZN13Update2Debugs10onSetValueERKSs+0x15c>
  3a35cc:	e7943003 	ldr	r3, [r4, r3]
  3a35d0:	e5931000 	ldr	r1, [r3]
  3a35d4:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  3a35d8:	ea02ac2f 	b	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  3a35dc:	e3580000 	cmp	r8, #0	; 0x0
  3a35e0:	0affffe9 	beq	3a358c <_ZN13Update2Debugs10onSetValueERKSs+0xc4>
  3a35e4:	e5953000 	ldr	r3, [r5]
  3a35e8:	e1a00005 	mov	r0, r5
  3a35ec:	e1a0e00f 	mov	lr, pc
  3a35f0:	e593f0fc 	ldr	pc, [r3, #252]
  3a35f4:	e5d63058 	ldrb	r3, [r6, #88]
  3a35f8:	e3530000 	cmp	r3, #0	; 0x0
  3a35fc:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a3600:	eaffffe4 	b	3a3598 <_ZN13Update2Debugs10onSetValueERKSs+0xd0>
  3a3604:	e1a0000a 	mov	r0, sl
  3a3608:	e59a3000 	ldr	r3, [sl]
  3a360c:	e1a0e00f 	mov	lr, pc
  3a3610:	e593f0fc 	ldr	pc, [r3, #252]
  3a3614:	eafffff2 	b	3a35e4 <_ZN13Update2Debugs10onSetValueERKSs+0x11c>
  3a3618:	009883a0 	.word	0x009883a0
  3a361c:	00ae1fc0 	.word	0x00ae1fc0
  3a3620:	00003600 	.word	0x00003600
  3a3624:	000005f8 	.word	0x000005f8
