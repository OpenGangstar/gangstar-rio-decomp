/* _ZN22RadioStationControllerD2Ev
 * RadioStationController::~RadioStationController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17217
 * Address: 0x0053e5f4  Size: 0x498
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 17217
 * Status: analysis listing
 */

0053e5f4 <_ZN22RadioStationControllerD2Ev>:
  53e5f4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53e5f8:	e5903038 	ldr	r3, [r0, #56]
  53e5fc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  53e600:	e59f147c 	ldr	r1, [pc, #1148]	; 53ea84 <_ZN22RadioStationControllerD2Ev+0x490>
  53e604:	e3530000 	cmp	r3, #0	; 0x0
  53e608:	e1a08000 	mov	r8, r0
  53e60c:	e08f1001 	add	r1, pc, r1
  53e610:	e58d1010 	str	r1, [sp, #16]
  53e614:	da000030 	ble	53e6dc <_ZN22RadioStationControllerD2Ev+0xe8>
  53e618:	e3a0a000 	mov	sl, #0	; 0x0
  53e61c:	e59fc464 	ldr	ip, [pc, #1124]	; 53ea88 <_ZN22RadioStationControllerD2Ev+0x494>
  53e620:	e1a0200a 	mov	r2, sl
  53e624:	e598b02c 	ldr	fp, [r8, #44]
  53e628:	e1a09282 	lsl	r9, r2, #5
  53e62c:	e08bb009 	add	fp, fp, r9
  53e630:	e59b300c 	ldr	r3, [fp, #12]
  53e634:	e59b6010 	ldr	r6, [fp, #16]
  53e638:	e1530006 	cmp	r3, r6
  53e63c:	0a000008 	beq	53e664 <_ZN22RadioStationControllerD2Ev+0x70>
  53e640:	e59d1010 	ldr	r1, [sp, #16]
  53e644:	e1a04003 	mov	r4, r3
  53e648:	e791700c 	ldr	r7, [r1, ip]
  53e64c:	e4945004 	ldr	r5, [r4], #4
  53e650:	e245500c 	sub	r5, r5, #12	; 0xc
  53e654:	e1550007 	cmp	r5, r7
  53e658:	1a0000bb 	bne	53e94c <_ZN22RadioStationControllerD2Ev+0x358>
  53e65c:	e1560004 	cmp	r6, r4
  53e660:	1afffff9 	bne	53e64c <_ZN22RadioStationControllerD2Ev+0x58>
  53e664:	e58b3010 	str	r3, [fp, #16]
  53e668:	e598302c 	ldr	r3, [r8, #44]
  53e66c:	e083b009 	add	fp, r3, r9
  53e670:	e7939009 	ldr	r9, [r3, r9]
  53e674:	e59b6004 	ldr	r6, [fp, #4]
  53e678:	e1590006 	cmp	r9, r6
  53e67c:	0a000008 	beq	53e6a4 <_ZN22RadioStationControllerD2Ev+0xb0>
  53e680:	e59d3010 	ldr	r3, [sp, #16]
  53e684:	e1a04009 	mov	r4, r9
  53e688:	e793700c 	ldr	r7, [r3, ip]
  53e68c:	e4945004 	ldr	r5, [r4], #4
  53e690:	e245500c 	sub	r5, r5, #12	; 0xc
  53e694:	e1570005 	cmp	r7, r5
  53e698:	1a0000bd 	bne	53e994 <_ZN22RadioStationControllerD2Ev+0x3a0>
  53e69c:	e1560004 	cmp	r6, r4
  53e6a0:	1afffff9 	bne	53e68c <_ZN22RadioStationControllerD2Ev+0x98>
  53e6a4:	e58b9004 	str	r9, [fp, #4]
  53e6a8:	e2822001 	add	r2, r2, #1	; 0x1
  53e6ac:	e5983020 	ldr	r3, [r8, #32]
  53e6b0:	e083100a 	add	r1, r3, sl
  53e6b4:	e793300a 	ldr	r3, [r3, sl]
  53e6b8:	e5813004 	str	r3, [r1, #4]
  53e6bc:	e5983020 	ldr	r3, [r8, #32]
  53e6c0:	e083300a 	add	r3, r3, sl
  53e6c4:	e28aa018 	add	sl, sl, #24	; 0x18
  53e6c8:	e593100c 	ldr	r1, [r3, #12]
  53e6cc:	e5831010 	str	r1, [r3, #16]
  53e6d0:	e5983038 	ldr	r3, [r8, #56]
  53e6d4:	e1530002 	cmp	r3, r2
  53e6d8:	caffffd1 	bgt	53e624 <_ZN22RadioStationControllerD2Ev+0x30>
  53e6dc:	e598102c 	ldr	r1, [r8, #44]
  53e6e0:	e58d1014 	str	r1, [sp, #20]
  53e6e4:	e598b030 	ldr	fp, [r8, #48]
  53e6e8:	e151000b 	cmp	r1, fp
  53e6ec:	0a000028 	beq	53e794 <_ZN22RadioStationControllerD2Ev+0x1a0>
  53e6f0:	e59f3390 	ldr	r3, [pc, #912]	; 53ea88 <_ZN22RadioStationControllerD2Ev+0x494>
  53e6f4:	e1a0a001 	mov	sl, r1
  53e6f8:	e59d2010 	ldr	r2, [sp, #16]
  53e6fc:	e7925003 	ldr	r5, [r2, r3]
  53e700:	e59a4018 	ldr	r4, [sl, #24]
  53e704:	e244400c 	sub	r4, r4, #12	; 0xc
  53e708:	e1540005 	cmp	r4, r5
  53e70c:	1a0000d3 	bne	53ea60 <_ZN22RadioStationControllerD2Ev+0x46c>
  53e710:	e59a400c 	ldr	r4, [sl, #12]
  53e714:	e28a900c 	add	r9, sl, #12	; 0xc
  53e718:	e59a7010 	ldr	r7, [sl, #16]
  53e71c:	e1540007 	cmp	r4, r7
  53e720:	0a000005 	beq	53e73c <_ZN22RadioStationControllerD2Ev+0x148>
  53e724:	e4946004 	ldr	r6, [r4], #4
  53e728:	e246600c 	sub	r6, r6, #12	; 0xc
  53e72c:	e1560005 	cmp	r6, r5
  53e730:	1a0000a6 	bne	53e9d0 <_ZN22RadioStationControllerD2Ev+0x3dc>
  53e734:	e1570004 	cmp	r7, r4
  53e738:	1afffff9 	bne	53e724 <_ZN22RadioStationControllerD2Ev+0x130>
  53e73c:	e5990000 	ldr	r0, [r9]
  53e740:	e3500000 	cmp	r0, #0	; 0x0
  53e744:	0a000001 	beq	53e750 <_ZN22RadioStationControllerD2Ev+0x15c>
  53e748:	e3a01000 	mov	r1, #0	; 0x0
  53e74c:	ebf9370b 	bl	38c380 <_Z10CustomFreePvi>
  53e750:	e89a0090 	ldm	sl, {r4, r7}
  53e754:	e1540007 	cmp	r4, r7
  53e758:	0a000005 	beq	53e774 <_ZN22RadioStationControllerD2Ev+0x180>
  53e75c:	e4946004 	ldr	r6, [r4], #4
  53e760:	e246600c 	sub	r6, r6, #12	; 0xc
  53e764:	e1560005 	cmp	r6, r5
  53e768:	1a0000a1 	bne	53e9f4 <_ZN22RadioStationControllerD2Ev+0x400>
  53e76c:	e1570004 	cmp	r7, r4
  53e770:	1afffff9 	bne	53e75c <_ZN22RadioStationControllerD2Ev+0x168>
  53e774:	e59a0000 	ldr	r0, [sl]
  53e778:	e3500000 	cmp	r0, #0	; 0x0
  53e77c:	0a000001 	beq	53e788 <_ZN22RadioStationControllerD2Ev+0x194>
  53e780:	e3a01000 	mov	r1, #0	; 0x0
  53e784:	ebf936fd 	bl	38c380 <_Z10CustomFreePvi>
  53e788:	e28aa020 	add	sl, sl, #32	; 0x20
  53e78c:	e15b000a 	cmp	fp, sl
  53e790:	1affffda 	bne	53e700 <_ZN22RadioStationControllerD2Ev+0x10c>
  53e794:	e5986020 	ldr	r6, [r8, #32]
  53e798:	e5985024 	ldr	r5, [r8, #36]
  53e79c:	e59d3014 	ldr	r3, [sp, #20]
  53e7a0:	e1560005 	cmp	r6, r5
  53e7a4:	e5883030 	str	r3, [r8, #48]
  53e7a8:	0a00000f 	beq	53e7ec <_ZN22RadioStationControllerD2Ev+0x1f8>
  53e7ac:	e1a04006 	mov	r4, r6
  53e7b0:	e594300c 	ldr	r3, [r4, #12]
  53e7b4:	e3a01000 	mov	r1, #0	; 0x0
  53e7b8:	e1530001 	cmp	r3, r1
  53e7bc:	e1a00003 	mov	r0, r3
  53e7c0:	0a000000 	beq	53e7c8 <_ZN22RadioStationControllerD2Ev+0x1d4>
  53e7c4:	ebf936ed 	bl	38c380 <_Z10CustomFreePvi>
  53e7c8:	e5943000 	ldr	r3, [r4]
  53e7cc:	e3a01000 	mov	r1, #0	; 0x0
  53e7d0:	e2844018 	add	r4, r4, #24	; 0x18
  53e7d4:	e1530001 	cmp	r3, r1
  53e7d8:	e1a00003 	mov	r0, r3
  53e7dc:	0a000000 	beq	53e7e4 <_ZN22RadioStationControllerD2Ev+0x1f0>
  53e7e0:	ebf936e6 	bl	38c380 <_Z10CustomFreePvi>
  53e7e4:	e1550004 	cmp	r5, r4
  53e7e8:	1afffff0 	bne	53e7b0 <_ZN22RadioStationControllerD2Ev+0x1bc>
  53e7ec:	e598301c 	ldr	r3, [r8, #28]
  53e7f0:	e5886024 	str	r6, [r8, #36]
  53e7f4:	e3530000 	cmp	r3, #0	; 0x0
  53e7f8:	da00001e 	ble	53e878 <_ZN22RadioStationControllerD2Ev+0x284>
  53e7fc:	e3a04000 	mov	r4, #0	; 0x0
  53e800:	e59fb280 	ldr	fp, [pc, #640]	; 53ea88 <_ZN22RadioStationControllerD2Ev+0x494>
  53e804:	e1a05004 	mov	r5, r4
  53e808:	e5986010 	ldr	r6, [r8, #16]
  53e80c:	e3a0000d 	mov	r0, #13	; 0xd
  53e810:	e1a0a104 	lsl	sl, r4, #2
  53e814:	e7963104 	ldr	r3, [r6, r4, lsl #2]
  53e818:	e243300c 	sub	r3, r3, #12	; 0xc
  53e81c:	e5932008 	ldr	r2, [r3, #8]
  53e820:	e3520000 	cmp	r2, #0	; 0x0
  53e824:	da00000c 	ble	53e85c <_ZN22RadioStationControllerD2Ev+0x268>
  53e828:	ebf936ce 	bl	38c368 <_Z11CustomAllocj>
  53e82c:	e59d1010 	ldr	r1, [sp, #16]
  53e830:	e791300b 	ldr	r3, [r1, fp]
  53e834:	e5805004 	str	r5, [r0, #4]
  53e838:	e1a07000 	mov	r7, r0
  53e83c:	e5805008 	str	r5, [r0, #8]
  53e840:	e7969104 	ldr	r9, [r6, r4, lsl #2]
  53e844:	e249900c 	sub	r9, r9, #12	; 0xc
  53e848:	e1590003 	cmp	r9, r3
  53e84c:	1a00007a 	bne	53ea3c <_ZN22RadioStationControllerD2Ev+0x448>
  53e850:	e1a03007 	mov	r3, r7
  53e854:	e287700c 	add	r7, r7, #12	; 0xc
  53e858:	e786700a 	str	r7, [r6, sl]
  53e85c:	e5c3500c 	strb	r5, [r3, #12]
  53e860:	e2844001 	add	r4, r4, #1	; 0x1
  53e864:	e5835008 	str	r5, [r3, #8]
  53e868:	e5835000 	str	r5, [r3]
  53e86c:	e598301c 	ldr	r3, [r8, #28]
  53e870:	e1530004 	cmp	r3, r4
  53e874:	caffffe3 	bgt	53e808 <_ZN22RadioStationControllerD2Ev+0x214>
  53e878:	e598a010 	ldr	sl, [r8, #16]
  53e87c:	e5986014 	ldr	r6, [r8, #20]
  53e880:	e15a0006 	cmp	sl, r6
  53e884:	0a000009 	beq	53e8b0 <_ZN22RadioStationControllerD2Ev+0x2bc>
  53e888:	e59f31f8 	ldr	r3, [pc, #504]	; 53ea88 <_ZN22RadioStationControllerD2Ev+0x494>
  53e88c:	e1a0400a 	mov	r4, sl
  53e890:	e59d2010 	ldr	r2, [sp, #16]
  53e894:	e7927003 	ldr	r7, [r2, r3]
  53e898:	e4945004 	ldr	r5, [r4], #4
  53e89c:	e245500c 	sub	r5, r5, #12	; 0xc
  53e8a0:	e1550007 	cmp	r5, r7
  53e8a4:	1a00005b 	bne	53ea18 <_ZN22RadioStationControllerD2Ev+0x424>
  53e8a8:	e1560004 	cmp	r6, r4
  53e8ac:	1afffff9 	bne	53e898 <_ZN22RadioStationControllerD2Ev+0x2a4>
  53e8b0:	e5983004 	ldr	r3, [r8, #4]
  53e8b4:	e288002c 	add	r0, r8, #44	; 0x2c
  53e8b8:	e588a014 	str	sl, [r8, #20]
  53e8bc:	e5883008 	str	r3, [r8, #8]
  53e8c0:	eb00285d 	bl	548a3c <_ZNSt6vectorIN7Structs12RadioStationE13GameAllocatorIS1_EED1Ev>
  53e8c4:	e5984020 	ldr	r4, [r8, #32]
  53e8c8:	e5985024 	ldr	r5, [r8, #36]
  53e8cc:	e1540005 	cmp	r4, r5
  53e8d0:	0a00000e 	beq	53e910 <_ZN22RadioStationControllerD2Ev+0x31c>
  53e8d4:	e594300c 	ldr	r3, [r4, #12]
  53e8d8:	e3a01000 	mov	r1, #0	; 0x0
  53e8dc:	e1530001 	cmp	r3, r1
  53e8e0:	e1a00003 	mov	r0, r3
  53e8e4:	0a000000 	beq	53e8ec <_ZN22RadioStationControllerD2Ev+0x2f8>
  53e8e8:	ebf936a4 	bl	38c380 <_Z10CustomFreePvi>
  53e8ec:	e5943000 	ldr	r3, [r4]
  53e8f0:	e3a01000 	mov	r1, #0	; 0x0
  53e8f4:	e2844018 	add	r4, r4, #24	; 0x18
  53e8f8:	e1530001 	cmp	r3, r1
  53e8fc:	e1a00003 	mov	r0, r3
  53e900:	0a000000 	beq	53e908 <_ZN22RadioStationControllerD2Ev+0x314>
  53e904:	ebf9369d 	bl	38c380 <_Z10CustomFreePvi>
  53e908:	e1550004 	cmp	r5, r4
  53e90c:	1afffff0 	bne	53e8d4 <_ZN22RadioStationControllerD2Ev+0x2e0>
  53e910:	e5980020 	ldr	r0, [r8, #32]
  53e914:	e3500000 	cmp	r0, #0	; 0x0
  53e918:	0a000001 	beq	53e924 <_ZN22RadioStationControllerD2Ev+0x330>
  53e91c:	e3a01000 	mov	r1, #0	; 0x0
  53e920:	ebf93696 	bl	38c380 <_Z10CustomFreePvi>
  53e924:	e2880010 	add	r0, r8, #16	; 0x10
  53e928:	ebfadd0a 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  53e92c:	e5980004 	ldr	r0, [r8, #4]
  53e930:	e3500000 	cmp	r0, #0	; 0x0
  53e934:	0a000001 	beq	53e940 <_ZN22RadioStationControllerD2Ev+0x34c>
  53e938:	e3a01000 	mov	r1, #0	; 0x0
  53e93c:	ebf9368f 	bl	38c380 <_Z10CustomFreePvi>
  53e940:	e1a00008 	mov	r0, r8
  53e944:	e28dd01c 	add	sp, sp, #28	; 0x1c
  53e948:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53e94c:	e3e01000 	mvn	r1, #0	; 0x0
  53e950:	e2850008 	add	r0, r5, #8	; 0x8
  53e954:	e58d2008 	str	r2, [sp, #8]
  53e958:	e58d300c 	str	r3, [sp, #12]
  53e95c:	e58dc004 	str	ip, [sp, #4]
  53e960:	eb1d155e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e964:	e59d2008 	ldr	r2, [sp, #8]
  53e968:	e59d300c 	ldr	r3, [sp, #12]
  53e96c:	e59dc004 	ldr	ip, [sp, #4]
  53e970:	e3500000 	cmp	r0, #0	; 0x0
  53e974:	caffff38 	bgt	53e65c <_ZN22RadioStationControllerD2Ev+0x68>
  53e978:	e1a00005 	mov	r0, r5
  53e97c:	e3a01000 	mov	r1, #0	; 0x0
  53e980:	ebf9367e 	bl	38c380 <_Z10CustomFreePvi>
  53e984:	e59dc004 	ldr	ip, [sp, #4]
  53e988:	e59d300c 	ldr	r3, [sp, #12]
  53e98c:	e59d2008 	ldr	r2, [sp, #8]
  53e990:	eaffff31 	b	53e65c <_ZN22RadioStationControllerD2Ev+0x68>
  53e994:	e3e01000 	mvn	r1, #0	; 0x0
  53e998:	e2850008 	add	r0, r5, #8	; 0x8
  53e99c:	e58d2008 	str	r2, [sp, #8]
  53e9a0:	e58dc004 	str	ip, [sp, #4]
  53e9a4:	eb1d154d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e9a8:	e59d2008 	ldr	r2, [sp, #8]
  53e9ac:	e59dc004 	ldr	ip, [sp, #4]
  53e9b0:	e3500000 	cmp	r0, #0	; 0x0
  53e9b4:	caffff38 	bgt	53e69c <_ZN22RadioStationControllerD2Ev+0xa8>
  53e9b8:	e1a00005 	mov	r0, r5
  53e9bc:	e3a01000 	mov	r1, #0	; 0x0
  53e9c0:	ebf9366e 	bl	38c380 <_Z10CustomFreePvi>
  53e9c4:	e59dc004 	ldr	ip, [sp, #4]
  53e9c8:	e59d2008 	ldr	r2, [sp, #8]
  53e9cc:	eaffff32 	b	53e69c <_ZN22RadioStationControllerD2Ev+0xa8>
  53e9d0:	e3e01000 	mvn	r1, #0	; 0x0
  53e9d4:	e2860008 	add	r0, r6, #8	; 0x8
  53e9d8:	eb1d1540 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e9dc:	e3500000 	cmp	r0, #0	; 0x0
  53e9e0:	caffff53 	bgt	53e734 <_ZN22RadioStationControllerD2Ev+0x140>
  53e9e4:	e1a00006 	mov	r0, r6
  53e9e8:	e3a01000 	mov	r1, #0	; 0x0
  53e9ec:	ebf93663 	bl	38c380 <_Z10CustomFreePvi>
  53e9f0:	eaffff4f 	b	53e734 <_ZN22RadioStationControllerD2Ev+0x140>
  53e9f4:	e3e01000 	mvn	r1, #0	; 0x0
  53e9f8:	e2860008 	add	r0, r6, #8	; 0x8
  53e9fc:	eb1d1537 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ea00:	e3500000 	cmp	r0, #0	; 0x0
  53ea04:	caffff58 	bgt	53e76c <_ZN22RadioStationControllerD2Ev+0x178>
  53ea08:	e1a00006 	mov	r0, r6
  53ea0c:	e3a01000 	mov	r1, #0	; 0x0
  53ea10:	ebf9365a 	bl	38c380 <_Z10CustomFreePvi>
  53ea14:	eaffff54 	b	53e76c <_ZN22RadioStationControllerD2Ev+0x178>
  53ea18:	e3e01000 	mvn	r1, #0	; 0x0
  53ea1c:	e2850008 	add	r0, r5, #8	; 0x8
  53ea20:	eb1d152e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ea24:	e3500000 	cmp	r0, #0	; 0x0
  53ea28:	caffff9e 	bgt	53e8a8 <_ZN22RadioStationControllerD2Ev+0x2b4>
  53ea2c:	e1a00005 	mov	r0, r5
  53ea30:	e3a01000 	mov	r1, #0	; 0x0
  53ea34:	ebf93651 	bl	38c380 <_Z10CustomFreePvi>
  53ea38:	eaffff9a 	b	53e8a8 <_ZN22RadioStationControllerD2Ev+0x2b4>
  53ea3c:	e3e01000 	mvn	r1, #0	; 0x0
  53ea40:	e2890008 	add	r0, r9, #8	; 0x8
  53ea44:	eb1d1525 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ea48:	e3500000 	cmp	r0, #0	; 0x0
  53ea4c:	caffff7f 	bgt	53e850 <_ZN22RadioStationControllerD2Ev+0x25c>
  53ea50:	e1a00009 	mov	r0, r9
  53ea54:	e1a01005 	mov	r1, r5
  53ea58:	ebf93648 	bl	38c380 <_Z10CustomFreePvi>
  53ea5c:	eaffff7b 	b	53e850 <_ZN22RadioStationControllerD2Ev+0x25c>
  53ea60:	e2840008 	add	r0, r4, #8	; 0x8
  53ea64:	e3e01000 	mvn	r1, #0	; 0x0
  53ea68:	eb1d151c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ea6c:	e3500000 	cmp	r0, #0	; 0x0
  53ea70:	caffff26 	bgt	53e710 <_ZN22RadioStationControllerD2Ev+0x11c>
  53ea74:	e1a00004 	mov	r0, r4
  53ea78:	e3a01000 	mov	r1, #0	; 0x0
  53ea7c:	ebf9363f 	bl	38c380 <_Z10CustomFreePvi>
  53ea80:	eaffff22 	b	53e710 <_ZN22RadioStationControllerD2Ev+0x11c>
  53ea84:	00946e98 	.word	0x00946e98
  53ea88:	000041b8 	.word	0x000041b8
