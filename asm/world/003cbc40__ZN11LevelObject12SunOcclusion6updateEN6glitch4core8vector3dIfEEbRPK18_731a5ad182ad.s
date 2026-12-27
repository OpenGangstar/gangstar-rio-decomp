/* _ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb
 * LevelObject::SunOcclusion::update(glitch::core::vector3d<float>, bool, SunOcclusionVolume const*&, float&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32973
 * Address: 0x003cbc40  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 32973
 * Status: analysis listing
 */

003cbc40 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb>:
  3cbc40:	eef77a00 	fconsts	s15, #112
  3cbc44:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cbc48:	e1a04002 	mov	r4, r2
  3cbc4c:	e1d021d8 	ldrsb	r2, [r0, #24]
  3cbc50:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3cbc54:	e1a05000 	mov	r5, r0
  3cbc58:	e1a07001 	mov	r7, r1
  3cbc5c:	e3520000 	cmp	r2, #0	; 0x0
  3cbc60:	e1a08003 	mov	r8, r3
  3cbc64:	e5dd6044 	ldrb	r6, [sp, #68]
  3cbc68:	edcd7a05 	fsts	s15, [sp, #20]
  3cbc6c:	de170a90 	fmrsle	r0, s15
  3cbc70:	da000031 	ble	3cbd3c <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0xfc>
  3cbc74:	eb051ace 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  3cbc78:	e59d3040 	ldr	r3, [sp, #64]
  3cbc7c:	e1a01007 	mov	r1, r7
  3cbc80:	e1a02008 	mov	r2, r8
  3cbc84:	e3e0c000 	mvn	ip, #0	; 0x0
  3cbc88:	e88d1040 	stm	sp, {r6, ip}
  3cbc8c:	e2244001 	eor	r4, r4, #1	; 0x1
  3cbc90:	e58d4008 	str	r4, [sp, #8]
  3cbc94:	eb051bcb 	bl	512bc8 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib>
  3cbc98:	e58d0014 	str	r0, [sp, #20]
  3cbc9c:	ebff6ab2 	bl	3a676c <_ZN7DayTime3GetEv>
  3cbca0:	ed9d7a05 	flds	s14, [sp, #20]
  3cbca4:	edd07a01 	flds	s15, [r0, #4]
  3cbca8:	eeb47ae7 	fcmpes	s14, s15
  3cbcac:	eef1fa10 	fmstat
  3cbcb0:	4dcd7a05 	fstsmi	s15, [sp, #20]
  3cbcb4:	e1d531d8 	ldrsb	r3, [r5, #24]
  3cbcb8:	e3530000 	cmp	r3, #0	; 0x0
  3cbcbc:	da00001d 	ble	3cbd38 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0xf8>
  3cbcc0:	e59fa07c 	ldr	sl, [pc, #124]	; 3cbd44 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0x104>
  3cbcc4:	e3a04000 	mov	r4, #0	; 0x0
  3cbcc8:	e59f9078 	ldr	r9, [pc, #120]	; 3cbd48 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0x108>
  3cbccc:	e28d8014 	add	r8, sp, #20	; 0x14
  3cbcd0:	e59fb074 	ldr	fp, [pc, #116]	; 3cbd4c <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0x10c>
  3cbcd4:	e08fa00a 	add	sl, pc, sl
  3cbcd8:	e08f9009 	add	r9, pc, r9
  3cbcdc:	e08fb00b 	add	fp, pc, fp
  3cbce0:	ea000008 	b	3cbd08 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0xc8>
  3cbce4:	e595100c 	ldr	r1, [r5, #12]
  3cbce8:	e1a03008 	mov	r3, r8
  3cbcec:	e3a02000 	mov	r2, #0	; 0x0
  3cbcf0:	e2844001 	add	r4, r4, #1	; 0x1
  3cbcf4:	e19110b7 	ldrh	r1, [r1, r7]
  3cbcf8:	eb0edaf4 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3cbcfc:	e1d531d8 	ldrsb	r3, [r5, #24]
  3cbd00:	e1530004 	cmp	r3, r4
  3cbd04:	da00000b 	ble	3cbd38 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0xf8>
  3cbd08:	e5956000 	ldr	r6, [r5]
  3cbd0c:	e1a07104 	lsl	r7, r4, #2
  3cbd10:	e7960104 	ldr	r0, [r6, r4, lsl #2]
  3cbd14:	e3500000 	cmp	r0, #0	; 0x0
  3cbd18:	1afffff1 	bne	3cbce4 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0xa4>
  3cbd1c:	e1a0000a 	mov	r0, sl
  3cbd20:	e3a010a6 	mov	r1, #166	; 0xa6
  3cbd24:	e1a02009 	mov	r2, r9
  3cbd28:	e1a0300b 	mov	r3, fp
  3cbd2c:	ebfe9593 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cbd30:	e7960104 	ldr	r0, [r6, r4, lsl #2]
  3cbd34:	eaffffea 	b	3cbce4 <_ZN11LevelObject12SunOcclusion6updateEN6glitch4core8vector3dIfEEbRPK18SunOcclusionVolumeRfb+0xa4>
  3cbd38:	e59d0014 	ldr	r0, [sp, #20]
  3cbd3c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3cbd40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3cbd44:	0095e0c0 	.word	0x0095e0c0
  3cbd48:	00963850 	.word	0x00963850
  3cbd4c:	0095e0f4 	.word	0x0095e0f4
