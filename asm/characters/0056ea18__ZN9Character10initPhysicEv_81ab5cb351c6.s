/* _ZN9Character10initPhysicEv
 * Character::initPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12232
 * Address: 0x0056ea18  Size: 0x3a8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12232
 * Status: analysis listing
 */

0056ea18 <_ZN9Character10initPhysicEv>:
  56ea18:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  56ea1c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  56ea20:	e5906880 	ldr	r6, [r0, #2176]
  56ea24:	e59f5368 	ldr	r5, [pc, #872]	; 56ed94 <_ZN9Character10initPhysicEv+0x37c>
  56ea28:	e24dd0b8 	sub	sp, sp, #184	; 0xb8
  56ea2c:	e3560000 	cmp	r6, #0	; 0x0
  56ea30:	e1a04000 	mov	r4, r0
  56ea34:	e08f5005 	add	r5, pc, r5
  56ea38:	0a000004 	beq	56ea50 <_ZN9Character10initPhysicEv+0x38>
  56ea3c:	e1a00004 	mov	r0, r4
  56ea40:	eb000433 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  56ea44:	e28dd0b8 	add	sp, sp, #184	; 0xb8
  56ea48:	ecbd8b06 	vldmia	sp!, {d8-d10}
  56ea4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  56ea50:	e590702c 	ldr	r7, [r0, #44]
  56ea54:	e3570000 	cmp	r7, #0	; 0x0
  56ea58:	0a0000bb 	beq	56ed4c <_ZN9Character10initPhysicEv+0x334>
  56ea5c:	e5943884 	ldr	r3, [r4, #2180]
  56ea60:	e3530000 	cmp	r3, #0	; 0x0
  56ea64:	0a000004 	beq	56ea7c <_ZN9Character10initPhysicEv+0x64>
  56ea68:	e3a02000 	mov	r2, #0	; 0x0
  56ea6c:	e593102c 	ldr	r1, [r3, #44]
  56ea70:	e1a00007 	mov	r0, r7
  56ea74:	e1a03002 	mov	r3, r2
  56ea78:	ebf9c949 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  56ea7c:	eeb7aa00 	fconsts	s20, #112
  56ea80:	ed9f8abe 	flds	s16, [pc, #760]
  56ea84:	e3a07000 	mov	r7, #0	; 0x0
  56ea88:	e3a03001 	mov	r3, #1	; 0x1
  56ea8c:	ed8d8a01 	fsts	s16, [sp, #4]
  56ea90:	ed8d8a02 	fsts	s16, [sp, #8]
  56ea94:	e58d702c 	str	r7, [sp, #44]
  56ea98:	ed8d8a03 	fsts	s16, [sp, #12]
  56ea9c:	ed8d8a04 	fsts	s16, [sp, #16]
  56eaa0:	ed8d8a05 	fsts	s16, [sp, #20]
  56eaa4:	ed8d8a06 	fsts	s16, [sp, #24]
  56eaa8:	ed8d8a07 	fsts	s16, [sp, #28]
  56eaac:	ed8d8a08 	fsts	s16, [sp, #32]
  56eab0:	e5cd7026 	strb	r7, [sp, #38]
  56eab4:	e5cd7027 	strb	r7, [sp, #39]
  56eab8:	ed8d8a0d 	fsts	s16, [sp, #52]
  56eabc:	e58d7000 	str	r7, [sp]
  56eac0:	ed8d8a0e 	fsts	s16, [sp, #56]
  56eac4:	e5cd3028 	strb	r3, [sp, #40]
  56eac8:	e28d00ac 	add	r0, sp, #172	; 0xac
  56eacc:	e1a01004 	mov	r1, r4
  56ead0:	e5cd3024 	strb	r3, [sp, #36]
  56ead4:	e5cd3025 	strb	r3, [sp, #37]
  56ead8:	ed8daa0c 	fsts	s20, [sp, #48]
  56eadc:	e5943000 	ldr	r3, [r4]
  56eae0:	ed9f9aa7 	flds	s18, [pc, #668]
  56eae4:	e1a0e00f 	mov	lr, pc
  56eae8:	e593f06c 	ldr	pc, [r3, #108]
  56eaec:	e28d00a0 	add	r0, sp, #160	; 0xa0
  56eaf0:	e1a01004 	mov	r1, r4
  56eaf4:	e5943000 	ldr	r3, [r4]
  56eaf8:	eddd7a2b 	flds	s15, [sp, #172]
  56eafc:	eec78a89 	fdivs	s17, s15, s18
  56eb00:	e1a0e00f 	mov	lr, pc
  56eb04:	e593f06c 	ldr	pc, [r3, #108]
  56eb08:	eddd7a29 	flds	s15, [sp, #164]
  56eb0c:	e59f3284 	ldr	r3, [pc, #644]	; 56ed98 <_ZN9Character10initPhysicEv+0x380>
  56eb10:	e1a0100d 	mov	r1, sp
  56eb14:	eddf9a9b 	flds	s19, [pc, #620]
  56eb18:	e3a08002 	mov	r8, #2	; 0x2
  56eb1c:	e5cd7024 	strb	r7, [sp, #36]
  56eb20:	ed8d8a0d 	fsts	s16, [sp, #52]
  56eb24:	e7953003 	ldr	r3, [r5, r3]
  56eb28:	edcd9a0e 	fsts	s19, [sp, #56]
  56eb2c:	e58d8000 	str	r8, [sp]
  56eb30:	e59f6264 	ldr	r6, [pc, #612]	; 56ed9c <_ZN9Character10initPhysicEv+0x384>
  56eb34:	e5930000 	ldr	r0, [r3]
  56eb38:	eec77a89 	fdivs	s15, s15, s18
  56eb3c:	edcd8a01 	fsts	s17, [sp, #4]
  56eb40:	edcd7a02 	fsts	s15, [sp, #8]
  56eb44:	eb0ff46c 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  56eb48:	e59f2250 	ldr	r2, [pc, #592]	; 56eda0 <_ZN9Character10initPhysicEv+0x388>
  56eb4c:	eddf7a8e 	flds	s15, [pc, #568]
  56eb50:	e594102c 	ldr	r1, [r4, #44]
  56eb54:	e28dc05c 	add	ip, sp, #92	; 0x5c
  56eb58:	e59f3244 	ldr	r3, [pc, #580]	; 56eda4 <_ZN9Character10initPhysicEv+0x38c>
  56eb5c:	e7952002 	ldr	r2, [r5, r2]
  56eb60:	e7953003 	ldr	r3, [r5, r3]
  56eb64:	e2833008 	add	r3, r3, #8	; 0x8
  56eb68:	e5840880 	str	r0, [r4, #2176]
  56eb6c:	e5810004 	str	r0, [r1, #4]
  56eb70:	edcd7a12 	fsts	s15, [sp, #72]
  56eb74:	e5922000 	ldr	r2, [r2]
  56eb78:	edcd7a19 	fsts	s15, [sp, #100]
  56eb7c:	e58d7040 	str	r7, [sp, #64]
  56eb80:	ed8d8a1c 	fsts	s16, [sp, #112]
  56eb84:	e1540002 	cmp	r4, r2
  56eb88:	e7952006 	ldr	r2, [r5, r6]
  56eb8c:	e1cd75ba 	strh	r7, [sp, #90]
  56eb90:	ed8d8a13 	fsts	s16, [sp, #76]
  56eb94:	01cd85b6 	strheq	r8, [sp, #86]
  56eb98:	ed8d8a1a 	fsts	s16, [sp, #104]
  56eb9c:	e58d7060 	str	r7, [sp, #96]
  56eba0:	ed8d8a1b 	fsts	s16, [sp, #108]
  56eba4:	e58d305c 	str	r3, [sp, #92]
  56eba8:	edcd9a1d 	fsts	s19, [sp, #116]
  56ebac:	13a03004 	movne	r3, #4	; 0x4
  56ebb0:	e58d7044 	str	r7, [sp, #68]
  56ebb4:	11cd35b6 	strhne	r3, [sp, #86]
  56ebb8:	ed8daa14 	fsts	s20, [sp, #80]
  56ebbc:	e5cd7054 	strb	r7, [sp, #84]
  56ebc0:	e3e01000 	mvn	r1, #0	; 0x0
  56ebc4:	e2822008 	add	r2, r2, #8	; 0x8
  56ebc8:	e1cd15b8 	strh	r1, [sp, #88]
  56ebcc:	e58d203c 	str	r2, [sp, #60]
  56ebd0:	e2840e85 	add	r0, r4, #2128	; 0x850
  56ebd4:	e594302c 	ldr	r3, [r4, #44]
  56ebd8:	e28d1056 	add	r1, sp, #86	; 0x56
  56ebdc:	e3a02006 	mov	r2, #6	; 0x6
  56ebe0:	e2800004 	add	r0, r0, #4	; 0x4
  56ebe4:	e5933000 	ldr	r3, [r3]
  56ebe8:	e58dc040 	str	ip, [sp, #64]
  56ebec:	e2833001 	add	r3, r3, #1	; 0x1
  56ebf0:	e1cd35ba 	strh	r3, [sp, #90]
  56ebf4:	ebf808ee 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  56ebf8:	e5943000 	ldr	r3, [r4]
  56ebfc:	e28d0094 	add	r0, sp, #148	; 0x94
  56ec00:	e1a01004 	mov	r1, r4
  56ec04:	e5947880 	ldr	r7, [r4, #2176]
  56ec08:	e1a0e00f 	mov	lr, pc
  56ec0c:	e593f06c 	ldr	pc, [r3, #108]
  56ec10:	e5943024 	ldr	r3, [r4, #36]
  56ec14:	eddf7a5a 	flds	s15, [pc, #360]
  56ec18:	ed9d7a27 	flds	s14, [sp, #156]
  56ec1c:	ee878a27 	fdivs	s16, s14, s15
  56ec20:	e3530000 	cmp	r3, #0	; 0x0
  56ec24:	0a00003e 	beq	56ed24 <_ZN9Character10initPhysicEv+0x30c>
  56ec28:	e1a00003 	mov	r0, r3
  56ec2c:	e5933000 	ldr	r3, [r3]
  56ec30:	e1a0e00f 	mov	lr, pc
  56ec34:	e593f050 	ldr	pc, [r3, #80]
  56ec38:	e28d2088 	add	r2, sp, #136	; 0x88
  56ec3c:	ee181a10 	fmrs	r1, s16
  56ec40:	e1a03000 	mov	r3, r0
  56ec44:	e1a00007 	mov	r0, r7
  56ec48:	edd36a08 	flds	s13, [r3, #32]
  56ec4c:	ed937a09 	flds	s14, [r3, #36]
  56ec50:	edd37a0a 	flds	s15, [r3, #40]
  56ec54:	edcd6a22 	fsts	s13, [sp, #136]
  56ec58:	ed8d7a23 	fsts	s14, [sp, #140]
  56ec5c:	edcd7a24 	fsts	s15, [sp, #144]
  56ec60:	eb0feca0 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  56ec64:	e28d103c 	add	r1, sp, #60	; 0x3c
  56ec68:	e5940880 	ldr	r0, [r4, #2176]
  56ec6c:	eb0feb1c 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  56ec70:	e5940880 	ldr	r0, [r4, #2176]
  56ec74:	eb0febb3 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  56ec78:	e5943880 	ldr	r3, [r4, #2176]
  56ec7c:	edd37a0e 	flds	s15, [r3, #56]
  56ec80:	ee277aa7 	fmuls	s14, s15, s15
  56ec84:	edd36a0d 	flds	s13, [r3, #52]
  56ec88:	ed936a22 	flds	s12, [r3, #136]
  56ec8c:	edd37a24 	flds	s15, [r3, #144]
  56ec90:	e2831034 	add	r1, r3, #52	; 0x34
  56ec94:	e28d20b8 	add	r2, sp, #184	; 0xb8
  56ec98:	e28dc07c 	add	ip, sp, #124	; 0x7c
  56ec9c:	ee067aa6 	fmacs	s14, s13, s13
  56eca0:	ee477a06 	fmacs	s15, s14, s12
  56eca4:	edcd7a21 	fsts	s15, [sp, #132]
  56eca8:	e8910003 	ldm	r1, {r0, r1}
  56ecac:	eddf7a37 	flds	s15, [pc, #220]
  56ecb0:	ee17ea90 	fmrs	lr, s15
  56ecb4:	e522e040 	str	lr, [r2, #-64]!
  56ecb8:	e88c0003 	stm	ip, {r0, r1}
  56ecbc:	e1a00003 	mov	r0, r3
  56ecc0:	e1a01002 	mov	r1, r2
  56ecc4:	eb0fec1f 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  56ecc8:	e59f10d8 	ldr	r1, [pc, #216]	; 56eda8 <_ZN9Character10initPhysicEv+0x390>
  56eccc:	e301235a 	movw	r2, #4954	; 0x135a
  56ecd0:	e3a03001 	mov	r3, #1	; 0x1
  56ecd4:	e08f1001 	add	r1, pc, r1
  56ecd8:	e3a00014 	mov	r0, #20	; 0x14
  56ecdc:	e5947880 	ldr	r7, [r4, #2176]
  56ece0:	ebf87571 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56ece4:	e59f30c0 	ldr	r3, [pc, #192]	; 56edac <_ZN9Character10initPhysicEv+0x394>
  56ece8:	eddf7a24 	flds	s15, [pc, #144]
  56ecec:	e7951006 	ldr	r1, [r5, r6]
  56ecf0:	e3a02000 	mov	r2, #0	; 0x0
  56ecf4:	e7953003 	ldr	r3, [r5, r3]
  56ecf8:	e2811008 	add	r1, r1, #8	; 0x8
  56ecfc:	e2833008 	add	r3, r3, #8	; 0x8
  56ed00:	edc07a02 	fsts	s15, [r0, #8]
  56ed04:	e5804000 	str	r4, [r0]
  56ed08:	edc07a01 	fsts	s15, [r0, #4]
  56ed0c:	e5802010 	str	r2, [r0, #16]
  56ed10:	e580200c 	str	r2, [r0, #12]
  56ed14:	e58700a4 	str	r0, [r7, #164]
  56ed18:	e58d305c 	str	r3, [sp, #92]
  56ed1c:	e58d103c 	str	r1, [sp, #60]
  56ed20:	eaffff45 	b	56ea3c <_ZN9Character10initPhysicEv+0x24>
  56ed24:	e59f0084 	ldr	r0, [pc, #132]	; 56edb0 <_ZN9Character10initPhysicEv+0x398>
  56ed28:	e3a010a6 	mov	r1, #166	; 0xa6
  56ed2c:	e59f2080 	ldr	r2, [pc, #128]	; 56edb4 <_ZN9Character10initPhysicEv+0x39c>
  56ed30:	e59f3080 	ldr	r3, [pc, #128]	; 56edb8 <_ZN9Character10initPhysicEv+0x3a0>
  56ed34:	e08f0000 	add	r0, pc, r0
  56ed38:	e08f2002 	add	r2, pc, r2
  56ed3c:	e08f3003 	add	r3, pc, r3
  56ed40:	ebf8098e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56ed44:	e5943024 	ldr	r3, [r4, #36]
  56ed48:	eaffffb6 	b	56ec28 <_ZN9Character10initPhysicEv+0x210>
  56ed4c:	e59f1068 	ldr	r1, [pc, #104]	; 56edbc <_ZN9Character10initPhysicEv+0x3a4>
  56ed50:	e3012327 	movw	r2, #4903	; 0x1327
  56ed54:	e3a03001 	mov	r3, #1	; 0x1
  56ed58:	e3a000a0 	mov	r0, #160	; 0xa0
  56ed5c:	e08f1001 	add	r1, pc, r1
  56ed60:	ebf87551 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56ed64:	e3a01001 	mov	r1, #1	; 0x1
  56ed68:	e1a02006 	mov	r2, r6
  56ed6c:	e1a03001 	mov	r3, r1
  56ed70:	e1a07000 	mov	r7, r0
  56ed74:	ebf99f72 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  56ed78:	e584702c 	str	r7, [r4, #44]
  56ed7c:	eaffff36 	b	56ea5c <_ZN9Character10initPhysicEv+0x44>
  56ed80:	00000000 	.word	0x00000000
  56ed84:	42c80000 	.word	0x42c80000
  56ed88:	3feccccd 	.word	0x3feccccd
  56ed8c:	3e99999a 	.word	0x3e99999a
  56ed90:	3851b717 	.word	0x3851b717
  56ed94:	00916a70 	.word	0x00916a70
  56ed98:	0000192c 	.word	0x0000192c
  56ed9c:	000026a0 	.word	0x000026a0
  56eda0:	00003748 	.word	0x00003748
  56eda4:	0000084c 	.word	0x0000084c
  56eda8:	007df91c 	.word	0x007df91c
  56edac:	00002ff4 	.word	0x00002ff4
  56edb0:	007bb060 	.word	0x007bb060
  56edb4:	007e0c48 	.word	0x007e0c48
  56edb8:	007bb094 	.word	0x007bb094
  56edbc:	007df894 	.word	0x007df894
