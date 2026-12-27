/* _ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Skills::GetSkill(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16252
 * Address: 0x004c95d0  Size: 0x64c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16252
 * Status: analysis listing
 */

004c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  4c95d0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c95d4:	e59f262c 	ldr	r2, [pc, #1580]	; 4c9c08 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x638>
  4c95d8:	e24dd024 	sub	sp, sp, #36	; 0x24
  4c95dc:	e08f2002 	add	r2, pc, r2
  4c95e0:	e58d000c 	str	r0, [sp, #12]
  4c95e4:	e58d1018 	str	r1, [sp, #24]
  4c95e8:	e5905000 	ldr	r5, [r0]
  4c95ec:	e58d2004 	str	r2, [sp, #4]
  4c95f0:	e5901004 	ldr	r1, [r0, #4]
  4c95f4:	e0653001 	rsb	r3, r5, r1
  4c95f8:	e58d1010 	str	r1, [sp, #16]
  4c95fc:	e1a07243 	asr	r7, r3, #4
  4c9600:	e1a03143 	asr	r3, r3, #2
  4c9604:	e3570000 	cmp	r7, #0	; 0x0
  4c9608:	da000076 	ble	4c97e8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x218>
  4c960c:	e59f25f8 	ldr	r2, [pc, #1528]	; 4c9c0c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x63c>
  4c9610:	e3a09000 	mov	r9, #0	; 0x0
  4c9614:	e1a0a007 	mov	sl, r7
  4c9618:	e28d301c 	add	r3, sp, #28	; 0x1c
  4c961c:	e58d3014 	str	r3, [sp, #20]
  4c9620:	e58d2008 	str	r2, [sp, #8]
  4c9624:	e5953000 	ldr	r3, [r5]
  4c9628:	e5934020 	ldr	r4, [r3, #32]
  4c962c:	e244700c 	sub	r7, r4, #12	; 0xc
  4c9630:	e5973008 	ldr	r3, [r7, #8]
  4c9634:	e3530000 	cmp	r3, #0	; 0x0
  4c9638:	ba00007a 	blt	4c9828 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  4c963c:	e59d2004 	ldr	r2, [sp, #4]
  4c9640:	e59d1008 	ldr	r1, [sp, #8]
  4c9644:	e7924001 	ldr	r4, [r2, r1]
  4c9648:	e1570004 	cmp	r7, r4
  4c964c:	1a000130 	bne	4c9b14 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x544>
  4c9650:	e287800c 	add	r8, r7, #12	; 0xc
  4c9654:	e59d3018 	ldr	r3, [sp, #24]
  4c9658:	e1a00008 	mov	r0, r8
  4c965c:	e518700c 	ldr	r7, [r8, #-12]
  4c9660:	e248800c 	sub	r8, r8, #12	; 0xc
  4c9664:	e5933000 	ldr	r3, [r3]
  4c9668:	e1a01003 	mov	r1, r3
  4c966c:	e513600c 	ldr	r6, [r3, #-12]
  4c9670:	e1560007 	cmp	r6, r7
  4c9674:	31a02006 	movcc	r2, r6
  4c9678:	21a02007 	movcs	r2, r7
  4c967c:	ebfa9da4 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c9680:	e250b000 	subs	fp, r0, #0	; 0x0
  4c9684:	0066b007 	rsbeq	fp, r6, r7
  4c9688:	e1580004 	cmp	r8, r4
  4c968c:	1a000142 	bne	4c9b9c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5cc>
  4c9690:	e35b0000 	cmp	fp, #0	; 0x0
  4c9694:	0a00005c 	beq	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9698:	e5953004 	ldr	r3, [r5, #4]
  4c969c:	e5936020 	ldr	r6, [r3, #32]
  4c96a0:	e246b00c 	sub	fp, r6, #12	; 0xc
  4c96a4:	e59b3008 	ldr	r3, [fp, #8]
  4c96a8:	e3530000 	cmp	r3, #0	; 0x0
  4c96ac:	ba000087 	blt	4c98d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x300>
  4c96b0:	e15b0004 	cmp	fp, r4
  4c96b4:	1a000122 	bne	4c9b44 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x574>
  4c96b8:	e28b800c 	add	r8, fp, #12	; 0xc
  4c96bc:	e59d3018 	ldr	r3, [sp, #24]
  4c96c0:	e1a00008 	mov	r0, r8
  4c96c4:	e518700c 	ldr	r7, [r8, #-12]
  4c96c8:	e248800c 	sub	r8, r8, #12	; 0xc
  4c96cc:	e5933000 	ldr	r3, [r3]
  4c96d0:	e1a01003 	mov	r1, r3
  4c96d4:	e513600c 	ldr	r6, [r3, #-12]
  4c96d8:	e1560007 	cmp	r6, r7
  4c96dc:	31a02006 	movcc	r2, r6
  4c96e0:	21a02007 	movcs	r2, r7
  4c96e4:	ebfa9d8a 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c96e8:	e250b000 	subs	fp, r0, #0	; 0x0
  4c96ec:	0066b007 	rsbeq	fp, r6, r7
  4c96f0:	e1580004 	cmp	r8, r4
  4c96f4:	1a000131 	bne	4c9bc0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5f0>
  4c96f8:	e35b0000 	cmp	fp, #0	; 0x0
  4c96fc:	0a0000df 	beq	4c9a80 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4b0>
  4c9700:	e5953008 	ldr	r3, [r5, #8]
  4c9704:	e5936020 	ldr	r6, [r3, #32]
  4c9708:	e246b00c 	sub	fp, r6, #12	; 0xc
  4c970c:	e59b3008 	ldr	r3, [fp, #8]
  4c9710:	e3530000 	cmp	r3, #0	; 0x0
  4c9714:	ba000094 	blt	4c996c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x39c>
  4c9718:	e15b0004 	cmp	fp, r4
  4c971c:	1a000104 	bne	4c9b34 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x564>
  4c9720:	e28b800c 	add	r8, fp, #12	; 0xc
  4c9724:	e59d3018 	ldr	r3, [sp, #24]
  4c9728:	e1a00008 	mov	r0, r8
  4c972c:	e518700c 	ldr	r7, [r8, #-12]
  4c9730:	e248800c 	sub	r8, r8, #12	; 0xc
  4c9734:	e5933000 	ldr	r3, [r3]
  4c9738:	e1a01003 	mov	r1, r3
  4c973c:	e513600c 	ldr	r6, [r3, #-12]
  4c9740:	e1560007 	cmp	r6, r7
  4c9744:	31a02006 	movcc	r2, r6
  4c9748:	21a02007 	movcs	r2, r7
  4c974c:	ebfa9d70 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c9750:	e250b000 	subs	fp, r0, #0	; 0x0
  4c9754:	0066b007 	rsbeq	fp, r6, r7
  4c9758:	e1580004 	cmp	r8, r4
  4c975c:	1a000105 	bne	4c9b78 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5a8>
  4c9760:	e35b0000 	cmp	fp, #0	; 0x0
  4c9764:	0a0000e6 	beq	4c9b04 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x534>
  4c9768:	e595300c 	ldr	r3, [r5, #12]
  4c976c:	e5938020 	ldr	r8, [r3, #32]
  4c9770:	e248800c 	sub	r8, r8, #12	; 0xc
  4c9774:	e5983008 	ldr	r3, [r8, #8]
  4c9778:	e3530000 	cmp	r3, #0	; 0x0
  4c977c:	ba0000a1 	blt	4c9a08 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x438>
  4c9780:	e1580004 	cmp	r8, r4
  4c9784:	1a0000e6 	bne	4c9b24 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x554>
  4c9788:	e288800c 	add	r8, r8, #12	; 0xc
  4c978c:	e59d3018 	ldr	r3, [sp, #24]
  4c9790:	e1a00008 	mov	r0, r8
  4c9794:	e518700c 	ldr	r7, [r8, #-12]
  4c9798:	e248800c 	sub	r8, r8, #12	; 0xc
  4c979c:	e5933000 	ldr	r3, [r3]
  4c97a0:	e1a01003 	mov	r1, r3
  4c97a4:	e513600c 	ldr	r6, [r3, #-12]
  4c97a8:	e1560007 	cmp	r6, r7
  4c97ac:	31a02006 	movcc	r2, r6
  4c97b0:	21a02007 	movcs	r2, r7
  4c97b4:	ebfa9d56 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c97b8:	e250b000 	subs	fp, r0, #0	; 0x0
  4c97bc:	0066b007 	rsbeq	fp, r6, r7
  4c97c0:	e1580004 	cmp	r8, r4
  4c97c4:	1a0000e2 	bne	4c9b54 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x584>
  4c97c8:	e35b0000 	cmp	fp, #0	; 0x0
  4c97cc:	0a0000ce 	beq	4c9b0c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x53c>
  4c97d0:	e25aa001 	subs	sl, sl, #1	; 0x1
  4c97d4:	e2855010 	add	r5, r5, #16	; 0x10
  4c97d8:	1affff91 	bne	4c9624 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x54>
  4c97dc:	e59d1010 	ldr	r1, [sp, #16]
  4c97e0:	e0653001 	rsb	r3, r5, r1
  4c97e4:	e1a03143 	asr	r3, r3, #2
  4c97e8:	e3530002 	cmp	r3, #2	; 0x2
  4c97ec:	028d4018 	addeq	r4, sp, #24	; 0x18
  4c97f0:	0a0000b7 	beq	4c9ad4 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x504>
  4c97f4:	e3530003 	cmp	r3, #3	; 0x3
  4c97f8:	0a0000ae 	beq	4c9ab8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4e8>
  4c97fc:	e3530001 	cmp	r3, #1	; 0x1
  4c9800:	028d4018 	addeq	r4, sp, #24	; 0x18
  4c9804:	0a0000b8 	beq	4c9aec <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x51c>
  4c9808:	e59d5010 	ldr	r5, [sp, #16]
  4c980c:	e59d200c 	ldr	r2, [sp, #12]
  4c9810:	e5923004 	ldr	r3, [r2, #4]
  4c9814:	e1550003 	cmp	r5, r3
  4c9818:	03a00000 	moveq	r0, #0	; 0x0
  4c981c:	15950000 	ldrne	r0, [r5]
  4c9820:	e28dd024 	add	sp, sp, #36	; 0x24
  4c9824:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c9828:	e514800c 	ldr	r8, [r4, #-12]
  4c982c:	e5973004 	ldr	r3, [r7, #4]
  4c9830:	e3780113 	cmn	r8, #-1073741820	; 0xc0000004
  4c9834:	8a0000ea 	bhi	4c9be4 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x614>
  4c9838:	e1580003 	cmp	r8, r3
  4c983c:	9a000002 	bls	4c984c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x27c>
  4c9840:	e1a02083 	lsl	r2, r3, #1
  4c9844:	e1580002 	cmp	r8, r2
  4c9848:	31a08002 	movcc	r8, r2
  4c984c:	e288201d 	add	r2, r8, #29	; 0x1d
  4c9850:	e288000d 	add	r0, r8, #13	; 0xd
  4c9854:	e3520a01 	cmp	r2, #4096	; 0x1000
  4c9858:	93a01000 	movls	r1, #0	; 0x0
  4c985c:	83a01001 	movhi	r1, #1	; 0x1
  4c9860:	e1530008 	cmp	r3, r8
  4c9864:	23a01000 	movcs	r1, #0	; 0x0
  4c9868:	e3510000 	cmp	r1, #0	; 0x0
  4c986c:	0a000007 	beq	4c9890 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2c0>
  4c9870:	e1a02a02 	lsl	r2, r2, #20
  4c9874:	e2888a01 	add	r8, r8, #4096	; 0x1000
  4c9878:	e1a02a22 	lsr	r2, r2, #20
  4c987c:	e0622008 	rsb	r2, r2, r8
  4c9880:	e3e0810f 	mvn	r8, #-1073741821	; 0xc0000003
  4c9884:	e1520008 	cmp	r2, r8
  4c9888:	31a08002 	movcc	r8, r2
  4c988c:	e288000d 	add	r0, r8, #13	; 0xd
  4c9890:	ebfb0ab4 	bl	38c368 <_Z11CustomAllocj>
  4c9894:	e5808004 	str	r8, [r0, #4]
  4c9898:	e1a06000 	mov	r6, r0
  4c989c:	e5809008 	str	r9, [r0, #8]
  4c98a0:	e514200c 	ldr	r2, [r4, #-12]
  4c98a4:	e3520000 	cmp	r2, #0	; 0x0
  4c98a8:	0280800c 	addeq	r8, r0, #12	; 0xc
  4c98ac:	01a03009 	moveq	r3, r9
  4c98b0:	1a00005a 	bne	4c9a20 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x450>
  4c98b4:	e59d2004 	ldr	r2, [sp, #4]
  4c98b8:	e59d1008 	ldr	r1, [sp, #8]
  4c98bc:	e5863000 	str	r3, [r6]
  4c98c0:	e5869008 	str	r9, [r6, #8]
  4c98c4:	e7924001 	ldr	r4, [r2, r1]
  4c98c8:	e7c89003 	strb	r9, [r8, r3]
  4c98cc:	eaffff60 	b	4c9654 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x84>
  4c98d0:	e516800c 	ldr	r8, [r6, #-12]
  4c98d4:	e59b3004 	ldr	r3, [fp, #4]
  4c98d8:	e3780113 	cmn	r8, #-1073741820	; 0xc0000004
  4c98dc:	8a0000c3 	bhi	4c9bf0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x620>
  4c98e0:	e1580003 	cmp	r8, r3
  4c98e4:	9a000002 	bls	4c98f4 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x324>
  4c98e8:	e1a02083 	lsl	r2, r3, #1
  4c98ec:	e1580002 	cmp	r8, r2
  4c98f0:	31a08002 	movcc	r8, r2
  4c98f4:	e288201d 	add	r2, r8, #29	; 0x1d
  4c98f8:	e288000d 	add	r0, r8, #13	; 0xd
  4c98fc:	e3520a01 	cmp	r2, #4096	; 0x1000
  4c9900:	93a01000 	movls	r1, #0	; 0x0
  4c9904:	83a01001 	movhi	r1, #1	; 0x1
  4c9908:	e1530008 	cmp	r3, r8
  4c990c:	23a01000 	movcs	r1, #0	; 0x0
  4c9910:	e3510000 	cmp	r1, #0	; 0x0
  4c9914:	0a000007 	beq	4c9938 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x368>
  4c9918:	e1a02a02 	lsl	r2, r2, #20
  4c991c:	e2888a01 	add	r8, r8, #4096	; 0x1000
  4c9920:	e1a02a22 	lsr	r2, r2, #20
  4c9924:	e0622008 	rsb	r2, r2, r8
  4c9928:	e3e0810f 	mvn	r8, #-1073741821	; 0xc0000003
  4c992c:	e1520008 	cmp	r2, r8
  4c9930:	31a08002 	movcc	r8, r2
  4c9934:	e288000d 	add	r0, r8, #13	; 0xd
  4c9938:	ebfb0a8a 	bl	38c368 <_Z11CustomAllocj>
  4c993c:	e5808004 	str	r8, [r0, #4]
  4c9940:	e1a07000 	mov	r7, r0
  4c9944:	e5809008 	str	r9, [r0, #8]
  4c9948:	e516200c 	ldr	r2, [r6, #-12]
  4c994c:	e3520000 	cmp	r2, #0	; 0x0
  4c9950:	0280800c 	addeq	r8, r0, #12	; 0xc
  4c9954:	01a03009 	moveq	r3, r9
  4c9958:	1a000038 	bne	4c9a40 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x470>
  4c995c:	e5873000 	str	r3, [r7]
  4c9960:	e5879008 	str	r9, [r7, #8]
  4c9964:	e7c89003 	strb	r9, [r8, r3]
  4c9968:	eaffff53 	b	4c96bc <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xec>
  4c996c:	e516800c 	ldr	r8, [r6, #-12]
  4c9970:	e59b3004 	ldr	r3, [fp, #4]
  4c9974:	e3780113 	cmn	r8, #-1073741820	; 0xc0000004
  4c9978:	8a00009f 	bhi	4c9bfc <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x62c>
  4c997c:	e1580003 	cmp	r8, r3
  4c9980:	9a000002 	bls	4c9990 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c0>
  4c9984:	e1a02083 	lsl	r2, r3, #1
  4c9988:	e1580002 	cmp	r8, r2
  4c998c:	31a08002 	movcc	r8, r2
  4c9990:	e288201d 	add	r2, r8, #29	; 0x1d
  4c9994:	e288000d 	add	r0, r8, #13	; 0xd
  4c9998:	e3520a01 	cmp	r2, #4096	; 0x1000
  4c999c:	93a01000 	movls	r1, #0	; 0x0
  4c99a0:	83a01001 	movhi	r1, #1	; 0x1
  4c99a4:	e1530008 	cmp	r3, r8
  4c99a8:	23a01000 	movcs	r1, #0	; 0x0
  4c99ac:	e3510000 	cmp	r1, #0	; 0x0
  4c99b0:	0a000007 	beq	4c99d4 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x404>
  4c99b4:	e1a02a02 	lsl	r2, r2, #20
  4c99b8:	e2888a01 	add	r8, r8, #4096	; 0x1000
  4c99bc:	e1a02a22 	lsr	r2, r2, #20
  4c99c0:	e0622008 	rsb	r2, r2, r8
  4c99c4:	e3e0810f 	mvn	r8, #-1073741821	; 0xc0000003
  4c99c8:	e1520008 	cmp	r2, r8
  4c99cc:	31a08002 	movcc	r8, r2
  4c99d0:	e288000d 	add	r0, r8, #13	; 0xd
  4c99d4:	ebfb0a63 	bl	38c368 <_Z11CustomAllocj>
  4c99d8:	e5808004 	str	r8, [r0, #4]
  4c99dc:	e1a07000 	mov	r7, r0
  4c99e0:	e5809008 	str	r9, [r0, #8]
  4c99e4:	e516200c 	ldr	r2, [r6, #-12]
  4c99e8:	e3520000 	cmp	r2, #0	; 0x0
  4c99ec:	0280800c 	addeq	r8, r0, #12	; 0xc
  4c99f0:	01a03009 	moveq	r3, r9
  4c99f4:	1a000019 	bne	4c9a60 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x490>
  4c99f8:	e5873000 	str	r3, [r7]
  4c99fc:	e5879008 	str	r9, [r7, #8]
  4c9a00:	e7c89003 	strb	r9, [r8, r3]
  4c9a04:	eaffff46 	b	4c9724 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x154>
  4c9a08:	e1a00008 	mov	r0, r8
  4c9a0c:	e59d1014 	ldr	r1, [sp, #20]
  4c9a10:	e3a02000 	mov	r2, #0	; 0x0
  4c9a14:	ebfd02e9 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4c9a18:	e1a08000 	mov	r8, r0
  4c9a1c:	eaffff5a 	b	4c978c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1bc>
  4c9a20:	e3520001 	cmp	r2, #1	; 0x1
  4c9a24:	e280800c 	add	r8, r0, #12	; 0xc
  4c9a28:	e287100c 	add	r1, r7, #12	; 0xc
  4c9a2c:	0a000015 	beq	4c9a88 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4b8>
  4c9a30:	e1a00008 	mov	r0, r8
  4c9a34:	ebfa9d5e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c9a38:	e514300c 	ldr	r3, [r4, #-12]
  4c9a3c:	eaffff9c 	b	4c98b4 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2e4>
  4c9a40:	e3520001 	cmp	r2, #1	; 0x1
  4c9a44:	e280800c 	add	r8, r0, #12	; 0xc
  4c9a48:	e28b100c 	add	r1, fp, #12	; 0xc
  4c9a4c:	0a000011 	beq	4c9a98 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c8>
  4c9a50:	e1a00008 	mov	r0, r8
  4c9a54:	ebfa9d56 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c9a58:	e516300c 	ldr	r3, [r6, #-12]
  4c9a5c:	eaffffbe 	b	4c995c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x38c>
  4c9a60:	e3520001 	cmp	r2, #1	; 0x1
  4c9a64:	e280800c 	add	r8, r0, #12	; 0xc
  4c9a68:	e28b100c 	add	r1, fp, #12	; 0xc
  4c9a6c:	0a00000d 	beq	4c9aa8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4d8>
  4c9a70:	e1a00008 	mov	r0, r8
  4c9a74:	ebfa9d4e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c9a78:	e516300c 	ldr	r3, [r6, #-12]
  4c9a7c:	eaffffdd 	b	4c99f8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x428>
  4c9a80:	e2855004 	add	r5, r5, #4	; 0x4
  4c9a84:	eaffff60 	b	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9a88:	e5d7300c 	ldrb	r3, [r7, #12]
  4c9a8c:	e5c0300c 	strb	r3, [r0, #12]
  4c9a90:	e514300c 	ldr	r3, [r4, #-12]
  4c9a94:	eaffff86 	b	4c98b4 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2e4>
  4c9a98:	e5db300c 	ldrb	r3, [fp, #12]
  4c9a9c:	e5c0300c 	strb	r3, [r0, #12]
  4c9aa0:	e516300c 	ldr	r3, [r6, #-12]
  4c9aa4:	eaffffac 	b	4c995c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x38c>
  4c9aa8:	e5db300c 	ldrb	r3, [fp, #12]
  4c9aac:	e5c0300c 	strb	r3, [r0, #12]
  4c9ab0:	e516300c 	ldr	r3, [r6, #-12]
  4c9ab4:	eaffffcf 	b	4c99f8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x428>
  4c9ab8:	e28d4018 	add	r4, sp, #24	; 0x18
  4c9abc:	e5951000 	ldr	r1, [r5]
  4c9ac0:	e1a00004 	mov	r0, r4
  4c9ac4:	ebff68f3 	bl	4a3e98 <_ZN7isSkillclEP5Skill>
  4c9ac8:	e3500000 	cmp	r0, #0	; 0x0
  4c9acc:	1affff4e 	bne	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9ad0:	e2855004 	add	r5, r5, #4	; 0x4
  4c9ad4:	e1a00004 	mov	r0, r4
  4c9ad8:	e5951000 	ldr	r1, [r5]
  4c9adc:	ebff68ed 	bl	4a3e98 <_ZN7isSkillclEP5Skill>
  4c9ae0:	e3500000 	cmp	r0, #0	; 0x0
  4c9ae4:	1affff48 	bne	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9ae8:	e2855004 	add	r5, r5, #4	; 0x4
  4c9aec:	e1a00004 	mov	r0, r4
  4c9af0:	e5951000 	ldr	r1, [r5]
  4c9af4:	ebff68e7 	bl	4a3e98 <_ZN7isSkillclEP5Skill>
  4c9af8:	e3500000 	cmp	r0, #0	; 0x0
  4c9afc:	1affff42 	bne	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9b00:	eaffff40 	b	4c9808 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x238>
  4c9b04:	e2855008 	add	r5, r5, #8	; 0x8
  4c9b08:	eaffff3f 	b	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9b0c:	e285500c 	add	r5, r5, #12	; 0xc
  4c9b10:	eaffff3d 	b	4c980c <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  4c9b14:	e2870008 	add	r0, r7, #8	; 0x8
  4c9b18:	e3a01001 	mov	r1, #1	; 0x1
  4c9b1c:	eb1ee938 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4c9b20:	eafffeca 	b	4c9650 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x80>
  4c9b24:	e2880008 	add	r0, r8, #8	; 0x8
  4c9b28:	e3a01001 	mov	r1, #1	; 0x1
  4c9b2c:	eb1ee934 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4c9b30:	eaffff14 	b	4c9788 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b8>
  4c9b34:	e28b0008 	add	r0, fp, #8	; 0x8
  4c9b38:	e3a01001 	mov	r1, #1	; 0x1
  4c9b3c:	eb1ee930 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4c9b40:	eafffef6 	b	4c9720 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x150>
  4c9b44:	e28b0008 	add	r0, fp, #8	; 0x8
  4c9b48:	e3a01001 	mov	r1, #1	; 0x1
  4c9b4c:	eb1ee92c 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4c9b50:	eafffed8 	b	4c96b8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8>
  4c9b54:	e2880008 	add	r0, r8, #8	; 0x8
  4c9b58:	e3e01000 	mvn	r1, #0	; 0x0
  4c9b5c:	eb1ee8df 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c9b60:	e3500000 	cmp	r0, #0	; 0x0
  4c9b64:	caffff17 	bgt	4c97c8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f8>
  4c9b68:	e1a00008 	mov	r0, r8
  4c9b6c:	e3a01000 	mov	r1, #0	; 0x0
  4c9b70:	ebfb0a02 	bl	38c380 <_Z10CustomFreePvi>
  4c9b74:	eaffff13 	b	4c97c8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f8>
  4c9b78:	e2880008 	add	r0, r8, #8	; 0x8
  4c9b7c:	e3e01000 	mvn	r1, #0	; 0x0
  4c9b80:	eb1ee8d6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c9b84:	e3500000 	cmp	r0, #0	; 0x0
  4c9b88:	cafffef4 	bgt	4c9760 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x190>
  4c9b8c:	e1a00008 	mov	r0, r8
  4c9b90:	e3a01000 	mov	r1, #0	; 0x0
  4c9b94:	ebfb09f9 	bl	38c380 <_Z10CustomFreePvi>
  4c9b98:	eafffef0 	b	4c9760 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x190>
  4c9b9c:	e2880008 	add	r0, r8, #8	; 0x8
  4c9ba0:	e3e01000 	mvn	r1, #0	; 0x0
  4c9ba4:	eb1ee8cd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c9ba8:	e3500000 	cmp	r0, #0	; 0x0
  4c9bac:	cafffeb7 	bgt	4c9690 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc0>
  4c9bb0:	e1a00008 	mov	r0, r8
  4c9bb4:	e3a01000 	mov	r1, #0	; 0x0
  4c9bb8:	ebfb09f0 	bl	38c380 <_Z10CustomFreePvi>
  4c9bbc:	eafffeb3 	b	4c9690 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc0>
  4c9bc0:	e2880008 	add	r0, r8, #8	; 0x8
  4c9bc4:	e3e01000 	mvn	r1, #0	; 0x0
  4c9bc8:	eb1ee8c4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c9bcc:	e3500000 	cmp	r0, #0	; 0x0
  4c9bd0:	cafffec8 	bgt	4c96f8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x128>
  4c9bd4:	e1a00008 	mov	r0, r8
  4c9bd8:	e3a01000 	mov	r1, #0	; 0x0
  4c9bdc:	ebfb09e7 	bl	38c380 <_Z10CustomFreePvi>
  4c9be0:	eafffec4 	b	4c96f8 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x128>
  4c9be4:	e59f0024 	ldr	r0, [pc, #36]	; 4c9c10 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x640>
  4c9be8:	e08f0000 	add	r0, pc, r0
  4c9bec:	eb1dbe4f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c9bf0:	e59f001c 	ldr	r0, [pc, #28]	; 4c9c14 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x644>
  4c9bf4:	e08f0000 	add	r0, pc, r0
  4c9bf8:	eb1dbe4c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c9bfc:	e59f0014 	ldr	r0, [pc, #20]	; 4c9c18 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x648>
  4c9c00:	e08f0000 	add	r0, pc, r0
  4c9c04:	eb1dbe49 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c9c08:	009bbec8 	.word	0x009bbec8
  4c9c0c:	000041b8 	.word	0x000041b8
  4c9c10:	008646f4 	.word	0x008646f4
  4c9c14:	008646e8 	.word	0x008646e8
  4c9c18:	008646dc 	.word	0x008646dc
