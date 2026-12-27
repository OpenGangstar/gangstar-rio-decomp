/* _ZN4Data9IBehavior4readEP11IStreamBase
 * Data::IBehavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8822
 * Address: 0x0044fa58  Size: 0x270
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::IBehavior
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8822
 * Status: analysis listing
 */

0044fa58 <_ZN4Data9IBehavior4readEP11IStreamBase>:
  44fa58:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44fa5c:	e1a05001 	mov	r5, r1
  44fa60:	e24dd010 	sub	sp, sp, #16	; 0x10
  44fa64:	e2801004 	add	r1, r0, #4	; 0x4
  44fa68:	e3a03000 	mov	r3, #0	; 0x0
  44fa6c:	e1a04000 	mov	r4, r0
  44fa70:	e595c000 	ldr	ip, [r5]
  44fa74:	e1a00005 	mov	r0, r5
  44fa78:	e3a02004 	mov	r2, #4	; 0x4
  44fa7c:	e1a0e00f 	mov	lr, pc
  44fa80:	e59cf014 	ldr	pc, [ip, #20]
  44fa84:	e3a03001 	mov	r3, #1	; 0x1
  44fa88:	e3530000 	cmp	r3, #0	; 0x0
  44fa8c:	e58d3004 	str	r3, [sp, #4]
  44fa90:	1a00000f 	bne	44fad4 <_ZN4Data9IBehavior4readEP11IStreamBase+0x7c>
  44fa94:	e2843005 	add	r3, r4, #5	; 0x5
  44fa98:	e2842006 	add	r2, r4, #6	; 0x6
  44fa9c:	e5d20001 	ldrb	r0, [r2, #1]
  44faa0:	e1530002 	cmp	r3, r2
  44faa4:	e5531001 	ldrb	r1, [r3, #-1]
  44faa8:	e0201001 	eor	r1, r0, r1
  44faac:	e5431001 	strb	r1, [r3, #-1]
  44fab0:	e5d20001 	ldrb	r0, [r2, #1]
  44fab4:	e0211000 	eor	r1, r1, r0
  44fab8:	e5c21001 	strb	r1, [r2, #1]
  44fabc:	e5530001 	ldrb	r0, [r3, #-1]
  44fac0:	e2422001 	sub	r2, r2, #1	; 0x1
  44fac4:	e0211000 	eor	r1, r1, r0
  44fac8:	e5431001 	strb	r1, [r3, #-1]
  44facc:	e2833001 	add	r3, r3, #1	; 0x1
  44fad0:	3afffff1 	bcc	44fa9c <_ZN4Data9IBehavior4readEP11IStreamBase+0x44>
  44fad4:	e28d6008 	add	r6, sp, #8	; 0x8
  44fad8:	e3a03000 	mov	r3, #0	; 0x0
  44fadc:	e595c000 	ldr	ip, [r5]
  44fae0:	e1a00005 	mov	r0, r5
  44fae4:	e1a01006 	mov	r1, r6
  44fae8:	e3a02004 	mov	r2, #4	; 0x4
  44faec:	e1a0e00f 	mov	lr, pc
  44faf0:	e59cf014 	ldr	pc, [ip, #20]
  44faf4:	e3a03001 	mov	r3, #1	; 0x1
  44faf8:	e3530000 	cmp	r3, #0	; 0x0
  44fafc:	e58d3004 	str	r3, [sp, #4]
  44fb00:	1a00000f 	bne	44fb44 <_ZN4Data9IBehavior4readEP11IStreamBase+0xec>
  44fb04:	e2863002 	add	r3, r6, #2	; 0x2
  44fb08:	e2866001 	add	r6, r6, #1	; 0x1
  44fb0c:	e5d31001 	ldrb	r1, [r3, #1]
  44fb10:	e1560003 	cmp	r6, r3
  44fb14:	e5562001 	ldrb	r2, [r6, #-1]
  44fb18:	e0212002 	eor	r2, r1, r2
  44fb1c:	e5462001 	strb	r2, [r6, #-1]
  44fb20:	e5d31001 	ldrb	r1, [r3, #1]
  44fb24:	e0222001 	eor	r2, r2, r1
  44fb28:	e5c32001 	strb	r2, [r3, #1]
  44fb2c:	e5561001 	ldrb	r1, [r6, #-1]
  44fb30:	e2433001 	sub	r3, r3, #1	; 0x1
  44fb34:	e0222001 	eor	r2, r2, r1
  44fb38:	e5462001 	strb	r2, [r6, #-1]
  44fb3c:	e2866001 	add	r6, r6, #1	; 0x1
  44fb40:	3afffff1 	bcc	44fb0c <_ZN4Data9IBehavior4readEP11IStreamBase+0xb4>
  44fb44:	e59d1008 	ldr	r1, [sp, #8]
  44fb48:	e5949008 	ldr	r9, [r4, #8]
  44fb4c:	e3710113 	cmn	r1, #-1073741820	; 0xc0000004
  44fb50:	e249000c 	sub	r0, r9, #12	; 0xc
  44fb54:	e519200c 	ldr	r2, [r9, #-12]
  44fb58:	8a000051 	bhi	44fca4 <_ZN4Data9IBehavior4readEP11IStreamBase+0x24c>
  44fb5c:	e1510002 	cmp	r1, r2
  44fb60:	e2846008 	add	r6, r4, #8	; 0x8
  44fb64:	9a00001b 	bls	44fbd8 <_ZN4Data9IBehavior4readEP11IStreamBase+0x180>
  44fb68:	e0517002 	subs	r7, r1, r2
  44fb6c:	1a000021 	bne	44fbf8 <_ZN4Data9IBehavior4readEP11IStreamBase+0x1a0>
  44fb70:	e5903008 	ldr	r3, [r0, #8]
  44fb74:	e3530000 	cmp	r3, #0	; 0x0
  44fb78:	ba00000f 	blt	44fbbc <_ZN4Data9IBehavior4readEP11IStreamBase+0x164>
  44fb7c:	e59f2138 	ldr	r2, [pc, #312]	; 44fcbc <_ZN4Data9IBehavior4readEP11IStreamBase+0x264>
  44fb80:	e79f2002 	ldr	r2, [pc, r2]
  44fb84:	e1500002 	cmp	r0, r2
  44fb88:	0a00000b 	beq	44fbbc <_ZN4Data9IBehavior4readEP11IStreamBase+0x164>
  44fb8c:	e3530000 	cmp	r3, #0	; 0x0
  44fb90:	0a000006 	beq	44fbb0 <_ZN4Data9IBehavior4readEP11IStreamBase+0x158>
  44fb94:	e3a01000 	mov	r1, #0	; 0x0
  44fb98:	e1a00006 	mov	r0, r6
  44fb9c:	e1a02001 	mov	r2, r1
  44fba0:	e1a03001 	mov	r3, r1
  44fba4:	eb0010f5 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  44fba8:	e5940008 	ldr	r0, [r4, #8]
  44fbac:	e240000c 	sub	r0, r0, #12	; 0xc
  44fbb0:	e3e03000 	mvn	r3, #0	; 0x0
  44fbb4:	e5803008 	str	r3, [r0, #8]
  44fbb8:	e5949008 	ldr	r9, [r4, #8]
  44fbbc:	e1a00005 	mov	r0, r5
  44fbc0:	e1a01009 	mov	r1, r9
  44fbc4:	e59d2008 	ldr	r2, [sp, #8]
  44fbc8:	e3a03000 	mov	r3, #0	; 0x0
  44fbcc:	ebfcfe13 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  44fbd0:	e28dd010 	add	sp, sp, #16	; 0x10
  44fbd4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44fbd8:	2affffe4 	bcs	44fb70 <_ZN4Data9IBehavior4readEP11IStreamBase+0x118>
  44fbdc:	e1a00006 	mov	r0, r6
  44fbe0:	e0612002 	rsb	r2, r1, r2
  44fbe4:	e3a03000 	mov	r3, #0	; 0x0
  44fbe8:	eb0010e4 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  44fbec:	e5949008 	ldr	r9, [r4, #8]
  44fbf0:	e249000c 	sub	r0, r9, #12	; 0xc
  44fbf4:	eaffffdd 	b	44fb70 <_ZN4Data9IBehavior4readEP11IStreamBase+0x118>
  44fbf8:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  44fbfc:	e3433fff 	movt	r3, #16383	; 0x3fff
  44fc00:	e0623003 	rsb	r3, r2, r3
  44fc04:	e1570003 	cmp	r7, r3
  44fc08:	8a000028 	bhi	44fcb0 <_ZN4Data9IBehavior4readEP11IStreamBase+0x258>
  44fc0c:	e5903004 	ldr	r3, [r0, #4]
  44fc10:	e0878002 	add	r8, r7, r2
  44fc14:	e1580003 	cmp	r8, r3
  44fc18:	8a000002 	bhi	44fc28 <_ZN4Data9IBehavior4readEP11IStreamBase+0x1d0>
  44fc1c:	e5903008 	ldr	r3, [r0, #8]
  44fc20:	e3530000 	cmp	r3, #0	; 0x0
  44fc24:	da00000c 	ble	44fc5c <_ZN4Data9IBehavior4readEP11IStreamBase+0x204>
  44fc28:	e28da00c 	add	sl, sp, #12	; 0xc
  44fc2c:	e1580002 	cmp	r8, r2
  44fc30:	20622008 	rsbcs	r2, r2, r8
  44fc34:	30622002 	rsbcc	r2, r2, r2
  44fc38:	e1a0100a 	mov	r1, sl
  44fc3c:	ebfeea5f 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  44fc40:	e1a0100a 	mov	r1, sl
  44fc44:	e1a09000 	mov	r9, r0
  44fc48:	e5940008 	ldr	r0, [r4, #8]
  44fc4c:	e240000c 	sub	r0, r0, #12	; 0xc
  44fc50:	ebfed502 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  44fc54:	e5849008 	str	r9, [r4, #8]
  44fc58:	e519200c 	ldr	r2, [r9, #-12]
  44fc5c:	e3570001 	cmp	r7, #1	; 0x1
  44fc60:	e0890002 	add	r0, r9, r2
  44fc64:	03a03000 	moveq	r3, #0	; 0x0
  44fc68:	07c93002 	strbeq	r3, [r9, r2]
  44fc6c:	0a000002 	beq	44fc7c <_ZN4Data9IBehavior4readEP11IStreamBase+0x224>
  44fc70:	e1a02007 	mov	r2, r7
  44fc74:	e3a01000 	mov	r1, #0	; 0x0
  44fc78:	ebfc83bc 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  44fc7c:	e5942008 	ldr	r2, [r4, #8]
  44fc80:	e3a03000 	mov	r3, #0	; 0x0
  44fc84:	e242100c 	sub	r1, r2, #12	; 0xc
  44fc88:	e0810008 	add	r0, r1, r8
  44fc8c:	e5813008 	str	r3, [r1, #8]
  44fc90:	e502800c 	str	r8, [r2, #-12]
  44fc94:	e5c0300c 	strb	r3, [r0, #12]
  44fc98:	e5949008 	ldr	r9, [r4, #8]
  44fc9c:	e249000c 	sub	r0, r9, #12	; 0xc
  44fca0:	eaffffb2 	b	44fb70 <_ZN4Data9IBehavior4readEP11IStreamBase+0x118>
  44fca4:	e59f0014 	ldr	r0, [pc, #20]	; 44fcc0 <_ZN4Data9IBehavior4readEP11IStreamBase+0x268>
  44fca8:	e08f0000 	add	r0, pc, r0
  44fcac:	eb1fa61f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  44fcb0:	e59f000c 	ldr	r0, [pc, #12]	; 44fcc4 <_ZN4Data9IBehavior4readEP11IStreamBase+0x26c>
  44fcb4:	e08f0000 	add	r0, pc, r0
  44fcb8:	eb1fa61c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  44fcbc:	00a39adc 	.word	0x00a39adc
  44fcc0:	008dea24 	.word	0x008dea24
  44fcc4:	008dd0fc 	.word	0x008dd0fc
