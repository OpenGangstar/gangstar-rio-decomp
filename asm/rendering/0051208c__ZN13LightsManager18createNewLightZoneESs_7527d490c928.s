/* _ZN13LightsManager18createNewLightZoneESs
 * LightsManager::createNewLightZone(std::basic_string<char, std::char_traits<char>, std::allocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20317
 * Address: 0x0051208c  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 20317
 * Status: analysis listing
 */

0051208c <_ZN13LightsManager18createNewLightZoneESs>:
  51208c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  512090:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  512094:	e1a09000 	mov	r9, r0
  512098:	e5911000 	ldr	r1, [r1]
  51209c:	e28d0034 	add	r0, sp, #52	; 0x34
  5120a0:	e28d2044 	add	r2, sp, #68	; 0x44
  5120a4:	ebfb8be7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5120a8:	e59d7034 	ldr	r7, [sp, #52]
  5120ac:	e517600c 	ldr	r6, [r7, #-12]
  5120b0:	e3560000 	cmp	r6, #0	; 0x0
  5120b4:	0a000055 	beq	512210 <_ZN13LightsManager18createNewLightZoneESs+0x184>
  5120b8:	e5998000 	ldr	r8, [r9]
  5120bc:	e5993004 	ldr	r3, [r9, #4]
  5120c0:	e0683003 	rsb	r3, r8, r3
  5120c4:	e1a031c3 	asr	r3, r3, #3
  5120c8:	e083a083 	add	sl, r3, r3, lsl #1
  5120cc:	e08aa20a 	add	sl, sl, sl, lsl #4
  5120d0:	e08aa40a 	add	sl, sl, sl, lsl #8
  5120d4:	e08aa80a 	add	sl, sl, sl, lsl #16
  5120d8:	e093a10a 	adds	sl, r3, sl, lsl #2
  5120dc:	13a03000 	movne	r3, #0	; 0x0
  5120e0:	11a04003 	movne	r4, r3
  5120e4:	1a000002 	bne	5120f4 <_ZN13LightsManager18createNewLightZoneESs+0x68>
  5120e8:	ea00001c 	b	512160 <_ZN13LightsManager18createNewLightZoneESs+0xd4>
  5120ec:	e15a0004 	cmp	sl, r4
  5120f0:	9a00001a 	bls	512160 <_ZN13LightsManager18createNewLightZoneESs+0xd4>
  5120f4:	e0833103 	add	r3, r3, r3, lsl #2
  5120f8:	e1a01007 	mov	r1, r7
  5120fc:	e2844001 	add	r4, r4, #1	; 0x1
  512100:	e0883183 	add	r3, r8, r3, lsl #3
  512104:	e5933004 	ldr	r3, [r3, #4]
  512108:	e1a00003 	mov	r0, r3
  51210c:	e513500c 	ldr	r5, [r3, #-12]
  512110:	e1560005 	cmp	r6, r5
  512114:	31a02006 	movcc	r2, r6
  512118:	21a02005 	movcs	r2, r5
  51211c:	ebf97afc 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  512120:	e1a03004 	mov	r3, r4
  512124:	e3500000 	cmp	r0, #0	; 0x0
  512128:	1affffef 	bne	5120ec <_ZN13LightsManager18createNewLightZoneESs+0x60>
  51212c:	e1560005 	cmp	r6, r5
  512130:	1affffed 	bne	5120ec <_ZN13LightsManager18createNewLightZoneESs+0x60>
  512134:	e59f021c 	ldr	r0, [pc, #540]	; 512358 <_ZN13LightsManager18createNewLightZoneESs+0x2cc>
  512138:	e08f0000 	add	r0, pc, r0
  51213c:	eb0fcb71 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  512140:	e59d4034 	ldr	r4, [sp, #52]
  512144:	e59f3210 	ldr	r3, [pc, #528]	; 51235c <_ZN13LightsManager18createNewLightZoneESs+0x2d0>
  512148:	e244400c 	sub	r4, r4, #12	; 0xc
  51214c:	e79f3003 	ldr	r3, [pc, r3]
  512150:	e1540003 	cmp	r4, r3
  512154:	1a000076 	bne	512334 <_ZN13LightsManager18createNewLightZoneESs+0x2a8>
  512158:	e28dd04c 	add	sp, sp, #76	; 0x4c
  51215c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  512160:	e28d500c 	add	r5, sp, #12	; 0xc
  512164:	e1a00005 	mov	r0, r5
  512168:	ebffef85 	bl	50df84 <_ZN13LightZoneInfoC1Ev>
  51216c:	e9990050 	ldmib	r9, {r4, r6}
  512170:	e1540006 	cmp	r4, r6
  512174:	0a000029 	beq	512220 <_ZN13LightsManager18createNewLightZoneESs+0x194>
  512178:	e3540000 	cmp	r4, #0	; 0x0
  51217c:	0a000003 	beq	512190 <_ZN13LightsManager18createNewLightZoneESs+0x104>
  512180:	e1a00004 	mov	r0, r4
  512184:	e1a01005 	mov	r1, r5
  512188:	ebfffc84 	bl	5113a0 <_ZN13LightZoneInfoC1ERKS_>
  51218c:	e5994004 	ldr	r4, [r9, #4]
  512190:	e2844028 	add	r4, r4, #40	; 0x28
  512194:	e5894004 	str	r4, [r9, #4]
  512198:	e1a00005 	mov	r0, r5
  51219c:	e08aa10a 	add	sl, sl, sl, lsl #2
  5121a0:	ebfffc40 	bl	5112a8 <_ZN13LightZoneInfoD1Ev>
  5121a4:	e5994000 	ldr	r4, [r9]
  5121a8:	e1a0a18a 	lsl	sl, sl, #3
  5121ac:	e59d0034 	ldr	r0, [sp, #52]
  5121b0:	e084400a 	add	r4, r4, sl
  5121b4:	e5943004 	ldr	r3, [r4, #4]
  5121b8:	e1530000 	cmp	r3, r0
  5121bc:	0a00000c 	beq	5121f4 <_ZN13LightsManager18createNewLightZoneESs+0x168>
  5121c0:	e28d503c 	add	r5, sp, #60	; 0x3c
  5121c4:	e28d2038 	add	r2, sp, #56	; 0x38
  5121c8:	e1a01005 	mov	r1, r5
  5121cc:	e240000c 	sub	r0, r0, #12	; 0xc
  5121d0:	ebfbcbb2 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  5121d4:	e1a01005 	mov	r1, r5
  5121d8:	e1a06000 	mov	r6, r0
  5121dc:	e5940004 	ldr	r0, [r4, #4]
  5121e0:	e240000c 	sub	r0, r0, #12	; 0xc
  5121e4:	ebfbcb9d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5121e8:	e5846004 	str	r6, [r4, #4]
  5121ec:	e5994000 	ldr	r4, [r9]
  5121f0:	e084400a 	add	r4, r4, sl
  5121f4:	e3a03000 	mov	r3, #0	; 0x0
  5121f8:	e5c43024 	strb	r3, [r4, #36]
  5121fc:	e59d0034 	ldr	r0, [sp, #52]
  512200:	e28d1040 	add	r1, sp, #64	; 0x40
  512204:	e240000c 	sub	r0, r0, #12	; 0xc
  512208:	ebfbcb94 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  51220c:	eaffffd1 	b	512158 <_ZN13LightsManager18createNewLightZoneESs+0xcc>
  512210:	e59f0148 	ldr	r0, [pc, #328]	; 512360 <_ZN13LightsManager18createNewLightZoneESs+0x2d4>
  512214:	e08f0000 	add	r0, pc, r0
  512218:	eb0fcb3a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  51221c:	eaffffc7 	b	512140 <_ZN13LightsManager18createNewLightZoneESs+0xb4>
  512220:	e59f213c 	ldr	r2, [pc, #316]	; 512364 <_ZN13LightsManager18createNewLightZoneESs+0x2d8>
  512224:	e3a01001 	mov	r1, #1	; 0x1
  512228:	e1a00009 	mov	r0, r9
  51222c:	e08f2002 	add	r2, pc, r2
  512230:	eb001f91 	bl	51a07c <_ZNKSt6vectorI13LightZoneInfoSaIS0_EE12_M_check_lenEjPKc>
  512234:	e58d0004 	str	r0, [sp, #4]
  512238:	e1a00009 	mov	r0, r9
  51223c:	e59d1004 	ldr	r1, [sp, #4]
  512240:	e5998000 	ldr	r8, [r9]
  512244:	eb001fa7 	bl	51a0e8 <_ZNSt12_Vector_baseI13LightZoneInfoSaIS0_EE11_M_allocateEj>
  512248:	e30c3ccd 	movw	r3, #52429	; 0xcccd
  51224c:	e3a02028 	mov	r2, #40	; 0x28
  512250:	e0681004 	rsb	r1, r8, r4
  512254:	e34c3ccc 	movt	r3, #52428	; 0xcccc
  512258:	e1a011c1 	asr	r1, r1, #3
  51225c:	e0030193 	mul	r3, r3, r1
  512260:	e1a07000 	mov	r7, r0
  512264:	e0307392 	mlas	r0, r2, r3, r7
  512268:	0a000001 	beq	512274 <_ZN13LightsManager18createNewLightZoneESs+0x1e8>
  51226c:	e1a01005 	mov	r1, r5
  512270:	ebfffc4a 	bl	5113a0 <_ZN13LightZoneInfoC1ERKS_>
  512274:	e599b000 	ldr	fp, [r9]
  512278:	e154000b 	cmp	r4, fp
  51227c:	01a08007 	moveq	r8, r7
  512280:	0a000009 	beq	5122ac <_ZN13LightsManager18createNewLightZoneESs+0x220>
  512284:	e1a08007 	mov	r8, r7
  512288:	e3580000 	cmp	r8, #0	; 0x0
  51228c:	e1a00008 	mov	r0, r8
  512290:	e1a0100b 	mov	r1, fp
  512294:	e2888028 	add	r8, r8, #40	; 0x28
  512298:	e28bb028 	add	fp, fp, #40	; 0x28
  51229c:	0a000000 	beq	5122a4 <_ZN13LightsManager18createNewLightZoneESs+0x218>
  5122a0:	ebfffc3e 	bl	5113a0 <_ZN13LightZoneInfoC1ERKS_>
  5122a4:	e156000b 	cmp	r6, fp
  5122a8:	1afffff6 	bne	512288 <_ZN13LightsManager18createNewLightZoneESs+0x1fc>
  5122ac:	e5996004 	ldr	r6, [r9, #4]
  5122b0:	e2888028 	add	r8, r8, #40	; 0x28
  5122b4:	e1540006 	cmp	r4, r6
  5122b8:	0a000009 	beq	5122e4 <_ZN13LightsManager18createNewLightZoneESs+0x258>
  5122bc:	e3580000 	cmp	r8, #0	; 0x0
  5122c0:	e1a00008 	mov	r0, r8
  5122c4:	e1a01004 	mov	r1, r4
  5122c8:	e2888028 	add	r8, r8, #40	; 0x28
  5122cc:	e2844028 	add	r4, r4, #40	; 0x28
  5122d0:	0a000000 	beq	5122d8 <_ZN13LightsManager18createNewLightZoneESs+0x24c>
  5122d4:	ebfffc31 	bl	5113a0 <_ZN13LightZoneInfoC1ERKS_>
  5122d8:	e1560004 	cmp	r6, r4
  5122dc:	1afffff6 	bne	5122bc <_ZN13LightsManager18createNewLightZoneESs+0x230>
  5122e0:	e5996004 	ldr	r6, [r9, #4]
  5122e4:	e5990000 	ldr	r0, [r9]
  5122e8:	e1500006 	cmp	r0, r6
  5122ec:	e1a04000 	mov	r4, r0
  5122f0:	0a000005 	beq	51230c <_ZN13LightsManager18createNewLightZoneESs+0x280>
  5122f4:	e1a00004 	mov	r0, r4
  5122f8:	e2844028 	add	r4, r4, #40	; 0x28
  5122fc:	ebfffbe9 	bl	5112a8 <_ZN13LightZoneInfoD1Ev>
  512300:	e1560004 	cmp	r6, r4
  512304:	1afffffa 	bne	5122f4 <_ZN13LightsManager18createNewLightZoneESs+0x268>
  512308:	e5990000 	ldr	r0, [r9]
  51230c:	e3500000 	cmp	r0, #0	; 0x0
  512310:	0a000000 	beq	512318 <_ZN13LightsManager18createNewLightZoneESs+0x28c>
  512314:	ebf9e8d2 	bl	38c664 <_ZdlPv>
  512318:	e5897000 	str	r7, [r9]
  51231c:	e3a03028 	mov	r3, #40	; 0x28
  512320:	e5898004 	str	r8, [r9, #4]
  512324:	e59d2004 	ldr	r2, [sp, #4]
  512328:	e0277293 	mla	r7, r3, r2, r7
  51232c:	e5897008 	str	r7, [r9, #8]
  512330:	eaffff98 	b	512198 <_ZN13LightsManager18createNewLightZoneESs+0x10c>
  512334:	e2840008 	add	r0, r4, #8	; 0x8
  512338:	e3e01000 	mvn	r1, #0	; 0x0
  51233c:	eb1dc6e7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  512340:	e3500000 	cmp	r0, #0	; 0x0
  512344:	caffff83 	bgt	512158 <_ZN13LightsManager18createNewLightZoneESs+0xcc>
  512348:	e1a00004 	mov	r0, r4
  51234c:	e3a01000 	mov	r1, #0	; 0x0
  512350:	ebf9e80a 	bl	38c380 <_Z10CustomFreePvi>
  512354:	eaffff7f 	b	512158 <_ZN13LightsManager18createNewLightZoneESs+0xcc>
  512358:	00832254 	.word	0x00832254
  51235c:	00977510 	.word	0x00977510
  512360:	00832114 	.word	0x00832114
  512364:	00817c70 	.word	0x00817c70
