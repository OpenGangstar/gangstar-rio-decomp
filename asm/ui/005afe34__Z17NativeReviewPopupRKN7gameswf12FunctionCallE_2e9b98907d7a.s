/* _Z17NativeReviewPopupRKN7gameswf12FunctionCallE
 * NativeReviewPopup(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12153
 * Address: 0x005afe34  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12153
 * Status: analysis listing
 */

005afe34 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE>:
  5afe34:	e92d4030 	push	{r4, r5, lr}
  5afe38:	e590300c 	ldr	r3, [r0, #12]
  5afe3c:	e5900014 	ldr	r0, [r0, #20]
  5afe40:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5afe44:	e59f41ec 	ldr	r4, [pc, #492]	; 5b0038 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x204>
  5afe48:	e5933000 	ldr	r3, [r3]
  5afe4c:	e0800080 	add	r0, r0, r0, lsl #1
  5afe50:	e08f4004 	add	r4, pc, r4
  5afe54:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  5afe58:	e0830100 	add	r0, r3, r0, lsl #2
  5afe5c:	e2422003 	sub	r2, r2, #3	; 0x3
  5afe60:	e6ef2072 	uxtb	r2, r2
  5afe64:	e3520001 	cmp	r2, #1	; 0x1
  5afe68:	9a000057 	bls	5affcc <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x198>
  5afe6c:	e3a05000 	mov	r5, #0	; 0x0
  5afe70:	e3e01000 	mvn	r1, #0	; 0x0
  5afe74:	e1a00005 	mov	r0, r5
  5afe78:	e28d2014 	add	r2, sp, #20	; 0x14
  5afe7c:	ebfb8696 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5afe80:	e28d5018 	add	r5, sp, #24	; 0x18
  5afe84:	e59f11b0 	ldr	r1, [pc, #432]	; 5b003c <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x208>
  5afe88:	e08f1001 	add	r1, pc, r1
  5afe8c:	e525000c 	str	r0, [r5, #-12]!
  5afe90:	e1a00005 	mov	r0, r5
  5afe94:	ebf92082 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5afe98:	e3500000 	cmp	r0, #0	; 0x0
  5afe9c:	1a000031 	bne	5aff68 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x134>
  5afea0:	e59f5198 	ldr	r5, [pc, #408]	; 5b0040 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x20c>
  5afea4:	e7943005 	ldr	r3, [r4, r5]
  5afea8:	e5d33000 	ldrb	r3, [r3]
  5afeac:	e3530000 	cmp	r3, #0	; 0x0
  5afeb0:	1a00001d 	bne	5aff2c <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0xf8>
  5afeb4:	e59f3188 	ldr	r3, [pc, #392]	; 5b0044 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x210>
  5afeb8:	e3a02001 	mov	r2, #1	; 0x1
  5afebc:	e7943003 	ldr	r3, [r4, r3]
  5afec0:	e5c32000 	strb	r2, [r3]
  5afec4:	ebf782d0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afec8:	e3a03002 	mov	r3, #2	; 0x2
  5afecc:	e58030c0 	str	r3, [r0, #192]
  5afed0:	e3a03001 	mov	r3, #1	; 0x1
  5afed4:	e5c030bc 	strb	r3, [r0, #188]
  5afed8:	e7944005 	ldr	r4, [r4, r5]
  5afedc:	e5d43000 	ldrb	r3, [r4]
  5afee0:	e3530000 	cmp	r3, #0	; 0x0
  5afee4:	0a000015 	beq	5aff40 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x10c>
  5afee8:	e28d5004 	add	r5, sp, #4	; 0x4
  5afeec:	e1a00005 	mov	r0, r5
  5afef0:	ebfa96ca 	bl	455a20 <_ZN11PreferencesC1Ev>
  5afef4:	ebfa9cf3 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5afef8:	e1a01000 	mov	r1, r0
  5afefc:	e1a00005 	mov	r0, r5
  5aff00:	ebfa96f4 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5aff04:	e3a03000 	mov	r3, #0	; 0x0
  5aff08:	e1a00005 	mov	r0, r5
  5aff0c:	e5c43000 	strb	r3, [r4]
  5aff10:	ebfa96dc 	bl	455a88 <_ZN11PreferencesD1Ev>
  5aff14:	e59d000c 	ldr	r0, [sp, #12]
  5aff18:	e28d1010 	add	r1, sp, #16	; 0x10
  5aff1c:	e240000c 	sub	r0, r0, #12	; 0xc
  5aff20:	ebf9544e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5aff24:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5aff28:	e8bd8030 	pop	{r4, r5, pc}
  5aff2c:	e59f3114 	ldr	r3, [pc, #276]	; 5b0048 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x214>
  5aff30:	e3a02001 	mov	r2, #1	; 0x1
  5aff34:	e7943003 	ldr	r3, [r4, r3]
  5aff38:	e5c32000 	strb	r2, [r3]
  5aff3c:	eaffffe0 	b	5afec4 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x90>
  5aff40:	e28d4004 	add	r4, sp, #4	; 0x4
  5aff44:	e1a00004 	mov	r0, r4
  5aff48:	ebfa9d6c 	bl	457500 <_ZN8SaveGameC1Ev>
  5aff4c:	ebfab11e 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5aff50:	e1a01000 	mov	r1, r0
  5aff54:	e1a00004 	mov	r0, r4
  5aff58:	ebfa9dc2 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5aff5c:	e1a00004 	mov	r0, r4
  5aff60:	ebfa9d81 	bl	45756c <_ZN8SaveGameD1Ev>
  5aff64:	eaffffea 	b	5aff14 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0xe0>
  5aff68:	e59f10dc 	ldr	r1, [pc, #220]	; 5b004c <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x218>
  5aff6c:	e1a00005 	mov	r0, r5
  5aff70:	e08f1001 	add	r1, pc, r1
  5aff74:	ebf9204a 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5aff78:	e3500000 	cmp	r0, #0	; 0x0
  5aff7c:	1a000018 	bne	5affe4 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x1b0>
  5aff80:	e59f50b8 	ldr	r5, [pc, #184]	; 5b0040 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x20c>
  5aff84:	e7943005 	ldr	r3, [r4, r5]
  5aff88:	e5d33000 	ldrb	r3, [r3]
  5aff8c:	e3530000 	cmp	r3, #0	; 0x0
  5aff90:	1a000008 	bne	5affb8 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x184>
  5aff94:	e59f30a8 	ldr	r3, [pc, #168]	; 5b0044 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x210>
  5aff98:	e3a02001 	mov	r2, #1	; 0x1
  5aff9c:	e7943003 	ldr	r3, [r4, r3]
  5affa0:	e5c32000 	strb	r2, [r3]
  5affa4:	ebf78298 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5affa8:	e3a03001 	mov	r3, #1	; 0x1
  5affac:	e58030c0 	str	r3, [r0, #192]
  5affb0:	e5c030bc 	strb	r3, [r0, #188]
  5affb4:	eaffffc7 	b	5afed8 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0xa4>
  5affb8:	e59f3088 	ldr	r3, [pc, #136]	; 5b0048 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x214>
  5affbc:	e3a02001 	mov	r2, #1	; 0x1
  5affc0:	e7943003 	ldr	r3, [r4, r3]
  5affc4:	e5c32000 	strb	r2, [r3]
  5affc8:	eafffff5 	b	5affa4 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x170>
  5affcc:	eb119f50 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  5affd0:	e2505000 	subs	r5, r0, #0	; 0x0
  5affd4:	0affffa4 	beq	5afe6c <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x38>
  5affd8:	ebf70161 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5affdc:	e0851000 	add	r1, r5, r0
  5affe0:	eaffffa3 	b	5afe74 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x40>
  5affe4:	e59f1064 	ldr	r1, [pc, #100]	; 5b0050 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x21c>
  5affe8:	e1a00005 	mov	r0, r5
  5affec:	e08f1001 	add	r1, pc, r1
  5afff0:	ebf9202b 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5afff4:	e3500000 	cmp	r0, #0	; 0x0
  5afff8:	0a000001 	beq	5b0004 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x1d0>
  5afffc:	e59f503c 	ldr	r5, [pc, #60]	; 5b0040 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x20c>
  5b0000:	eaffffb4 	b	5afed8 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0xa4>
  5b0004:	ebf78280 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0008:	e3a03001 	mov	r3, #1	; 0x1
  5b000c:	e3a02003 	mov	r2, #3	; 0x3
  5b0010:	e5c030bc 	strb	r3, [r0, #188]
  5b0014:	e59f3038 	ldr	r3, [pc, #56]	; 5b0054 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x220>
  5b0018:	e58020c0 	str	r2, [r0, #192]
  5b001c:	e7943003 	ldr	r3, [r4, r3]
  5b0020:	e5931000 	ldr	r1, [r3]
  5b0024:	e3510002 	cmp	r1, #2	; 0x2
  5b0028:	cafffff3 	bgt	5afffc <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x1c8>
  5b002c:	e59f500c 	ldr	r5, [pc, #12]	; 5b0040 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0x20c>
  5b0030:	e5832000 	str	r2, [r3]
  5b0034:	eaffffa7 	b	5afed8 <_Z17NativeReviewPopupRKN7gameswf12FunctionCallE+0xa4>
  5b0038:	008d5654 	.word	0x008d5654
  5b003c:	007a05e0 	.word	0x007a05e0
  5b0040:	000030b8 	.word	0x000030b8
  5b0044:	0000421c 	.word	0x0000421c
  5b0048:	00001214 	.word	0x00001214
  5b004c:	0077d208 	.word	0x0077d208
  5b0050:	007a0480 	.word	0x007a0480
  5b0054:	00000a78 	.word	0x00000a78
