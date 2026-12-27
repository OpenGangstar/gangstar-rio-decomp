/* _ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_
 * PhysicAttributes::IntersectSegmentWithHeightMap(PhysicInfo&, glitch::core::plane3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13890
 * Address: 0x003e1f08  Size: 0x5e4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 13890
 * Status: analysis listing
 */

003e1f08 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>:
  3e1f08:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e1f0c:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  3e1f10:	ed919a01 	flds	s18, [r1, #4]
  3e1f14:	edd18a02 	flds	s17, [r1, #8]
  3e1f18:	edd19a04 	flds	s19, [r1, #16]
  3e1f1c:	ed91aa05 	flds	s20, [r1, #20]
  3e1f20:	ee396ac9 	fsubs	s12, s19, s18
  3e1f24:	e59f5408 	ldr	r5, [pc, #1032]	; 3e2334 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x42c>
  3e1f28:	e59f9408 	ldr	r9, [pc, #1032]	; 3e2338 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x430>
  3e1f2c:	e1a07003 	mov	r7, r3
  3e1f30:	e1d1a0b2 	ldrh	sl, [r1, #2]
  3e1f34:	e08f5005 	add	r5, pc, r5
  3e1f38:	e24dd0c4 	sub	sp, sp, #196	; 0xc4
  3e1f3c:	edd16a03 	flds	s13, [r1, #12]
  3e1f40:	e7953009 	ldr	r3, [r5, r9]
  3e1f44:	ed917a06 	flds	s14, [r1, #24]
  3e1f48:	e1a0a1aa 	lsr	sl, sl, #3
  3e1f4c:	ed91ca07 	flds	s24, [r1, #28]
  3e1f50:	edd1ba08 	flds	s23, [r1, #32]
  3e1f54:	ed914a09 	flds	s8, [r1, #36]
  3e1f58:	e593800c 	ldr	r8, [r3, #12]
  3e1f5c:	e08aa18a 	add	sl, sl, sl, lsl #3
  3e1f60:	e5d1c002 	ldrb	ip, [r1, #2]
  3e1f64:	edd7aa00 	flds	s21, [r7]
  3e1f68:	ed97ba01 	flds	s22, [r7, #4]
  3e1f6c:	e088a10a 	add	sl, r8, sl, lsl #2
  3e1f70:	ee7a7a68 	fsubs	s15, s20, s17
  3e1f74:	e59d8128 	ldr	r8, [sp, #296]
  3e1f78:	e1a04001 	mov	r4, r1
  3e1f7c:	e1d110b0 	ldrh	r1, [r1]
  3e1f80:	ed8d6a2a 	fsts	s12, [sp, #168]
  3e1f84:	edd8ca00 	flds	s25, [r8]
  3e1f88:	ed98da01 	flds	s26, [r8, #4]
  3e1f8c:	e20cc007 	and	ip, ip, #7	; 0x7
  3e1f90:	e1a06002 	mov	r6, r2
  3e1f94:	e1a0b000 	mov	fp, r0
  3e1f98:	e1a0228c 	lsl	r2, ip, #5
  3e1f9c:	e1a010a1 	lsr	r1, r1, #1
  3e1fa0:	e593302c 	ldr	r3, [r3, #44]
  3e1fa4:	eddf3adf 	flds	s7, [pc, #892]
  3e1fa8:	e042c10c 	sub	ip, r2, ip, lsl #2
  3e1fac:	e59f2388 	ldr	r2, [pc, #904]	; 3e233c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x434>
  3e1fb0:	edcd7a2b 	fsts	s15, [sp, #172]
  3e1fb4:	ee376a66 	fsubs	s12, s14, s13
  3e1fb8:	e7952002 	ldr	r2, [r5, r2]
  3e1fbc:	e1d220b0 	ldrh	r2, [r2]
  3e1fc0:	ee7c7a69 	fsubs	s15, s24, s19
  3e1fc4:	ed8d6a2c 	fsts	s12, [sp, #176]
  3e1fc8:	edcd7a27 	fsts	s15, [sp, #156]
  3e1fcc:	ee3b6aca 	fsubs	s12, s23, s20
  3e1fd0:	ee747a47 	fsubs	s15, s8, s14
  3e1fd4:	ed8d6a28 	fsts	s12, [sp, #160]
  3e1fd8:	edcd7a29 	fsts	s15, [sp, #164]
  3e1fdc:	e59a0008 	ldr	r0, [sl, #8]
  3e1fe0:	e790000c 	ldr	r0, [r0, ip]
  3e1fe4:	e0801281 	add	r1, r0, r1, lsl #5
  3e1fe8:	e5911014 	ldr	r1, [r1, #20]
  3e1fec:	e1a01081 	lsl	r1, r1, #1
  3e1ff0:	e19300b1 	ldrh	r0, [r3, r1]
  3e1ff4:	e7cf0312 	bfi	r0, r2, #6, #10
  3e1ff8:	e18300b1 	strh	r0, [r3, r1]
  3e1ffc:	edd64a01 	flds	s9, [r6, #4]
  3e2000:	ee687aa4 	fmuls	s15, s17, s9
  3e2004:	ed965a00 	flds	s10, [r6]
  3e2008:	edd65a02 	flds	s11, [r6, #8]
  3e200c:	ed966a03 	flds	s12, [r6, #12]
  3e2010:	ee497a05 	fmacs	s15, s18, s10
  3e2014:	ee467aa5 	fmacs	s15, s13, s11
  3e2018:	ee777a86 	fadds	s15, s15, s12
  3e201c:	eef47ae3 	fcmpes	s15, s7
  3e2020:	eef1fa10 	fmstat
  3e2024:	4a000003 	bmi	3e2038 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x130>
  3e2028:	eddf3abf 	flds	s7, [pc, #764]
  3e202c:	eef47ae3 	fcmpes	s15, s7
  3e2030:	eef1fa10 	fmstat
  3e2034:	ca00005a 	bgt	3e21a4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x29c>
  3e2038:	ee6a7a24 	fmuls	s15, s20, s9
  3e203c:	eddf3ab9 	flds	s7, [pc, #740]
  3e2040:	ee497a85 	fmacs	s15, s19, s10
  3e2044:	ee477a25 	fmacs	s15, s14, s11
  3e2048:	ee767a27 	fadds	s15, s12, s15
  3e204c:	eef47ae3 	fcmpes	s15, s7
  3e2050:	eef1fa10 	fmstat
  3e2054:	4a000003 	bmi	3e2068 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x160>
  3e2058:	eddf3ab3 	flds	s7, [pc, #716]
  3e205c:	eef47ae3 	fcmpes	s15, s7
  3e2060:	eef1fa10 	fmstat
  3e2064:	ca00004e 	bgt	3e21a4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x29c>
  3e2068:	ee6b7aa4 	fmuls	s15, s23, s9
  3e206c:	ee4c7a05 	fmacs	s15, s24, s10
  3e2070:	ee447a25 	fmacs	s15, s8, s11
  3e2074:	ee366a27 	fadds	s12, s12, s15
  3e2078:	eddf7aaa 	flds	s15, [pc, #680]
  3e207c:	eeb46ae7 	fcmpes	s12, s15
  3e2080:	eef1fa10 	fmstat
  3e2084:	4a000003 	bmi	3e2098 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x190>
  3e2088:	eddf7aa7 	flds	s15, [pc, #668]
  3e208c:	eeb46ae7 	fcmpes	s12, s15
  3e2090:	eef1fa10 	fmstat
  3e2094:	ca000042 	bgt	3e21a4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x29c>
  3e2098:	ee3c7ac9 	fsubs	s14, s25, s18
  3e209c:	eddd7a2b 	flds	s15, [sp, #172]
  3e20a0:	ee677a27 	fmuls	s15, s14, s15
  3e20a4:	ed9d7a2a 	flds	s14, [sp, #168]
  3e20a8:	ee7d6a68 	fsubs	s13, s26, s17
  3e20ac:	ee567a87 	fmscs	s15, s13, s14
  3e20b0:	eef57ac0 	fcmpezs	s15
  3e20b4:	ee7cdaea 	fsubs	s27, s25, s21
  3e20b8:	eef1fa10 	fmstat
  3e20bc:	ee3d8a4b 	fsubs	s16, s26, s22
  3e20c0:	ee39fa6a 	fsubs	s30, s18, s21
  3e20c4:	ee78facb 	fsubs	s31, s17, s22
  3e20c8:	ee39eaea 	fsubs	s28, s19, s21
  3e20cc:	ee7aea4b 	fsubs	s29, s20, s22
  3e20d0:	5a00009a 	bpl	3e2340 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x438>
  3e20d4:	ee287a0f 	fmuls	s14, s16, s30
  3e20d8:	ee687a0e 	fmuls	s15, s16, s28
  3e20dc:	ee1d7aaf 	fmscs	s14, s27, s31
  3e20e0:	ee5d7aae 	fmscs	s15, s27, s29
  3e20e4:	ee677a27 	fmuls	s15, s14, s15
  3e20e8:	eef57ac0 	fcmpezs	s15
  3e20ec:	eef1fa10 	fmstat
  3e20f0:	5a000092 	bpl	3e2340 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x438>
  3e20f4:	e7951009 	ldr	r1, [r5, r9]
  3e20f8:	e28dc0c0 	add	ip, sp, #192	; 0xc0
  3e20fc:	e1d430b2 	ldrh	r3, [r4, #2]
  3e2100:	e1a0000b 	mov	r0, fp
  3e2104:	e5d4e002 	ldrb	lr, [r4, #2]
  3e2108:	e1a02004 	mov	r2, r4
  3e210c:	e591100c 	ldr	r1, [r1, #12]
  3e2110:	e1d4a0b0 	ldrh	sl, [r4]
  3e2114:	e1a031a3 	lsr	r3, r3, #3
  3e2118:	e58d1028 	str	r1, [sp, #40]
  3e211c:	e0833183 	add	r3, r3, r3, lsl #3
  3e2120:	e20e1007 	and	r1, lr, #7	; 0x7
  3e2124:	e58d301c 	str	r3, [sp, #28]
  3e2128:	e1a0a0aa 	lsr	sl, sl, #1
  3e212c:	e58da02c 	str	sl, [sp, #44]
  3e2130:	e59da01c 	ldr	sl, [sp, #28]
  3e2134:	e1a0e281 	lsl	lr, r1, #5
  3e2138:	e58de014 	str	lr, [sp, #20]
  3e213c:	e1a03006 	mov	r3, r6
  3e2140:	e59de028 	ldr	lr, [sp, #40]
  3e2144:	e08ee10a 	add	lr, lr, sl, lsl #2
  3e2148:	e59da014 	ldr	sl, [sp, #20]
  3e214c:	e58de028 	str	lr, [sp, #40]
  3e2150:	e04ae101 	sub	lr, sl, r1, lsl #2
  3e2154:	e59da028 	ldr	sl, [sp, #40]
  3e2158:	e59a1008 	ldr	r1, [sl, #8]
  3e215c:	e791100e 	ldr	r1, [r1, lr]
  3e2160:	e59de02c 	ldr	lr, [sp, #44]
  3e2164:	e791128e 	ldr	r1, [r1, lr, lsl #5]
  3e2168:	e88d0180 	stm	sp, {r7, r8}
  3e216c:	e52c1004 	str	r1, [ip, #-4]!
  3e2170:	e1a0100c 	mov	r1, ip
  3e2174:	e59da12c 	ldr	sl, [sp, #300]
  3e2178:	e59dc130 	ldr	ip, [sp, #304]
  3e217c:	e58da008 	str	sl, [sp, #8]
  3e2180:	e58dc00c 	str	ip, [sp, #12]
  3e2184:	ebfffe02 	bl	3e1994 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_>
  3e2188:	e3500002 	cmp	r0, #2	; 0x2
  3e218c:	0a00006b 	beq	3e2340 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x438>
  3e2190:	e2500000 	subs	r0, r0, #0	; 0x0
  3e2194:	13a00001 	movne	r0, #1	; 0x1
  3e2198:	e28dd0c4 	add	sp, sp, #196	; 0xc4
  3e219c:	ecbd8b10 	vldmia	sp!, {d8-d15}
  3e21a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e21a4:	ed973a00 	flds	s6, [r7]
  3e21a8:	edd73a01 	flds	s7, [r7, #4]
  3e21ac:	edd75a02 	flds	s11, [r7, #8]
  3e21b0:	edd84a00 	flds	s9, [r8]
  3e21b4:	ed985a01 	flds	s10, [r8, #4]
  3e21b8:	ed986a02 	flds	s12, [r8, #8]
  3e21bc:	ee742ac3 	fsubs	s5, s9, s6
  3e21c0:	ed8d7a11 	fsts	s14, [sp, #68]
  3e21c4:	edcd5a17 	fsts	s11, [sp, #92]
  3e21c8:	e28dc054 	add	ip, sp, #84	; 0x54
  3e21cc:	e28d0090 	add	r0, sp, #144	; 0x90
  3e21d0:	e58d0028 	str	r0, [sp, #40]
  3e21d4:	e1a0100c 	mov	r1, ip
  3e21d8:	e28d0030 	add	r0, sp, #48	; 0x30
  3e21dc:	e28d206c 	add	r2, sp, #108	; 0x6c
  3e21e0:	e59d3028 	ldr	r3, [sp, #40]
  3e21e4:	eddf7a51 	flds	s15, [pc, #324]
  3e21e8:	e58dc024 	str	ip, [sp, #36]
  3e21ec:	edcd6a0e 	fsts	s13, [sp, #56]
  3e21f0:	ed8d4a14 	fsts	s8, [sp, #80]
  3e21f4:	edcd7a26 	fsts	s15, [sp, #152]
  3e21f8:	ed8d9a0c 	fsts	s18, [sp, #48]
  3e21fc:	edcd8a0d 	fsts	s17, [sp, #52]
  3e2200:	edcd9a0f 	fsts	s19, [sp, #60]
  3e2204:	ed8daa10 	fsts	s20, [sp, #64]
  3e2208:	ed8dca12 	fsts	s24, [sp, #72]
  3e220c:	ee357a63 	fsubs	s14, s10, s7
  3e2210:	edcd2a1b 	fsts	s5, [sp, #108]
  3e2214:	edcdba13 	fsts	s23, [sp, #76]
  3e2218:	ed8d3a15 	fsts	s6, [sp, #84]
  3e221c:	edcd3a16 	fsts	s7, [sp, #88]
  3e2220:	edcd4a18 	fsts	s9, [sp, #96]
  3e2224:	ed8d5a19 	fsts	s10, [sp, #100]
  3e2228:	ed8d6a1a 	fsts	s12, [sp, #104]
  3e222c:	edcd7a24 	fsts	s15, [sp, #144]
  3e2230:	edcd7a25 	fsts	s15, [sp, #148]
  3e2234:	ee765a65 	fsubs	s11, s12, s11
  3e2238:	ed8d7a1c 	fsts	s14, [sp, #112]
  3e223c:	edcd5a1d 	fsts	s11, [sp, #116]
  3e2240:	eb005572 	bl	3f7810 <_ZNK6glitch4core10triangle3dIfE23getIntersectionWithLineERKNS0_8vector3dIfEES6_RS4_>
  3e2244:	e59dc024 	ldr	ip, [sp, #36]
  3e2248:	e3500000 	cmp	r0, #0	; 0x0
  3e224c:	0affff91 	beq	3e2098 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x190>
  3e2250:	e28ca00c 	add	sl, ip, #12	; 0xc
  3e2254:	e1a0200c 	mov	r2, ip
  3e2258:	e28d0078 	add	r0, sp, #120	; 0x78
  3e225c:	e1a0100a 	mov	r1, sl
  3e2260:	eb004982 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e2264:	eddd6a1f 	flds	s13, [sp, #124]
  3e2268:	ee268aa6 	fmuls	s16, s13, s13
  3e226c:	ed9d7a1e 	flds	s14, [sp, #120]
  3e2270:	e59dc024 	ldr	ip, [sp, #36]
  3e2274:	eddd7a20 	flds	s15, [sp, #128]
  3e2278:	e59d0028 	ldr	r0, [sp, #40]
  3e227c:	e1a0100c 	mov	r1, ip
  3e2280:	ee078a07 	fmacs	s16, s14, s14
  3e2284:	ee078aa7 	fmacs	s16, s15, s15
  3e2288:	eb004ad0 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3e228c:	ee070a90 	fmsr	s15, r0
  3e2290:	eeb48a67 	fcmps	s16, s15
  3e2294:	eef1fa10 	fmstat
  3e2298:	baffff7e 	blt	3e2098 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x190>
  3e229c:	e59d0028 	ldr	r0, [sp, #40]
  3e22a0:	e1a0100a 	mov	r1, sl
  3e22a4:	eb004ac9 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3e22a8:	ee070a90 	fmsr	s15, r0
  3e22ac:	eeb48a67 	fcmps	s16, s15
  3e22b0:	eef1fa10 	fmstat
  3e22b4:	baffff77 	blt	3e2098 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x190>
  3e22b8:	e59d0130 	ldr	r0, [sp, #304]
  3e22bc:	e3500000 	cmp	r0, #0	; 0x0
  3e22c0:	0a00000d 	beq	3e22fc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x3f4>
  3e22c4:	e28d4084 	add	r4, sp, #132	; 0x84
  3e22c8:	e28d10a8 	add	r1, sp, #168	; 0xa8
  3e22cc:	e28d209c 	add	r2, sp, #156	; 0x9c
  3e22d0:	e1a00004 	mov	r0, r4
  3e22d4:	eb00491f 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e22d8:	e1a00004 	mov	r0, r4
  3e22dc:	eb00493d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3e22e0:	e59d3130 	ldr	r3, [sp, #304]
  3e22e4:	edd07a00 	flds	s15, [r0]
  3e22e8:	edc37a00 	fsts	s15, [r3]
  3e22ec:	edd07a01 	flds	s15, [r0, #4]
  3e22f0:	edc37a01 	fsts	s15, [r3, #4]
  3e22f4:	edd07a02 	flds	s15, [r0, #8]
  3e22f8:	edc37a02 	fsts	s15, [r3, #8]
  3e22fc:	e59da12c 	ldr	sl, [sp, #300]
  3e2300:	e3a00001 	mov	r0, #1	; 0x1
  3e2304:	e35a0000 	cmp	sl, #0	; 0x0
  3e2308:	1ddd7a24 	fldsne	s15, [sp, #144]
  3e230c:	11a0b00a 	movne	fp, sl
  3e2310:	1dcb7a00 	fstsne	s15, [fp]
  3e2314:	1ddd7a25 	fldsne	s15, [sp, #148]
  3e2318:	1dcb7a01 	fstsne	s15, [fp, #4]
  3e231c:	1ddd7a26 	fldsne	s15, [sp, #152]
  3e2320:	1dcb7a02 	fstsne	s15, [fp, #8]
  3e2324:	eaffff9b 	b	3e2198 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x290>
  3e2328:	b58637bd 	.word	0xb58637bd
  3e232c:	358637bd 	.word	0x358637bd
  3e2330:	00000000 	.word	0x00000000
  3e2334:	00aa3570 	.word	0x00aa3570
  3e2338:	00004680 	.word	0x00004680
  3e233c:	000037ec 	.word	0x000037ec
  3e2340:	ee7c9ae9 	fsubs	s19, s25, s19
  3e2344:	eddd7a28 	flds	s15, [sp, #160]
  3e2348:	ed9d7a27 	flds	s14, [sp, #156]
  3e234c:	ee697aa7 	fmuls	s15, s19, s15
  3e2350:	ee3daa4a 	fsubs	s20, s26, s20
  3e2354:	ee5a7a07 	fmscs	s15, s20, s14
  3e2358:	eef57ac0 	fcmpezs	s15
  3e235c:	ee7caa6a 	fsubs	s21, s24, s21
  3e2360:	eef1fa10 	fmstat
  3e2364:	ee3bbacb 	fsubs	s22, s23, s22
  3e2368:	5a00002f 	bpl	3e242c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x524>
  3e236c:	ee287a0e 	fmuls	s14, s16, s28
  3e2370:	ee687a2a 	fmuls	s15, s16, s21
  3e2374:	ee1d7aae 	fmscs	s14, s27, s29
  3e2378:	ee5d7a8b 	fmscs	s15, s27, s22
  3e237c:	ee677a27 	fmuls	s15, s14, s15
  3e2380:	eef57ac0 	fcmpezs	s15
  3e2384:	eef1fa10 	fmstat
  3e2388:	5a000027 	bpl	3e242c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x524>
  3e238c:	e7951009 	ldr	r1, [r5, r9]
  3e2390:	e28dc0c0 	add	ip, sp, #192	; 0xc0
  3e2394:	e1d430b2 	ldrh	r3, [r4, #2]
  3e2398:	e1a0000b 	mov	r0, fp
  3e239c:	e5d4e002 	ldrb	lr, [r4, #2]
  3e23a0:	e1a02004 	mov	r2, r4
  3e23a4:	e591100c 	ldr	r1, [r1, #12]
  3e23a8:	e1d4a0b0 	ldrh	sl, [r4]
  3e23ac:	e1a031a3 	lsr	r3, r3, #3
  3e23b0:	e58d1028 	str	r1, [sp, #40]
  3e23b4:	e0833183 	add	r3, r3, r3, lsl #3
  3e23b8:	e20e1007 	and	r1, lr, #7	; 0x7
  3e23bc:	e58d301c 	str	r3, [sp, #28]
  3e23c0:	e1a0a0aa 	lsr	sl, sl, #1
  3e23c4:	e58da02c 	str	sl, [sp, #44]
  3e23c8:	e59da01c 	ldr	sl, [sp, #28]
  3e23cc:	e1a0e281 	lsl	lr, r1, #5
  3e23d0:	e58de014 	str	lr, [sp, #20]
  3e23d4:	e1a03006 	mov	r3, r6
  3e23d8:	e59de028 	ldr	lr, [sp, #40]
  3e23dc:	e08ee10a 	add	lr, lr, sl, lsl #2
  3e23e0:	e59da014 	ldr	sl, [sp, #20]
  3e23e4:	e58de028 	str	lr, [sp, #40]
  3e23e8:	e04ae101 	sub	lr, sl, r1, lsl #2
  3e23ec:	e59da028 	ldr	sl, [sp, #40]
  3e23f0:	e59a1008 	ldr	r1, [sl, #8]
  3e23f4:	e791100e 	ldr	r1, [r1, lr]
  3e23f8:	e59de02c 	ldr	lr, [sp, #44]
  3e23fc:	e081128e 	add	r1, r1, lr, lsl #5
  3e2400:	e5911004 	ldr	r1, [r1, #4]
  3e2404:	e88d0180 	stm	sp, {r7, r8}
  3e2408:	e52c1008 	str	r1, [ip, #-8]!
  3e240c:	e1a0100c 	mov	r1, ip
  3e2410:	e59da12c 	ldr	sl, [sp, #300]
  3e2414:	e59dc130 	ldr	ip, [sp, #304]
  3e2418:	e58da008 	str	sl, [sp, #8]
  3e241c:	e58dc00c 	str	ip, [sp, #12]
  3e2420:	ebfffd5b 	bl	3e1994 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_>
  3e2424:	e3500002 	cmp	r0, #2	; 0x2
  3e2428:	1affff58 	bne	3e2190 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x288>
  3e242c:	ee788aeb 	fsubs	s17, s17, s23
  3e2430:	ee7ccacc 	fsubs	s25, s25, s24
  3e2434:	ee6c7aa8 	fmuls	s15, s25, s17
  3e2438:	ee7dba6b 	fsubs	s23, s26, s23
  3e243c:	ee399a4c 	fsubs	s18, s18, s24
  3e2440:	ee5b7a89 	fmscs	s15, s23, s18
  3e2444:	eef57ac0 	fcmpezs	s15
  3e2448:	eef1fa10 	fmstat
  3e244c:	5a000024 	bpl	3e24e4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5dc>
  3e2450:	ee687a0f 	fmuls	s15, s16, s30
  3e2454:	ee287a2a 	fmuls	s14, s16, s21
  3e2458:	ee5d7aaf 	fmscs	s15, s27, s31
  3e245c:	ee1d7a8b 	fmscs	s14, s27, s22
  3e2460:	ee677a27 	fmuls	s15, s14, s15
  3e2464:	eef57ac0 	fcmpezs	s15
  3e2468:	eef1fa10 	fmstat
  3e246c:	5a00001c 	bpl	3e24e4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5dc>
  3e2470:	e1d4e0b2 	ldrh	lr, [r4, #2]
  3e2474:	e1a02004 	mov	r2, r4
  3e2478:	e7953009 	ldr	r3, [r5, r9]
  3e247c:	e28d10c0 	add	r1, sp, #192	; 0xc0
  3e2480:	e5d4c002 	ldrb	ip, [r4, #2]
  3e2484:	e1a0000b 	mov	r0, fp
  3e2488:	e1a0e1ae 	lsr	lr, lr, #3
  3e248c:	e1d450b0 	ldrh	r5, [r4]
  3e2490:	e593a00c 	ldr	sl, [r3, #12]
  3e2494:	e20cc007 	and	ip, ip, #7	; 0x7
  3e2498:	e08ee18e 	add	lr, lr, lr, lsl #3
  3e249c:	e1a03006 	mov	r3, r6
  3e24a0:	e1a0428c 	lsl	r4, ip, #5
  3e24a4:	e1a050a5 	lsr	r5, r5, #1
  3e24a8:	e08ae10e 	add	lr, sl, lr, lsl #2
  3e24ac:	e044c10c 	sub	ip, r4, ip, lsl #2
  3e24b0:	e59ee008 	ldr	lr, [lr, #8]
  3e24b4:	e79ec00c 	ldr	ip, [lr, ip]
  3e24b8:	e08c5285 	add	r5, ip, r5, lsl #5
  3e24bc:	e595c008 	ldr	ip, [r5, #8]
  3e24c0:	e88d0180 	stm	sp, {r7, r8}
  3e24c4:	e521c00c 	str	ip, [r1, #-12]!
  3e24c8:	e59de12c 	ldr	lr, [sp, #300]
  3e24cc:	e59da130 	ldr	sl, [sp, #304]
  3e24d0:	e58de008 	str	lr, [sp, #8]
  3e24d4:	e58da00c 	str	sl, [sp, #12]
  3e24d8:	ebfffd2d 	bl	3e1994 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_>
  3e24dc:	e3500002 	cmp	r0, #2	; 0x2
  3e24e0:	1affff2a 	bne	3e2190 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x288>
  3e24e4:	e3a00000 	mov	r0, #0	; 0x0
  3e24e8:	eaffff2a 	b	3e2198 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x290>
