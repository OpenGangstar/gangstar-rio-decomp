/* _ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb
 * Vehicle::setWeaponDestinationVector(glitch::core::vector3d<float> const&, float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19094
 * Address: 0x0061b050  Size: 0x78c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 19094
 * Status: analysis listing
 */

0061b050 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb>:
  61b050:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61b054:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  61b058:	e1a08002 	mov	r8, r2
  61b05c:	e5d02791 	ldrb	r2, [r0, #1937]
  61b060:	e24ddf5d 	sub	sp, sp, #372	; 0x174
  61b064:	e1a04000 	mov	r4, r0
  61b068:	e1a07001 	mov	r7, r1
  61b06c:	e3520000 	cmp	r2, #0	; 0x0
  61b070:	1a0001ba 	bne	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b074:	e5902374 	ldr	r2, [r0, #884]
  61b078:	e3520000 	cmp	r2, #0	; 0x0
  61b07c:	1a0001b7 	bne	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b080:	e5d02792 	ldrb	r2, [r0, #1938]
  61b084:	e3520000 	cmp	r2, #0	; 0x0
  61b088:	1a0001b4 	bne	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b08c:	e5902364 	ldr	r2, [r0, #868]
  61b090:	e3520000 	cmp	r2, #0	; 0x0
  61b094:	0a0001b1 	beq	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b098:	e59017d0 	ldr	r1, [r0, #2000]
  61b09c:	e3510000 	cmp	r1, #0	; 0x0
  61b0a0:	da000008 	ble	61b0c8 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x78>
  61b0a4:	e59017dc 	ldr	r1, [r0, #2012]
  61b0a8:	e5911000 	ldr	r1, [r1]
  61b0ac:	e3510000 	cmp	r1, #0	; 0x0
  61b0b0:	0a000004 	beq	61b0c8 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x78>
  61b0b4:	e5911960 	ldr	r1, [r1, #2400]
  61b0b8:	e3510000 	cmp	r1, #0	; 0x0
  61b0bc:	0a000001 	beq	61b0c8 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x78>
  61b0c0:	e3530000 	cmp	r3, #0	; 0x0
  61b0c4:	0a0001a5 	beq	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b0c8:	e5926024 	ldr	r6, [r2, #36]
  61b0cc:	e28db0e8 	add	fp, sp, #232	; 0xe8
  61b0d0:	e28d9f59 	add	r9, sp, #356	; 0x164
  61b0d4:	e28daf56 	add	sl, sp, #344	; 0x158
  61b0d8:	e1a00006 	mov	r0, r6
  61b0dc:	ed9f8af8 	flds	s16, [pc, #992]
  61b0e0:	e5963000 	ldr	r3, [r6]
  61b0e4:	e3a05000 	mov	r5, #0	; 0x0
  61b0e8:	e1a0e00f 	mov	lr, pc
  61b0ec:	e593f050 	ldr	pc, [r3, #80]
  61b0f0:	e1a01000 	mov	r1, r0
  61b0f4:	e28d0054 	add	r0, sp, #84	; 0x54
  61b0f8:	eb0050a1 	bl	62f384 <_ZN10VehicleTabD0Ev+0xfb4>
  61b0fc:	e5963000 	ldr	r3, [r6]
  61b100:	e1a00006 	mov	r0, r6
  61b104:	e1a0e00f 	mov	lr, pc
  61b108:	e593f09c 	ldr	pc, [r3, #156]
  61b10c:	eddd7a19 	flds	s15, [sp, #100]
  61b110:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  61b114:	edcd7a59 	fsts	s15, [sp, #356]
  61b118:	ed8d8a5b 	fsts	s16, [sp, #364]
  61b11c:	eddd7a1a 	flds	s15, [sp, #104]
  61b120:	e5cd5094 	strb	r5, [sp, #148]
  61b124:	edcd7a5a 	fsts	s15, [sp, #360]
  61b128:	e88b000f 	stm	fp, {r0, r1, r2, r3}
  61b12c:	e1a00009 	mov	r0, r9
  61b130:	ebf765a8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61b134:	e1a0000a 	mov	r0, sl
  61b138:	ed8d8a58 	fsts	s16, [sp, #352]
  61b13c:	edd77a00 	flds	s15, [r7]
  61b140:	edcd7a56 	fsts	s15, [sp, #344]
  61b144:	edd77a01 	flds	s15, [r7, #4]
  61b148:	edcd7a57 	fsts	s15, [sp, #348]
  61b14c:	ebf765a1 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61b150:	eddd4a57 	flds	s9, [sp, #348]
  61b154:	eddd7a5a 	flds	s15, [sp, #360]
  61b158:	ee646aa4 	fmuls	s13, s9, s9
  61b15c:	ed9d5a56 	flds	s10, [sp, #344]
  61b160:	eddd3a59 	flds	s7, [sp, #356]
  61b164:	eddd5a58 	flds	s11, [sp, #352]
  61b168:	ed9d4a5b 	flds	s8, [sp, #364]
  61b16c:	e5943364 	ldr	r3, [r4, #868]
  61b170:	ed933a66 	flds	s6, [r3, #408]
  61b174:	e5cd5094 	strb	r5, [sp, #148]
  61b178:	ee276aa7 	fmuls	s12, s15, s15
  61b17c:	ee456a05 	fmacs	s13, s10, s10
  61b180:	ee036aa3 	fmacs	s12, s7, s7
  61b184:	ee456aa5 	fmacs	s13, s11, s11
  61b188:	ee046a04 	fmacs	s12, s8, s8
  61b18c:	ee647aa7 	fmuls	s15, s9, s15
  61b190:	eef12ae6 	fsqrts	s5, s13
  61b194:	eddd6a16 	flds	s13, [sp, #88]
  61b198:	eeb16ac6 	fsqrts	s12, s12
  61b19c:	ee457a23 	fmacs	s15, s10, s7
  61b1a0:	ee666aa4 	fmuls	s13, s13, s9
  61b1a4:	eddd4a15 	flds	s9, [sp, #84]
  61b1a8:	ee457a84 	fmacs	s15, s11, s8
  61b1ac:	ee266a22 	fmuls	s12, s12, s5
  61b1b0:	ee446a85 	fmacs	s13, s9, s10
  61b1b4:	eec77a86 	fdivs	s15, s15, s12
  61b1b8:	ee068a10 	fmsr	s12, r8
  61b1bc:	ee456a88 	fmacs	s13, s11, s16
  61b1c0:	eeb77a00 	fconsts	s14, #112
  61b1c4:	eef46ac8 	fcmpes	s13, s16
  61b1c8:	eef1fa10 	fmstat
  61b1cc:	eef47ac7 	fcmpes	s15, s14
  61b1d0:	53a03000 	movpl	r3, #0	; 0x0
  61b1d4:	43a03001 	movmi	r3, #1	; 0x1
  61b1d8:	e58d300c 	str	r3, [sp, #12]
  61b1dc:	eef1fa10 	fmstat
  61b1e0:	ee268a03 	fmuls	s16, s12, s6
  61b1e4:	cef07a47 	fcpysgt	s15, s14
  61b1e8:	ca000003 	bgt	61b1fc <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x1ac>
  61b1ec:	eebf7a00 	fconsts	s14, #240
  61b1f0:	eef47a47 	fcmps	s15, s14
  61b1f4:	eef1fa10 	fmstat
  61b1f8:	4ef07a47 	fcpysmi	s15, s14
  61b1fc:	eeb76ae7 	fcvtds	d6, s15
  61b200:	ec510b16 	vmov	r0, r1, d6
  61b204:	ebf55752 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  61b208:	eddf7ab3 	flds	s15, [pc, #716]
  61b20c:	ee287a27 	fmuls	s14, s16, s15
  61b210:	eeb77ac7 	fcvtds	d7, s14
  61b214:	ec410b16 	vmov	d6, r0, r1
  61b218:	eeb46b47 	fcmpd	d6, d7
  61b21c:	eef1fa10 	fmstat
  61b220:	da000012 	ble	61b270 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x220>
  61b224:	e59d300c 	ldr	r3, [sp, #12]
  61b228:	eddd7a59 	flds	s15, [sp, #356]
  61b22c:	edcd7a56 	fsts	s15, [sp, #344]
  61b230:	eddd7a5a 	flds	s15, [sp, #360]
  61b234:	e3530000 	cmp	r3, #0	; 0x0
  61b238:	edcd7a57 	fsts	s15, [sp, #348]
  61b23c:	eddd7a5b 	flds	s15, [sp, #364]
  61b240:	edcd7a58 	fsts	s15, [sp, #352]
  61b244:	0a000148 	beq	61b76c <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x71c>
  61b248:	eeb76ac8 	fcvtds	d6, s16
  61b24c:	e1a0000a 	mov	r0, sl
  61b250:	eddf7a9b 	flds	s15, [pc, #620]
  61b254:	e28d1f53 	add	r1, sp, #332	; 0x14c
  61b258:	edcd7a55 	fsts	s15, [sp, #340]
  61b25c:	edcd7a53 	fsts	s15, [sp, #332]
  61b260:	e58d1000 	str	r1, [sp]
  61b264:	edcd7a54 	fsts	s15, [sp, #336]
  61b268:	ec532b16 	vmov	r2, r3, d6
  61b26c:	ebfbe67b 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  61b270:	eeb79a00 	fconsts	s18, #112
  61b274:	e28d50d8 	add	r5, sp, #216	; 0xd8
  61b278:	e1a01009 	mov	r1, r9
  61b27c:	e1a0200a 	mov	r2, sl
  61b280:	e1a00005 	mov	r0, r5
  61b284:	ed9f8a8e 	flds	s16, [pc, #568]
  61b288:	ed8d8a36 	fsts	s16, [sp, #216]
  61b28c:	ed8d8a37 	fsts	s16, [sp, #220]
  61b290:	ed8d8a38 	fsts	s16, [sp, #224]
  61b294:	ed8d9a39 	fsts	s18, [sp, #228]
  61b298:	ebf5b82b 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  61b29c:	e1a0100b 	mov	r1, fp
  61b2a0:	e28d00c8 	add	r0, sp, #200	; 0xc8
  61b2a4:	e1a02005 	mov	r2, r5
  61b2a8:	ebfa1f99 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  61b2ac:	eddd7a32 	flds	s15, [sp, #200]
  61b2b0:	edcd7a36 	fsts	s15, [sp, #216]
  61b2b4:	eddd7a33 	flds	s15, [sp, #204]
  61b2b8:	edcd7a37 	fsts	s15, [sp, #220]
  61b2bc:	eddd7a34 	flds	s15, [sp, #208]
  61b2c0:	edcd7a38 	fsts	s15, [sp, #224]
  61b2c4:	eddd7a35 	flds	s15, [sp, #212]
  61b2c8:	edcd7a39 	fsts	s15, [sp, #228]
  61b2cc:	e5943364 	ldr	r3, [r4, #868]
  61b2d0:	edd38a63 	flds	s17, [r3, #396]
  61b2d4:	eef48ac8 	fcmpes	s17, s16
  61b2d8:	eef1fa10 	fmstat
  61b2dc:	ba00002d 	blt	61b398 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x348>
  61b2e0:	eddf7a78 	flds	s15, [pc, #480]
  61b2e4:	eef48ae7 	fcmpes	s17, s15
  61b2e8:	eef1fa10 	fmstat
  61b2ec:	5a000029 	bpl	61b398 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x348>
  61b2f0:	e1a00005 	mov	r0, r5
  61b2f4:	e28d1f41 	add	r1, sp, #260	; 0x104
  61b2f8:	ed8d8a41 	fsts	s16, [sp, #260]
  61b2fc:	ed8d8a42 	fsts	s16, [sp, #264]
  61b300:	ed8d8a43 	fsts	s16, [sp, #268]
  61b304:	ebfa2073 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  61b308:	eddd7a43 	flds	s15, [sp, #268]
  61b30c:	eef47ae8 	fcmpes	s15, s17
  61b310:	eef1fa10 	fmstat
  61b314:	da00001f 	ble	61b398 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x348>
  61b318:	ed9f7a6b 	flds	s14, [pc, #428]
  61b31c:	ee377a68 	fsubs	s14, s14, s17
  61b320:	eef47ac7 	fcmpes	s15, s14
  61b324:	eef1fa10 	fmstat
  61b328:	5a00001a 	bpl	61b398 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x348>
  61b32c:	e59d300c 	ldr	r3, [sp, #12]
  61b330:	ed8d9a45 	fsts	s18, [sp, #276]
  61b334:	ed8d8a44 	fsts	s16, [sp, #272]
  61b338:	ed8d8a46 	fsts	s16, [sp, #280]
  61b33c:	e3530000 	cmp	r3, #0	; 0x0
  61b340:	0a000115 	beq	61b79c <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x74c>
  61b344:	eeb76ae8 	fcvtds	d6, s17
  61b348:	e28dae11 	add	sl, sp, #272	; 0x110
  61b34c:	e1a0000a 	mov	r0, sl
  61b350:	e28d1f4d 	add	r1, sp, #308	; 0x134
  61b354:	ed8d8a4f 	fsts	s16, [sp, #316]
  61b358:	ed8d8a4d 	fsts	s16, [sp, #308]
  61b35c:	e58d1000 	str	r1, [sp]
  61b360:	ed8d8a4e 	fsts	s16, [sp, #312]
  61b364:	ec532b16 	vmov	r2, r3, d6
  61b368:	ebfbe63c 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  61b36c:	e1a0000a 	mov	r0, sl
  61b370:	ebf76518 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61b374:	eddf7a52 	flds	s15, [pc, #328]
  61b378:	edcd7a49 	fsts	s15, [sp, #292]
  61b37c:	edcd7a47 	fsts	s15, [sp, #284]
  61b380:	eef77a00 	fconsts	s15, #112
  61b384:	e1a0200a 	mov	r2, sl
  61b388:	e1a00005 	mov	r0, r5
  61b38c:	e28d1f47 	add	r1, sp, #284	; 0x11c
  61b390:	edcd7a48 	fsts	s15, [sp, #288]
  61b394:	ebf5b7ec 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  61b398:	e1a01005 	mov	r1, r5
  61b39c:	e1a00006 	mov	r0, r6
  61b3a0:	e5963000 	ldr	r3, [r6]
  61b3a4:	e28d50b8 	add	r5, sp, #184	; 0xb8
  61b3a8:	e1a0e00f 	mov	lr, pc
  61b3ac:	e593f0a0 	ldr	pc, [r3, #160]
  61b3b0:	e5963000 	ldr	r3, [r6]
  61b3b4:	e1a00006 	mov	r0, r6
  61b3b8:	e1a0e00f 	mov	lr, pc
  61b3bc:	e593f09c 	ldr	pc, [r3, #156]
  61b3c0:	ed9d7a3c 	flds	s14, [sp, #240]
  61b3c4:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  61b3c8:	e885000f 	stm	r5, {r0, r1, r2, r3}
  61b3cc:	eddd7a30 	flds	s15, [sp, #192]
  61b3d0:	ee377a67 	fsubs	s14, s14, s15
  61b3d4:	eddf7a3d 	flds	s15, [pc, #244]
  61b3d8:	eebd7ac7 	ftosizs	s14, s14
  61b3dc:	ee173a10 	fmrs	r3, s14
  61b3e0:	e3530000 	cmp	r3, #0	; 0x0
  61b3e4:	b2633000 	rsblt	r3, r3, #0	; 0x0
  61b3e8:	ee073a10 	fmsr	s14, r3
  61b3ec:	eeb87ac7 	fsitos	s14, s14
  61b3f0:	e5943518 	ldr	r3, [r4, #1304]
  61b3f4:	eeb47ae7 	fcmpes	s14, s15
  61b3f8:	eef1fa10 	fmstat
  61b3fc:	c3833902 	orrgt	r3, r3, #32768	; 0x8000
  61b400:	d3c33902 	bicle	r3, r3, #32768	; 0x8000
  61b404:	e5843518 	str	r3, [r4, #1304]
  61b408:	e5943158 	ldr	r3, [r4, #344]
  61b40c:	e3530000 	cmp	r3, #0	; 0x0
  61b410:	0a0000d2 	beq	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b414:	e5942364 	ldr	r2, [r4, #868]
  61b418:	eddf7a2f 	flds	s15, [pc, #188]
  61b41c:	ed927a64 	flds	s14, [r2, #400]
  61b420:	ee278a27 	fmuls	s16, s14, s15
  61b424:	ed927a65 	flds	s14, [r2, #404]
  61b428:	eeb58ac0 	fcmpezs	s16
  61b42c:	eef1fa10 	fmstat
  61b430:	ba0000ca 	blt	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b434:	ee678a27 	fmuls	s17, s14, s15
  61b438:	eef58ac0 	fcmpezs	s17
  61b43c:	eef1fa10 	fmstat
  61b440:	ba0000c6 	blt	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b444:	eeb58a40 	fcmpzs	s16
  61b448:	eef1fa10 	fmstat
  61b44c:	1a000002 	bne	61b45c <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x40c>
  61b450:	eef58a40 	fcmpzs	s17
  61b454:	eef1fa10 	fmstat
  61b458:	0a0000c0 	beq	61b760 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x710>
  61b45c:	e1a00003 	mov	r0, r3
  61b460:	e5933000 	ldr	r3, [r3]
  61b464:	e1a0e00f 	mov	lr, pc
  61b468:	e593f050 	ldr	pc, [r3, #80]
  61b46c:	eeb79a00 	fconsts	s18, #112
  61b470:	e1a01000 	mov	r1, r0
  61b474:	e28d0010 	add	r0, sp, #16	; 0x10
  61b478:	eb004fc1 	bl	62f384 <_ZN10VehicleTabD0Ev+0xfb4>
  61b47c:	e28d0e11 	add	r0, sp, #272	; 0x110
  61b480:	eddf7a0f 	flds	s15, [pc, #60]
  61b484:	ed9daa08 	flds	s20, [sp, #32]
  61b488:	eddd9a09 	flds	s19, [sp, #36]
  61b48c:	edcd7a46 	fsts	s15, [sp, #280]
  61b490:	edcd7a2a 	fsts	s15, [sp, #168]
  61b494:	e3a03000 	mov	r3, #0	; 0x0
  61b498:	edcd7a2b 	fsts	s15, [sp, #172]
  61b49c:	edcd7a2c 	fsts	s15, [sp, #176]
  61b4a0:	edddaa0a 	flds	s21, [sp, #40]
  61b4a4:	e5cd3050 	strb	r3, [sp, #80]
  61b4a8:	ed8d9a2d 	fsts	s18, [sp, #180]
  61b4ac:	ed8daa44 	fsts	s20, [sp, #272]
  61b4b0:	edcd9a45 	fsts	s19, [sp, #276]
  61b4b4:	ebf764c7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61b4b8:	eddd7a45 	flds	s15, [sp, #276]
  61b4bc:	ee697aa7 	fmuls	s15, s19, s15
  61b4c0:	ea000007 	b	61b4e4 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x494>
  61b4c4:	00000000 	.word	0x00000000
  61b4c8:	43340000 	.word	0x43340000
  61b4cc:	43b40000 	.word	0x43b40000
  61b4d0:	3c23d70a 	.word	0x3c23d70a
  61b4d4:	40490fdb 	.word	0x40490fdb
  61b4d8:	40c90fdb 	.word	0x40c90fdb
  61b4dc:	3c8efa35 	.word	0x3c8efa35
  61b4e0:	00000000 	.word	0x00000000
  61b4e4:	ed9d7a44 	flds	s14, [sp, #272]
  61b4e8:	ee4a7a07 	fmacs	s15, s20, s14
  61b4ec:	ed9d7a46 	flds	s14, [sp, #280]
  61b4f0:	ee4a7a87 	fmacs	s15, s21, s14
  61b4f4:	eef47ac9 	fcmpes	s15, s18
  61b4f8:	eef1fa10 	fmstat
  61b4fc:	cef07a49 	fcpysgt	s15, s18
  61b500:	ca000003 	bgt	61b514 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x4c4>
  61b504:	eebf7a00 	fconsts	s14, #240
  61b508:	eef47a47 	fcmps	s15, s14
  61b50c:	eef1fa10 	fmstat
  61b510:	4ef07a47 	fcpysmi	s15, s14
  61b514:	eeb76ae7 	fcvtds	d6, s15
  61b518:	ec510b16 	vmov	r0, r1, d6
  61b51c:	ebf5568c 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  61b520:	eef5aac0 	fcmpezs	s21
  61b524:	eef1fa10 	fmstat
  61b528:	ec410b17 	vmov	d7, r0, r1
  61b52c:	eef79bc7 	fcvtsd	s19, d7
  61b530:	e28d0f41 	add	r0, sp, #260	; 0x104
  61b534:	edd77a01 	flds	s15, [r7, #4]
  61b538:	edcd7a42 	fsts	s15, [sp, #264]
  61b53c:	edd77a00 	flds	s15, [r7]
  61b540:	edcd7a41 	fsts	s15, [sp, #260]
  61b544:	ed5f7a1b 	flds	s15, [pc, #-108]
  61b548:	edcd7a43 	fsts	s15, [sp, #268]
  61b54c:	4ef19a69 	fnegsmi	s19, s19
  61b550:	ebf764a0 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61b554:	ed977a01 	flds	s14, [r7, #4]
  61b558:	eddd7a42 	flds	s15, [sp, #264]
  61b55c:	ed976a00 	flds	s12, [r7]
  61b560:	edd76a02 	flds	s13, [r7, #8]
  61b564:	ee677a27 	fmuls	s15, s14, s15
  61b568:	ed9d7a41 	flds	s14, [sp, #260]
  61b56c:	ee467a07 	fmacs	s15, s12, s14
  61b570:	ed9d7a43 	flds	s14, [sp, #268]
  61b574:	ee467a87 	fmacs	s15, s13, s14
  61b578:	eeb77a00 	fconsts	s14, #112
  61b57c:	eef47ac7 	fcmpes	s15, s14
  61b580:	eef1fa10 	fmstat
  61b584:	cef07a47 	fcpysgt	s15, s14
  61b588:	ca000003 	bgt	61b59c <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x54c>
  61b58c:	eebf7a00 	fconsts	s14, #240
  61b590:	eef47a47 	fcmps	s15, s14
  61b594:	eef1fa10 	fmstat
  61b598:	4ef07a47 	fcpysmi	s15, s14
  61b59c:	eeb76ae7 	fcvtds	d6, s15
  61b5a0:	ec510b16 	vmov	r0, r1, d6
  61b5a4:	ebf5566a 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  61b5a8:	edd77a02 	flds	s15, [r7, #8]
  61b5ac:	eef57ac0 	fcmpezs	s15
  61b5b0:	e59437d0 	ldr	r3, [r4, #2000]
  61b5b4:	eef1fa10 	fmstat
  61b5b8:	ec410b16 	vmov	d6, r0, r1
  61b5bc:	eeb77bc6 	fcvtsd	s14, d6
  61b5c0:	4eb17a47 	fnegsmi	s14, s14
  61b5c4:	e3530000 	cmp	r3, #0	; 0x0
  61b5c8:	da00007f 	ble	61b7cc <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x77c>
  61b5cc:	e59437dc 	ldr	r3, [r4, #2012]
  61b5d0:	e5933000 	ldr	r3, [r3]
  61b5d4:	e3530000 	cmp	r3, #0	; 0x0
  61b5d8:	0a00007b 	beq	61b7cc <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x77c>
  61b5dc:	e5933960 	ldr	r3, [r3, #2400]
  61b5e0:	e3530000 	cmp	r3, #0	; 0x0
  61b5e4:	0a000078 	beq	61b7cc <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x77c>
  61b5e8:	ed1f9a44 	flds	s18, [pc, #-272]
  61b5ec:	e5943158 	ldr	r3, [r4, #344]
  61b5f0:	ed5f7a46 	flds	s15, [pc, #-280]
  61b5f4:	edcd7a30 	fsts	s15, [sp, #192]
  61b5f8:	edcd7a2e 	fsts	s15, [sp, #184]
  61b5fc:	edcd7a2f 	fsts	s15, [sp, #188]
  61b600:	e1a00003 	mov	r0, r3
  61b604:	e5933000 	ldr	r3, [r3]
  61b608:	ee379a49 	fsubs	s18, s14, s18
  61b60c:	e1a0e00f 	mov	lr, pc
  61b610:	e593f09c 	ldr	pc, [r3, #156]
  61b614:	e1a01005 	mov	r1, r5
  61b618:	ebfa1fae 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  61b61c:	ed1f7a52 	flds	s14, [pc, #-328]
  61b620:	eddd7a2e 	flds	s15, [sp, #184]
  61b624:	eddd6a30 	flds	s13, [sp, #192]
  61b628:	ed9d6a2f 	flds	s12, [sp, #188]
  61b62c:	ee677a87 	fmuls	s15, s15, s14
  61b630:	ee666a87 	fmuls	s13, s13, s14
  61b634:	edcd7a2e 	fsts	s15, [sp, #184]
  61b638:	ee267a07 	fmuls	s14, s12, s14
  61b63c:	edcd6a30 	fsts	s13, [sp, #192]
  61b640:	ed5f6a5d 	flds	s13, [pc, #-372]
  61b644:	eef47ae6 	fcmpes	s15, s13
  61b648:	ed8d7a2f 	fsts	s14, [sp, #188]
  61b64c:	eef1fa10 	fmstat
  61b650:	cd1f7a60 	fldsgt	s14, [pc, #-384]
  61b654:	ce777ac7 	fsubsgt	s15, s15, s14
  61b658:	eeb18a48 	fnegs	s16, s16
  61b65c:	ee777ac8 	fsubs	s15, s15, s16
  61b660:	ee788ac8 	fsubs	s17, s17, s16
  61b664:	eec77aa8 	fdivs	s15, s15, s17
  61b668:	eeb77a00 	fconsts	s14, #112
  61b66c:	eef47ac7 	fcmpes	s15, s14
  61b670:	eef1fa10 	fmstat
  61b674:	cef07a47 	fcpysgt	s15, s14
  61b678:	ca000003 	bgt	61b68c <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x63c>
  61b67c:	eef57a40 	fcmpzs	s15
  61b680:	ed1f7a6a 	flds	s14, [pc, #-424]
  61b684:	eef1fa10 	fmstat
  61b688:	4ef07a47 	fcpysmi	s15, s14
  61b68c:	eeb07a69 	fcpys	s14, s19
  61b690:	ee087ae7 	fnmacs	s14, s17, s15
  61b694:	eeb49ac7 	fcmpes	s18, s14
  61b698:	eef1fa10 	fmstat
  61b69c:	4eb09a47 	fcpysmi	s18, s14
  61b6a0:	4a000007 	bmi	61b6c4 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x674>
  61b6a4:	eeb77a00 	fconsts	s14, #112
  61b6a8:	ee777a67 	fsubs	s15, s14, s15
  61b6ac:	eeb06a69 	fcpys	s12, s19
  61b6b0:	ee076aa8 	fmacs	s12, s15, s17
  61b6b4:	eeb49a46 	fcmps	s18, s12
  61b6b8:	eef08a46 	fcpys	s17, s12
  61b6bc:	eef1fa10 	fmstat
  61b6c0:	ceb09a46 	fcpysgt	s18, s12
  61b6c4:	e5943364 	ldr	r3, [r4, #868]
  61b6c8:	ed5f7a7d 	flds	s15, [pc, #-500]
  61b6cc:	ed937a67 	flds	s14, [r3, #412]
  61b6d0:	ee677a27 	fmuls	s15, s14, s15
  61b6d4:	ee068a90 	fmsr	s13, r8
  61b6d8:	ee399a69 	fsubs	s18, s18, s19
  61b6dc:	ee677aa6 	fmuls	s15, s15, s13
  61b6e0:	eeb07ac9 	fabss	s14, s18
  61b6e4:	eeb47ae7 	fcmpes	s14, s15
  61b6e8:	eef1fa10 	fmstat
  61b6ec:	da000003 	ble	61b700 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x6b0>
  61b6f0:	eeb59ac0 	fcmpezs	s18
  61b6f4:	eef1fa10 	fmstat
  61b6f8:	ceb09a67 	fcpysgt	s18, s15
  61b6fc:	deb19a67 	fnegsle	s18, s15
  61b700:	ed5f7a8a 	flds	s15, [pc, #-552]
  61b704:	edcd7a40 	fsts	s15, [sp, #256]
  61b708:	edcd7a3f 	fsts	s15, [sp, #252]
  61b70c:	eef77a00 	fconsts	s15, #112
  61b710:	e28d60a8 	add	r6, sp, #168	; 0xa8
  61b714:	ee191a10 	fmrs	r1, s18
  61b718:	e28d20f8 	add	r2, sp, #248	; 0xf8
  61b71c:	e1a00006 	mov	r0, r6
  61b720:	e28d5098 	add	r5, sp, #152	; 0x98
  61b724:	edcd7a3e 	fsts	s15, [sp, #248]
  61b728:	ebfa1f51 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  61b72c:	e5944158 	ldr	r4, [r4, #344]
  61b730:	e1a00004 	mov	r0, r4
  61b734:	e5943000 	ldr	r3, [r4]
  61b738:	e59370a0 	ldr	r7, [r3, #160]
  61b73c:	e1a0e00f 	mov	lr, pc
  61b740:	e593f09c 	ldr	pc, [r3, #156]
  61b744:	e1a02006 	mov	r2, r6
  61b748:	e1a01000 	mov	r1, r0
  61b74c:	e1a00005 	mov	r0, r5
  61b750:	ebfa1e6f 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  61b754:	e1a00004 	mov	r0, r4
  61b758:	e1a01005 	mov	r1, r5
  61b75c:	e12fff37 	blx	r7
  61b760:	e28ddf5d 	add	sp, sp, #372	; 0x174
  61b764:	ecbd8b06 	vldmia	sp!, {d8-d10}
  61b768:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61b76c:	eeb18a48 	fnegs	s16, s16
  61b770:	e28d3d05 	add	r3, sp, #320	; 0x140
  61b774:	e1a0000a 	mov	r0, sl
  61b778:	e58d3000 	str	r3, [sp]
  61b77c:	ed5f7aa9 	flds	s15, [pc, #-676]
  61b780:	edcd7a52 	fsts	s15, [sp, #328]
  61b784:	edcd7a50 	fsts	s15, [sp, #320]
  61b788:	edcd7a51 	fsts	s15, [sp, #324]
  61b78c:	eeb76ac8 	fcvtds	d6, s16
  61b790:	ec532b16 	vmov	r2, r3, d6
  61b794:	ebfbe531 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  61b798:	eafffeb4 	b	61b270 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x220>
  61b79c:	eef18a68 	fnegs	s17, s17
  61b7a0:	e28dae11 	add	sl, sp, #272	; 0x110
  61b7a4:	e28d3f4a 	add	r3, sp, #296	; 0x128
  61b7a8:	e1a0000a 	mov	r0, sl
  61b7ac:	e58d3000 	str	r3, [sp]
  61b7b0:	ed8d8a4c 	fsts	s16, [sp, #304]
  61b7b4:	ed8d8a4a 	fsts	s16, [sp, #296]
  61b7b8:	ed8d8a4b 	fsts	s16, [sp, #300]
  61b7bc:	eeb77ae8 	fcvtds	d7, s17
  61b7c0:	ec532b17 	vmov	r2, r3, d7
  61b7c4:	ebfbe525 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  61b7c8:	eafffee7 	b	61b36c <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x31c>
  61b7cc:	e2843e6a 	add	r3, r4, #1696	; 0x6a0
  61b7d0:	e283300c 	add	r3, r3, #12	; 0xc
  61b7d4:	ed939a00 	flds	s18, [r3]
  61b7d8:	eaffff83 	b	61b5ec <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb+0x59c>
