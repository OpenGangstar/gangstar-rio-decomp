/* _ZN26MissionConditionStayWithin8evaluateEi
 * MissionConditionStayWithin::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27473
 * Address: 0x0047f780  Size: 0x278
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27473
 * Status: analysis listing
 */

0047f780 <_ZN26MissionConditionStayWithin8evaluateEi>:
  47f780:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  47f784:	e5903004 	ldr	r3, [r0, #4]
  47f788:	e3a06002 	mov	r6, #2	; 0x2
  47f78c:	e3a07000 	mov	r7, #0	; 0x0
  47f790:	e1a04000 	mov	r4, r0
  47f794:	e1a05001 	mov	r5, r1
  47f798:	e593204c 	ldr	r2, [r3, #76]
  47f79c:	e24dd034 	sub	sp, sp, #52	; 0x34
  47f7a0:	e1c281d8 	ldrd	r8, [r2, #24]
  47f7a4:	e0080006 	and	r0, r8, r6
  47f7a8:	e0091007 	and	r1, r9, r7
  47f7ac:	e190c001 	orrs	ip, r0, r1
  47f7b0:	1a000066 	bne	47f950 <_ZN26MissionConditionStayWithin8evaluateEi+0x1d0>
  47f7b4:	e5922010 	ldr	r2, [r2, #16]
  47f7b8:	e352000b 	cmp	r2, #11	; 0xb
  47f7bc:	0a000003 	beq	47f7d0 <_ZN26MissionConditionStayWithin8evaluateEi+0x50>
  47f7c0:	e5933024 	ldr	r3, [r3, #36]
  47f7c4:	e3530000 	cmp	r3, #0	; 0x0
  47f7c8:	03e02000 	mvneq	r2, #0	; 0x0
  47f7cc:	0a000022 	beq	47f85c <_ZN26MissionConditionStayWithin8evaluateEi+0xdc>
  47f7d0:	e59f3214 	ldr	r3, [pc, #532]	; 47f9ec <_ZN26MissionConditionStayWithin8evaluateEi+0x26c>
  47f7d4:	e79f3003 	ldr	r3, [pc, r3]
  47f7d8:	e5933000 	ldr	r3, [r3]
  47f7dc:	e5932884 	ldr	r2, [r3, #2180]
  47f7e0:	e3520000 	cmp	r2, #0	; 0x0
  47f7e4:	0a000007 	beq	47f808 <_ZN26MissionConditionStayWithin8evaluateEi+0x88>
  47f7e8:	e30028b8 	movw	r2, #2232	; 0x8b8
  47f7ec:	e3a06c01 	mov	r6, #256	; 0x100
  47f7f0:	e3a07000 	mov	r7, #0	; 0x0
  47f7f4:	e18380d2 	ldrd	r8, [r3, r2]
  47f7f8:	e0080006 	and	r0, r8, r6
  47f7fc:	e0091007 	and	r1, r9, r7
  47f800:	e3500c01 	cmp	r0, #256	; 0x100
  47f804:	0a00005a 	beq	47f974 <_ZN26MissionConditionStayWithin8evaluateEi+0x1f4>
  47f808:	e28d700c 	add	r7, sp, #12	; 0xc
  47f80c:	e1a01003 	mov	r1, r3
  47f810:	e1a00007 	mov	r0, r7
  47f814:	e5933000 	ldr	r3, [r3]
  47f818:	e1a0e00f 	mov	lr, pc
  47f81c:	e593f06c 	ldr	pc, [r3, #108]
  47f820:	e5943004 	ldr	r3, [r4, #4]
  47f824:	e1a0000d 	mov	r0, sp
  47f828:	e1a0600d 	mov	r6, sp
  47f82c:	e1a01003 	mov	r1, r3
  47f830:	e5933000 	ldr	r3, [r3]
  47f834:	e1a0e00f 	mov	lr, pc
  47f838:	e593f06c 	ldr	pc, [r3, #108]
  47f83c:	e1a00007 	mov	r0, r7
  47f840:	e1a0100d 	mov	r1, sp
  47f844:	ebfdd561 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  47f848:	eddf7a66 	flds	s15, [pc, #408]
  47f84c:	ee070a10 	fmsr	s14, r0
  47f850:	eec77a27 	fdivs	s15, s14, s15
  47f854:	eefd7ae7 	ftosizs	s15, s15
  47f858:	ee172a90 	fmrs	r2, s15
  47f85c:	e5943008 	ldr	r3, [r4, #8]
  47f860:	e1520003 	cmp	r2, r3
  47f864:	ca000027 	bgt	47f908 <_ZN26MissionConditionStayWithin8evaluateEi+0x188>
  47f868:	e5943010 	ldr	r3, [r4, #16]
  47f86c:	e3e02000 	mvn	r2, #0	; 0x0
  47f870:	e5842020 	str	r2, [r4, #32]
  47f874:	e1a05003 	mov	r5, r3
  47f878:	e1530005 	cmp	r3, r5
  47f87c:	e584300c 	str	r3, [r4, #12]
  47f880:	0a000028 	beq	47f928 <_ZN26MissionConditionStayWithin8evaluateEi+0x1a8>
  47f884:	e59f3164 	ldr	r3, [pc, #356]	; 47f9f0 <_ZN26MissionConditionStayWithin8evaluateEi+0x270>
  47f888:	e79f3003 	ldr	r3, [pc, r3]
  47f88c:	e5d33000 	ldrb	r3, [r3]
  47f890:	e3530000 	cmp	r3, #0	; 0x0
  47f894:	1a000023 	bne	47f928 <_ZN26MissionConditionStayWithin8evaluateEi+0x1a8>
  47f898:	e3550000 	cmp	r5, #0	; 0x0
  47f89c:	b584300c 	strlt	r3, [r4, #12]
  47f8a0:	e5d43028 	ldrb	r3, [r4, #40]
  47f8a4:	e3530000 	cmp	r3, #0	; 0x0
  47f8a8:	13a02001 	movne	r2, #1	; 0x1
  47f8ac:	15c42029 	strbne	r2, [r4, #41]
  47f8b0:	1594300c 	ldrne	r3, [r4, #12]
  47f8b4:	0594500c 	ldreq	r5, [r4, #12]
  47f8b8:	11a05003 	movne	r5, r3
  47f8bc:	15843024 	strne	r3, [r4, #36]
  47f8c0:	e3550000 	cmp	r5, #0	; 0x0
  47f8c4:	da00001e 	ble	47f944 <_ZN26MissionConditionStayWithin8evaluateEi+0x1c4>
  47f8c8:	e59f3124 	ldr	r3, [pc, #292]	; 47f9f4 <_ZN26MissionConditionStayWithin8evaluateEi+0x274>
  47f8cc:	e79f2003 	ldr	r2, [pc, r3]
  47f8d0:	e5923000 	ldr	r3, [r2]
  47f8d4:	e3530000 	cmp	r3, #0	; 0x0
  47f8d8:	0a000003 	beq	47f8ec <_ZN26MissionConditionStayWithin8evaluateEi+0x16c>
  47f8dc:	e593300c 	ldr	r3, [r3, #12]
  47f8e0:	e594000c 	ldr	r0, [r4, #12]
  47f8e4:	e1530000 	cmp	r3, r0
  47f8e8:	da000001 	ble	47f8f4 <_ZN26MissionConditionStayWithin8evaluateEi+0x174>
  47f8ec:	e5824000 	str	r4, [r2]
  47f8f0:	e594000c 	ldr	r0, [r4, #12]
  47f8f4:	e3500000 	cmp	r0, #0	; 0x0
  47f8f8:	d3a00000 	movle	r0, #0	; 0x0
  47f8fc:	c3a00001 	movgt	r0, #1	; 0x1
  47f900:	e28dd034 	add	sp, sp, #52	; 0x34
  47f904:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  47f908:	e594100c 	ldr	r1, [r4, #12]
  47f90c:	e5943010 	ldr	r3, [r4, #16]
  47f910:	e0655001 	rsb	r5, r5, r1
  47f914:	e5942014 	ldr	r2, [r4, #20]
  47f918:	e1530005 	cmp	r3, r5
  47f91c:	e584500c 	str	r5, [r4, #12]
  47f920:	e5842020 	str	r2, [r4, #32]
  47f924:	1affffd6 	bne	47f884 <_ZN26MissionConditionStayWithin8evaluateEi+0x104>
  47f928:	e5d43028 	ldrb	r3, [r4, #40]
  47f92c:	e3530000 	cmp	r3, #0	; 0x0
  47f930:	13a03000 	movne	r3, #0	; 0x0
  47f934:	15c43029 	strbne	r3, [r4, #41]
  47f938:	1594500c 	ldrne	r5, [r4, #12]
  47f93c:	e3550000 	cmp	r5, #0	; 0x0
  47f940:	caffffe0 	bgt	47f8c8 <_ZN26MissionConditionStayWithin8evaluateEi+0x148>
  47f944:	e5940018 	ldr	r0, [r4, #24]
  47f948:	eb0360a7 	bl	557bec <_ZN13ScriptManager18setFailureScriptIDEi>
  47f94c:	eaffffdd 	b	47f8c8 <_ZN26MissionConditionStayWithin8evaluateEi+0x148>
  47f950:	e1a00003 	mov	r0, r3
  47f954:	e5933000 	ldr	r3, [r3]
  47f958:	e1a0e00f 	mov	lr, pc
  47f95c:	e593f098 	ldr	pc, [r3, #152]
  47f960:	e3500000 	cmp	r0, #0	; 0x0
  47f964:	1a000019 	bne	47f9d0 <_ZN26MissionConditionStayWithin8evaluateEi+0x250>
  47f968:	e5943004 	ldr	r3, [r4, #4]
  47f96c:	e593204c 	ldr	r2, [r3, #76]
  47f970:	eaffff8f 	b	47f7b4 <_ZN26MissionConditionStayWithin8evaluateEi+0x34>
  47f974:	e3510000 	cmp	r1, #0	; 0x0
  47f978:	1affffa2 	bne	47f808 <_ZN26MissionConditionStayWithin8evaluateEi+0x88>
  47f97c:	e1a00003 	mov	r0, r3
  47f980:	e5933000 	ldr	r3, [r3]
  47f984:	e1a0e00f 	mov	lr, pc
  47f988:	e593f140 	ldr	pc, [r3, #320]
  47f98c:	e28d7024 	add	r7, sp, #36	; 0x24
  47f990:	e28d6018 	add	r6, sp, #24	; 0x18
  47f994:	e1a03000 	mov	r3, r0
  47f998:	e1a01000 	mov	r1, r0
  47f99c:	e1a00007 	mov	r0, r7
  47f9a0:	e5933000 	ldr	r3, [r3]
  47f9a4:	e1a0e00f 	mov	lr, pc
  47f9a8:	e593f06c 	ldr	pc, [r3, #108]
  47f9ac:	e5943004 	ldr	r3, [r4, #4]
  47f9b0:	e1a00006 	mov	r0, r6
  47f9b4:	e1a01003 	mov	r1, r3
  47f9b8:	e5933000 	ldr	r3, [r3]
  47f9bc:	e1a0e00f 	mov	lr, pc
  47f9c0:	e593f06c 	ldr	pc, [r3, #108]
  47f9c4:	e1a00007 	mov	r0, r7
  47f9c8:	e1a01006 	mov	r1, r6
  47f9cc:	eaffff9c 	b	47f844 <_ZN26MissionConditionStayWithin8evaluateEi+0xc4>
  47f9d0:	ebff8531 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  47f9d4:	e1a01004 	mov	r1, r4
  47f9d8:	e5900004 	ldr	r0, [r0, #4]
  47f9dc:	eb0532a0 	bl	5cc464 <_ZN7Mission15removeConditionEP17IMissionCondition>
  47f9e0:	e3a00001 	mov	r0, #1	; 0x1
  47f9e4:	eaffffc5 	b	47f900 <_ZN26MissionConditionStayWithin8evaluateEi+0x180>
  47f9e8:	461c4000 	.word	0x461c4000
  47f9ec:	00a09418 	.word	0x00a09418
  47f9f0:	00a06a6c 	.word	0x00a06a6c
  47f9f4:	00a07cb0 	.word	0x00a07cb0
