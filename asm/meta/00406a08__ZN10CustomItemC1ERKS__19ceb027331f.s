/* _ZN10CustomItemC1ERKS_
 * CustomItem::CustomItem(CustomItem const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32641
 * Address: 0x00406a08  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32641
 * Status: analysis listing
 */

00406a08 <_ZN10CustomItemC1ERKS_>:
  406a08:	e59f3100 	ldr	r3, [pc, #256]	; 406b10 <_ZN10CustomItemC1ERKS_+0x108>
  406a0c:	e59fc100 	ldr	ip, [pc, #256]	; 406b14 <_ZN10CustomItemC1ERKS_+0x10c>
  406a10:	e08f3003 	add	r3, pc, r3
  406a14:	e92d4030 	push	{r4, r5, lr}
  406a18:	e793c00c 	ldr	ip, [r3, ip]
  406a1c:	e1a04000 	mov	r4, r0
  406a20:	e1a05001 	mov	r5, r1
  406a24:	e28cc008 	add	ip, ip, #8	; 0x8
  406a28:	e59f00e8 	ldr	r0, [pc, #232]	; 406b18 <_ZN10CustomItemC1ERKS_+0x110>
  406a2c:	e584c000 	str	ip, [r4]
  406a30:	e24dd014 	sub	sp, sp, #20	; 0x14
  406a34:	e595c004 	ldr	ip, [r5, #4]
  406a38:	e28d1008 	add	r1, sp, #8	; 0x8
  406a3c:	e28d200c 	add	r2, sp, #12	; 0xc
  406a40:	e584c004 	str	ip, [r4, #4]
  406a44:	e595c008 	ldr	ip, [r5, #8]
  406a48:	e584c008 	str	ip, [r4, #8]
  406a4c:	e595c00c 	ldr	ip, [r5, #12]
  406a50:	e584c00c 	str	ip, [r4, #12]
  406a54:	e5d5c010 	ldrb	ip, [r5, #16]
  406a58:	e5c4c010 	strb	ip, [r4, #16]
  406a5c:	e5d5c011 	ldrb	ip, [r5, #17]
  406a60:	e5c4c011 	strb	ip, [r4, #17]
  406a64:	e5d5c012 	ldrb	ip, [r5, #18]
  406a68:	e5c4c012 	strb	ip, [r4, #18]
  406a6c:	e5d5c013 	ldrb	ip, [r5, #19]
  406a70:	e5c4c013 	strb	ip, [r4, #19]
  406a74:	e595c014 	ldr	ip, [r5, #20]
  406a78:	e584c014 	str	ip, [r4, #20]
  406a7c:	e595c018 	ldr	ip, [r5, #24]
  406a80:	e584c018 	str	ip, [r4, #24]
  406a84:	e595c01c 	ldr	ip, [r5, #28]
  406a88:	e584c01c 	str	ip, [r4, #28]
  406a8c:	e595c020 	ldr	ip, [r5, #32]
  406a90:	e584c020 	str	ip, [r4, #32]
  406a94:	e595c024 	ldr	ip, [r5, #36]
  406a98:	e584c024 	str	ip, [r4, #36]
  406a9c:	e5d5c028 	ldrb	ip, [r5, #40]
  406aa0:	e5c4c028 	strb	ip, [r4, #40]
  406aa4:	e595c02c 	ldr	ip, [r5, #44]
  406aa8:	e584c02c 	str	ip, [r4, #44]
  406aac:	e595c030 	ldr	ip, [r5, #48]
  406ab0:	e584c030 	str	ip, [r4, #48]
  406ab4:	e595c034 	ldr	ip, [r5, #52]
  406ab8:	e584c034 	str	ip, [r4, #52]
  406abc:	e7930000 	ldr	r0, [r3, r0]
  406ac0:	e2800008 	add	r0, r0, #8	; 0x8
  406ac4:	e5840000 	str	r0, [r4]
  406ac8:	e5950038 	ldr	r0, [r5, #56]
  406acc:	e240000c 	sub	r0, r0, #12	; 0xc
  406ad0:	ebfff972 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  406ad4:	e1a0100d 	mov	r1, sp
  406ad8:	e28d2004 	add	r2, sp, #4	; 0x4
  406adc:	e5840038 	str	r0, [r4, #56]
  406ae0:	e595003c 	ldr	r0, [r5, #60]
  406ae4:	e240000c 	sub	r0, r0, #12	; 0xc
  406ae8:	ebfff96c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  406aec:	e2851040 	add	r1, r5, #64	; 0x40
  406af0:	e584003c 	str	r0, [r4, #60]
  406af4:	e2840040 	add	r0, r4, #64	; 0x40
  406af8:	ebffbafa 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  406afc:	e595304c 	ldr	r3, [r5, #76]
  406b00:	e1a00004 	mov	r0, r4
  406b04:	e584304c 	str	r3, [r4, #76]
  406b08:	e28dd014 	add	sp, sp, #20	; 0x14
  406b0c:	e8bd8030 	pop	{r4, r5, pc}
  406b10:	00a7ea94 	.word	0x00a7ea94
  406b14:	00000924 	.word	0x00000924
  406b18:	00002184 	.word	0x00002184
