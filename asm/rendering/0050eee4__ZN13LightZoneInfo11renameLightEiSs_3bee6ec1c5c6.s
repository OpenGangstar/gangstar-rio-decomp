/* _ZN13LightZoneInfo11renameLightEiSs
 * LightZoneInfo::renameLight(int, std::basic_string<char, std::char_traits<char>, std::allocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31423
 * Address: 0x0050eee4  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31423
 * Status: analysis listing
 */

0050eee4 <_ZN13LightZoneInfo11renameLightEiSs>:
  50eee4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50eee8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  50eeec:	e1a04000 	mov	r4, r0
  50eef0:	e1a09001 	mov	r9, r1
  50eef4:	e28d0004 	add	r0, sp, #4	; 0x4
  50eef8:	e5921000 	ldr	r1, [r2]
  50eefc:	e28d2014 	add	r2, sp, #20	; 0x14
  50ef00:	ebfb9850 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  50ef04:	e59d7004 	ldr	r7, [sp, #4]
  50ef08:	e247b00c 	sub	fp, r7, #12	; 0xc
  50ef0c:	e517600c 	ldr	r6, [r7, #-12]
  50ef10:	e3560000 	cmp	r6, #0	; 0x0
  50ef14:	0a000036 	beq	50eff4 <_ZN13LightZoneInfo11renameLightEiSs+0x110>
  50ef18:	e594a010 	ldr	sl, [r4, #16]
  50ef1c:	e594800c 	ldr	r8, [r4, #12]
  50ef20:	e068a00a 	rsb	sl, r8, sl
  50ef24:	e1b0a14a 	asrs	sl, sl, #2
  50ef28:	13a03000 	movne	r3, #0	; 0x0
  50ef2c:	11a04003 	movne	r4, r3
  50ef30:	1a000002 	bne	50ef40 <_ZN13LightZoneInfo11renameLightEiSs+0x5c>
  50ef34:	ea00001a 	b	50efa4 <_ZN13LightZoneInfo11renameLightEiSs+0xc0>
  50ef38:	e15a0004 	cmp	sl, r4
  50ef3c:	9a000018 	bls	50efa4 <_ZN13LightZoneInfo11renameLightEiSs+0xc0>
  50ef40:	e7983103 	ldr	r3, [r8, r3, lsl #2]
  50ef44:	e1a01007 	mov	r1, r7
  50ef48:	e2844001 	add	r4, r4, #1	; 0x1
  50ef4c:	e1a00003 	mov	r0, r3
  50ef50:	e513500c 	ldr	r5, [r3, #-12]
  50ef54:	e1560005 	cmp	r6, r5
  50ef58:	31a02006 	movcc	r2, r6
  50ef5c:	21a02005 	movcs	r2, r5
  50ef60:	ebf9876b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  50ef64:	e1a03004 	mov	r3, r4
  50ef68:	e3500000 	cmp	r0, #0	; 0x0
  50ef6c:	1afffff1 	bne	50ef38 <_ZN13LightZoneInfo11renameLightEiSs+0x54>
  50ef70:	e1560005 	cmp	r6, r5
  50ef74:	1affffef 	bne	50ef38 <_ZN13LightZoneInfo11renameLightEiSs+0x54>
  50ef78:	e59f00a8 	ldr	r0, [pc, #168]	; 50f028 <_ZN13LightZoneInfo11renameLightEiSs+0x144>
  50ef7c:	e08f0000 	add	r0, pc, r0
  50ef80:	eb0fd7e0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  50ef84:	e59d4004 	ldr	r4, [sp, #4]
  50ef88:	e59f309c 	ldr	r3, [pc, #156]	; 50f02c <_ZN13LightZoneInfo11renameLightEiSs+0x148>
  50ef8c:	e244400c 	sub	r4, r4, #12	; 0xc
  50ef90:	e79f3003 	ldr	r3, [pc, r3]
  50ef94:	e1540003 	cmp	r4, r3
  50ef98:	1a000019 	bne	50f004 <_ZN13LightZoneInfo11renameLightEiSs+0x120>
  50ef9c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  50efa0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50efa4:	e7983109 	ldr	r3, [r8, r9, lsl #2]
  50efa8:	e1570003 	cmp	r7, r3
  50efac:	0a00000c 	beq	50efe4 <_ZN13LightZoneInfo11renameLightEiSs+0x100>
  50efb0:	e28d400c 	add	r4, sp, #12	; 0xc
  50efb4:	e1a0000b 	mov	r0, fp
  50efb8:	e1a01004 	mov	r1, r4
  50efbc:	e28d2008 	add	r2, sp, #8	; 0x8
  50efc0:	ebfbd836 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  50efc4:	e1a01004 	mov	r1, r4
  50efc8:	e1a05000 	mov	r5, r0
  50efcc:	e7980109 	ldr	r0, [r8, r9, lsl #2]
  50efd0:	e240000c 	sub	r0, r0, #12	; 0xc
  50efd4:	ebfbd821 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  50efd8:	e7885109 	str	r5, [r8, r9, lsl #2]
  50efdc:	e59db004 	ldr	fp, [sp, #4]
  50efe0:	e24bb00c 	sub	fp, fp, #12	; 0xc
  50efe4:	e1a0000b 	mov	r0, fp
  50efe8:	e28d1010 	add	r1, sp, #16	; 0x10
  50efec:	ebfbd81b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  50eff0:	eaffffe9 	b	50ef9c <_ZN13LightZoneInfo11renameLightEiSs+0xb8>
  50eff4:	e59f0034 	ldr	r0, [pc, #52]	; 50f030 <_ZN13LightZoneInfo11renameLightEiSs+0x14c>
  50eff8:	e08f0000 	add	r0, pc, r0
  50effc:	eb0fd7c1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  50f000:	eaffffdf 	b	50ef84 <_ZN13LightZoneInfo11renameLightEiSs+0xa0>
  50f004:	e2840008 	add	r0, r4, #8	; 0x8
  50f008:	e3e01000 	mvn	r1, #0	; 0x0
  50f00c:	eb1dd3b3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  50f010:	e3500000 	cmp	r0, #0	; 0x0
  50f014:	caffffe0 	bgt	50ef9c <_ZN13LightZoneInfo11renameLightEiSs+0xb8>
  50f018:	e1a00004 	mov	r0, r4
  50f01c:	e3a01000 	mov	r1, #0	; 0x0
  50f020:	ebf9f4d6 	bl	38c380 <_Z10CustomFreePvi>
  50f024:	eaffffdc 	b	50ef9c <_ZN13LightZoneInfo11renameLightEiSs+0xb8>
  50f028:	008352e0 	.word	0x008352e0
  50f02c:	0097a6cc 	.word	0x0097a6cc
  50f030:	008351fc 	.word	0x008351fc
