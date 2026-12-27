/* _ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi
 * CustomSceneNodeAnimatorTrackBlender::createFilter(glitch::collada::ISceneNodeAnimator*, int, std::vector<char const*, GameAllocator<char const*> > const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32235
 * Address: 0x0046db88  Size: 0x4e0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32235
 * Status: analysis listing
 */

0046db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>:
  46db88:	e2433001 	sub	r3, r3, #1	; 0x1
  46db8c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46db90:	e3530007 	cmp	r3, #7	; 0x7
  46db94:	e59fb464 	ldr	fp, [pc, #1124]	; 46e000 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x478>
  46db98:	e24dd044 	sub	sp, sp, #68	; 0x44
  46db9c:	e1a07000 	mov	r7, r0
  46dba0:	e1a05002 	mov	r5, r2
  46dba4:	e08fb00b 	add	fp, pc, fp
  46dba8:	83a03000 	movhi	r3, #0	; 0x0
  46dbac:	959f2450 	ldrls	r2, [pc, #1104]	; 46e004 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x47c>
  46dbb0:	908f2002 	addls	r2, pc, r2
  46dbb4:	97923103 	ldrls	r3, [r2, r3, lsl #2]
  46dbb8:	e59f2448 	ldr	r2, [pc, #1096]	; 46e008 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x480>
  46dbbc:	e0831101 	add	r1, r3, r1, lsl #2
  46dbc0:	e58d100c 	str	r1, [sp, #12]
  46dbc4:	e79b3002 	ldr	r3, [fp, r2]
  46dbc8:	e58d201c 	str	r2, [sp, #28]
  46dbcc:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  46dbd0:	e3530000 	cmp	r3, #0	; 0x0
  46dbd4:	0a000001 	beq	46dbe0 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x58>
  46dbd8:	e28dd044 	add	sp, sp, #68	; 0x44
  46dbdc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46dbe0:	e3570000 	cmp	r7, #0	; 0x0
  46dbe4:	e58d703c 	str	r7, [sp, #60]
  46dbe8:	0a000005 	beq	46dc04 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x7c>
  46dbec:	e5973000 	ldr	r3, [r7]
  46dbf0:	e3a01001 	mov	r1, #1	; 0x1
  46dbf4:	e513000c 	ldr	r0, [r3, #-12]
  46dbf8:	e2800004 	add	r0, r0, #4	; 0x4
  46dbfc:	e0870000 	add	r0, r7, r0
  46dc00:	ebfc640e 	bl	386c40 <__aeabi_uwrite8+0x610>
  46dc04:	e59f3400 	ldr	r3, [pc, #1024]	; 46e00c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x484>
  46dc08:	e3a01000 	mov	r1, #0	; 0x0
  46dc0c:	e1a02001 	mov	r2, r1
  46dc10:	e3a00024 	mov	r0, #36	; 0x24
  46dc14:	e08f3003 	add	r3, pc, r3
  46dc18:	e3a0c042 	mov	ip, #66	; 0x42
  46dc1c:	e58dc000 	str	ip, [sp]
  46dc20:	ebfc7a89 	bl	38c64c <_ZnwjiiPKci>
  46dc24:	e28d103c 	add	r1, sp, #60	; 0x3c
  46dc28:	e1a09000 	mov	r9, r0
  46dc2c:	eb0db132 	bl	7da0fc <_ZN6glitch7collada22CAnimationTrackWeightsC1ERKN5boost13intrusive_ptrINS0_18ISceneNodeAnimatorEEE>
  46dc30:	e3590000 	cmp	r9, #0	; 0x0
  46dc34:	0a000002 	beq	46dc44 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0xbc>
  46dc38:	e2890004 	add	r0, r9, #4	; 0x4
  46dc3c:	e3a01001 	mov	r1, #1	; 0x1
  46dc40:	ebfc63fe 	bl	386c40 <__aeabi_uwrite8+0x610>
  46dc44:	e59d303c 	ldr	r3, [sp, #60]
  46dc48:	e3530000 	cmp	r3, #0	; 0x0
  46dc4c:	0a000003 	beq	46dc60 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0xd8>
  46dc50:	e5932000 	ldr	r2, [r3]
  46dc54:	e512000c 	ldr	r0, [r2, #-12]
  46dc58:	e0830000 	add	r0, r3, r0
  46dc5c:	ebfc6e5e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46dc60:	e3590000 	cmp	r9, #0	; 0x0
  46dc64:	0a0000bf 	beq	46df68 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x3e0>
  46dc68:	e1a00009 	mov	r0, r9
  46dc6c:	e3a01000 	mov	r1, #0	; 0x0
  46dc70:	eb0db4ac 	bl	7daf28 <_ZN6glitch7collada22CAnimationTrackWeights9setWeightEf>
  46dc74:	e5973000 	ldr	r3, [r7]
  46dc78:	e1a00007 	mov	r0, r7
  46dc7c:	e1a0e00f 	mov	lr, pc
  46dc80:	e593f054 	ldr	pc, [r3, #84]
  46dc84:	e5903000 	ldr	r3, [r0]
  46dc88:	e1a04000 	mov	r4, r0
  46dc8c:	e3530000 	cmp	r3, #0	; 0x0
  46dc90:	0a0000d0 	beq	46dfd8 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x450>
  46dc94:	e5933024 	ldr	r3, [r3, #36]
  46dc98:	e3530000 	cmp	r3, #0	; 0x0
  46dc9c:	e58d3008 	str	r3, [sp, #8]
  46dca0:	da000039 	ble	46dd8c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x204>
  46dca4:	e5953000 	ldr	r3, [r5]
  46dca8:	e3a06000 	mov	r6, #0	; 0x0
  46dcac:	e5958004 	ldr	r8, [r5, #4]
  46dcb0:	e58db020 	str	fp, [sp, #32]
  46dcb4:	e0638008 	rsb	r8, r3, r8
  46dcb8:	e59f3350 	ldr	r3, [pc, #848]	; 46e010 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x488>
  46dcbc:	e08f3003 	add	r3, pc, r3
  46dcc0:	e58d3010 	str	r3, [sp, #16]
  46dcc4:	e59f3348 	ldr	r3, [pc, #840]	; 46e014 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x48c>
  46dcc8:	e08f3003 	add	r3, pc, r3
  46dccc:	e58d3014 	str	r3, [sp, #20]
  46dcd0:	e59f3340 	ldr	r3, [pc, #832]	; 46e018 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x490>
  46dcd4:	e08f3003 	add	r3, pc, r3
  46dcd8:	e58d3018 	str	r3, [sp, #24]
  46dcdc:	e59f3338 	ldr	r3, [pc, #824]	; 46e01c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x494>
  46dce0:	e08f3003 	add	r3, pc, r3
  46dce4:	e58d3024 	str	r3, [sp, #36]
  46dce8:	e1b02128 	lsrs	r2, r8, #2
  46dcec:	0a000021 	beq	46dd78 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x1f0>
  46dcf0:	e3590000 	cmp	r9, #0	; 0x0
  46dcf4:	0a000059 	beq	46de60 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x2d8>
  46dcf8:	e3a0a000 	mov	sl, #0	; 0x0
  46dcfc:	e1a0400a 	mov	r4, sl
  46dd00:	e5973000 	ldr	r3, [r7]
  46dd04:	e1a00007 	mov	r0, r7
  46dd08:	e1a0e00f 	mov	lr, pc
  46dd0c:	e593f054 	ldr	pc, [r3, #84]
  46dd10:	e2844001 	add	r4, r4, #1	; 0x1
  46dd14:	e5903000 	ldr	r3, [r0]
  46dd18:	e1a08000 	mov	r8, r0
  46dd1c:	e3530000 	cmp	r3, #0	; 0x0
  46dd20:	0a000047 	beq	46de44 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x2bc>
  46dd24:	e1a01006 	mov	r1, r6
  46dd28:	e1a00003 	mov	r0, r3
  46dd2c:	e5933000 	ldr	r3, [r3]
  46dd30:	e1a0e00f 	mov	lr, pc
  46dd34:	e593f010 	ldr	pc, [r3, #16]
  46dd38:	e5958000 	ldr	r8, [r5]
  46dd3c:	e798110a 	ldr	r1, [r8, sl, lsl #2]
  46dd40:	e1a0a004 	mov	sl, r4
  46dd44:	e5900004 	ldr	r0, [r0, #4]
  46dd48:	ebfc0d6b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46dd4c:	e1a01006 	mov	r1, r6
  46dd50:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  46dd54:	e3500000 	cmp	r0, #0	; 0x0
  46dd58:	e1a00009 	mov	r0, r9
  46dd5c:	0a000001 	beq	46dd68 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x1e0>
  46dd60:	eb0db325 	bl	7da9fc <_ZN6glitch7collada22CAnimationTrackWeights9setWeightEif>
  46dd64:	e5958000 	ldr	r8, [r5]
  46dd68:	e5953004 	ldr	r3, [r5, #4]
  46dd6c:	e0688003 	rsb	r8, r8, r3
  46dd70:	e1540148 	cmp	r4, r8, asr #2
  46dd74:	3affffe1 	bcc	46dd00 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x178>
  46dd78:	e59d3008 	ldr	r3, [sp, #8]
  46dd7c:	e2866001 	add	r6, r6, #1	; 0x1
  46dd80:	e1560003 	cmp	r6, r3
  46dd84:	1affffd7 	bne	46dce8 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x160>
  46dd88:	e59db020 	ldr	fp, [sp, #32]
  46dd8c:	e3590000 	cmp	r9, #0	; 0x0
  46dd90:	0a000002 	beq	46dda0 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x218>
  46dd94:	e2890004 	add	r0, r9, #4	; 0x4
  46dd98:	e3a01001 	mov	r1, #1	; 0x1
  46dd9c:	ebfc63a7 	bl	386c40 <__aeabi_uwrite8+0x610>
  46dda0:	e59d201c 	ldr	r2, [sp, #28]
  46dda4:	e79b3002 	ldr	r3, [fp, r2]
  46dda8:	e59d200c 	ldr	r2, [sp, #12]
  46ddac:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  46ddb0:	e7839102 	str	r9, [r3, r2, lsl #2]
  46ddb4:	e3500000 	cmp	r0, #0	; 0x0
  46ddb8:	0a000000 	beq	46ddc0 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x238>
  46ddbc:	ebfc6e06 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46ddc0:	e3590000 	cmp	r9, #0	; 0x0
  46ddc4:	0a00007a 	beq	46dfb4 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x42c>
  46ddc8:	e5993014 	ldr	r3, [r9, #20]
  46ddcc:	e3530000 	cmp	r3, #0	; 0x0
  46ddd0:	0a00006d 	beq	46df8c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x404>
  46ddd4:	e5935008 	ldr	r5, [r3, #8]
  46ddd8:	e3550000 	cmp	r5, #0	; 0x0
  46dddc:	01a04005 	moveq	r4, r5
  46dde0:	0a000008 	beq	46de08 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x280>
  46dde4:	e2554008 	subs	r4, r5, #8	; 0x8
  46dde8:	0a000006 	beq	46de08 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x280>
  46ddec:	e2455004 	sub	r5, r5, #4	; 0x4
  46ddf0:	e3a01001 	mov	r1, #1	; 0x1
  46ddf4:	e1a00005 	mov	r0, r5
  46ddf8:	ebfc6390 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ddfc:	e1a00005 	mov	r0, r5
  46de00:	e3a01001 	mov	r1, #1	; 0x1
  46de04:	ebfc638d 	bl	386c40 <__aeabi_uwrite8+0x610>
  46de08:	e59f3210 	ldr	r3, [pc, #528]	; 46e020 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x498>
  46de0c:	e59d200c 	ldr	r2, [sp, #12]
  46de10:	e79b3003 	ldr	r3, [fp, r3]
  46de14:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  46de18:	e7834102 	str	r4, [r3, r2, lsl #2]
  46de1c:	e3500000 	cmp	r0, #0	; 0x0
  46de20:	0a000000 	beq	46de28 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x2a0>
  46de24:	ebfc6dec 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46de28:	e3540000 	cmp	r4, #0	; 0x0
  46de2c:	0a000001 	beq	46de38 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x2b0>
  46de30:	e1a00004 	mov	r0, r4
  46de34:	ebfc6de8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46de38:	e1a00009 	mov	r0, r9
  46de3c:	ebfc6de6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46de40:	eaffff64 	b	46dbd8 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x50>
  46de44:	e59d3018 	ldr	r3, [sp, #24]
  46de48:	e3a010a6 	mov	r1, #166	; 0xa6
  46de4c:	e59d2014 	ldr	r2, [sp, #20]
  46de50:	e59d0010 	ldr	r0, [sp, #16]
  46de54:	ebfc0d49 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46de58:	e5983000 	ldr	r3, [r8]
  46de5c:	eaffffb0 	b	46dd24 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x19c>
  46de60:	e59f31bc 	ldr	r3, [pc, #444]	; 46e024 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x49c>
  46de64:	e1a0a009 	mov	sl, r9
  46de68:	e59fb1b8 	ldr	fp, [pc, #440]	; 46e028 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4a0>
  46de6c:	e1a04009 	mov	r4, r9
  46de70:	e08f3003 	add	r3, pc, r3
  46de74:	e58d302c 	str	r3, [sp, #44]
  46de78:	e59f31ac 	ldr	r3, [pc, #428]	; 46e02c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4a4>
  46de7c:	e59d8024 	ldr	r8, [sp, #36]
  46de80:	e08f3003 	add	r3, pc, r3
  46de84:	e58d9028 	str	r9, [sp, #40]
  46de88:	e58d3030 	str	r3, [sp, #48]
  46de8c:	e1a09006 	mov	r9, r6
  46de90:	e59f3198 	ldr	r3, [pc, #408]	; 46e030 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4a8>
  46de94:	e08f3003 	add	r3, pc, r3
  46de98:	e58d3034 	str	r3, [sp, #52]
  46de9c:	e5973000 	ldr	r3, [r7]
  46dea0:	e1a00007 	mov	r0, r7
  46dea4:	e1a0e00f 	mov	lr, pc
  46dea8:	e593f054 	ldr	pc, [r3, #84]
  46deac:	e2844001 	add	r4, r4, #1	; 0x1
  46deb0:	e5903000 	ldr	r3, [r0]
  46deb4:	e1a06000 	mov	r6, r0
  46deb8:	e3530000 	cmp	r3, #0	; 0x0
  46debc:	0a000022 	beq	46df4c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x3c4>
  46dec0:	e1a01009 	mov	r1, r9
  46dec4:	e1a00003 	mov	r0, r3
  46dec8:	e5933000 	ldr	r3, [r3]
  46decc:	e1a0e00f 	mov	lr, pc
  46ded0:	e593f010 	ldr	pc, [r3, #16]
  46ded4:	e5956000 	ldr	r6, [r5]
  46ded8:	e796110a 	ldr	r1, [r6, sl, lsl #2]
  46dedc:	e1a0a004 	mov	sl, r4
  46dee0:	e5900004 	ldr	r0, [r0, #4]
  46dee4:	ebfc0d04 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46dee8:	e59f3144 	ldr	r3, [pc, #324]	; 46e034 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4ac>
  46deec:	e3a010a6 	mov	r1, #166	; 0xa6
  46def0:	e08f200b 	add	r2, pc, fp
  46def4:	e08f3003 	add	r3, pc, r3
  46def8:	e3500000 	cmp	r0, #0	; 0x0
  46defc:	e1a00008 	mov	r0, r8
  46df00:	0a000005 	beq	46df1c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x394>
  46df04:	ebfc0d1d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46df08:	e3a00000 	mov	r0, #0	; 0x0
  46df0c:	e1a01009 	mov	r1, r9
  46df10:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  46df14:	eb0db2b8 	bl	7da9fc <_ZN6glitch7collada22CAnimationTrackWeights9setWeightEif>
  46df18:	e5956000 	ldr	r6, [r5]
  46df1c:	e5953004 	ldr	r3, [r5, #4]
  46df20:	e0663003 	rsb	r3, r6, r3
  46df24:	e1540143 	cmp	r4, r3, asr #2
  46df28:	3affffdb 	bcc	46de9c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x314>
  46df2c:	e1a06009 	mov	r6, r9
  46df30:	e1a08003 	mov	r8, r3
  46df34:	e59d3008 	ldr	r3, [sp, #8]
  46df38:	e2866001 	add	r6, r6, #1	; 0x1
  46df3c:	e59d9028 	ldr	r9, [sp, #40]
  46df40:	e1560003 	cmp	r6, r3
  46df44:	1affff67 	bne	46dce8 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x160>
  46df48:	eaffff8e 	b	46dd88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x200>
  46df4c:	e59d3034 	ldr	r3, [sp, #52]
  46df50:	e3a010a6 	mov	r1, #166	; 0xa6
  46df54:	e59d2030 	ldr	r2, [sp, #48]
  46df58:	e59d002c 	ldr	r0, [sp, #44]
  46df5c:	ebfc0d07 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46df60:	e5963000 	ldr	r3, [r6]
  46df64:	eaffffd5 	b	46dec0 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x338>
  46df68:	e59f00c8 	ldr	r0, [pc, #200]	; 46e038 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4b0>
  46df6c:	e3a010a6 	mov	r1, #166	; 0xa6
  46df70:	e59f20c4 	ldr	r2, [pc, #196]	; 46e03c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4b4>
  46df74:	e59f30c4 	ldr	r3, [pc, #196]	; 46e040 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4b8>
  46df78:	e08f0000 	add	r0, pc, r0
  46df7c:	e08f2002 	add	r2, pc, r2
  46df80:	e08f3003 	add	r3, pc, r3
  46df84:	ebfc0cfd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46df88:	eaffff36 	b	46dc68 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0xe0>
  46df8c:	e59f00b0 	ldr	r0, [pc, #176]	; 46e044 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4bc>
  46df90:	e3a010a6 	mov	r1, #166	; 0xa6
  46df94:	e59f20ac 	ldr	r2, [pc, #172]	; 46e048 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4c0>
  46df98:	e59f30ac 	ldr	r3, [pc, #172]	; 46e04c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4c4>
  46df9c:	e08f0000 	add	r0, pc, r0
  46dfa0:	e08f2002 	add	r2, pc, r2
  46dfa4:	e08f3003 	add	r3, pc, r3
  46dfa8:	ebfc0cf4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46dfac:	e5993014 	ldr	r3, [r9, #20]
  46dfb0:	eaffff87 	b	46ddd4 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x24c>
  46dfb4:	e59f0094 	ldr	r0, [pc, #148]	; 46e050 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4c8>
  46dfb8:	e3a010a6 	mov	r1, #166	; 0xa6
  46dfbc:	e59f2090 	ldr	r2, [pc, #144]	; 46e054 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4cc>
  46dfc0:	e59f3090 	ldr	r3, [pc, #144]	; 46e058 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4d0>
  46dfc4:	e08f0000 	add	r0, pc, r0
  46dfc8:	e08f2002 	add	r2, pc, r2
  46dfcc:	e08f3003 	add	r3, pc, r3
  46dfd0:	ebfc0cea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46dfd4:	eaffff7b 	b	46ddc8 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x240>
  46dfd8:	e59f007c 	ldr	r0, [pc, #124]	; 46e05c <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4d4>
  46dfdc:	e3a010a6 	mov	r1, #166	; 0xa6
  46dfe0:	e59f2078 	ldr	r2, [pc, #120]	; 46e060 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4d8>
  46dfe4:	e59f3078 	ldr	r3, [pc, #120]	; 46e064 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x4dc>
  46dfe8:	e08f0000 	add	r0, pc, r0
  46dfec:	e08f2002 	add	r2, pc, r2
  46dff0:	e08f3003 	add	r3, pc, r3
  46dff4:	ebfc0ce1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46dff8:	e5943000 	ldr	r3, [r4]
  46dffc:	eaffff24 	b	46dc94 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi+0x10c>
  46e000:	00a17900 	.word	0x00a17900
  46e004:	008cd034 	.word	0x008cd034
  46e008:	00003d78 	.word	0x00003d78
  46e00c:	008ca464 	.word	0x008ca464
  46e010:	008bc0d8 	.word	0x008bc0d8
  46e014:	008cb6c4 	.word	0x008cb6c4
  46e018:	008bc0fc 	.word	0x008bc0fc
  46e01c:	008bc0b4 	.word	0x008bc0b4
  46e020:	00004148 	.word	0x00004148
  46e024:	008bbf24 	.word	0x008bbf24
  46e028:	008cbab4 	.word	0x008cbab4
  46e02c:	008cb50c 	.word	0x008cb50c
  46e030:	008bbf3c 	.word	0x008bbf3c
  46e034:	008bbedc 	.word	0x008bbedc
  46e038:	008bbe1c 	.word	0x008bbe1c
  46e03c:	008cba28 	.word	0x008cba28
  46e040:	008bbe50 	.word	0x008bbe50
  46e044:	008bbdf8 	.word	0x008bbdf8
  46e048:	008cba68 	.word	0x008cba68
  46e04c:	008bbe2c 	.word	0x008bbe2c
  46e050:	008bbdd0 	.word	0x008bbdd0
  46e054:	008cb9dc 	.word	0x008cb9dc
  46e058:	008bbe04 	.word	0x008bbe04
  46e05c:	008bbdac 	.word	0x008bbdac
  46e060:	008cb3a0 	.word	0x008cb3a0
  46e064:	008bbde0 	.word	0x008bbde0
