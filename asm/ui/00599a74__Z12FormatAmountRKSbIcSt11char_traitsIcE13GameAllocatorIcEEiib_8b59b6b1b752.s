/* _Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib
 * FormatAmount(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29314
 * Address: 0x00599a74  Size: 0x1e0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:FormatAmount
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29314
 * Status: analysis listing
 */

00599a74 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib>:
  599a74:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  599a78:	e2534000 	subs	r4, r3, #0	; 0x0
  599a7c:	e24dd048 	sub	sp, sp, #72	; 0x48
  599a80:	e1a08002 	mov	r8, r2
  599a84:	e1a06000 	mov	r6, r0
  599a88:	e5dd7060 	ldrb	r7, [sp, #96]
  599a8c:	da000059 	ble	599bf8 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x184>
  599a90:	e59f21a8 	ldr	r2, [pc, #424]	; 599c40 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x1cc>
  599a94:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  599a98:	e3403001 	movt	r3, #1	; 0x1
  599a9c:	e3570000 	cmp	r7, #0	; 0x0
  599aa0:	e79f2002 	ldr	r2, [pc, r2]
  599aa4:	130110f3 	movwne	r1, #4339	; 0x10f3
  599aa8:	e5922000 	ldr	r2, [r2]
  599aac:	e7925003 	ldr	r5, [r2, r3]
  599ab0:	0a000055 	beq	599c0c <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x198>
  599ab4:	e1a00005 	mov	r0, r5
  599ab8:	e28d5018 	add	r5, sp, #24	; 0x18
  599abc:	ebfe2aa1 	bl	524548 <_ZNK13StringManager9getStringEi>
  599ac0:	e28d2040 	add	r2, sp, #64	; 0x40
  599ac4:	e1a01000 	mov	r1, r0
  599ac8:	e1a00005 	mov	r0, r5
  599acc:	ebf96d5d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  599ad0:	e3570000 	cmp	r7, #0	; 0x0
  599ad4:	e58d4014 	str	r4, [sp, #20]
  599ad8:	e58d4010 	str	r4, [sp, #16]
  599adc:	1a000038 	bne	599bc4 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x150>
  599ae0:	e59f115c 	ldr	r1, [pc, #348]	; 599c44 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x1d0>
  599ae4:	e28d8008 	add	r8, sp, #8	; 0x8
  599ae8:	e28d203c 	add	r2, sp, #60	; 0x3c
  599aec:	e28d400c 	add	r4, sp, #12	; 0xc
  599af0:	e08f1001 	add	r1, pc, r1
  599af4:	e1a00008 	mov	r0, r8
  599af8:	ebf96d52 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  599afc:	e1a00004 	mov	r0, r4
  599b00:	e28d1014 	add	r1, sp, #20	; 0x14
  599b04:	e1a0700d 	mov	r7, sp
  599b08:	eb00639d 	bl	5b2984 <_Z8ToStringIiESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>
  599b0c:	e1a02004 	mov	r2, r4
  599b10:	e1a01008 	mov	r1, r8
  599b14:	e1a00005 	mov	r0, r5
  599b18:	ebffff1e 	bl	599798 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_>
  599b1c:	e59d000c 	ldr	r0, [sp, #12]
  599b20:	e28d1034 	add	r1, sp, #52	; 0x34
  599b24:	e28d4004 	add	r4, sp, #4	; 0x4
  599b28:	e240000c 	sub	r0, r0, #12	; 0xc
  599b2c:	ebf9ad4b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  599b30:	e59d0008 	ldr	r0, [sp, #8]
  599b34:	e28d1030 	add	r1, sp, #48	; 0x30
  599b38:	e240000c 	sub	r0, r0, #12	; 0xc
  599b3c:	ebf9ad47 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  599b40:	e59f1100 	ldr	r1, [pc, #256]	; 599c48 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x1d4>
  599b44:	e28d2038 	add	r2, sp, #56	; 0x38
  599b48:	e1a0000d 	mov	r0, sp
  599b4c:	e08f1001 	add	r1, pc, r1
  599b50:	ebf96d3c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  599b54:	e1a00004 	mov	r0, r4
  599b58:	e28d1010 	add	r1, sp, #16	; 0x10
  599b5c:	eb006388 	bl	5b2984 <_Z8ToStringIiESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>
  599b60:	e1a02004 	mov	r2, r4
  599b64:	e1a0100d 	mov	r1, sp
  599b68:	e1a00005 	mov	r0, r5
  599b6c:	ebffff09 	bl	599798 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_>
  599b70:	e59d0004 	ldr	r0, [sp, #4]
  599b74:	e28d102c 	add	r1, sp, #44	; 0x2c
  599b78:	e240000c 	sub	r0, r0, #12	; 0xc
  599b7c:	ebf9ad37 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  599b80:	e59d0000 	ldr	r0, [sp]
  599b84:	e28d1028 	add	r1, sp, #40	; 0x28
  599b88:	e240000c 	sub	r0, r0, #12	; 0xc
  599b8c:	ebf9ad33 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  599b90:	e59d0018 	ldr	r0, [sp, #24]
  599b94:	e28d1020 	add	r1, sp, #32	; 0x20
  599b98:	e28d2024 	add	r2, sp, #36	; 0x24
  599b9c:	e240000c 	sub	r0, r0, #12	; 0xc
  599ba0:	ebf9ad3e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  599ba4:	e59d3018 	ldr	r3, [sp, #24]
  599ba8:	e28d101c 	add	r1, sp, #28	; 0x1c
  599bac:	e5860000 	str	r0, [r6]
  599bb0:	e243000c 	sub	r0, r3, #12	; 0xc
  599bb4:	ebf9ad29 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  599bb8:	e1a00006 	mov	r0, r6
  599bbc:	e28dd048 	add	sp, sp, #72	; 0x48
  599bc0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  599bc4:	e30d2e83 	movw	r2, #56963	; 0xde83
  599bc8:	e1a01fc4 	asr	r1, r4, #31
  599bcc:	e344231b 	movt	r2, #17179	; 0x431b
  599bd0:	e3043240 	movw	r3, #16960	; 0x4240
  599bd4:	e340300f 	movt	r3, #15	; 0xf
  599bd8:	e0c20492 	smull	r0, r2, r2, r4
  599bdc:	e0612942 	rsb	r2, r1, r2, asr #18
  599be0:	e58d2014 	str	r2, [sp, #20]
  599be4:	e0644293 	mls	r4, r3, r2, r4
  599be8:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  599bec:	e0020492 	mul	r2, r2, r4
  599bf0:	e58d2010 	str	r2, [sp, #16]
  599bf4:	eaffffb9 	b	599ae0 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x6c>
  599bf8:	e59f104c 	ldr	r1, [pc, #76]	; 599c4c <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x1d8>
  599bfc:	e28d2044 	add	r2, sp, #68	; 0x44
  599c00:	e08f1001 	add	r1, pc, r1
  599c04:	ebf96d0f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  599c08:	eaffffea 	b	599bb8 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x144>
  599c0c:	e1a00001 	mov	r0, r1
  599c10:	e59f1038 	ldr	r1, [pc, #56]	; 599c50 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x1dc>
  599c14:	e08f1001 	add	r1, pc, r1
  599c18:	ebf97921 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  599c1c:	e3500000 	cmp	r0, #0	; 0x0
  599c20:	030110d5 	movweq	r1, #4309	; 0x10d5
  599c24:	0a000003 	beq	599c38 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x1c4>
  599c28:	e30130db 	movw	r3, #4315	; 0x10db
  599c2c:	e3540001 	cmp	r4, #1	; 0x1
  599c30:	e30110e0 	movw	r1, #4320	; 0x10e0
  599c34:	01a01003 	moveq	r1, r3
  599c38:	e0811008 	add	r1, r1, r8
  599c3c:	eaffff9c 	b	599ab4 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib+0x40>
  599c40:	008f01e4 	.word	0x008f01e4
  599c44:	007b6088 	.word	0x007b6088
  599c48:	007b6034 	.word	0x007b6034
  599c4c:	007da8e4 	.word	0x007da8e4
  599c50:	007b5174 	.word	0x007b5174
