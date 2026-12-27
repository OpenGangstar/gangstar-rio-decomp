/* _ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE
 * GS3DStuff::drawCircle(glitch::core::vector3d<float> const&, float, unsigned int, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23792
 * Address: 0x003b2f3c  Size: 0x344
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 23792
 * Status: analysis listing
 */

003b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>:
  3b2f3c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b2f40:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3b2f44:	e24dd0ec 	sub	sp, sp, #236	; 0xec
  3b2f48:	ee0a1a90 	fmsr	s21, r1
  3b2f4c:	e1a04000 	mov	r4, r0
  3b2f50:	ee082a10 	fmsr	s16, r2
  3b2f54:	e1a05003 	mov	r5, r3
  3b2f58:	ebff799a 	bl	3915c8 <_Z14GetVideoDriverv>
  3b2f5c:	eddf7ac4 	flds	s15, [pc, #784]
  3b2f60:	eeb0aa67 	fcpys	s20, s15
  3b2f64:	ed949a01 	flds	s18, [r4, #4]
  3b2f68:	ed9f7ac2 	flds	s14, [pc, #776]
  3b2f6c:	edd49a00 	flds	s19, [r4]
  3b2f70:	e28d30b8 	add	r3, sp, #184	; 0xb8
  3b2f74:	e58d3008 	str	r3, [sp, #8]
  3b2f78:	e28d3058 	add	r3, sp, #88	; 0x58
  3b2f7c:	ee6a7aa7 	fmuls	s15, s21, s15
  3b2f80:	e58d3010 	str	r3, [sp, #16]
  3b2f84:	e28d30ac 	add	r3, sp, #172	; 0xac
  3b2f88:	e58d3000 	str	r3, [sp]
  3b2f8c:	e28d304c 	add	r3, sp, #76	; 0x4c
  3b2f90:	e58d3004 	str	r3, [sp, #4]
  3b2f94:	e28d30a0 	add	r3, sp, #160	; 0xa0
  3b2f98:	e58d3020 	str	r3, [sp, #32]
  3b2f9c:	e28d3040 	add	r3, sp, #64	; 0x40
  3b2fa0:	e58d3024 	str	r3, [sp, #36]
  3b2fa4:	e28d3094 	add	r3, sp, #148	; 0x94
  3b2fa8:	e58d3018 	str	r3, [sp, #24]
  3b2fac:	e28d3034 	add	r3, sp, #52	; 0x34
  3b2fb0:	e58d301c 	str	r3, [sp, #28]
  3b2fb4:	e28d3088 	add	r3, sp, #136	; 0x88
  3b2fb8:	e58d300c 	str	r3, [sp, #12]
  3b2fbc:	e28d3028 	add	r3, sp, #40	; 0x28
  3b2fc0:	e58d3014 	str	r3, [sp, #20]
  3b2fc4:	edd48a02 	flds	s17, [r4, #8]
  3b2fc8:	e28da0dc 	add	sl, sp, #220	; 0xdc
  3b2fcc:	edcd8a39 	fsts	s17, [sp, #228]
  3b2fd0:	edcd8a36 	fsts	s17, [sp, #216]
  3b2fd4:	edcd8a33 	fsts	s17, [sp, #204]
  3b2fd8:	edcd8a30 	fsts	s17, [sp, #192]
  3b2fdc:	eeb88a48 	fuitos	s16, s16
  3b2fe0:	edcd8a2d 	fsts	s17, [sp, #180]
  3b2fe4:	edcd8a2a 	fsts	s17, [sp, #168]
  3b2fe8:	edcd8a27 	fsts	s17, [sp, #156]
  3b2fec:	edcd8a24 	fsts	s17, [sp, #144]
  3b2ff0:	e28d807c 	add	r8, sp, #124	; 0x7c
  3b2ff4:	e28d70d0 	add	r7, sp, #208	; 0xd0
  3b2ff8:	e28d6070 	add	r6, sp, #112	; 0x70
  3b2ffc:	e28d90c4 	add	r9, sp, #196	; 0xc4
  3b3000:	e28db064 	add	fp, sp, #100	; 0x64
  3b3004:	eddfba9c 	flds	s23, [pc, #624]
  3b3008:	ee87ba08 	fdivs	s22, s14, s16
  3b300c:	ee397a67 	fsubs	s14, s18, s15
  3b3010:	ed8d7a26 	fsts	s14, [sp, #152]
  3b3014:	ed8d7a29 	fsts	s14, [sp, #164]
  3b3018:	ee397aa7 	fadds	s14, s19, s15
  3b301c:	ee7a6a89 	fadds	s13, s21, s18
  3b3020:	ed8d7a31 	fsts	s14, [sp, #196]
  3b3024:	ed8d7a37 	fsts	s14, [sp, #220]
  3b3028:	ee397ae7 	fsubs	s14, s19, s15
  3b302c:	edcd6a2f 	fsts	s13, [sp, #188]
  3b3030:	edcd6a38 	fsts	s13, [sp, #224]
  3b3034:	ee777a89 	fadds	s15, s15, s18
  3b3038:	ed8d7a2e 	fsts	s14, [sp, #184]
  3b303c:	ed8d7a34 	fsts	s14, [sp, #208]
  3b3040:	ee796a6a 	fsubs	s13, s18, s21
  3b3044:	edcd7a23 	fsts	s15, [sp, #140]
  3b3048:	edcd7a2c 	fsts	s15, [sp, #176]
  3b304c:	ee3a7aa9 	fadds	s14, s21, s19
  3b3050:	edcd6a32 	fsts	s13, [sp, #200]
  3b3054:	edcd6a35 	fsts	s13, [sp, #212]
  3b3058:	ee797aea 	fsubs	s15, s19, s21
  3b305c:	ed8d7a25 	fsts	s14, [sp, #148]
  3b3060:	ed8d7a2b 	fsts	s14, [sp, #172]
  3b3064:	edcd7a22 	fsts	s15, [sp, #136]
  3b3068:	edcd7a28 	fsts	s15, [sp, #160]
  3b306c:	ea00000e 	b	3b30ac <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x170>
  3b3070:	ed8d2a2b 	fsts	s4, [sp, #172]
  3b3074:	ed949a01 	flds	s18, [r4, #4]
  3b3078:	edcd2a2c 	fsts	s5, [sp, #176]
  3b307c:	edd48a02 	flds	s17, [r4, #8]
  3b3080:	ed8d3a2d 	fsts	s6, [sp, #180]
  3b3084:	edd49a00 	flds	s19, [r4]
  3b3088:	edcd3a28 	fsts	s7, [sp, #160]
  3b308c:	ed8d4a29 	fsts	s8, [sp, #164]
  3b3090:	edcd4a2a 	fsts	s9, [sp, #168]
  3b3094:	ed8d5a25 	fsts	s10, [sp, #148]
  3b3098:	edcd5a26 	fsts	s11, [sp, #152]
  3b309c:	ed8d6a27 	fsts	s12, [sp, #156]
  3b30a0:	edcd6a22 	fsts	s13, [sp, #136]
  3b30a4:	ed8d7a23 	fsts	s14, [sp, #140]
  3b30a8:	edcd7a24 	fsts	s15, [sp, #144]
  3b30ac:	ee3aaa0b 	fadds	s20, s20, s22
  3b30b0:	ee1a0a10 	fmrs	r0, s20
  3b30b4:	ebfef863 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  3b30b8:	ee080a10 	fmsr	s16, r0
  3b30bc:	ee1a0a10 	fmrs	r0, s20
  3b30c0:	ebfef773 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  3b30c4:	ee287a2a 	fmuls	s14, s16, s21
  3b30c8:	e5952000 	ldr	r2, [r5]
  3b30cc:	e1a01008 	mov	r1, r8
  3b30d0:	edcd8a0c 	fsts	s17, [sp, #48]
  3b30d4:	edcd8a21 	fsts	s17, [sp, #132]
  3b30d8:	edcd8a1e 	fsts	s17, [sp, #120]
  3b30dc:	edcd8a1b 	fsts	s17, [sp, #108]
  3b30e0:	edcd8a18 	fsts	s17, [sp, #96]
  3b30e4:	edcd8a15 	fsts	s17, [sp, #84]
  3b30e8:	edcd8a12 	fsts	s17, [sp, #72]
  3b30ec:	edcd8a0f 	fsts	s17, [sp, #60]
  3b30f0:	ee797a47 	fsubs	s15, s18, s14
  3b30f4:	edcd7a0e 	fsts	s15, [sp, #56]
  3b30f8:	edcd7a11 	fsts	s15, [sp, #68]
  3b30fc:	ee796a87 	fadds	s13, s19, s14
  3b3100:	ee060a10 	fmsr	s12, r0
  3b3104:	e1a0000a 	mov	r0, sl
  3b3108:	ee667a2a 	fmuls	s15, s12, s21
  3b310c:	edcd6a19 	fsts	s13, [sp, #100]
  3b3110:	edcd6a1f 	fsts	s13, [sp, #124]
  3b3114:	ee396ae7 	fsubs	s12, s19, s15
  3b3118:	ee776a89 	fadds	s13, s15, s18
  3b311c:	ed8d6a0a 	fsts	s12, [sp, #40]
  3b3120:	ed8d6a10 	fsts	s12, [sp, #64]
  3b3124:	edcd6a17 	fsts	s13, [sp, #92]
  3b3128:	ee396a67 	fsubs	s12, s18, s15
  3b312c:	edcd6a20 	fsts	s13, [sp, #128]
  3b3130:	ee379a09 	fadds	s18, s14, s18
  3b3134:	ed8d6a1a 	fsts	s12, [sp, #104]
  3b3138:	ed8d6a1d 	fsts	s12, [sp, #116]
  3b313c:	ee796ac7 	fsubs	s13, s19, s14
  3b3140:	ed8d9a0b 	fsts	s18, [sp, #44]
  3b3144:	ed8d9a14 	fsts	s18, [sp, #80]
  3b3148:	ee779aa9 	fadds	s19, s15, s19
  3b314c:	edcd6a16 	fsts	s13, [sp, #88]
  3b3150:	edcd6a1c 	fsts	s13, [sp, #112]
  3b3154:	edcd9a0d 	fsts	s19, [sp, #52]
  3b3158:	edcd9a13 	fsts	s19, [sp, #76]
  3b315c:	eb0000a8 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3160:	e1a00007 	mov	r0, r7
  3b3164:	e1a01006 	mov	r1, r6
  3b3168:	e5952000 	ldr	r2, [r5]
  3b316c:	eb0000a4 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3170:	e1a00009 	mov	r0, r9
  3b3174:	e1a0100b 	mov	r1, fp
  3b3178:	e5952000 	ldr	r2, [r5]
  3b317c:	eb0000a0 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3180:	e59d0008 	ldr	r0, [sp, #8]
  3b3184:	e59d1010 	ldr	r1, [sp, #16]
  3b3188:	e5952000 	ldr	r2, [r5]
  3b318c:	eb00009c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3190:	e89d0003 	ldm	sp, {r0, r1}
  3b3194:	e5952000 	ldr	r2, [r5]
  3b3198:	eb000099 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b319c:	e59d0020 	ldr	r0, [sp, #32]
  3b31a0:	e59d1024 	ldr	r1, [sp, #36]
  3b31a4:	e5952000 	ldr	r2, [r5]
  3b31a8:	eb000095 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b31ac:	e59d0018 	ldr	r0, [sp, #24]
  3b31b0:	e59d101c 	ldr	r1, [sp, #28]
  3b31b4:	e5952000 	ldr	r2, [r5]
  3b31b8:	eb000091 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b31bc:	e59d000c 	ldr	r0, [sp, #12]
  3b31c0:	e59d1014 	ldr	r1, [sp, #20]
  3b31c4:	e5952000 	ldr	r2, [r5]
  3b31c8:	eb00008d 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b31cc:	eeb4aaeb 	fcmpes	s20, s23
  3b31d0:	eddd7a1f 	flds	s15, [sp, #124]
  3b31d4:	ed9d2a13 	flds	s4, [sp, #76]
  3b31d8:	edcd7a37 	fsts	s15, [sp, #220]
  3b31dc:	eddd2a14 	flds	s5, [sp, #80]
  3b31e0:	eddd7a20 	flds	s15, [sp, #128]
  3b31e4:	ed9d3a15 	flds	s6, [sp, #84]
  3b31e8:	edcd7a38 	fsts	s15, [sp, #224]
  3b31ec:	eef1fa10 	fmstat
  3b31f0:	eddd7a21 	flds	s15, [sp, #132]
  3b31f4:	eddd3a10 	flds	s7, [sp, #64]
  3b31f8:	edcd7a39 	fsts	s15, [sp, #228]
  3b31fc:	ed9d4a11 	flds	s8, [sp, #68]
  3b3200:	eddd7a1c 	flds	s15, [sp, #112]
  3b3204:	eddd4a12 	flds	s9, [sp, #72]
  3b3208:	edcd7a34 	fsts	s15, [sp, #208]
  3b320c:	ed9d5a0d 	flds	s10, [sp, #52]
  3b3210:	eddd7a1d 	flds	s15, [sp, #116]
  3b3214:	eddd5a0e 	flds	s11, [sp, #56]
  3b3218:	edcd7a35 	fsts	s15, [sp, #212]
  3b321c:	ed9d6a0f 	flds	s12, [sp, #60]
  3b3220:	eddd7a1e 	flds	s15, [sp, #120]
  3b3224:	eddd6a0a 	flds	s13, [sp, #40]
  3b3228:	edcd7a36 	fsts	s15, [sp, #216]
  3b322c:	ed9d7a0b 	flds	s14, [sp, #44]
  3b3230:	eddd7a19 	flds	s15, [sp, #100]
  3b3234:	edcd7a31 	fsts	s15, [sp, #196]
  3b3238:	eddd7a1a 	flds	s15, [sp, #104]
  3b323c:	edcd7a32 	fsts	s15, [sp, #200]
  3b3240:	eddd7a1b 	flds	s15, [sp, #108]
  3b3244:	edcd7a33 	fsts	s15, [sp, #204]
  3b3248:	eddd7a16 	flds	s15, [sp, #88]
  3b324c:	edcd7a2e 	fsts	s15, [sp, #184]
  3b3250:	eddd7a17 	flds	s15, [sp, #92]
  3b3254:	edcd7a2f 	fsts	s15, [sp, #188]
  3b3258:	eddd7a18 	flds	s15, [sp, #96]
  3b325c:	edcd7a30 	fsts	s15, [sp, #192]
  3b3260:	eddd7a0c 	flds	s15, [sp, #48]
  3b3264:	9affff81 	bls	3b3070 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE+0x134>
  3b3268:	e28dd0ec 	add	sp, sp, #236	; 0xec
  3b326c:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3b3270:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b3274:	00000000 	.word	0x00000000
  3b3278:	40c90fdb 	.word	0x40c90fdb
  3b327c:	3f490fdb 	.word	0x3f490fdb
