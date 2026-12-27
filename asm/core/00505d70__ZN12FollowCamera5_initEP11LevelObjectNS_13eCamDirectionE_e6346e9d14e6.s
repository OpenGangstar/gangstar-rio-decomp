/* _ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE
 * FollowCamera::_init(LevelObject*, FollowCamera::eCamDirection)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20466
 * Address: 0x00505d70  Size: 0x494
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 20466
 * Status: analysis listing
 */

00505d70 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE>:
  505d70:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  505d74:	ed2d8b02 	vstmdb	sp!, {d8}
  505d78:	e1a04000 	mov	r4, r0
  505d7c:	e24dd0f4 	sub	sp, sp, #244	; 0xf4
  505d80:	e1a06002 	mov	r6, r2
  505d84:	e3a02000 	mov	r2, #0	; 0x0
  505d88:	e59f5458 	ldr	r5, [pc, #1112]	; 5061e8 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x478>
  505d8c:	ebffeca0 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  505d90:	e5943004 	ldr	r3, [r4, #4]
  505d94:	e08f5005 	add	r5, pc, r5
  505d98:	e3530000 	cmp	r3, #0	; 0x0
  505d9c:	0a000007 	beq	505dc0 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x50>
  505da0:	e1a00003 	mov	r0, r3
  505da4:	e5933000 	ldr	r3, [r3]
  505da8:	e1a0e00f 	mov	lr, pc
  505dac:	e593f068 	ldr	pc, [r3, #104]
  505db0:	e3500000 	cmp	r0, #0	; 0x0
  505db4:	03a03001 	moveq	r3, #1	; 0x1
  505db8:	05c43050 	strbeq	r3, [r4, #80]
  505dbc:	1a000002 	bne	505dcc <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x5c>
  505dc0:	e28dd0f4 	add	sp, sp, #244	; 0xf4
  505dc4:	ecbd8b02 	vldmia	sp!, {d8}
  505dc8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  505dcc:	e1a00004 	mov	r0, r4
  505dd0:	e5941064 	ldr	r1, [r4, #100]
  505dd4:	eb0002e5 	bl	506970 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE>
  505dd8:	e1a0000d 	mov	r0, sp
  505ddc:	e3a08000 	mov	r8, #0	; 0x0
  505de0:	e5cd8040 	strb	r8, [sp, #64]
  505de4:	ebfbbbe9 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  505de8:	e59f23fc 	ldr	r2, [pc, #1020]	; 5061ec <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x47c>
  505dec:	e5943040 	ldr	r3, [r4, #64]
  505df0:	e5cd8040 	strb	r8, [sp, #64]
  505df4:	e7952002 	ldr	r2, [r5, r2]
  505df8:	edd27a00 	flds	s15, [r2]
  505dfc:	eef17a67 	fnegs	s15, s15
  505e00:	e59f23e8 	ldr	r2, [pc, #1000]	; 5061f0 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x480>
  505e04:	e7952002 	ldr	r2, [r5, r2]
  505e08:	ed927a00 	flds	s14, [r2]
  505e0c:	edcd7a0d 	fsts	s15, [sp, #52]
  505e10:	ed8d7a0e 	fsts	s14, [sp, #56]
  505e14:	e5930000 	ldr	r0, [r3]
  505e18:	e1500008 	cmp	r0, r8
  505e1c:	0a00008f 	beq	506060 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2f0>
  505e20:	e59f83cc 	ldr	r8, [pc, #972]	; 5061f4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x484>
  505e24:	e7953008 	ldr	r3, [r5, r8]
  505e28:	e5933000 	ldr	r3, [r3]
  505e2c:	e3530002 	cmp	r3, #2	; 0x2
  505e30:	0a00008b 	beq	506064 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2f4>
  505e34:	e1a0100d 	mov	r1, sp
  505e38:	e28d70ec 	add	r7, sp, #236	; 0xec
  505e3c:	eb064800 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  505e40:	e5943040 	ldr	r3, [r4, #64]
  505e44:	e3a01001 	mov	r1, #1	; 0x1
  505e48:	e5933000 	ldr	r3, [r3]
  505e4c:	e1a00003 	mov	r0, r3
  505e50:	e5933000 	ldr	r3, [r3]
  505e54:	e1a0e00f 	mov	lr, pc
  505e58:	e593f054 	ldr	pc, [r3, #84]
  505e5c:	e5942004 	ldr	r2, [r4, #4]
  505e60:	e5943040 	ldr	r3, [r4, #64]
  505e64:	e1a00007 	mov	r0, r7
  505e68:	e5928024 	ldr	r8, [r2, #36]
  505e6c:	e5931000 	ldr	r1, [r3]
  505e70:	e5983000 	ldr	r3, [r8]
  505e74:	e593a070 	ldr	sl, [r3, #112]
  505e78:	eb005ddf 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  505e7c:	e1a00008 	mov	r0, r8
  505e80:	e1a01007 	mov	r1, r7
  505e84:	e12fff3a 	blx	sl
  505e88:	e59d30ec 	ldr	r3, [sp, #236]
  505e8c:	e3530000 	cmp	r3, #0	; 0x0
  505e90:	0a000003 	beq	505ea4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x134>
  505e94:	e5932000 	ldr	r2, [r3]
  505e98:	e512000c 	ldr	r0, [r2, #-12]
  505e9c:	e0830000 	add	r0, r3, r0
  505ea0:	ebfa0dcd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  505ea4:	e5943004 	ldr	r3, [r4, #4]
  505ea8:	e3a01001 	mov	r1, #1	; 0x1
  505eac:	e5930024 	ldr	r0, [r3, #36]
  505eb0:	eb064b92 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  505eb4:	e28d00e0 	add	r0, sp, #224	; 0xe0
  505eb8:	e5941040 	ldr	r1, [r4, #64]
  505ebc:	ebfa29bc 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505ec0:	e5940004 	ldr	r0, [r4, #4]
  505ec4:	eddf7ac5 	flds	s15, [pc, #788]
  505ec8:	edcd7a37 	fsts	s15, [sp, #220]
  505ecc:	e3500000 	cmp	r0, #0	; 0x0
  505ed0:	edcd7a35 	fsts	s15, [sp, #212]
  505ed4:	edcd7a36 	fsts	s15, [sp, #216]
  505ed8:	eddd7a3a 	flds	s15, [sp, #232]
  505edc:	edc47a13 	fsts	s15, [r4, #76]
  505ee0:	0a000007 	beq	505f04 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x194>
  505ee4:	e590304c 	ldr	r3, [r0, #76]
  505ee8:	e3a08002 	mov	r8, #2	; 0x2
  505eec:	e3a09000 	mov	r9, #0	; 0x0
  505ef0:	e1c3a1d8 	ldrd	sl, [r3, #24]
  505ef4:	e00a2008 	and	r2, sl, r8
  505ef8:	e00b3009 	and	r3, fp, r9
  505efc:	e1921003 	orrs	r1, r2, r3
  505f00:	1a000008 	bne	505f28 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x1b8>
  505f04:	e3560005 	cmp	r6, #5	; 0x5
  505f08:	908ff106 	addls	pc, pc, r6, lsl #2
  505f0c:	ea000028 	b	505fb4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x244>
  505f10:	ea00001c 	b	505f88 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x218>
  505f14:	ea00008b 	b	506148 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3d8>
  505f18:	ea000092 	b	506168 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3f8>
  505f1c:	ea00009d 	b	506198 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x428>
  505f20:	ea0000a4 	b	5061b8 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x448>
  505f24:	ea00005f 	b	5060a8 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x338>
  505f28:	e280006c 	add	r0, r0, #108	; 0x6c
  505f2c:	e3a010b5 	mov	r1, #181	; 0xb5
  505f30:	ebff1d12 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  505f34:	e3500000 	cmp	r0, #0	; 0x0
  505f38:	0afffff1 	beq	505f04 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x194>
  505f3c:	e5941004 	ldr	r1, [r4, #4]
  505f40:	e3510000 	cmp	r1, #0	; 0x0
  505f44:	0a000093 	beq	506198 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x428>
  505f48:	e591304c 	ldr	r3, [r1, #76]
  505f4c:	e1c361d8 	ldrd	r6, [r3, #24]
  505f50:	e0062008 	and	r2, r6, r8
  505f54:	e0073009 	and	r3, r7, r9
  505f58:	e1920003 	orrs	r0, r2, r3
  505f5c:	0a00008d 	beq	506198 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x428>
  505f60:	e30038b8 	movw	r3, #2232	; 0x8b8
  505f64:	e3a00101 	mov	r0, #1073741824	; 0x40000000
  505f68:	e18160d3 	ldrd	r6, [r1, r3]
  505f6c:	e3a01000 	mov	r1, #0	; 0x0
  505f70:	e0062000 	and	r2, r6, r0
  505f74:	e0073001 	and	r3, r7, r1
  505f78:	e3520101 	cmp	r2, #1073741824	; 0x40000000
  505f7c:	1a000085 	bne	506198 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x428>
  505f80:	e3530000 	cmp	r3, #0	; 0x0
  505f84:	1a000083 	bne	506198 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x428>
  505f88:	e28d60c8 	add	r6, sp, #200	; 0xc8
  505f8c:	e5941040 	ldr	r1, [r4, #64]
  505f90:	e1a00006 	mov	r0, r6
  505f94:	ebfe831e 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  505f98:	e1a01006 	mov	r1, r6
  505f9c:	e28d00bc 	add	r0, sp, #188	; 0xbc
  505fa0:	eb00376d 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  505fa4:	eddd7a2f 	flds	s15, [sp, #188]
  505fa8:	edcd7a35 	fsts	s15, [sp, #212]
  505fac:	eddd7a30 	flds	s15, [sp, #192]
  505fb0:	edcd7a36 	fsts	s15, [sp, #216]
  505fb4:	e28d00d4 	add	r0, sp, #212	; 0xd4
  505fb8:	eddf7a88 	flds	s15, [pc, #544]
  505fbc:	edcd7a37 	fsts	s15, [sp, #220]
  505fc0:	ebfbba04 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  505fc4:	e59f322c 	ldr	r3, [pc, #556]	; 5061f8 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x488>
  505fc8:	e7953003 	ldr	r3, [r5, r3]
  505fcc:	edd38a00 	flds	s17, [r3]
  505fd0:	eeb76ae8 	fcvtds	d6, s17
  505fd4:	e59f3220 	ldr	r3, [pc, #544]	; 5061fc <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x48c>
  505fd8:	e7953003 	ldr	r3, [r5, r3]
  505fdc:	ed937a00 	flds	s14, [r3]
  505fe0:	ee266b06 	fmuld	d6, d6, d6
  505fe4:	eeb77ac7 	fcvtds	d7, s14
  505fe8:	ee176b07 	fmscd	d6, d7, d7
  505fec:	eeb17bc6 	fsqrtd	d7, d6
  505ff0:	eeb47b47 	fcmpd	d7, d7
  505ff4:	eef1fa10 	fmstat
  505ff8:	1a000014 	bne	506050 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  505ffc:	eeb78bc7 	fcvtsd	s16, d7
  506000:	e28d0044 	add	r0, sp, #68	; 0x44
  506004:	e5941040 	ldr	r1, [r4, #64]
  506008:	ebfa2969 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50600c:	eddd7a37 	flds	s15, [sp, #220]
  506010:	ed9d7a13 	flds	s14, [sp, #76]
  506014:	ed9d6a35 	flds	s12, [sp, #212]
  506018:	eddd6a11 	flds	s13, [sp, #68]
  50601c:	e1a00004 	mov	r0, r4
  506020:	e28d1050 	add	r1, sp, #80	; 0x50
  506024:	ee087a67 	fnmacs	s14, s16, s15
  506028:	eddd7a12 	flds	s15, [sp, #72]
  50602c:	ee486a46 	fnmacs	s13, s16, s12
  506030:	ed9d6a36 	flds	s12, [sp, #216]
  506034:	ee487a46 	fnmacs	s15, s16, s12
  506038:	edcd6a14 	fsts	s13, [sp, #80]
  50603c:	ee788a87 	fadds	s17, s17, s14
  506040:	edcd7a15 	fsts	s15, [sp, #84]
  506044:	edcd8a16 	fsts	s17, [sp, #88]
  506048:	ebffec17 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  50604c:	eaffff5b 	b	505dc0 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x50>
  506050:	ec510b16 	vmov	r0, r1, d6
  506054:	ebf9aa23 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  506058:	ec410b17 	vmov	d7, r0, r1
  50605c:	eaffffe6 	b	505ffc <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x28c>
  506060:	e59f818c 	ldr	r8, [pc, #396]	; 5061f4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x484>
  506064:	e59f1194 	ldr	r1, [pc, #404]	; 506200 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x490>
  506068:	e3a0203e 	mov	r2, #62	; 0x3e
  50606c:	e3a03001 	mov	r3, #1	; 0x1
  506070:	e3a00f4a 	mov	r0, #296	; 0x128
  506074:	e08f1001 	add	r1, pc, r1
  506078:	ebfa188b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  50607c:	e3a01000 	mov	r1, #0	; 0x0
  506080:	e1a0a000 	mov	sl, r0
  506084:	eb05f043 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  506088:	e5942040 	ldr	r2, [r4, #64]
  50608c:	e7953008 	ldr	r3, [r5, r8]
  506090:	e582a000 	str	sl, [r2]
  506094:	e3a02000 	mov	r2, #0	; 0x0
  506098:	e5832000 	str	r2, [r3]
  50609c:	e5943040 	ldr	r3, [r4, #64]
  5060a0:	e5930000 	ldr	r0, [r3]
  5060a4:	eaffff62 	b	505e34 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0xc4>
  5060a8:	e5943004 	ldr	r3, [r4, #4]
  5060ac:	eeff5a00 	fconsts	s11, #240
  5060b0:	eddf7a4a 	flds	s15, [pc, #296]
  5060b4:	edcd7a1d 	fsts	s15, [sp, #116]
  5060b8:	e2832e57 	add	r2, r3, #1392	; 0x570
  5060bc:	edcd7a1e 	fsts	s15, [sp, #120]
  5060c0:	edcd7a1f 	fsts	s15, [sp, #124]
  5060c4:	e2822008 	add	r2, r2, #8	; 0x8
  5060c8:	ed927a00 	flds	s14, [r2]
  5060cc:	e2832e57 	add	r2, r3, #1392	; 0x570
  5060d0:	ed8d7a1d 	fsts	s14, [sp, #116]
  5060d4:	e2822004 	add	r2, r2, #4	; 0x4
  5060d8:	ed926a00 	flds	s12, [r2]
  5060dc:	e2831e57 	add	r1, r3, #1392	; 0x570
  5060e0:	e28d6068 	add	r6, sp, #104	; 0x68
  5060e4:	e2811004 	add	r1, r1, #4	; 0x4
  5060e8:	e1a00006 	mov	r0, r6
  5060ec:	eef76a00 	fconsts	s13, #112
  5060f0:	eeb16a46 	fnegs	s12, s12
  5060f4:	ed8d6a1e 	fsts	s12, [sp, #120]
  5060f8:	e5d33556 	ldrb	r3, [r3, #1366]
  5060fc:	e3530000 	cmp	r3, #0	; 0x0
  506100:	1ef06a65 	fcpysne	s13, s11
  506104:	ee266a86 	fmuls	s12, s13, s12
  506108:	ee267a87 	fmuls	s14, s13, s14
  50610c:	eddf6a34 	flds	s13, [pc, #208]
  506110:	ed8d6a1e 	fsts	s12, [sp, #120]
  506114:	1ef07a66 	fcpysne	s15, s13
  506118:	ed8d7a1d 	fsts	s14, [sp, #116]
  50611c:	edcd7a1f 	fsts	s15, [sp, #124]
  506120:	eb00370d 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  506124:	e1a01006 	mov	r1, r6
  506128:	e28d005c 	add	r0, sp, #92	; 0x5c
  50612c:	e28d2074 	add	r2, sp, #116	; 0x74
  506130:	ebfbb998 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  506134:	eddd7a17 	flds	s15, [sp, #92]
  506138:	edcd7a35 	fsts	s15, [sp, #212]
  50613c:	eddd7a18 	flds	s15, [sp, #96]
  506140:	edcd7a36 	fsts	s15, [sp, #216]
  506144:	eaffff9a 	b	505fb4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x244>
  506148:	e28d00b0 	add	r0, sp, #176	; 0xb0
  50614c:	e5941040 	ldr	r1, [r4, #64]
  506150:	ebfe82af 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  506154:	eddd7a2c 	flds	s15, [sp, #176]
  506158:	edcd7a35 	fsts	s15, [sp, #212]
  50615c:	eddd7a2d 	flds	s15, [sp, #180]
  506160:	edcd7a36 	fsts	s15, [sp, #216]
  506164:	eaffff92 	b	505fb4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x244>
  506168:	e28d60a4 	add	r6, sp, #164	; 0xa4
  50616c:	e5941040 	ldr	r1, [r4, #64]
  506170:	e1a00006 	mov	r0, r6
  506174:	ebfe8292 	bl	4a6bc4 <_ZNK6Camera6LookAt8getRightEv>
  506178:	e1a01006 	mov	r1, r6
  50617c:	e28d0098 	add	r0, sp, #152	; 0x98
  506180:	eb0036f5 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  506184:	eddd7a26 	flds	s15, [sp, #152]
  506188:	edcd7a35 	fsts	s15, [sp, #212]
  50618c:	eddd7a27 	flds	s15, [sp, #156]
  506190:	edcd7a36 	fsts	s15, [sp, #216]
  506194:	eaffff86 	b	505fb4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x244>
  506198:	e28d008c 	add	r0, sp, #140	; 0x8c
  50619c:	e5941040 	ldr	r1, [r4, #64]
  5061a0:	ebfe8287 	bl	4a6bc4 <_ZNK6Camera6LookAt8getRightEv>
  5061a4:	eddd7a23 	flds	s15, [sp, #140]
  5061a8:	edcd7a35 	fsts	s15, [sp, #212]
  5061ac:	eddd7a24 	flds	s15, [sp, #144]
  5061b0:	edcd7a36 	fsts	s15, [sp, #216]
  5061b4:	eaffff7e 	b	505fb4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x244>
  5061b8:	e5941004 	ldr	r1, [r4, #4]
  5061bc:	e28d0080 	add	r0, sp, #128	; 0x80
  5061c0:	e2811e57 	add	r1, r1, #1392	; 0x570
  5061c4:	e2811004 	add	r1, r1, #4	; 0x4
  5061c8:	eb0036e3 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  5061cc:	eddd7a20 	flds	s15, [sp, #128]
  5061d0:	edcd7a35 	fsts	s15, [sp, #212]
  5061d4:	eddd7a21 	flds	s15, [sp, #132]
  5061d8:	edcd7a36 	fsts	s15, [sp, #216]
  5061dc:	eaffff74 	b	505fb4 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x244>
  5061e0:	00000000 	.word	0x00000000
  5061e4:	80000000 	.word	0x80000000
  5061e8:	0097f710 	.word	0x0097f710
  5061ec:	0000359c 	.word	0x0000359c
  5061f0:	000019bc 	.word	0x000019bc
  5061f4:	00002d64 	.word	0x00002d64
  5061f8:	00002b4c 	.word	0x00002b4c
  5061fc:	00000bb0 	.word	0x00000bb0
  506200:	0083df30 	.word	0x0083df30
