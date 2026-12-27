/* _ZrsI11SSegmentExtER10ReadStreamS2_RT_
 * ReadStream& operator>><SSegmentExt>(ReadStream&, SSegmentExt&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31050
 * Address: 0x0052b74c  Size: 0x3fc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31050
 * Status: analysis listing
 */

0052b74c <_ZrsI11SSegmentExtER10ReadStreamS2_RT_>:
  52b74c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52b750:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  52b754:	e1a04001 	mov	r4, r1
  52b758:	e3a02002 	mov	r2, #2	; 0x2
  52b75c:	e3a01000 	mov	r1, #0	; 0x0
  52b760:	e1cd13b4 	strh	r1, [sp, #52]
  52b764:	e1cd13b2 	strh	r1, [sp, #50]
  52b768:	e28d1034 	add	r1, sp, #52	; 0x34
  52b76c:	e5903000 	ldr	r3, [r0]
  52b770:	e1a05000 	mov	r5, r0
  52b774:	e1a0e00f 	mov	lr, pc
  52b778:	e593f000 	ldr	pc, [r3]
  52b77c:	e28d1032 	add	r1, sp, #50	; 0x32
  52b780:	e5d53008 	ldrb	r3, [r5, #8]
  52b784:	e1a00005 	mov	r0, r5
  52b788:	e3530000 	cmp	r3, #0	; 0x0
  52b78c:	11dd33b4 	ldrhne	r3, [sp, #52]
  52b790:	11a02443 	asrne	r2, r3, #8
  52b794:	11823403 	orrne	r3, r2, r3, lsl #8
  52b798:	e3a02002 	mov	r2, #2	; 0x2
  52b79c:	11cd33b4 	strhne	r3, [sp, #52]
  52b7a0:	e5953000 	ldr	r3, [r5]
  52b7a4:	e1a0e00f 	mov	lr, pc
  52b7a8:	e593f000 	ldr	pc, [r3]
  52b7ac:	e5d53008 	ldrb	r3, [r5, #8]
  52b7b0:	e2841010 	add	r1, r4, #16	; 0x10
  52b7b4:	e1a00005 	mov	r0, r5
  52b7b8:	e3530000 	cmp	r3, #0	; 0x0
  52b7bc:	11dd33b2 	ldrhne	r3, [sp, #50]
  52b7c0:	11a02443 	asrne	r2, r3, #8
  52b7c4:	11823403 	orrne	r3, r2, r3, lsl #8
  52b7c8:	11cd33b2 	strhne	r3, [sp, #50]
  52b7cc:	eb0000f5 	bl	52bba8 <_ZrsI13SegmentHandleER10ReadStreamS2_RT_>
  52b7d0:	e1dd23b4 	ldrh	r2, [sp, #52]
  52b7d4:	e1a00005 	mov	r0, r5
  52b7d8:	e28d1037 	add	r1, sp, #55	; 0x37
  52b7dc:	e1c420b0 	strh	r2, [r4]
  52b7e0:	e1dd33b2 	ldrh	r3, [sp, #50]
  52b7e4:	e1c430b2 	strh	r3, [r4, #2]
  52b7e8:	ebfffbff 	bl	52a7ec <_ZrsIbER10ReadStreamS1_RT_>
  52b7ec:	e5dd3037 	ldrb	r3, [sp, #55]
  52b7f0:	e3530000 	cmp	r3, #0	; 0x0
  52b7f4:	1a0000b7 	bne	52bad8 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x38c>
  52b7f8:	e1a00005 	mov	r0, r5
  52b7fc:	e28d1036 	add	r1, sp, #54	; 0x36
  52b800:	ebfffbf9 	bl	52a7ec <_ZrsIbER10ReadStreamS1_RT_>
  52b804:	e5dd3036 	ldrb	r3, [sp, #54]
  52b808:	e3530000 	cmp	r3, #0	; 0x0
  52b80c:	1a000002 	bne	52b81c <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0xd0>
  52b810:	e1a00005 	mov	r0, r5
  52b814:	e28dd03c 	add	sp, sp, #60	; 0x3c
  52b818:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52b81c:	e3a02002 	mov	r2, #2	; 0x2
  52b820:	e5953000 	ldr	r3, [r5]
  52b824:	e1a00005 	mov	r0, r5
  52b828:	e28d1030 	add	r1, sp, #48	; 0x30
  52b82c:	e1a0e00f 	mov	lr, pc
  52b830:	e593f000 	ldr	pc, [r3]
  52b834:	e5d53008 	ldrb	r3, [r5, #8]
  52b838:	e3530000 	cmp	r3, #0	; 0x0
  52b83c:	e1dd33b0 	ldrh	r3, [sp, #48]
  52b840:	11a02443 	asrne	r2, r3, #8
  52b844:	11823403 	orrne	r3, r2, r3, lsl #8
  52b848:	16ff3073 	uxthne	r3, r3
  52b84c:	11cd33b0 	strhne	r3, [sp, #48]
  52b850:	e3530000 	cmp	r3, #0	; 0x0
  52b854:	0affffed 	beq	52b810 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0xc4>
  52b858:	e3a07000 	mov	r7, #0	; 0x0
  52b85c:	e3091999 	movw	r1, #39321	; 0x9999
  52b860:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  52b864:	e3411999 	movt	r1, #6553	; 0x1999
  52b868:	e3442ccc 	movt	r2, #19660	; 0x4ccc
  52b86c:	e2843004 	add	r3, r4, #4	; 0x4
  52b870:	e58d1004 	str	r1, [sp, #4]
  52b874:	e28d8024 	add	r8, sp, #36	; 0x24
  52b878:	e58d2000 	str	r2, [sp]
  52b87c:	e1a0a007 	mov	sl, r7
  52b880:	e58d3008 	str	r3, [sp, #8]
  52b884:	ea00000c 	b	52b8bc <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x170>
  52b888:	e3560000 	cmp	r6, #0	; 0x0
  52b88c:	0a000004 	beq	52b8a4 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x158>
  52b890:	e1a00006 	mov	r0, r6
  52b894:	e1a01008 	mov	r1, r8
  52b898:	e3a0200a 	mov	r2, #10	; 0xa
  52b89c:	ebf915c4 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52b8a0:	e5946008 	ldr	r6, [r4, #8]
  52b8a4:	e286600a 	add	r6, r6, #10	; 0xa
  52b8a8:	e5846008 	str	r6, [r4, #8]
  52b8ac:	e1dd33b0 	ldrh	r3, [sp, #48]
  52b8b0:	e2877001 	add	r7, r7, #1	; 0x1
  52b8b4:	e1530007 	cmp	r3, r7
  52b8b8:	9affffd4 	bls	52b810 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0xc4>
  52b8bc:	e1a00005 	mov	r0, r5
  52b8c0:	e1a01008 	mov	r1, r8
  52b8c4:	e3a02000 	mov	r2, #0	; 0x0
  52b8c8:	e5cda02c 	strb	sl, [sp, #44]
  52b8cc:	e1cd22b4 	strh	r2, [sp, #36]
  52b8d0:	e1cd22b6 	strh	r2, [sp, #38]
  52b8d4:	e1cd22b8 	strh	r2, [sp, #40]
  52b8d8:	e1cd22ba 	strh	r2, [sp, #42]
  52b8dc:	ebffff04 	bl	52b4f4 <_ZrsI21SCollisionVertexIndexER10ReadStreamS2_RT_>
  52b8e0:	e5946008 	ldr	r6, [r4, #8]
  52b8e4:	e594300c 	ldr	r3, [r4, #12]
  52b8e8:	e1560003 	cmp	r6, r3
  52b8ec:	1affffe5 	bne	52b888 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x13c>
  52b8f0:	e59d0008 	ldr	r0, [sp, #8]
  52b8f4:	eb0072d0 	bl	54843c <_ZNKSt6vectorI21SCollisionVertexIndex13GameAllocatorIS0_EE4sizeEv>
  52b8f8:	e59d3004 	ldr	r3, [sp, #4]
  52b8fc:	e1500003 	cmp	r0, r3
  52b900:	0a00008b 	beq	52bb34 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x3e8>
  52b904:	e59d0008 	ldr	r0, [sp, #8]
  52b908:	eb0072cb 	bl	54843c <_ZNKSt6vectorI21SCollisionVertexIndex13GameAllocatorIS0_EE4sizeEv>
  52b90c:	e1a09000 	mov	r9, r0
  52b910:	e59d0008 	ldr	r0, [sp, #8]
  52b914:	eb0072c8 	bl	54843c <_ZNKSt6vectorI21SCollisionVertexIndex13GameAllocatorIS0_EE4sizeEv>
  52b918:	e3500001 	cmp	r0, #1	; 0x1
  52b91c:	20899000 	addcs	r9, r9, r0
  52b920:	32899001 	addcc	r9, r9, #1	; 0x1
  52b924:	e59d0008 	ldr	r0, [sp, #8]
  52b928:	eb0072c3 	bl	54843c <_ZNKSt6vectorI21SCollisionVertexIndex13GameAllocatorIS0_EE4sizeEv>
  52b92c:	e1590000 	cmp	r9, r0
  52b930:	3a000075 	bcc	52bb0c <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x3c0>
  52b934:	e59d3004 	ldr	r3, [sp, #4]
  52b938:	e1590003 	cmp	r9, r3
  52b93c:	31a03009 	movcc	r3, r9
  52b940:	e0832103 	add	r2, r3, r3, lsl #2
  52b944:	e1a02082 	lsl	r2, r2, #1
  52b948:	e58d2018 	str	r2, [sp, #24]
  52b94c:	e5942004 	ldr	r2, [r4, #4]
  52b950:	e3530000 	cmp	r3, #0	; 0x0
  52b954:	058d300c 	streq	r3, [sp, #12]
  52b958:	e0622006 	rsb	r2, r2, r6
  52b95c:	e1a020c2 	asr	r2, r2, #1
  52b960:	e0829082 	add	r9, r2, r2, lsl #1
  52b964:	e0899209 	add	r9, r9, r9, lsl #4
  52b968:	e0899409 	add	r9, r9, r9, lsl #8
  52b96c:	e0899809 	add	r9, r9, r9, lsl #16
  52b970:	e0829109 	add	r9, r2, r9, lsl #2
  52b974:	01a02003 	moveq	r2, r3
  52b978:	1a000068 	bne	52bb20 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x3d4>
  52b97c:	e0899109 	add	r9, r9, r9, lsl #2
  52b980:	e0920089 	adds	r0, r2, r9, lsl #1
  52b984:	0a000002 	beq	52b994 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x248>
  52b988:	e1a01008 	mov	r1, r8
  52b98c:	e3a0200a 	mov	r2, #10	; 0xa
  52b990:	ebf91587 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52b994:	e594b004 	ldr	fp, [r4, #4]
  52b998:	e156000b 	cmp	r6, fp
  52b99c:	059d900c 	ldreq	r9, [sp, #12]
  52b9a0:	0a00001b 	beq	52ba14 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x2c8>
  52b9a4:	e28b300a 	add	r3, fp, #10	; 0xa
  52b9a8:	e58d7010 	str	r7, [sp, #16]
  52b9ac:	e0636006 	rsb	r6, r3, r6
  52b9b0:	e59d3000 	ldr	r3, [sp]
  52b9b4:	e1a07005 	mov	r7, r5
  52b9b8:	e1a05004 	mov	r5, r4
  52b9bc:	e1a060a6 	lsr	r6, r6, #1
  52b9c0:	e59d400c 	ldr	r4, [sp, #12]
  52b9c4:	e3a09000 	mov	r9, #0	; 0x0
  52b9c8:	e0060693 	mul	r6, r3, r6
  52b9cc:	e3c66102 	bic	r6, r6, #-2147483648	; 0x80000000
  52b9d0:	e2866001 	add	r6, r6, #1	; 0x1
  52b9d4:	e0866106 	add	r6, r6, r6, lsl #2
  52b9d8:	e1a06086 	lsl	r6, r6, #1
  52b9dc:	e0940009 	adds	r0, r4, r9
  52b9e0:	0a000002 	beq	52b9f0 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x2a4>
  52b9e4:	e08b1009 	add	r1, fp, r9
  52b9e8:	e3a0200a 	mov	r2, #10	; 0xa
  52b9ec:	ebf91570 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52b9f0:	e289900a 	add	r9, r9, #10	; 0xa
  52b9f4:	e1590006 	cmp	r9, r6
  52b9f8:	1afffff7 	bne	52b9dc <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x290>
  52b9fc:	e59d100c 	ldr	r1, [sp, #12]
  52ba00:	e1a04005 	mov	r4, r5
  52ba04:	e1a05007 	mov	r5, r7
  52ba08:	e59d7010 	ldr	r7, [sp, #16]
  52ba0c:	e08b6009 	add	r6, fp, r9
  52ba10:	e0819009 	add	r9, r1, r9
  52ba14:	e5942008 	ldr	r2, [r4, #8]
  52ba18:	e289900a 	add	r9, r9, #10	; 0xa
  52ba1c:	e58d9010 	str	r9, [sp, #16]
  52ba20:	e1560002 	cmp	r6, r2
  52ba24:	e58d2014 	str	r2, [sp, #20]
  52ba28:	0a00001c 	beq	52baa0 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x354>
  52ba2c:	e1a0b009 	mov	fp, r9
  52ba30:	e58d601c 	str	r6, [sp, #28]
  52ba34:	e1a09006 	mov	r9, r6
  52ba38:	e1a06005 	mov	r6, r5
  52ba3c:	e1a05002 	mov	r5, r2
  52ba40:	e35b0000 	cmp	fp, #0	; 0x0
  52ba44:	0a000003 	beq	52ba58 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x30c>
  52ba48:	e1a0000b 	mov	r0, fp
  52ba4c:	e1a01009 	mov	r1, r9
  52ba50:	e3a0200a 	mov	r2, #10	; 0xa
  52ba54:	ebf91556 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52ba58:	e289900a 	add	r9, r9, #10	; 0xa
  52ba5c:	e28bb00a 	add	fp, fp, #10	; 0xa
  52ba60:	e1550009 	cmp	r5, r9
  52ba64:	1afffff5 	bne	52ba40 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x2f4>
  52ba68:	e1a05006 	mov	r5, r6
  52ba6c:	e59d601c 	ldr	r6, [sp, #28]
  52ba70:	e59d1014 	ldr	r1, [sp, #20]
  52ba74:	e286600a 	add	r6, r6, #10	; 0xa
  52ba78:	e59d2000 	ldr	r2, [sp]
  52ba7c:	e0663001 	rsb	r3, r6, r1
  52ba80:	e59d1010 	ldr	r1, [sp, #16]
  52ba84:	e1a030a3 	lsr	r3, r3, #1
  52ba88:	e0030392 	mul	r3, r2, r3
  52ba8c:	e3c33102 	bic	r3, r3, #-2147483648	; 0x80000000
  52ba90:	e2833001 	add	r3, r3, #1	; 0x1
  52ba94:	e0833103 	add	r3, r3, r3, lsl #2
  52ba98:	e0811083 	add	r1, r1, r3, lsl #1
  52ba9c:	e58d1010 	str	r1, [sp, #16]
  52baa0:	e5940004 	ldr	r0, [r4, #4]
  52baa4:	e3500000 	cmp	r0, #0	; 0x0
  52baa8:	0a000001 	beq	52bab4 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x368>
  52baac:	e3a01000 	mov	r1, #0	; 0x0
  52bab0:	ebf98232 	bl	38c380 <_Z10CustomFreePvi>
  52bab4:	e59d200c 	ldr	r2, [sp, #12]
  52bab8:	e59d1018 	ldr	r1, [sp, #24]
  52babc:	e0823001 	add	r3, r2, r1
  52bac0:	e59d2010 	ldr	r2, [sp, #16]
  52bac4:	e584300c 	str	r3, [r4, #12]
  52bac8:	e5842008 	str	r2, [r4, #8]
  52bacc:	e59d300c 	ldr	r3, [sp, #12]
  52bad0:	e5843004 	str	r3, [r4, #4]
  52bad4:	eaffff74 	b	52b8ac <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x160>
  52bad8:	e59f1060 	ldr	r1, [pc, #96]	; 52bb40 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x3f4>
  52badc:	e3002102 	movw	r2, #258	; 0x102
  52bae0:	e3a03001 	mov	r3, #1	; 0x1
  52bae4:	e3a00048 	mov	r0, #72	; 0x48
  52bae8:	e08f1001 	add	r1, pc, r1
  52baec:	ebf981ee 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52baf0:	e1a06000 	mov	r6, r0
  52baf4:	ebfff74d 	bl	529830 <_ZN16CollisionBodyDefC1Ev>
  52baf8:	e584601c 	str	r6, [r4, #28]
  52bafc:	e1a01006 	mov	r1, r6
  52bb00:	e1a00005 	mov	r0, r5
  52bb04:	ebfffd60 	bl	52b08c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_>
  52bb08:	eaffff3a 	b	52b7f8 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0xac>
  52bb0c:	e3093999 	movw	r3, #39321	; 0x9999
  52bb10:	e3e01005 	mvn	r1, #5	; 0x5
  52bb14:	e3413999 	movt	r3, #6553	; 0x1999
  52bb18:	e58d1018 	str	r1, [sp, #24]
  52bb1c:	eaffff8a 	b	52b94c <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x200>
  52bb20:	e59d0018 	ldr	r0, [sp, #24]
  52bb24:	ebf9820f 	bl	38c368 <_Z11CustomAllocj>
  52bb28:	e58d000c 	str	r0, [sp, #12]
  52bb2c:	e1a02000 	mov	r2, r0
  52bb30:	eaffff91 	b	52b97c <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x230>
  52bb34:	e59f0008 	ldr	r0, [pc, #8]	; 52bb44 <_ZrsI11SSegmentExtER10ReadStreamS2_RT_+0x3f8>
  52bb38:	e08f0000 	add	r0, pc, r0
  52bb3c:	eb1c367b 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  52bb40:	0081a3dc 	.word	0x0081a3dc
  52bb44:	007fe364 	.word	0x007fe364
