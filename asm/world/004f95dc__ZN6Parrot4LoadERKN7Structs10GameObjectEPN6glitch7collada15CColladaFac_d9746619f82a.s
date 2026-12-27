/* _ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE
 * Parrot::Load(Structs::GameObject const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31026
 * Address: 0x004f95dc  Size: 0x204
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31026
 * Status: analysis listing
 */

004f95dc <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>:
  4f95dc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4f95e0:	e1a06001 	mov	r6, r1
  4f95e4:	e59f41e0 	ldr	r4, [pc, #480]	; 4f97cc <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1f0>
  4f95e8:	e1a05000 	mov	r5, r0
  4f95ec:	ebfff51d 	bl	4f6a68 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>
  4f95f0:	e5963020 	ldr	r3, [r6, #32]
  4f95f4:	e59f11d4 	ldr	r1, [pc, #468]	; 4f97d0 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1f4>
  4f95f8:	e08f4004 	add	r4, pc, r4
  4f95fc:	e5853108 	str	r3, [r5, #264]
  4f9600:	e7942001 	ldr	r2, [r4, r1]
  4f9604:	e59f31c8 	ldr	r3, [pc, #456]	; 4f97d4 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1f8>
  4f9608:	e5922000 	ldr	r2, [r2]
  4f960c:	e7943003 	ldr	r3, [r4, r3]
  4f9610:	e58520f8 	str	r2, [r5, #248]
  4f9614:	e8931041 	ldm	r3, {r0, r6, ip}
  4f9618:	e593300c 	ldr	r3, [r3, #12]
  4f961c:	e060c00c 	rsb	ip, r0, ip
  4f9620:	e0663003 	rsb	r3, r6, r3
  4f9624:	e083318c 	add	r3, r3, ip, lsl #3
  4f9628:	e1520003 	cmp	r2, r3
  4f962c:	2a000005 	bcs	4f9648 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x6c>
  4f9630:	e1a0c2a2 	lsr	ip, r2, #5
  4f9634:	e3a03001 	mov	r3, #1	; 0x1
  4f9638:	e202201f 	and	r2, r2, #31	; 0x1f
  4f963c:	e790010c 	ldr	r0, [r0, ip, lsl #2]
  4f9640:	e0100213 	ands	r0, r0, r3, lsl r2
  4f9644:	15c530fc 	strbne	r3, [r5, #252]
  4f9648:	e59f6188 	ldr	r6, [pc, #392]	; 4f97d8 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1fc>
  4f964c:	e7942001 	ldr	r2, [r4, r1]
  4f9650:	e7943006 	ldr	r3, [r4, r6]
  4f9654:	e5920000 	ldr	r0, [r2]
  4f9658:	e593a004 	ldr	sl, [r3, #4]
  4f965c:	e2800001 	add	r0, r0, #1	; 0x1
  4f9660:	e5931008 	ldr	r1, [r3, #8]
  4f9664:	e5820000 	str	r0, [r2]
  4f9668:	e15a0001 	cmp	sl, r1
  4f966c:	0a000006 	beq	4f968c <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0xb0>
  4f9670:	e35a0000 	cmp	sl, #0	; 0x0
  4f9674:	158a5000 	strne	r5, [sl]
  4f9678:	1593a004 	ldrne	sl, [r3, #4]
  4f967c:	e7943006 	ldr	r3, [r4, r6]
  4f9680:	e28aa004 	add	sl, sl, #4	; 0x4
  4f9684:	e583a004 	str	sl, [r3, #4]
  4f9688:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4f968c:	eb0092d0 	bl	51e1d4 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3318>
  4f9690:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  4f9694:	0a000049 	beq	4f97c0 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1e4>
  4f9698:	e3500000 	cmp	r0, #0	; 0x0
  4f969c:	03a03001 	moveq	r3, #1	; 0x1
  4f96a0:	0a00003d 	beq	4f979c <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1c0>
  4f96a4:	e1a03080 	lsl	r3, r0, #1
  4f96a8:	e1500003 	cmp	r0, r3
  4f96ac:	83e08003 	mvnhi	r8, #3	; 0x3
  4f96b0:	83e07103 	mvnhi	r7, #-1073741824	; 0xc0000000
  4f96b4:	9a000038 	bls	4f979c <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1c0>
  4f96b8:	e7943006 	ldr	r3, [r4, r6]
  4f96bc:	e3570000 	cmp	r7, #0	; 0x0
  4f96c0:	e5939000 	ldr	r9, [r3]
  4f96c4:	e069900a 	rsb	r9, r9, sl
  4f96c8:	e1a09149 	asr	r9, r9, #2
  4f96cc:	1a000037 	bne	4f97b0 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1d4>
  4f96d0:	e0873109 	add	r3, r7, r9, lsl #2
  4f96d4:	e3530000 	cmp	r3, #0	; 0x0
  4f96d8:	e7943006 	ldr	r3, [r4, r6]
  4f96dc:	17875109 	strne	r5, [r7, r9, lsl #2]
  4f96e0:	e5931000 	ldr	r1, [r3]
  4f96e4:	e15a0001 	cmp	sl, r1
  4f96e8:	01a03007 	moveq	r3, r7
  4f96ec:	0a00000c 	beq	4f9724 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x148>
  4f96f0:	e2810004 	add	r0, r1, #4	; 0x4
  4f96f4:	e3a03000 	mov	r3, #0	; 0x0
  4f96f8:	e060000a 	rsb	r0, r0, sl
  4f96fc:	e3c00003 	bic	r0, r0, #3	; 0x3
  4f9700:	e2800004 	add	r0, r0, #4	; 0x4
  4f9704:	e0872003 	add	r2, r7, r3
  4f9708:	e3520000 	cmp	r2, #0	; 0x0
  4f970c:	17912003 	ldrne	r2, [r1, r3]
  4f9710:	17872003 	strne	r2, [r7, r3]
  4f9714:	e2833004 	add	r3, r3, #4	; 0x4
  4f9718:	e1530000 	cmp	r3, r0
  4f971c:	1afffff8 	bne	4f9704 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x128>
  4f9720:	e0873003 	add	r3, r7, r3
  4f9724:	e7942006 	ldr	r2, [r4, r6]
  4f9728:	e2835004 	add	r5, r3, #4	; 0x4
  4f972c:	e5920004 	ldr	r0, [r2, #4]
  4f9730:	e15a0000 	cmp	sl, r0
  4f9734:	0a00000d 	beq	4f9770 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x194>
  4f9738:	e1a0200a 	mov	r2, sl
  4f973c:	e1a03005 	mov	r3, r5
  4f9740:	e3530000 	cmp	r3, #0	; 0x0
  4f9744:	15921000 	ldrne	r1, [r2]
  4f9748:	e2822004 	add	r2, r2, #4	; 0x4
  4f974c:	15831000 	strne	r1, [r3]
  4f9750:	e1500002 	cmp	r0, r2
  4f9754:	e2833004 	add	r3, r3, #4	; 0x4
  4f9758:	1afffff8 	bne	4f9740 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x164>
  4f975c:	e28a3004 	add	r3, sl, #4	; 0x4
  4f9760:	e0633000 	rsb	r3, r3, r0
  4f9764:	e3c33003 	bic	r3, r3, #3	; 0x3
  4f9768:	e2833004 	add	r3, r3, #4	; 0x4
  4f976c:	e0855003 	add	r5, r5, r3
  4f9770:	e7943006 	ldr	r3, [r4, r6]
  4f9774:	e5930000 	ldr	r0, [r3]
  4f9778:	e3500000 	cmp	r0, #0	; 0x0
  4f977c:	0a000002 	beq	4f978c <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x1b0>
  4f9780:	e3a01000 	mov	r1, #0	; 0x0
  4f9784:	ebfa4afd 	bl	38c380 <_Z10CustomFreePvi>
  4f9788:	e7943006 	ldr	r3, [r4, r6]
  4f978c:	e0878008 	add	r8, r7, r8
  4f9790:	e9830120 	stmib	r3, {r5, r8}
  4f9794:	e5837000 	str	r7, [r3]
  4f9798:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4f979c:	e3e07103 	mvn	r7, #-1073741824	; 0xc0000000
  4f97a0:	e1530007 	cmp	r3, r7
  4f97a4:	31a07003 	movcc	r7, r3
  4f97a8:	e1a08107 	lsl	r8, r7, #2
  4f97ac:	eaffffc1 	b	4f96b8 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0xdc>
  4f97b0:	e1a00008 	mov	r0, r8
  4f97b4:	ebfa4aeb 	bl	38c368 <_Z11CustomAllocj>
  4f97b8:	e1a07000 	mov	r7, r0
  4f97bc:	eaffffc3 	b	4f96d0 <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0xf4>
  4f97c0:	e59f0014 	ldr	r0, [pc, #20]	; 4f97dc <_ZN6Parrot4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x200>
  4f97c4:	e08f0000 	add	r0, pc, r0
  4f97c8:	eb1cff58 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4f97cc:	0098beac 	.word	0x0098beac
  4f97d0:	00001620 	.word	0x00001620
  4f97d4:	00002208 	.word	0x00002208
  4f97d8:	00003130 	.word	0x00003130
  4f97dc:	008306d8 	.word	0x008306d8
