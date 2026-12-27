/* _ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE
 * PhysicAttributes::FillPointsFromZone(int, int, glitch::core::aabbox3d<float> const&, std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5628
 * Address: 0x003e2cd4  Size: 0x850
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 5628
 * Status: analysis listing
 */

003e2cd4 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE>:
  3e2cd4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e2cd8:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  3e2cdc:	e3500000 	cmp	r0, #0	; 0x0
  3e2ce0:	e24dd0ec 	sub	sp, sp, #236	; 0xec
  3e2ce4:	e59f44e4 	ldr	r4, [pc, #1252]	; 3e31d0 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4fc>
  3e2ce8:	e1a05002 	mov	r5, r2
  3e2cec:	e08f4004 	add	r4, pc, r4
  3e2cf0:	e58d3014 	str	r3, [sp, #20]
  3e2cf4:	e58d400c 	str	r4, [sp, #12]
  3e2cf8:	1a0001f0 	bne	3e34c0 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x7ec>
  3e2cfc:	e59f34d0 	ldr	r3, [pc, #1232]	; 3e31d4 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x500>
  3e2d00:	e3a06002 	mov	r6, #2	; 0x2
  3e2d04:	e58d605c 	str	r6, [sp, #92]
  3e2d08:	e08f3003 	add	r3, pc, r3
  3e2d0c:	e28db06c 	add	fp, sp, #108	; 0x6c
  3e2d10:	e58d3064 	str	r3, [sp, #100]
  3e2d14:	e28bc004 	add	ip, fp, #4	; 0x4
  3e2d18:	e3a00000 	mov	r0, #0	; 0x0
  3e2d1c:	e28c1004 	add	r1, ip, #4	; 0x4
  3e2d20:	e58db03c 	str	fp, [sp, #60]
  3e2d24:	e2812004 	add	r2, r1, #4	; 0x4
  3e2d28:	e58dc040 	str	ip, [sp, #64]
  3e2d2c:	e2823014 	add	r3, r2, #20	; 0x14
  3e2d30:	e58d0060 	str	r0, [sp, #96]
  3e2d34:	e58d1044 	str	r1, [sp, #68]
  3e2d38:	e58d2048 	str	r2, [sp, #72]
  3e2d3c:	e58d304c 	str	r3, [sp, #76]
  3e2d40:	e59dc060 	ldr	ip, [sp, #96]
  3e2d44:	e59d005c 	ldr	r0, [sp, #92]
  3e2d48:	e15c0000 	cmp	ip, r0
  3e2d4c:	0a0001df 	beq	3e34d0 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x7fc>
  3e2d50:	e59f4480 	ldr	r4, [pc, #1152]	; 3e31d8 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x504>
  3e2d54:	e3081e39 	movw	r1, #36409	; 0x8e39
  3e2d58:	e59db00c 	ldr	fp, [sp, #12]
  3e2d5c:	e34318e3 	movt	r1, #14563	; 0x38e3
  3e2d60:	e59d9064 	ldr	r9, [sp, #100]
  3e2d64:	e58d4010 	str	r4, [sp, #16]
  3e2d68:	e79b3004 	ldr	r3, [fp, r4]
  3e2d6c:	e4996004 	ldr	r6, [r9], #4
  3e2d70:	e593200c 	ldr	r2, [r3, #12]
  3e2d74:	e593c010 	ldr	ip, [r3, #16]
  3e2d78:	e58d9064 	str	r9, [sp, #100]
  3e2d7c:	e062300c 	rsb	r3, r2, ip
  3e2d80:	e58d6018 	str	r6, [sp, #24]
  3e2d84:	e1a03143 	asr	r3, r3, #2
  3e2d88:	e0030391 	mul	r3, r1, r3
  3e2d8c:	e3530000 	cmp	r3, #0	; 0x0
  3e2d90:	0a0001c0 	beq	3e3498 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x7c4>
  3e2d94:	e3a00000 	mov	r0, #0	; 0x0
  3e2d98:	e1a03002 	mov	r3, r2
  3e2d9c:	e1a01000 	mov	r1, r0
  3e2da0:	e58d001c 	str	r0, [sp, #28]
  3e2da4:	e58d0050 	str	r0, [sp, #80]
  3e2da8:	e0811181 	add	r1, r1, r1, lsl #3
  3e2dac:	e59d4018 	ldr	r4, [sp, #24]
  3e2db0:	e1a01101 	lsl	r1, r1, #2
  3e2db4:	e58d1020 	str	r1, [sp, #32]
  3e2db8:	e0820001 	add	r0, r2, r1
  3e2dbc:	e7d01004 	ldrb	r1, [r0, r4]
  3e2dc0:	e35100fe 	cmp	r1, #254	; 0xfe
  3e2dc4:	0a000193 	beq	3e3418 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x744>
  3e2dc8:	e1a02281 	lsl	r2, r1, #5
  3e2dcc:	e5900008 	ldr	r0, [r0, #8]
  3e2dd0:	e0422101 	sub	r2, r2, r1, lsl #2
  3e2dd4:	e0801002 	add	r1, r0, r2
  3e2dd8:	e7902002 	ldr	r2, [r0, r2]
  3e2ddc:	e5911004 	ldr	r1, [r1, #4]
  3e2de0:	e0622001 	rsb	r2, r2, r1
  3e2de4:	e1b022c2 	asrs	r2, r2, #5
  3e2de8:	e58d2028 	str	r2, [sp, #40]
  3e2dec:	0a0001ad 	beq	3e34a8 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x7d4>
  3e2df0:	e59db01c 	ldr	fp, [sp, #28]
  3e2df4:	e28dc0e0 	add	ip, sp, #224	; 0xe0
  3e2df8:	e59d900c 	ldr	r9, [sp, #12]
  3e2dfc:	e28d00c4 	add	r0, sp, #196	; 0xc4
  3e2e00:	e59d6010 	ldr	r6, [sp, #16]
  3e2e04:	e3a04000 	mov	r4, #0	; 0x0
  3e2e08:	e08b218b 	add	r2, fp, fp, lsl #3
  3e2e0c:	e58d0030 	str	r0, [sp, #48]
  3e2e10:	e1a0000c 	mov	r0, ip
  3e2e14:	e28de0d0 	add	lr, sp, #208	; 0xd0
  3e2e18:	e1a02102 	lsl	r2, r2, #2
  3e2e1c:	e58d2024 	str	r2, [sp, #36]
  3e2e20:	e1a02003 	mov	r2, r3
  3e2e24:	e28d10b8 	add	r1, sp, #184	; 0xb8
  3e2e28:	e58d4004 	str	r4, [sp, #4]
  3e2e2c:	e58dc038 	str	ip, [sp, #56]
  3e2e30:	e58de034 	str	lr, [sp, #52]
  3e2e34:	e58d102c 	str	r1, [sp, #44]
  3e2e38:	e59d3020 	ldr	r3, [sp, #32]
  3e2e3c:	eddf7ae1 	flds	s15, [pc, #900]
  3e2e40:	e59db018 	ldr	fp, [sp, #24]
  3e2e44:	e0822003 	add	r2, r2, r3
  3e2e48:	e7993006 	ldr	r3, [r9, r6]
  3e2e4c:	e5dd10e4 	ldrb	r1, [sp, #228]
  3e2e50:	e7d2e00b 	ldrb	lr, [r2, fp]
  3e2e54:	e593300c 	ldr	r3, [r3, #12]
  3e2e58:	e3811001 	orr	r1, r1, #1	; 0x1
  3e2e5c:	e5dd20e6 	ldrb	r2, [sp, #230]
  3e2e60:	e20ee007 	and	lr, lr, #7	; 0x7
  3e2e64:	e5cd10e4 	strb	r1, [sp, #228]
  3e2e68:	e59dc024 	ldr	ip, [sp, #36]
  3e2e6c:	e7c2201e 	bfi	r2, lr, #0, #3
  3e2e70:	e1dd6eb4 	ldrh	r6, [sp, #228]
  3e2e74:	e5cd20e6 	strb	r2, [sp, #230]
  3e2e78:	e083300c 	add	r3, r3, ip
  3e2e7c:	e1dd2eb6 	ldrh	r2, [sp, #230]
  3e2e80:	e7cf6094 	bfi	r6, r4, #1, #15
  3e2e84:	e1cd6eb4 	strh	r6, [sp, #228]
  3e2e88:	e1a0c28e 	lsl	ip, lr, #5
  3e2e8c:	e59d601c 	ldr	r6, [sp, #28]
  3e2e90:	e04ce10e 	sub	lr, ip, lr, lsl #2
  3e2e94:	e59d1034 	ldr	r1, [sp, #52]
  3e2e98:	e7cf2196 	bfi	r2, r6, #3, #13
  3e2e9c:	e1cd2eb6 	strh	r2, [sp, #230]
  3e2ea0:	e5936008 	ldr	r6, [r3, #8]
  3e2ea4:	e593c014 	ldr	ip, [r3, #20]
  3e2ea8:	e59d2030 	ldr	r2, [sp, #48]
  3e2eac:	e796e00e 	ldr	lr, [r6, lr]
  3e2eb0:	e59d302c 	ldr	r3, [sp, #44]
  3e2eb4:	e08ee284 	add	lr, lr, r4, lsl #5
  3e2eb8:	e28e700c 	add	r7, lr, #12	; 0xc
  3e2ebc:	e1de60bc 	ldrh	r6, [lr, #12]
  3e2ec0:	e1d7e0b2 	ldrh	lr, [r7, #2]
  3e2ec4:	e1d770b4 	ldrh	r7, [r7, #4]
  3e2ec8:	e0866086 	add	r6, r6, r6, lsl #1
  3e2ecc:	e08ee08e 	add	lr, lr, lr, lsl #1
  3e2ed0:	e1a06086 	lsl	r6, r6, #1
  3e2ed4:	e0877087 	add	r7, r7, r7, lsl #1
  3e2ed8:	e1a0e08e 	lsl	lr, lr, #1
  3e2edc:	e08c8006 	add	r8, ip, r6
  3e2ee0:	e08ca00e 	add	sl, ip, lr
  3e2ee4:	e19c60f6 	ldrsh	r6, [ip, r6]
  3e2ee8:	e1d890f4 	ldrsh	r9, [r8, #4]
  3e2eec:	ee089a10 	fmsr	s16, r9
  3e2ef0:	e1dab0f4 	ldrsh	fp, [sl, #4]
  3e2ef4:	eeb88ac8 	fsitos	s16, s16
  3e2ef8:	ee08ba90 	fmsr	s17, fp
  3e2efc:	e1a07087 	lsl	r7, r7, #1
  3e2f00:	e08c9007 	add	r9, ip, r7
  3e2f04:	e19cb0f7 	ldrsh	fp, [ip, r7]
  3e2f08:	e58d6008 	str	r6, [sp, #8]
  3e2f0c:	e19c70fe 	ldrsh	r7, [ip, lr]
  3e2f10:	e59dc008 	ldr	ip, [sp, #8]
  3e2f14:	e1a0b10b 	lsl	fp, fp, #2
  3e2f18:	eef88ae8 	fsitos	s17, s17
  3e2f1c:	e1d8e0f2 	ldrsh	lr, [r8, #2]
  3e2f20:	e1da60f2 	ldrsh	r6, [sl, #2]
  3e2f24:	e1a07107 	lsl	r7, r7, #2
  3e2f28:	e1a0c10c 	lsl	ip, ip, #2
  3e2f2c:	ee09ca90 	fmsr	s19, ip
  3e2f30:	e1d9c0f2 	ldrsh	ip, [r9, #2]
  3e2f34:	e1a0e10e 	lsl	lr, lr, #2
  3e2f38:	e1d990f4 	ldrsh	r9, [r9, #4]
  3e2f3c:	ee099a10 	fmsr	s18, r9
  3e2f40:	ee0aea90 	fmsr	s21, lr
  3e2f44:	ee0a7a10 	fmsr	s20, r7
  3e2f48:	e1a06106 	lsl	r6, r6, #2
  3e2f4c:	ee0b6a10 	fmsr	s22, r6
  3e2f50:	ee388a28 	fadds	s16, s16, s17
  3e2f54:	edcd7a34 	fsts	s15, [sp, #208]
  3e2f58:	e1a0c10c 	lsl	ip, ip, #2
  3e2f5c:	ee0cca10 	fmsr	s24, ip
  3e2f60:	e59dc0e4 	ldr	ip, [sp, #228]
  3e2f64:	ee0bba90 	fmsr	s23, fp
  3e2f68:	edcd7a35 	fsts	s15, [sp, #212]
  3e2f6c:	edcd7a36 	fsts	s15, [sp, #216]
  3e2f70:	edcd7a31 	fsts	s15, [sp, #196]
  3e2f74:	edcd7a32 	fsts	s15, [sp, #200]
  3e2f78:	edcd7a33 	fsts	s15, [sp, #204]
  3e2f7c:	edcd7a2e 	fsts	s15, [sp, #184]
  3e2f80:	edcd7a2f 	fsts	s15, [sp, #188]
  3e2f84:	edcd7a30 	fsts	s15, [sp, #192]
  3e2f88:	e58dc0e0 	str	ip, [sp, #224]
  3e2f8c:	ebfffefd 	bl	3e2b88 <_Z6GetPos11TriangleUIDRN6glitch4core8vector3dIfEES4_S4_>
  3e2f90:	eddf7a8d 	flds	s15, [pc, #564]
  3e2f94:	ed957a05 	flds	s14, [r5, #20]
  3e2f98:	edd56a02 	flds	s13, [r5, #8]
  3e2f9c:	eeb89ac9 	fsitos	s18, s18
  3e2fa0:	eef89ae9 	fsitos	s19, s19
  3e2fa4:	eef8aaea 	fsitos	s21, s21
  3e2fa8:	eeb8aaca 	fsitos	s20, s20
  3e2fac:	eeb8bacb 	fsitos	s22, s22
  3e2fb0:	ee389a09 	fadds	s18, s16, s18
  3e2fb4:	ee799a8a 	fadds	s19, s19, s20
  3e2fb8:	ee7aaa8b 	fadds	s21, s21, s22
  3e2fbc:	eef8baeb 	fsitos	s23, s23
  3e2fc0:	eeb8cacc 	fsitos	s24, s24
  3e2fc4:	ee298a27 	fmuls	s16, s18, s15
  3e2fc8:	ee79baab 	fadds	s23, s19, s23
  3e2fcc:	ee3aca8c 	fadds	s24, s21, s24
  3e2fd0:	eeb47ac8 	fcmpes	s14, s16
  3e2fd4:	ee6b8aa7 	fmuls	s17, s23, s15
  3e2fd8:	eef1fa10 	fmstat
  3e2fdc:	ee2c9a27 	fmuls	s18, s24, s15
  3e2fe0:	4ef07a47 	fcpysmi	s15, s14
  3e2fe4:	4a000003 	bmi	3e2ff8 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x324>
  3e2fe8:	eef46ac8 	fcmpes	s13, s16
  3e2fec:	eef1fa10 	fmstat
  3e2ff0:	def07a48 	fcpysle	s15, s16
  3e2ff4:	cef07a66 	fcpysgt	s15, s13
  3e2ff8:	ed956a00 	flds	s12, [r5]
  3e2ffc:	eeb46ae8 	fcmpes	s12, s17
  3e3000:	eef1fa10 	fmstat
  3e3004:	83a03000 	movhi	r3, #0	; 0x0
  3e3008:	8a000004 	bhi	3e3020 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x34c>
  3e300c:	ed956a03 	flds	s12, [r5, #12]
  3e3010:	eeb46ae8 	fcmpes	s12, s17
  3e3014:	eef1fa10 	fmstat
  3e3018:	b3a03000 	movlt	r3, #0	; 0x0
  3e301c:	a3a03001 	movge	r3, #1	; 0x1
  3e3020:	ed956a01 	flds	s12, [r5, #4]
  3e3024:	eeb46ac9 	fcmpes	s12, s18
  3e3028:	eef1fa10 	fmstat
  3e302c:	8a000058 	bhi	3e3194 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4c0>
  3e3030:	ed956a04 	flds	s12, [r5, #16]
  3e3034:	eeb46ac9 	fcmpes	s12, s18
  3e3038:	eef1fa10 	fmstat
  3e303c:	ba000054 	blt	3e3194 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4c0>
  3e3040:	eef46ae7 	fcmpes	s13, s15
  3e3044:	eef1fa10 	fmstat
  3e3048:	8a000042 	bhi	3e3158 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x484>
  3e304c:	eeb47ae7 	fcmpes	s14, s15
  3e3050:	eef1fa10 	fmstat
  3e3054:	ba00003f 	blt	3e3158 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x484>
  3e3058:	e3530000 	cmp	r3, #0	; 0x0
  3e305c:	0a00003d 	beq	3e3158 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x484>
  3e3060:	e59de018 	ldr	lr, [sp, #24]
  3e3064:	e35e0000 	cmp	lr, #0	; 0x0
  3e3068:	1a00004b 	bne	3e319c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4c8>
  3e306c:	e59d30e4 	ldr	r3, [sp, #228]
  3e3070:	e28d0098 	add	r0, sp, #152	; 0x98
  3e3074:	e28d10dc 	add	r1, sp, #220	; 0xdc
  3e3078:	e3a02003 	mov	r2, #3	; 0x3
  3e307c:	e58d2008 	str	r2, [sp, #8]
  3e3080:	e58d30dc 	str	r3, [sp, #220]
  3e3084:	ebfffdbd 	bl	3e2780 <_Z18GetRotationFromTri11TriangleUID>
  3e3088:	eddd7a26 	flds	s15, [sp, #152]
  3e308c:	ed9d7a27 	flds	s14, [sp, #156]
  3e3090:	eddd6a28 	flds	s13, [sp, #160]
  3e3094:	ed9d6a29 	flds	s12, [sp, #164]
  3e3098:	e28d30a8 	add	r3, sp, #168	; 0xa8
  3e309c:	e59dc04c 	ldr	ip, [sp, #76]
  3e30a0:	ed8d6a2d 	fsts	s12, [sp, #180]
  3e30a4:	edcd6a2c 	fsts	s13, [sp, #176]
  3e30a8:	ed8d7a2b 	fsts	s14, [sp, #172]
  3e30ac:	edcd7a2a 	fsts	s15, [sp, #168]
  3e30b0:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  3e30b4:	e3a07000 	mov	r7, #0	; 0x0
  3e30b8:	e28d807c 	add	r8, sp, #124	; 0x7c
  3e30bc:	e48c7004 	str	r7, [ip], #4
  3e30c0:	e28cc004 	add	ip, ip, #4	; 0x4
  3e30c4:	e59db03c 	ldr	fp, [sp, #60]
  3e30c8:	e59de044 	ldr	lr, [sp, #68]
  3e30cc:	e888000f 	stm	r8, {r0, r1, r2, r3}
  3e30d0:	e58c7000 	str	r7, [ip]
  3e30d4:	e59d1048 	ldr	r1, [sp, #72]
  3e30d8:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3e30dc:	e59dc040 	ldr	ip, [sp, #64]
  3e30e0:	e59da0e4 	ldr	sl, [sp, #228]
  3e30e4:	e58b7000 	str	r7, [fp]
  3e30e8:	e58c7000 	str	r7, [ip]
  3e30ec:	e58e7000 	str	r7, [lr]
  3e30f0:	e5817000 	str	r7, [r1]
  3e30f4:	e58da090 	str	sl, [sp, #144]
  3e30f8:	eb0381dc 	bl	4c3870 <_Z11AreaFromTriR11TriangleUID>
  3e30fc:	e59d2014 	ldr	r2, [sp, #20]
  3e3100:	e9920240 	ldmib	r2, {r6, r9}
  3e3104:	e1560009 	cmp	r6, r9
  3e3108:	e1a0b000 	mov	fp, r0
  3e310c:	0a000035 	beq	3e31e8 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x514>
  3e3110:	e1560007 	cmp	r6, r7
  3e3114:	0a00000c 	beq	3e314c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x478>
  3e3118:	e59d3008 	ldr	r3, [sp, #8]
  3e311c:	edc68a01 	fsts	s17, [r6, #4]
  3e3120:	ed869a02 	fsts	s18, [r6, #8]
  3e3124:	ed868a03 	fsts	s16, [r6, #12]
  3e3128:	e286c010 	add	ip, r6, #16	; 0x10
  3e312c:	e5c63000 	strb	r3, [r6]
  3e3130:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  3e3134:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  3e3138:	e586b028 	str	fp, [r6, #40]
  3e313c:	e5867020 	str	r7, [r6, #32]
  3e3140:	e586a024 	str	sl, [r6, #36]
  3e3144:	e59d9014 	ldr	r9, [sp, #20]
  3e3148:	e5996004 	ldr	r6, [r9, #4]
  3e314c:	e59db014 	ldr	fp, [sp, #20]
  3e3150:	e286602c 	add	r6, r6, #44	; 0x2c
  3e3154:	e58b6004 	str	r6, [fp, #4]
  3e3158:	e59d2004 	ldr	r2, [sp, #4]
  3e315c:	e2844001 	add	r4, r4, #1	; 0x1
  3e3160:	e59d3028 	ldr	r3, [sp, #40]
  3e3164:	e2822001 	add	r2, r2, #1	; 0x1
  3e3168:	e1a04884 	lsl	r4, r4, #17
  3e316c:	e1520003 	cmp	r2, r3
  3e3170:	e58d2004 	str	r2, [sp, #4]
  3e3174:	e1a048a4 	lsr	r4, r4, #17
  3e3178:	0a0000a1 	beq	3e3404 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x730>
  3e317c:	e59d900c 	ldr	r9, [sp, #12]
  3e3180:	e59d6010 	ldr	r6, [sp, #16]
  3e3184:	e59d0038 	ldr	r0, [sp, #56]
  3e3188:	e7993006 	ldr	r3, [r9, r6]
  3e318c:	e593200c 	ldr	r2, [r3, #12]
  3e3190:	eaffff28 	b	3e2e38 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x164>
  3e3194:	e3a03000 	mov	r3, #0	; 0x0
  3e3198:	eaffffa8 	b	3e3040 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x36c>
  3e319c:	e35e0001 	cmp	lr, #1	; 0x1
  3e31a0:	1ddf7a08 	fldsne	s15, [pc, #32]
  3e31a4:	0ddf7a07 	fldseq	s15, [pc, #28]
  3e31a8:	13a06001 	movne	r6, #1	; 0x1
  3e31ac:	03a09002 	moveq	r9, #2	; 0x2
  3e31b0:	158d6008 	strne	r6, [sp, #8]
  3e31b4:	058d9008 	streq	r9, [sp, #8]
  3e31b8:	eeb07a67 	fcpys	s14, s15
  3e31bc:	eef06a67 	fcpys	s13, s15
  3e31c0:	eeb06a67 	fcpys	s12, s15
  3e31c4:	eaffffb3 	b	3e3098 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x3c4>
  3e31c8:	00000000 	.word	0x00000000
  3e31cc:	3eaaaaab 	.word	0x3eaaaaab
  3e31d0:	00aa27b8 	.word	0x00aa27b8
  3e31d4:	0095327c 	.word	0x0095327c
  3e31d8:	00004680 	.word	0x00004680
  3e31dc:	00952aa4 	.word	0x00952aa4
  3e31e0:	00952a8c 	.word	0x00952a8c
  3e31e4:	00952a78 	.word	0x00952a78
  3e31e8:	e5922000 	ldr	r2, [r2]
  3e31ec:	e3083ba3 	movw	r3, #35747	; 0x8ba3
  3e31f0:	e34b3a2e 	movt	r3, #47662	; 0xba2e
  3e31f4:	e0622006 	rsb	r2, r2, r6
  3e31f8:	e1a02142 	asr	r2, r2, #2
  3e31fc:	e0070293 	mul	r7, r3, r2
  3e3200:	e3570000 	cmp	r7, #0	; 0x0
  3e3204:	03a02001 	moveq	r2, #1	; 0x1
  3e3208:	0a000096 	beq	3e3468 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x794>
  3e320c:	e1a02087 	lsl	r2, r7, #1
  3e3210:	e1520007 	cmp	r2, r7
  3e3214:	33e0e003 	mvncc	lr, #3	; 0x3
  3e3218:	358de058 	strcc	lr, [sp, #88]
  3e321c:	2a000091 	bcs	3e3468 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x794>
  3e3220:	e59d0058 	ldr	r0, [sp, #88]
  3e3224:	ebfea44f 	bl	38c368 <_Z11CustomAllocj>
  3e3228:	e58d0054 	str	r0, [sp, #84]
  3e322c:	e3a0302c 	mov	r3, #44	; 0x2c
  3e3230:	e0030793 	mul	r3, r3, r7
  3e3234:	e0907003 	adds	r7, r0, r3
  3e3238:	0a00000b 	beq	3e326c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x598>
  3e323c:	e59d1008 	ldr	r1, [sp, #8]
  3e3240:	e287c010 	add	ip, r7, #16	; 0x10
  3e3244:	e7c01003 	strb	r1, [r0, r3]
  3e3248:	edc78a01 	fsts	s17, [r7, #4]
  3e324c:	ed879a02 	fsts	s18, [r7, #8]
  3e3250:	ed878a03 	fsts	s16, [r7, #12]
  3e3254:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  3e3258:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  3e325c:	e3a03000 	mov	r3, #0	; 0x0
  3e3260:	e587b028 	str	fp, [r7, #40]
  3e3264:	e5873020 	str	r3, [r7, #32]
  3e3268:	e587a024 	str	sl, [r7, #36]
  3e326c:	e59d2014 	ldr	r2, [sp, #20]
  3e3270:	e592a000 	ldr	sl, [r2]
  3e3274:	e15a0006 	cmp	sl, r6
  3e3278:	059d3054 	ldreq	r3, [sp, #84]
  3e327c:	0a000027 	beq	3e3320 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x64c>
  3e3280:	e59dc054 	ldr	ip, [sp, #84]
  3e3284:	e1a0600a 	mov	r6, sl
  3e3288:	e1a07004 	mov	r7, r4
  3e328c:	e35c0000 	cmp	ip, #0	; 0x0
  3e3290:	e2863010 	add	r3, r6, #16	; 0x10
  3e3294:	e28c4010 	add	r4, ip, #16	; 0x10
  3e3298:	0a00000f 	beq	3e32dc <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x608>
  3e329c:	e5d62000 	ldrb	r2, [r6]
  3e32a0:	e5cc2000 	strb	r2, [ip]
  3e32a4:	edd67a01 	flds	s15, [r6, #4]
  3e32a8:	edcc7a01 	fsts	s15, [ip, #4]
  3e32ac:	edd67a02 	flds	s15, [r6, #8]
  3e32b0:	edcc7a02 	fsts	s15, [ip, #8]
  3e32b4:	edd67a03 	flds	s15, [r6, #12]
  3e32b8:	edcc7a03 	fsts	s15, [ip, #12]
  3e32bc:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  3e32c0:	e884000f 	stm	r4, {r0, r1, r2, r3}
  3e32c4:	e5963020 	ldr	r3, [r6, #32]
  3e32c8:	e58c3020 	str	r3, [ip, #32]
  3e32cc:	e5963024 	ldr	r3, [r6, #36]
  3e32d0:	e58c3024 	str	r3, [ip, #36]
  3e32d4:	edd67a0a 	flds	s15, [r6, #40]
  3e32d8:	edcc7a0a 	fsts	s15, [ip, #40]
  3e32dc:	e286602c 	add	r6, r6, #44	; 0x2c
  3e32e0:	e28cc02c 	add	ip, ip, #44	; 0x2c
  3e32e4:	e1590006 	cmp	r9, r6
  3e32e8:	1affffe7 	bne	3e328c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x5b8>
  3e32ec:	e28a302c 	add	r3, sl, #44	; 0x2c
  3e32f0:	e3082ba3 	movw	r2, #35747	; 0x8ba3
  3e32f4:	e0633009 	rsb	r3, r3, r9
  3e32f8:	e3432a2e 	movt	r2, #14894	; 0x3a2e
  3e32fc:	e3a0102c 	mov	r1, #44	; 0x2c
  3e3300:	e59d6054 	ldr	r6, [sp, #84]
  3e3304:	e1a03123 	lsr	r3, r3, #2
  3e3308:	e1a04007 	mov	r4, r7
  3e330c:	e0030392 	mul	r3, r2, r3
  3e3310:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  3e3314:	e0231193 	mla	r3, r3, r1, r1
  3e3318:	e08aa003 	add	sl, sl, r3
  3e331c:	e0863003 	add	r3, r6, r3
  3e3320:	e59d9014 	ldr	r9, [sp, #20]
  3e3324:	e5998004 	ldr	r8, [r9, #4]
  3e3328:	e283902c 	add	r9, r3, #44	; 0x2c
  3e332c:	e158000a 	cmp	r8, sl
  3e3330:	0a000025 	beq	3e33cc <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x6f8>
  3e3334:	e1a0600a 	mov	r6, sl
  3e3338:	e1a0c009 	mov	ip, r9
  3e333c:	e1a07004 	mov	r7, r4
  3e3340:	e35c0000 	cmp	ip, #0	; 0x0
  3e3344:	e2863010 	add	r3, r6, #16	; 0x10
  3e3348:	e28c4010 	add	r4, ip, #16	; 0x10
  3e334c:	0a00000f 	beq	3e3390 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x6bc>
  3e3350:	e5d62000 	ldrb	r2, [r6]
  3e3354:	e5cc2000 	strb	r2, [ip]
  3e3358:	edd67a01 	flds	s15, [r6, #4]
  3e335c:	edcc7a01 	fsts	s15, [ip, #4]
  3e3360:	edd67a02 	flds	s15, [r6, #8]
  3e3364:	edcc7a02 	fsts	s15, [ip, #8]
  3e3368:	edd67a03 	flds	s15, [r6, #12]
  3e336c:	edcc7a03 	fsts	s15, [ip, #12]
  3e3370:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  3e3374:	e884000f 	stm	r4, {r0, r1, r2, r3}
  3e3378:	e5963020 	ldr	r3, [r6, #32]
  3e337c:	e58c3020 	str	r3, [ip, #32]
  3e3380:	e5963024 	ldr	r3, [r6, #36]
  3e3384:	e58c3024 	str	r3, [ip, #36]
  3e3388:	edd67a0a 	flds	s15, [r6, #40]
  3e338c:	edcc7a0a 	fsts	s15, [ip, #40]
  3e3390:	e286602c 	add	r6, r6, #44	; 0x2c
  3e3394:	e28cc02c 	add	ip, ip, #44	; 0x2c
  3e3398:	e1580006 	cmp	r8, r6
  3e339c:	1affffe7 	bne	3e3340 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x66c>
  3e33a0:	e28aa02c 	add	sl, sl, #44	; 0x2c
  3e33a4:	e3082ba3 	movw	r2, #35747	; 0x8ba3
  3e33a8:	e06a3008 	rsb	r3, sl, r8
  3e33ac:	e3432a2e 	movt	r2, #14894	; 0x3a2e
  3e33b0:	e3a0102c 	mov	r1, #44	; 0x2c
  3e33b4:	e1a04007 	mov	r4, r7
  3e33b8:	e1a03123 	lsr	r3, r3, #2
  3e33bc:	e0030392 	mul	r3, r2, r3
  3e33c0:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  3e33c4:	e0231193 	mla	r3, r3, r1, r1
  3e33c8:	e0899003 	add	r9, r9, r3
  3e33cc:	e59db014 	ldr	fp, [sp, #20]
  3e33d0:	e59b0000 	ldr	r0, [fp]
  3e33d4:	e3500000 	cmp	r0, #0	; 0x0
  3e33d8:	0a000001 	beq	3e33e4 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x710>
  3e33dc:	e3a01000 	mov	r1, #0	; 0x0
  3e33e0:	ebfea3e6 	bl	38c380 <_Z10CustomFreePvi>
  3e33e4:	e59dc054 	ldr	ip, [sp, #84]
  3e33e8:	e59d1014 	ldr	r1, [sp, #20]
  3e33ec:	e59d0058 	ldr	r0, [sp, #88]
  3e33f0:	e5819004 	str	r9, [r1, #4]
  3e33f4:	e08c3000 	add	r3, ip, r0
  3e33f8:	e581c000 	str	ip, [r1]
  3e33fc:	e5813008 	str	r3, [r1, #8]
  3e3400:	eaffff54 	b	3e3158 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x484>
  3e3404:	e59dc00c 	ldr	ip, [sp, #12]
  3e3408:	e59db010 	ldr	fp, [sp, #16]
  3e340c:	e79c300b 	ldr	r3, [ip, fp]
  3e3410:	e593200c 	ldr	r2, [r3, #12]
  3e3414:	e593c010 	ldr	ip, [r3, #16]
  3e3418:	e062000c 	rsb	r0, r2, ip
  3e341c:	e3083e39 	movw	r3, #36409	; 0x8e39
  3e3420:	e59d401c 	ldr	r4, [sp, #28]
  3e3424:	e34338e3 	movt	r3, #14563	; 0x38e3
  3e3428:	e1a00140 	asr	r0, r0, #2
  3e342c:	e59d6050 	ldr	r6, [sp, #80]
  3e3430:	e2841001 	add	r1, r4, #1	; 0x1
  3e3434:	e0030093 	mul	r3, r3, r0
  3e3438:	e1a01981 	lsl	r1, r1, #19
  3e343c:	e58d101c 	str	r1, [sp, #28]
  3e3440:	e2866001 	add	r6, r6, #1	; 0x1
  3e3444:	e59d901c 	ldr	r9, [sp, #28]
  3e3448:	e1a01006 	mov	r1, r6
  3e344c:	e1530006 	cmp	r3, r6
  3e3450:	e58d6050 	str	r6, [sp, #80]
  3e3454:	e1a099a9 	lsr	r9, r9, #19
  3e3458:	e58d901c 	str	r9, [sp, #28]
  3e345c:	9a00000d 	bls	3e3498 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x7c4>
  3e3460:	e1a03002 	mov	r3, r2
  3e3464:	eafffe4f 	b	3e2da8 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xd4>
  3e3468:	e307345d 	movw	r3, #29789	; 0x745d
  3e346c:	e34035d1 	movt	r3, #1489	; 0x5d1
  3e3470:	e1520003 	cmp	r2, r3
  3e3474:	21a02003 	movcs	r2, r3
  3e3478:	e3a0302c 	mov	r3, #44	; 0x2c
  3e347c:	e3520000 	cmp	r2, #0	; 0x0
  3e3480:	058d2054 	streq	r2, [sp, #84]
  3e3484:	e0030293 	mul	r3, r3, r2
  3e3488:	01a00002 	moveq	r0, r2
  3e348c:	e58d3058 	str	r3, [sp, #88]
  3e3490:	0affff65 	beq	3e322c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x558>
  3e3494:	eaffff61 	b	3e3220 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x54c>
  3e3498:	e59db060 	ldr	fp, [sp, #96]
  3e349c:	e28bb001 	add	fp, fp, #1	; 0x1
  3e34a0:	e58db060 	str	fp, [sp, #96]
  3e34a4:	eafffe25 	b	3e2d40 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x6c>
  3e34a8:	e59d900c 	ldr	r9, [sp, #12]
  3e34ac:	e59d6010 	ldr	r6, [sp, #16]
  3e34b0:	e7993006 	ldr	r3, [r9, r6]
  3e34b4:	e593200c 	ldr	r2, [r3, #12]
  3e34b8:	e593c010 	ldr	ip, [r3, #16]
  3e34bc:	eaffffd5 	b	3e3418 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x744>
  3e34c0:	e3500005 	cmp	r0, #5	; 0x5
  3e34c4:	0a000004 	beq	3e34dc <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x808>
  3e34c8:	e3500001 	cmp	r0, #1	; 0x1
  3e34cc:	0a000007 	beq	3e34f0 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x81c>
  3e34d0:	e28dd0ec 	add	sp, sp, #236	; 0xec
  3e34d4:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  3e34d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e34dc:	e51f3308 	ldr	r3, [pc, #-776]	; 3e31dc <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x508>
  3e34e0:	e3a09002 	mov	r9, #2	; 0x2
  3e34e4:	e58d905c 	str	r9, [sp, #92]
  3e34e8:	e08f3003 	add	r3, pc, r3
  3e34ec:	eafffe06 	b	3e2d0c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x38>
  3e34f0:	e3510001 	cmp	r1, #1	; 0x1
  3e34f4:	9a000006 	bls	3e3514 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x840>
  3e34f8:	e3510002 	cmp	r1, #2	; 0x2
  3e34fc:	13a03000 	movne	r3, #0	; 0x0
  3e3500:	158d305c 	strne	r3, [sp, #92]
  3e3504:	051f332c 	ldreq	r3, [pc, #-812]	; 3e31e0 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x50c>
  3e3508:	058d005c 	streq	r0, [sp, #92]
  3e350c:	008f3003 	addeq	r3, pc, r3
  3e3510:	eafffdfd 	b	3e2d0c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x38>
  3e3514:	e51f3338 	ldr	r3, [pc, #-824]	; 3e31e4 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x510>
  3e3518:	e58d005c 	str	r0, [sp, #92]
  3e351c:	e08f3003 	add	r3, pc, r3
  3e3520:	eafffdf9 	b	3e2d0c <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x38>
