/* _ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ScriptManager::playCinematic(char const*, char const*, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34382
 * Address: 0x00559cb8  Size: 0x1020
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34382
 * Status: analysis listing
 */

00559cb8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  559cb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  559cbc:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  559cc0:	e1a05000 	mov	r5, r0
  559cc4:	e1a06003 	mov	r6, r3
  559cc8:	e58d2028 	str	r2, [sp, #40]
  559ccc:	e58d1020 	str	r1, [sp, #32]
  559cd0:	ebffe50c 	bl	553108 <_ZN13ScriptManager18cleanCinematicNodeEv>
  559cd4:	ebfd9af7 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  559cd8:	e3a01001 	mov	r1, #1	; 0x1
  559cdc:	ebfda206 	bl	4c24fc <_ZN8SpawnMgr5PauseEb>
  559ce0:	e3a02000 	mov	r2, #0	; 0x0
  559ce4:	eddf7ac1 	flds	s15, [pc, #772]
  559ce8:	e5c525a8 	strb	r2, [r5, #1448]
  559cec:	ee173a90 	fmrs	r3, s15
  559cf0:	e5c52576 	strb	r2, [r5, #1398]
  559cf4:	e585356c 	str	r3, [r5, #1388]
  559cf8:	e5957570 	ldr	r7, [r5, #1392]
  559cfc:	e5966000 	ldr	r6, [r6]
  559d00:	e59f42ec 	ldr	r4, [pc, #748]	; 559ff4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x33c>
  559d04:	e1570006 	cmp	r7, r6
  559d08:	e08f4004 	add	r4, pc, r4
  559d0c:	0a0002a5 	beq	55a7a8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xaf0>
  559d10:	e246600c 	sub	r6, r6, #12	; 0xc
  559d14:	e5963008 	ldr	r3, [r6, #8]
  559d18:	e3530000 	cmp	r3, #0	; 0x0
  559d1c:	ba0002e1 	blt	55a8a8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbf0>
  559d20:	e59f3338 	ldr	r3, [pc, #824]	; 55a060 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a8>
  559d24:	e7943003 	ldr	r3, [r4, r3]
  559d28:	e1560003 	cmp	r6, r3
  559d2c:	e58d3018 	str	r3, [sp, #24]
  559d30:	1a0003d1 	bne	55ac7c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xfc4>
  559d34:	e59dc018 	ldr	ip, [sp, #24]
  559d38:	e286600c 	add	r6, r6, #12	; 0xc
  559d3c:	e247700c 	sub	r7, r7, #12	; 0xc
  559d40:	e157000c 	cmp	r7, ip
  559d44:	1a0003c3 	bne	55ac58 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xfa0>
  559d48:	e1a07006 	mov	r7, r6
  559d4c:	e5856570 	str	r6, [r5, #1392]
  559d50:	e517300c 	ldr	r3, [r7, #-12]
  559d54:	e3530000 	cmp	r3, #0	; 0x0
  559d58:	13a03001 	movne	r3, #1	; 0x1
  559d5c:	15c53574 	strbne	r3, [r5, #1396]
  559d60:	13a03000 	movne	r3, #0	; 0x0
  559d64:	15c53575 	strbne	r3, [r5, #1397]
  559d68:	e59f3288 	ldr	r3, [pc, #648]	; 559ff8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x340>
  559d6c:	e7943003 	ldr	r3, [r4, r3]
  559d70:	e5933000 	ldr	r3, [r3]
  559d74:	e58d3010 	str	r3, [sp, #16]
  559d78:	e5933b8c 	ldr	r3, [r3, #2956]
  559d7c:	e3530000 	cmp	r3, #0	; 0x0
  559d80:	0a000009 	beq	559dac <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf4>
  559d84:	e28d6070 	add	r6, sp, #112	; 0x70
  559d88:	e1a01003 	mov	r1, r3
  559d8c:	e1a00006 	mov	r0, r6
  559d90:	e5933000 	ldr	r3, [r3]
  559d94:	e1a0e00f 	mov	lr, pc
  559d98:	e593f06c 	ldr	pc, [r3, #108]
  559d9c:	e59d0010 	ldr	r0, [sp, #16]
  559da0:	e1a01006 	mov	r1, r6
  559da4:	e3a02000 	mov	r2, #0	; 0x0
  559da8:	eb0065a5 	bl	573444 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>
  559dac:	e1a06005 	mov	r6, r5
  559db0:	e5b605a0 	ldr	r0, [r6, #1440]!
  559db4:	e1560000 	cmp	r6, r0
  559db8:	0a000004 	beq	559dd0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118>
  559dbc:	e5907000 	ldr	r7, [r0]
  559dc0:	ebf8ca27 	bl	38c664 <_ZdlPv>
  559dc4:	e1560007 	cmp	r6, r7
  559dc8:	e1a00007 	mov	r0, r7
  559dcc:	1afffffa 	bne	559dbc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x104>
  559dd0:	e59f2224 	ldr	r2, [pc, #548]	; 559ffc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x344>
  559dd4:	e3a01000 	mov	r1, #0	; 0x0
  559dd8:	e59f3220 	ldr	r3, [pc, #544]	; 55a000 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x348>
  559ddc:	e28d909c 	add	r9, sp, #156	; 0x9c
  559de0:	e58d2024 	str	r2, [sp, #36]
  559de4:	e58565a4 	str	r6, [r5, #1444]
  559de8:	e58565a0 	str	r6, [r5, #1440]
  559dec:	e7942003 	ldr	r2, [r4, r3]
  559df0:	e59dc024 	ldr	ip, [sp, #36]
  559df4:	e59f3208 	ldr	r3, [pc, #520]	; 55a004 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x34c>
  559df8:	e794000c 	ldr	r0, [r4, ip]
  559dfc:	e7943003 	ldr	r3, [r4, r3]
  559e00:	eb0211b1 	bl	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  559e04:	e59d0010 	ldr	r0, [sp, #16]
  559e08:	ebfffdee 	bl	5595c8 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject>
  559e0c:	e59d2010 	ldr	r2, [sp, #16]
  559e10:	e59d1020 	ldr	r1, [sp, #32]
  559e14:	e1a00009 	mov	r0, r9
  559e18:	e5923008 	ldr	r3, [r2, #8]
  559e1c:	e3833902 	orr	r3, r3, #32768	; 0x8000
  559e20:	e5823008 	str	r3, [r2, #8]
  559e24:	e28d20a4 	add	r2, sp, #164	; 0xa4
  559e28:	ebfa6c86 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  559e2c:	e59d809c 	ldr	r8, [sp, #156]
  559e30:	e518a00c 	ldr	sl, [r8, #-12]
  559e34:	e35a0004 	cmp	sl, #4	; 0x4
  559e38:	8a00022b 	bhi	55a6ec <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa34>
  559e3c:	e59f11c4 	ldr	r1, [pc, #452]	; 55a008 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x350>
  559e40:	e1a00009 	mov	r0, r9
  559e44:	e08f1001 	add	r1, pc, r1
  559e48:	ebfaadfd 	bl	405644 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKc>
  559e4c:	e59d809c 	ldr	r8, [sp, #156]
  559e50:	e28d3038 	add	r3, sp, #56	; 0x38
  559e54:	e1a01008 	mov	r1, r8
  559e58:	e1a00003 	mov	r0, r3
  559e5c:	e3a02000 	mov	r2, #0	; 0x0
  559e60:	e58d301c 	str	r3, [sp, #28]
  559e64:	eb095c76 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  559e68:	e59d6038 	ldr	r6, [sp, #56]
  559e6c:	e3560000 	cmp	r6, #0	; 0x0
  559e70:	0a000250 	beq	55a7b8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb00>
  559e74:	ebf8ddd3 	bl	3915c8 <_Z14GetVideoDriverv>
  559e78:	e59d101c 	ldr	r1, [sp, #28]
  559e7c:	e3a03003 	mov	r3, #3	; 0x3
  559e80:	e1a02000 	mov	r2, r0
  559e84:	e28d0098 	add	r0, sp, #152	; 0x98
  559e88:	eb097fc1 	bl	7b9d94 <_ZNK6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEj>
  559e8c:	e59d6098 	ldr	r6, [sp, #152]
  559e90:	e3560000 	cmp	r6, #0	; 0x0
  559e94:	0a000005 	beq	559eb0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f8>
  559e98:	e5963000 	ldr	r3, [r6]
  559e9c:	e3a01001 	mov	r1, #1	; 0x1
  559ea0:	e513000c 	ldr	r0, [r3, #-12]
  559ea4:	e2800004 	add	r0, r0, #4	; 0x4
  559ea8:	e0860000 	add	r0, r6, r0
  559eac:	ebf8b363 	bl	386c40 <__aeabi_uwrite8+0x610>
  559eb0:	e5953540 	ldr	r3, [r5, #1344]
  559eb4:	e5856540 	str	r6, [r5, #1344]
  559eb8:	e3530000 	cmp	r3, #0	; 0x0
  559ebc:	0a000003 	beq	559ed0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x218>
  559ec0:	e5932000 	ldr	r2, [r3]
  559ec4:	e512000c 	ldr	r0, [r2, #-12]
  559ec8:	e0830000 	add	r0, r3, r0
  559ecc:	ebf8bdc2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  559ed0:	e59d3098 	ldr	r3, [sp, #152]
  559ed4:	e3530000 	cmp	r3, #0	; 0x0
  559ed8:	0a000003 	beq	559eec <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x234>
  559edc:	e5932000 	ldr	r2, [r3]
  559ee0:	e512000c 	ldr	r0, [r2, #-12]
  559ee4:	e0830000 	add	r0, r3, r0
  559ee8:	ebf8bdbb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  559eec:	e5950540 	ldr	r0, [r5, #1344]
  559ef0:	e3a03000 	mov	r3, #0	; 0x0
  559ef4:	e58d306c 	str	r3, [sp, #108]
  559ef8:	e1500003 	cmp	r0, r3
  559efc:	e58d3064 	str	r3, [sp, #100]
  559f00:	e58d3068 	str	r3, [sp, #104]
  559f04:	0a00027b 	beq	55a8f8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc40>
  559f08:	e306176c 	movw	r1, #26476	; 0x676c
  559f0c:	e28d2064 	add	r2, sp, #100	; 0x64
  559f10:	e3471468 	movt	r1, #29800	; 0x7468
  559f14:	e59f80f0 	ldr	r8, [pc, #240]	; 55a00c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x354>
  559f18:	eb04fac4 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  559f1c:	e59fc0ec 	ldr	ip, [pc, #236]	; 55a010 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x358>
  559f20:	e59f3130 	ldr	r3, [pc, #304]	; 55a058 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a0>
  559f24:	e08f8008 	add	r8, pc, r8
  559f28:	e59d7064 	ldr	r7, [sp, #100]
  559f2c:	e1a06005 	mov	r6, r5
  559f30:	e59f90dc 	ldr	r9, [pc, #220]	; 55a014 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x35c>
  559f34:	e1a0b003 	mov	fp, r3
  559f38:	e59fa0d8 	ldr	sl, [pc, #216]	; 55a018 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x360>
  559f3c:	e58dc014 	str	ip, [sp, #20]
  559f40:	ea000007 	b	559f64 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ac>
  559f44:	e794000a 	ldr	r0, [r4, sl]
  559f48:	e1a01005 	mov	r1, r5
  559f4c:	eb01f7a6 	bl	5d7dec <_ZN7DayTime12AddCineLightEPN6glitch5scene15CLightSceneNodeE>
  559f50:	e1a00005 	mov	r0, r5
  559f54:	e5953000 	ldr	r3, [r5]
  559f58:	e3a01000 	mov	r1, #0	; 0x0
  559f5c:	e1a0e00f 	mov	lr, pc
  559f60:	e593f054 	ldr	pc, [r3, #84]
  559f64:	e59d0068 	ldr	r0, [sp, #104]
  559f68:	e1500007 	cmp	r0, r7
  559f6c:	0a00006c 	beq	55a124 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x46c>
  559f70:	e4975004 	ldr	r5, [r7], #4
  559f74:	e1a00005 	mov	r0, r5
  559f78:	e5953000 	ldr	r3, [r5]
  559f7c:	e1a0e00f 	mov	lr, pc
  559f80:	e593f038 	ldr	pc, [r3, #56]
  559f84:	e1a01008 	mov	r1, r8
  559f88:	ebf85cdb 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  559f8c:	e3500000 	cmp	r0, #0	; 0x0
  559f90:	0affffee 	beq	559f50 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x298>
  559f94:	e7943009 	ldr	r3, [r4, r9]
  559f98:	e5932000 	ldr	r2, [r3]
  559f9c:	e3120001 	tst	r2, #1	; 0x1
  559fa0:	1affffe7 	bne	559f44 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28c>
  559fa4:	e1a00003 	mov	r0, r3
  559fa8:	e58d3008 	str	r3, [sp, #8]
  559fac:	ebf85bc1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  559fb0:	e3500000 	cmp	r0, #0	; 0x0
  559fb4:	0affffe2 	beq	559f44 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28c>
  559fb8:	e794200a 	ldr	r2, [r4, sl]
  559fbc:	e1a00002 	mov	r0, r2
  559fc0:	e58d200c 	str	r2, [sp, #12]
  559fc4:	eb01db22 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  559fc8:	e59d3008 	ldr	r3, [sp, #8]
  559fcc:	e1a00003 	mov	r0, r3
  559fd0:	ebf85c66 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  559fd4:	e59d3014 	ldr	r3, [sp, #20]
  559fd8:	e59d200c 	ldr	r2, [sp, #12]
  559fdc:	e7941003 	ldr	r1, [r4, r3]
  559fe0:	e1a00002 	mov	r0, r2
  559fe4:	e794200b 	ldr	r2, [r4, fp]
  559fe8:	ebf85a8c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  559fec:	eaffffd4 	b	559f44 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28c>
  559ff0:	00000000 	.word	0x00000000
  559ff4:	0092b79c 	.word	0x0092b79c
  559ff8:	00003748 	.word	0x00003748
  559ffc:	00003600 	.word	0x00003600
  55a000:	00003f9c 	.word	0x00003f9c
  55a004:	000023e4 	.word	0x000023e4
  55a008:	007f48e4 	.word	0x007f48e4
  55a00c:	007f201c 	.word	0x007f201c
  55a010:	00003878 	.word	0x00003878
  55a014:	00002a20 	.word	0x00002a20
  55a018:	000037d8 	.word	0x000037d8
  55a01c:	00001984 	.word	0x00001984
  55a020:	007f1d88 	.word	0x007f1d88
  55a024:	007cfb74 	.word	0x007cfb74
  55a028:	007f1e88 	.word	0x007f1e88
  55a02c:	007cfb98 	.word	0x007cfb98
  55a030:	007f1c34 	.word	0x007f1c34
  55a034:	00003e48 	.word	0x00003e48
  55a038:	0000305c 	.word	0x0000305c
  55a03c:	007f1adc 	.word	0x007f1adc
  55a040:	000038c4 	.word	0x000038c4
  55a044:	000016dc 	.word	0x000016dc
  55a048:	0000469c 	.word	0x0000469c
  55a04c:	007f402c 	.word	0x007f402c
  55a050:	00003804 	.word	0x00003804
  55a054:	0000265c 	.word	0x0000265c
  55a058:	00001838 	.word	0x00001838
  55a05c:	007f17f0 	.word	0x007f17f0
  55a060:	000041b8 	.word	0x000041b8
  55a064:	007cf4b4 	.word	0x007cf4b4
  55a068:	007f17d0 	.word	0x007f17d0
  55a06c:	007cf4e8 	.word	0x007cf4e8
  55a070:	007cf48c 	.word	0x007cf48c
  55a074:	007f17a8 	.word	0x007f17a8
  55a078:	007cf4c0 	.word	0x007cf4c0
  55a07c:	007cf464 	.word	0x007cf464
  55a080:	007f1780 	.word	0x007f1780
  55a084:	007cf498 	.word	0x007cf498
  55a088:	007f1600 	.word	0x007f1600
  55a08c:	007cf3c4 	.word	0x007cf3c4
  55a090:	007f16e0 	.word	0x007f16e0
  55a094:	007cf3f8 	.word	0x007cf3f8
  55a098:	007cf39c 	.word	0x007cf39c
  55a09c:	007f16b8 	.word	0x007f16b8
  55a0a0:	007cf3d0 	.word	0x007cf3d0
  55a0a4:	007cf374 	.word	0x007cf374
  55a0a8:	007f1690 	.word	0x007f1690
  55a0ac:	007cf3a8 	.word	0x007cf3a8
  55a0b0:	007cf34c 	.word	0x007cf34c
  55a0b4:	007f1668 	.word	0x007f1668
  55a0b8:	007cf380 	.word	0x007cf380
  55a0bc:	007cf324 	.word	0x007cf324
  55a0c0:	007f1640 	.word	0x007f1640
  55a0c4:	007cf358 	.word	0x007cf358
  55a0c8:	007cf2fc 	.word	0x007cf2fc
  55a0cc:	007f1618 	.word	0x007f1618
  55a0d0:	007cf330 	.word	0x007cf330
  55a0d4:	007f10dc 	.word	0x007f10dc
  55a0d8:	000025b4 	.word	0x000025b4
  55a0dc:	007cf21c 	.word	0x007cf21c
  55a0e0:	007f158c 	.word	0x007f158c
  55a0e4:	007cf250 	.word	0x007cf250
  55a0e8:	007cf1f4 	.word	0x007cf1f4
  55a0ec:	007f1510 	.word	0x007f1510
  55a0f0:	007cf228 	.word	0x007cf228
  55a0f4:	007cf1cc 	.word	0x007cf1cc
  55a0f8:	007f14e8 	.word	0x007f14e8
  55a0fc:	007cf200 	.word	0x007cf200
  55a100:	007cf1a4 	.word	0x007cf1a4
  55a104:	007f14c0 	.word	0x007f14c0
  55a108:	007cf1d8 	.word	0x007cf1d8
  55a10c:	007cf17c 	.word	0x007cf17c
  55a110:	007f1498 	.word	0x007f1498
  55a114:	007cf1b0 	.word	0x007cf1b0
  55a118:	007cf154 	.word	0x007cf154
  55a11c:	007f1470 	.word	0x007f1470
  55a120:	007cf188 	.word	0x007cf188
  55a124:	e59d8064 	ldr	r8, [sp, #100]
  55a128:	e1a05006 	mov	r5, r6
  55a12c:	e1570008 	cmp	r7, r8
  55a130:	0a000015 	beq	55a18c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4d4>
  55a134:	e4986004 	ldr	r6, [r8], #4
  55a138:	e3a01001 	mov	r1, #1	; 0x1
  55a13c:	e3560000 	cmp	r6, #0	; 0x0
  55a140:	0a00000e 	beq	55a180 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c8>
  55a144:	e5963000 	ldr	r3, [r6]
  55a148:	e513900c 	ldr	r9, [r3, #-12]
  55a14c:	e086a009 	add	sl, r6, r9
  55a150:	e28a0004 	add	r0, sl, #4	; 0x4
  55a154:	ebf8b2c7 	bl	386c78 <__aeabi_uwrite8+0x648>
  55a158:	e3500000 	cmp	r0, #0	; 0x0
  55a15c:	1a000007 	bne	55a180 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c8>
  55a160:	e1a0000a 	mov	r0, sl
  55a164:	e7963009 	ldr	r3, [r6, r9]
  55a168:	e1a0e00f 	mov	lr, pc
  55a16c:	e593f008 	ldr	pc, [r3, #8]
  55a170:	e7963009 	ldr	r3, [r6, r9]
  55a174:	e1a0000a 	mov	r0, sl
  55a178:	e1a0e00f 	mov	lr, pc
  55a17c:	e593f004 	ldr	pc, [r3, #4]
  55a180:	e1570008 	cmp	r7, r8
  55a184:	1affffea 	bne	55a134 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x47c>
  55a188:	e59d0064 	ldr	r0, [sp, #100]
  55a18c:	e3500000 	cmp	r0, #0	; 0x0
  55a190:	0a000000 	beq	55a198 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4e0>
  55a194:	ebf8c8d8 	bl	38c4fc <_Z10GlitchFreePv>
  55a198:	e51fb184 	ldr	fp, [pc, #-388]	; 55a01c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x364>
  55a19c:	e5950540 	ldr	r0, [r5, #1344]
  55a1a0:	e794200b 	ldr	r2, [r4, fp]
  55a1a4:	e1a01000 	mov	r1, r0
  55a1a8:	ebfffd92 	bl	5597f8 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE>
  55a1ac:	e5951540 	ldr	r1, [r5, #1344]
  55a1b0:	e3510000 	cmp	r1, #0	; 0x0
  55a1b4:	0a0001d9 	beq	55a920 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc68>
  55a1b8:	e51f21a0 	ldr	r2, [pc, #-416]	; 55a020 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x368>
  55a1bc:	e28d0094 	add	r0, sp, #148	; 0x94
  55a1c0:	e08f2002 	add	r2, pc, r2
  55a1c4:	eb04f9fd 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  55a1c8:	e59dc094 	ldr	ip, [sp, #148]
  55a1cc:	e35c0000 	cmp	ip, #0	; 0x0
  55a1d0:	e58dc014 	str	ip, [sp, #20]
  55a1d4:	0a0001db 	beq	55a948 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc90>
  55a1d8:	e59c3000 	ldr	r3, [ip]
  55a1dc:	e513000c 	ldr	r0, [r3, #-12]
  55a1e0:	e08c0000 	add	r0, ip, r0
  55a1e4:	ebf8bcfc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  55a1e8:	e794300b 	ldr	r3, [r4, fp]
  55a1ec:	e3068db7 	movw	r8, #28087	; 0x6db7
  55a1f0:	e34b86db 	movt	r8, #46811	; 0xb6db
  55a1f4:	e593a000 	ldr	sl, [r3]
  55a1f8:	e5932004 	ldr	r2, [r3, #4]
  55a1fc:	e06a3002 	rsb	r3, sl, r2
  55a200:	e1a03143 	asr	r3, r3, #2
  55a204:	e0030398 	mul	r3, r8, r3
  55a208:	e3530000 	cmp	r3, #0	; 0x0
  55a20c:	0a000031 	beq	55a2d8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x620>
  55a210:	e51f11f4 	ldr	r1, [pc, #-500]	; 55a024 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x36c>
  55a214:	e3a03000 	mov	r3, #0	; 0x0
  55a218:	e1a07003 	mov	r7, r3
  55a21c:	e1a06005 	mov	r6, r5
  55a220:	e08f1001 	add	r1, pc, r1
  55a224:	e58d102c 	str	r1, [sp, #44]
  55a228:	e51f1208 	ldr	r1, [pc, #-520]	; 55a028 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x370>
  55a22c:	e08f1001 	add	r1, pc, r1
  55a230:	e58d1030 	str	r1, [sp, #48]
  55a234:	e51f1210 	ldr	r1, [pc, #-528]	; 55a02c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x374>
  55a238:	e08f1001 	add	r1, pc, r1
  55a23c:	e58d1034 	str	r1, [sp, #52]
  55a240:	e1a09283 	lsl	r9, r3, #5
  55a244:	e0499103 	sub	r9, r9, r3, lsl #2
  55a248:	e08a5009 	add	r5, sl, r9
  55a24c:	e79a3009 	ldr	r3, [sl, r9]
  55a250:	e1a01005 	mov	r1, r5
  55a254:	e3530000 	cmp	r3, #0	; 0x0
  55a258:	0a000016 	beq	55a2b8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x600>
  55a25c:	e595300c 	ldr	r3, [r5, #12]
  55a260:	e1a00003 	mov	r0, r3
  55a264:	e5933000 	ldr	r3, [r3]
  55a268:	e1a0e00f 	mov	lr, pc
  55a26c:	e593f070 	ldr	pc, [r3, #112]
  55a270:	e79a3009 	ldr	r3, [sl, r9]
  55a274:	e3530000 	cmp	r3, #0	; 0x0
  55a278:	0a000140 	beq	55a780 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xac8>
  55a27c:	e1a00003 	mov	r0, r3
  55a280:	e3a01001 	mov	r1, #1	; 0x1
  55a284:	e5933000 	ldr	r3, [r3]
  55a288:	e1a0e00f 	mov	lr, pc
  55a28c:	e593f054 	ldr	pc, [r3, #84]
  55a290:	e5953004 	ldr	r3, [r5, #4]
  55a294:	e5952008 	ldr	r2, [r5, #8]
  55a298:	e3a0c001 	mov	ip, #1	; 0x1
  55a29c:	e5950000 	ldr	r0, [r5]
  55a2a0:	e5961540 	ldr	r1, [r6, #1344]
  55a2a4:	e58dc000 	str	ip, [sp]
  55a2a8:	ebffd461 	bl	54f434 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b>
  55a2ac:	e794300b 	ldr	r3, [r4, fp]
  55a2b0:	e593a000 	ldr	sl, [r3]
  55a2b4:	e5932004 	ldr	r2, [r3, #4]
  55a2b8:	e06a1002 	rsb	r1, sl, r2
  55a2bc:	e2877001 	add	r7, r7, #1	; 0x1
  55a2c0:	e1a03007 	mov	r3, r7
  55a2c4:	e1a01141 	asr	r1, r1, #2
  55a2c8:	e0010198 	mul	r1, r8, r1
  55a2cc:	e1510007 	cmp	r1, r7
  55a2d0:	8affffda 	bhi	55a240 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x588>
  55a2d4:	e1a05006 	mov	r5, r6
  55a2d8:	e59d0014 	ldr	r0, [sp, #20]
  55a2dc:	e5903000 	ldr	r3, [r0]
  55a2e0:	e1a0e00f 	mov	lr, pc
  55a2e4:	e593f0a4 	ldr	pc, [r3, #164]
  55a2e8:	e51f32b8 	ldr	r3, [pc, #-696]	; 55a038 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x380>
  55a2ec:	e7943003 	ldr	r3, [r4, r3]
  55a2f0:	edd07a00 	flds	s15, [r0]
  55a2f4:	edc37a00 	fsts	s15, [r3]
  55a2f8:	edd07a01 	flds	s15, [r0, #4]
  55a2fc:	edc37a01 	fsts	s15, [r3, #4]
  55a300:	edd07a02 	flds	s15, [r0, #8]
  55a304:	edc37a02 	fsts	s15, [r3, #8]
  55a308:	e5956544 	ldr	r6, [r5, #1348]
  55a30c:	e3560000 	cmp	r6, #0	; 0x0
  55a310:	0a0001e6 	beq	55aab0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdf8>
  55a314:	e51f7244 	ldr	r7, [pc, #-580]	; 55a0d8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x420>
  55a318:	e2858d15 	add	r8, r5, #1344	; 0x540
  55a31c:	e59d2024 	ldr	r2, [sp, #36]
  55a320:	e59d1028 	ldr	r1, [sp, #40]
  55a324:	e7940002 	ldr	r0, [r4, r2]
  55a328:	e3a02000 	mov	r2, #0	; 0x0
  55a32c:	eb020cfc 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  55a330:	e5951540 	ldr	r1, [r5, #1344]
  55a334:	e3510000 	cmp	r1, #0	; 0x0
  55a338:	e585054c 	str	r0, [r5, #1356]
  55a33c:	0a000163 	beq	55a8d0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc18>
  55a340:	e51f2318 	ldr	r2, [pc, #-792]	; 55a030 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x378>
  55a344:	e28d008c 	add	r0, sp, #140	; 0x8c
  55a348:	e08f2002 	add	r2, pc, r2
  55a34c:	eb04f99b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  55a350:	e51f3324 	ldr	r3, [pc, #-804]	; 55a034 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x37c>
  55a354:	e59d608c 	ldr	r6, [sp, #140]
  55a358:	e7943003 	ldr	r3, [r4, r3]
  55a35c:	e3560000 	cmp	r6, #0	; 0x0
  55a360:	e5836000 	str	r6, [r3]
  55a364:	0a000003 	beq	55a378 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6c0>
  55a368:	e5963000 	ldr	r3, [r6]
  55a36c:	e513000c 	ldr	r0, [r3, #-12]
  55a370:	e0860000 	add	r0, r6, r0
  55a374:	ebf8bc98 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  55a378:	e3560000 	cmp	r6, #0	; 0x0
  55a37c:	0a000121 	beq	55a808 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb50>
  55a380:	e5959544 	ldr	r9, [r5, #1348]
  55a384:	e3590000 	cmp	r9, #0	; 0x0
  55a388:	0a0001b4 	beq	55aa60 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xda8>
  55a38c:	e5992000 	ldr	r2, [r9]
  55a390:	e1a00006 	mov	r0, r6
  55a394:	e5963000 	ldr	r3, [r6]
  55a398:	e592a0a8 	ldr	sl, [r2, #168]
  55a39c:	e1a0e00f 	mov	lr, pc
  55a3a0:	e593f0a4 	ldr	pc, [r3, #164]
  55a3a4:	e1a01000 	mov	r1, r0
  55a3a8:	e1a00009 	mov	r0, r9
  55a3ac:	e12fff3a 	blx	sl
  55a3b0:	e5959544 	ldr	r9, [r5, #1348]
  55a3b4:	e3590000 	cmp	r9, #0	; 0x0
  55a3b8:	0a000194 	beq	55aa10 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd58>
  55a3bc:	e5992000 	ldr	r2, [r9]
  55a3c0:	e1a00006 	mov	r0, r6
  55a3c4:	e5963000 	ldr	r3, [r6]
  55a3c8:	e592a0a0 	ldr	sl, [r2, #160]
  55a3cc:	e1a0e00f 	mov	lr, pc
  55a3d0:	e593f09c 	ldr	pc, [r3, #156]
  55a3d4:	e1a01000 	mov	r1, r0
  55a3d8:	e1a00009 	mov	r0, r9
  55a3dc:	e12fff3a 	blx	sl
  55a3e0:	e5963000 	ldr	r3, [r6]
  55a3e4:	e1a00006 	mov	r0, r6
  55a3e8:	e1a0e00f 	mov	lr, pc
  55a3ec:	e593f0a4 	ldr	pc, [r3, #164]
  55a3f0:	e51f33c0 	ldr	r3, [pc, #-960]	; 55a038 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x380>
  55a3f4:	e7943003 	ldr	r3, [r4, r3]
  55a3f8:	edd07a00 	flds	s15, [r0]
  55a3fc:	edc37a00 	fsts	s15, [r3]
  55a400:	edd07a01 	flds	s15, [r0, #4]
  55a404:	edc37a01 	fsts	s15, [r3, #4]
  55a408:	edd07a02 	flds	s15, [r0, #8]
  55a40c:	edc37a02 	fsts	s15, [r3, #8]
  55a410:	e5953544 	ldr	r3, [r5, #1348]
  55a414:	e3530000 	cmp	r3, #0	; 0x0
  55a418:	0a000186 	beq	55aa38 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd80>
  55a41c:	e1a01008 	mov	r1, r8
  55a420:	e1a00003 	mov	r0, r3
  55a424:	e5933000 	ldr	r3, [r3]
  55a428:	e28d80a8 	add	r8, sp, #168	; 0xa8
  55a42c:	e1a0e00f 	mov	lr, pc
  55a430:	e593f070 	ldr	pc, [r3, #112]
  55a434:	e7940007 	ldr	r0, [r4, r7]
  55a438:	ebfa4f6e 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  55a43c:	e3a01001 	mov	r1, #1	; 0x1
  55a440:	e5903000 	ldr	r3, [r0]
  55a444:	e1a07000 	mov	r7, r0
  55a448:	e593a070 	ldr	sl, [r3, #112]
  55a44c:	e5286020 	str	r6, [r8, #-32]!
  55a450:	e5963000 	ldr	r3, [r6]
  55a454:	e513000c 	ldr	r0, [r3, #-12]
  55a458:	e2800004 	add	r0, r0, #4	; 0x4
  55a45c:	e0860000 	add	r0, r6, r0
  55a460:	ebf8b1f6 	bl	386c40 <__aeabi_uwrite8+0x610>
  55a464:	e1a00007 	mov	r0, r7
  55a468:	e1a01008 	mov	r1, r8
  55a46c:	e12fff3a 	blx	sl
  55a470:	e59d3088 	ldr	r3, [sp, #136]
  55a474:	e3530000 	cmp	r3, #0	; 0x0
  55a478:	0a000003 	beq	55a48c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7d4>
  55a47c:	e5932000 	ldr	r2, [r3]
  55a480:	e512000c 	ldr	r0, [r2, #-12]
  55a484:	e0830000 	add	r0, r3, r0
  55a488:	ebf8bc53 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  55a48c:	e5950540 	ldr	r0, [r5, #1344]
  55a490:	e3500000 	cmp	r0, #0	; 0x0
  55a494:	0a00017b 	beq	55aa88 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdd0>
  55a498:	e3a01000 	mov	r1, #0	; 0x0
  55a49c:	eb04fa17 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  55a4a0:	e28d6084 	add	r6, sp, #132	; 0x84
  55a4a4:	e28d20a0 	add	r2, sp, #160	; 0xa0
  55a4a8:	e59d1020 	ldr	r1, [sp, #32]
  55a4ac:	e1a00006 	mov	r0, r6
  55a4b0:	ebfa6ae4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  55a4b4:	e51f1480 	ldr	r1, [pc, #-1152]	; 55a03c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x384>
  55a4b8:	e1a00006 	mov	r0, r6
  55a4bc:	e08f1001 	add	r1, pc, r1
  55a4c0:	ebfaac5f 	bl	405644 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKc>
  55a4c4:	e1a00005 	mov	r0, r5
  55a4c8:	e59d1084 	ldr	r1, [sp, #132]
  55a4cc:	ebfffb8d 	bl	559308 <_ZN13ScriptManager19loadCinematicScriptEPKc>
  55a4d0:	e5950540 	ldr	r0, [r5, #1344]
  55a4d4:	e3500000 	cmp	r0, #0	; 0x0
  55a4d8:	0a000142 	beq	55a9e8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd30>
  55a4dc:	eb04f86a 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  55a4e0:	e5903000 	ldr	r3, [r0]
  55a4e4:	e5936008 	ldr	r6, [r3, #8]
  55a4e8:	e1a00006 	mov	r0, r6
  55a4ec:	e5963000 	ldr	r3, [r6]
  55a4f0:	e1a0e00f 	mov	lr, pc
  55a4f4:	e593f044 	ldr	pc, [r3, #68]
  55a4f8:	e5903000 	ldr	r3, [r0]
  55a4fc:	e1a07000 	mov	r7, r0
  55a500:	e3530000 	cmp	r3, #0	; 0x0
  55a504:	0a000197 	beq	55ab68 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xeb0>
  55a508:	e1a00003 	mov	r0, r3
  55a50c:	e3a01000 	mov	r1, #0	; 0x0
  55a510:	e5933000 	ldr	r3, [r3]
  55a514:	e1a0e00f 	mov	lr, pc
  55a518:	e593f044 	ldr	pc, [r3, #68]
  55a51c:	e5963000 	ldr	r3, [r6]
  55a520:	e1a00006 	mov	r0, r6
  55a524:	e1a0e00f 	mov	lr, pc
  55a528:	e593f044 	ldr	pc, [r3, #68]
  55a52c:	e51f34f4 	ldr	r3, [pc, #-1268]	; 55a040 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x388>
  55a530:	e7943003 	ldr	r3, [r4, r3]
  55a534:	e5902000 	ldr	r2, [r0]
  55a538:	e5852548 	str	r2, [r5, #1352]
  55a53c:	e5823008 	str	r3, [r2, #8]
  55a540:	e582500c 	str	r5, [r2, #12]
  55a544:	e5951540 	ldr	r1, [r5, #1344]
  55a548:	e3510000 	cmp	r1, #0	; 0x0
  55a54c:	0a00011b 	beq	55a9c0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd08>
  55a550:	e3062164 	movw	r2, #24932	; 0x6164
  55a554:	e28d0080 	add	r0, sp, #128	; 0x80
  55a558:	e3442365 	movt	r2, #17253	; 0x4365
  55a55c:	eb04f925 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  55a560:	e59d6080 	ldr	r6, [sp, #128]
  55a564:	e3560000 	cmp	r6, #0	; 0x0
  55a568:	0a000106 	beq	55a988 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcd0>
  55a56c:	e5963000 	ldr	r3, [r6]
  55a570:	e513000c 	ldr	r0, [r3, #-12]
  55a574:	e0860000 	add	r0, r6, r0
  55a578:	ebf8bc17 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  55a57c:	ebfe9c08 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  55a580:	e3a07000 	mov	r7, #0	; 0x0
  55a584:	e1a01006 	mov	r1, r6
  55a588:	ebfea5f1 	bl	503d54 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE>
  55a58c:	ebfe9c04 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  55a590:	e3a01006 	mov	r1, #6	; 0x6
  55a594:	e1a02007 	mov	r2, r7
  55a598:	e3a03000 	mov	r3, #0	; 0x0
  55a59c:	e58d7000 	str	r7, [sp]
  55a5a0:	ebfe9f46 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  55a5a4:	ebf8dbff 	bl	3915a8 <_Z9GetDevicev>
  55a5a8:	e1a02007 	mov	r2, r7
  55a5ac:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  55a5b0:	e5903018 	ldr	r3, [r0, #24]
  55a5b4:	e1a00003 	mov	r0, r3
  55a5b8:	e5933000 	ldr	r3, [r3]
  55a5bc:	e1a0e00f 	mov	lr, pc
  55a5c0:	e593f058 	ldr	pc, [r3, #88]
  55a5c4:	e59d0010 	ldr	r0, [sp, #16]
  55a5c8:	e5903000 	ldr	r3, [r0]
  55a5cc:	e1a0e00f 	mov	lr, pc
  55a5d0:	e593f140 	ldr	pc, [r3, #320]
  55a5d4:	e2503000 	subs	r3, r0, #0	; 0x0
  55a5d8:	0a000002 	beq	55a5e8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x930>
  55a5dc:	e5933000 	ldr	r3, [r3]
  55a5e0:	e1a0e00f 	mov	lr, pc
  55a5e4:	e593f11c 	ldr	pc, [r3, #284]
  55a5e8:	e51f35ac 	ldr	r3, [pc, #-1452]	; 55a044 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x38c>
  55a5ec:	e7948003 	ldr	r8, [r4, r3]
  55a5f0:	e5983000 	ldr	r3, [r8]
  55a5f4:	e3130001 	tst	r3, #1	; 0x1
  55a5f8:	0a00004f 	beq	55a73c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa84>
  55a5fc:	e51f75b4 	ldr	r7, [pc, #-1460]	; 55a050 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x398>
  55a600:	e7940007 	ldr	r0, [r4, r7]
  55a604:	e3a01001 	mov	r1, #1	; 0x1
  55a608:	ebfca099 	bl	482874 <_ZN22RandomEncounterManager4StopEb>
  55a60c:	e3a01000 	mov	r1, #0	; 0x0
  55a610:	e1a00005 	mov	r0, r5
  55a614:	ebfff5ae 	bl	557cd4 <_ZN13ScriptManager16setCanSkipDialogEb>
  55a618:	e3a03000 	mov	r3, #0	; 0x0
  55a61c:	e5853568 	str	r3, [r5, #1384]
  55a620:	e3a01001 	mov	r1, #1	; 0x1
  55a624:	e51f35e4 	ldr	r3, [pc, #-1508]	; 55a048 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x390>
  55a628:	e5c515a8 	strb	r1, [r5, #1448]
  55a62c:	e7943003 	ldr	r3, [r4, r3]
  55a630:	e5d33000 	ldrb	r3, [r3]
  55a634:	e3530000 	cmp	r3, #0	; 0x0
  55a638:	0a000057 	beq	55a79c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xae4>
  55a63c:	e1a00005 	mov	r0, r5
  55a640:	e3a01001 	mov	r1, #1	; 0x1
  55a644:	ebfff869 	bl	5587f0 <_ZN13ScriptManager16WaitForStreamingEb>
  55a648:	e5953548 	ldr	r3, [r5, #1352]
  55a64c:	e3a01000 	mov	r1, #0	; 0x0
  55a650:	e1a00003 	mov	r0, r3
  55a654:	e5933000 	ldr	r3, [r3]
  55a658:	e1a0e00f 	mov	lr, pc
  55a65c:	e593f04c 	ldr	pc, [r3, #76]
  55a660:	e3a03001 	mov	r3, #1	; 0x1
  55a664:	e1a01006 	mov	r1, r6
  55a668:	e5c5353c 	strb	r3, [r5, #1340]
  55a66c:	e28d004c 	add	r0, sp, #76	; 0x4c
  55a670:	eb04f89a 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  55a674:	ebf8d8e4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  55a678:	e5903004 	ldr	r3, [r0, #4]
  55a67c:	e3530000 	cmp	r3, #0	; 0x0
  55a680:	0a000002 	beq	55a690 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9d8>
  55a684:	ebf8d8e0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  55a688:	e5900004 	ldr	r0, [r0, #4]
  55a68c:	eb019223 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  55a690:	e5955548 	ldr	r5, [r5, #1352]
  55a694:	e1a00005 	mov	r0, r5
  55a698:	e5953000 	ldr	r3, [r5]
  55a69c:	e5934010 	ldr	r4, [r3, #16]
  55a6a0:	e1a0e00f 	mov	lr, pc
  55a6a4:	e593f030 	ldr	pc, [r3, #48]
  55a6a8:	e1a01000 	mov	r1, r0
  55a6ac:	e1a00005 	mov	r0, r5
  55a6b0:	e12fff34 	blx	r4
  55a6b4:	e59d4084 	ldr	r4, [sp, #132]
  55a6b8:	e59d3018 	ldr	r3, [sp, #24]
  55a6bc:	e244400c 	sub	r4, r4, #12	; 0xc
  55a6c0:	e1540003 	cmp	r4, r3
  55a6c4:	1a000171 	bne	55ac90 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xfd8>
  55a6c8:	e59d001c 	ldr	r0, [sp, #28]
  55a6cc:	eb095ba2 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  55a6d0:	e59d409c 	ldr	r4, [sp, #156]
  55a6d4:	e59dc018 	ldr	ip, [sp, #24]
  55a6d8:	e244400c 	sub	r4, r4, #12	; 0xc
  55a6dc:	e154000c 	cmp	r4, ip
  55a6e0:	1a000173 	bne	55acb4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xffc>
  55a6e4:	e28dd0ac 	add	sp, sp, #172	; 0xac
  55a6e8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55a6ec:	e51fb6a8 	ldr	fp, [pc, #-1704]	; 55a04c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x394>
  55a6f0:	e24aa005 	sub	sl, sl, #5	; 0x5
  55a6f4:	e1a07008 	mov	r7, r8
  55a6f8:	e3a06000 	mov	r6, #0	; 0x0
  55a6fc:	e08fb00b 	add	fp, pc, fp
  55a700:	e28bb001 	add	fp, fp, #1	; 0x1
  55a704:	ea000001 	b	55a710 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa58>
  55a708:	e15a0006 	cmp	sl, r6
  55a70c:	3afffdca 	bcc	559e3c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x184>
  55a710:	e0d730d1 	ldrsb	r3, [r7], #1
  55a714:	e2866001 	add	r6, r6, #1	; 0x1
  55a718:	e353002e 	cmp	r3, #46	; 0x2e
  55a71c:	1afffff9 	bne	55a708 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa50>
  55a720:	e1a00007 	mov	r0, r7
  55a724:	e1a0100b 	mov	r1, fp
  55a728:	e3a02004 	mov	r2, #4	; 0x4
  55a72c:	ebf85978 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  55a730:	e3500000 	cmp	r0, #0	; 0x0
  55a734:	0afffdc5 	beq	559e50 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x198>
  55a738:	eafffff2 	b	55a708 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa50>
  55a73c:	e1a00008 	mov	r0, r8
  55a740:	ebf859dc 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  55a744:	e3500000 	cmp	r0, #0	; 0x0
  55a748:	0affffab 	beq	55a5fc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x944>
  55a74c:	e51f7704 	ldr	r7, [pc, #-1796]	; 55a050 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x398>
  55a750:	e794a007 	ldr	sl, [r4, r7]
  55a754:	e1a0000a 	mov	r0, sl
  55a758:	ebfc9bda 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  55a75c:	e1a00008 	mov	r0, r8
  55a760:	ebf85a82 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  55a764:	e51f3718 	ldr	r3, [pc, #-1816]	; 55a054 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x39c>
  55a768:	e1a0000a 	mov	r0, sl
  55a76c:	e7941003 	ldr	r1, [r4, r3]
  55a770:	e51f3720 	ldr	r3, [pc, #-1824]	; 55a058 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a0>
  55a774:	e7942003 	ldr	r2, [r4, r3]
  55a778:	ebf858a8 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  55a77c:	eaffff9f 	b	55a600 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x948>
  55a780:	e59d3034 	ldr	r3, [sp, #52]
  55a784:	e3a010a6 	mov	r1, #166	; 0xa6
  55a788:	e59d2030 	ldr	r2, [sp, #48]
  55a78c:	e59d002c 	ldr	r0, [sp, #44]
  55a790:	ebf85afa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55a794:	e5953000 	ldr	r3, [r5]
  55a798:	eafffeb7 	b	55a27c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5c4>
  55a79c:	e1a00005 	mov	r0, r5
  55a7a0:	ebfff09d 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  55a7a4:	eaffffa4 	b	55a63c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x984>
  55a7a8:	e51f3750 	ldr	r3, [pc, #-1872]	; 55a060 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a8>
  55a7ac:	e7943003 	ldr	r3, [r4, r3]
  55a7b0:	e58d3018 	str	r3, [sp, #24]
  55a7b4:	eafffd65 	b	559d50 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x98>
  55a7b8:	e51f0764 	ldr	r0, [pc, #-1892]	; 55a05c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a4>
  55a7bc:	e59d109c 	ldr	r1, [sp, #156]
  55a7c0:	e08f0000 	add	r0, pc, r0
  55a7c4:	ebf8576f 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55a7c8:	e59d001c 	ldr	r0, [sp, #28]
  55a7cc:	eb095b62 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  55a7d0:	e59d409c 	ldr	r4, [sp, #156]
  55a7d4:	e59d2018 	ldr	r2, [sp, #24]
  55a7d8:	e244400c 	sub	r4, r4, #12	; 0xc
  55a7dc:	e1540002 	cmp	r4, r2
  55a7e0:	0affffbf 	beq	55a6e4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa2c>
  55a7e4:	e2840008 	add	r0, r4, #8	; 0x8
  55a7e8:	e3e01000 	mvn	r1, #0	; 0x0
  55a7ec:	eb1ca5bb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55a7f0:	e3500000 	cmp	r0, #0	; 0x0
  55a7f4:	caffffba 	bgt	55a6e4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa2c>
  55a7f8:	e1a00004 	mov	r0, r4
  55a7fc:	e1a01006 	mov	r1, r6
  55a800:	ebf8c6de 	bl	38c380 <_Z10CustomFreePvi>
  55a804:	eaffffb6 	b	55a6e4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa2c>
  55a808:	e595a540 	ldr	sl, [r5, #1344]
  55a80c:	e35a0000 	cmp	sl, #0	; 0x0
  55a810:	0a0000f2 	beq	55abe0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf28>
  55a814:	e595354c 	ldr	r3, [r5, #1356]
  55a818:	e28d9058 	add	r9, sp, #88	; 0x58
  55a81c:	e59a2000 	ldr	r2, [sl]
  55a820:	e1a00009 	mov	r0, r9
  55a824:	e1a01003 	mov	r1, r3
  55a828:	e5933000 	ldr	r3, [r3]
  55a82c:	e59260a8 	ldr	r6, [r2, #168]
  55a830:	e1a0e00f 	mov	lr, pc
  55a834:	e593f06c 	ldr	pc, [r3, #108]
  55a838:	e1a0000a 	mov	r0, sl
  55a83c:	e1a01009 	mov	r1, r9
  55a840:	e12fff36 	blx	r6
  55a844:	e5956540 	ldr	r6, [r5, #1344]
  55a848:	e3560000 	cmp	r6, #0	; 0x0
  55a84c:	0a0000d9 	beq	55abb8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf00>
  55a850:	e595354c 	ldr	r3, [r5, #1356]
  55a854:	e5962000 	ldr	r2, [r6]
  55a858:	e1a00003 	mov	r0, r3
  55a85c:	e5933000 	ldr	r3, [r3]
  55a860:	e592a0a0 	ldr	sl, [r2, #160]
  55a864:	e1a0e00f 	mov	lr, pc
  55a868:	e593f070 	ldr	pc, [r3, #112]
  55a86c:	e1a01000 	mov	r1, r0
  55a870:	e1a00006 	mov	r0, r6
  55a874:	e12fff3a 	blx	sl
  55a878:	e5950540 	ldr	r0, [r5, #1344]
  55a87c:	e3500000 	cmp	r0, #0	; 0x0
  55a880:	0a0000c2 	beq	55ab90 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xed8>
  55a884:	e3a01000 	mov	r1, #0	; 0x0
  55a888:	eb04f91c 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  55a88c:	e7940007 	ldr	r0, [r4, r7]
  55a890:	ebfa4e58 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  55a894:	e1a01008 	mov	r1, r8
  55a898:	e5903000 	ldr	r3, [r0]
  55a89c:	e1a0e00f 	mov	lr, pc
  55a8a0:	e593f070 	ldr	pc, [r3, #112]
  55a8a4:	eafffefd 	b	55a4a0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7e8>
  55a8a8:	e1a00006 	mov	r0, r6
  55a8ac:	e28d1064 	add	r1, sp, #100	; 0x64
  55a8b0:	ebfabf42 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  55a8b4:	e51f385c 	ldr	r3, [pc, #-2140]	; 55a060 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a8>
  55a8b8:	e5957570 	ldr	r7, [r5, #1392]
  55a8bc:	e7943003 	ldr	r3, [r4, r3]
  55a8c0:	e1a0c003 	mov	ip, r3
  55a8c4:	e58d3018 	str	r3, [sp, #24]
  55a8c8:	e1a06000 	mov	r6, r0
  55a8cc:	eafffd1a 	b	559d3c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x84>
  55a8d0:	e51f0874 	ldr	r0, [pc, #-2164]	; 55a064 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3ac>
  55a8d4:	e3a010a6 	mov	r1, #166	; 0xa6
  55a8d8:	e51f2878 	ldr	r2, [pc, #-2168]	; 55a068 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3b0>
  55a8dc:	e51f3878 	ldr	r3, [pc, #-2168]	; 55a06c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3b4>
  55a8e0:	e08f0000 	add	r0, pc, r0
  55a8e4:	e08f2002 	add	r2, pc, r2
  55a8e8:	e08f3003 	add	r3, pc, r3
  55a8ec:	ebf85aa3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55a8f0:	e5951540 	ldr	r1, [r5, #1344]
  55a8f4:	eafffe91 	b	55a340 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x688>
  55a8f8:	e51f0890 	ldr	r0, [pc, #-2192]	; 55a070 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3b8>
  55a8fc:	e3a010a6 	mov	r1, #166	; 0xa6
  55a900:	e51f2894 	ldr	r2, [pc, #-2196]	; 55a074 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3bc>
  55a904:	e51f3894 	ldr	r3, [pc, #-2196]	; 55a078 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c0>
  55a908:	e08f0000 	add	r0, pc, r0
  55a90c:	e08f2002 	add	r2, pc, r2
  55a910:	e08f3003 	add	r3, pc, r3
  55a914:	ebf85a99 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55a918:	e5950540 	ldr	r0, [r5, #1344]
  55a91c:	eafffd79 	b	559f08 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x250>
  55a920:	e51f08ac 	ldr	r0, [pc, #-2220]	; 55a07c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c4>
  55a924:	e3a010a6 	mov	r1, #166	; 0xa6
  55a928:	e51f28b0 	ldr	r2, [pc, #-2224]	; 55a080 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c8>
  55a92c:	e51f38b0 	ldr	r3, [pc, #-2224]	; 55a084 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3cc>
  55a930:	e08f0000 	add	r0, pc, r0
  55a934:	e08f2002 	add	r2, pc, r2
  55a938:	e08f3003 	add	r3, pc, r3
  55a93c:	ebf85a8f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55a940:	e5951540 	ldr	r1, [r5, #1344]
  55a944:	eafffe1b 	b	55a1b8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x500>
  55a948:	e5951540 	ldr	r1, [r5, #1344]
  55a94c:	e3510000 	cmp	r1, #0	; 0x0
  55a950:	0a0000b6 	beq	55ac30 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf78>
  55a954:	e51f28d4 	ldr	r2, [pc, #-2260]	; 55a088 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3d0>
  55a958:	e28d6090 	add	r6, sp, #144	; 0x90
  55a95c:	e1a00006 	mov	r0, r6
  55a960:	e08f2002 	add	r2, pc, r2
  55a964:	eb04f815 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  55a968:	e59d2090 	ldr	r2, [sp, #144]
  55a96c:	e1a00006 	mov	r0, r6
  55a970:	e58d2014 	str	r2, [sp, #20]
  55a974:	ebfa68d1 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  55a978:	e59d3014 	ldr	r3, [sp, #20]
  55a97c:	e3530000 	cmp	r3, #0	; 0x0
  55a980:	0afffe60 	beq	55a308 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x650>
  55a984:	eafffe17 	b	55a1e8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x530>
  55a988:	e5951540 	ldr	r1, [r5, #1344]
  55a98c:	e3510000 	cmp	r1, #0	; 0x0
  55a990:	0a00009c 	beq	55ac08 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf50>
  55a994:	e28d707c 	add	r7, sp, #124	; 0x7c
  55a998:	e3062164 	movw	r2, #24932	; 0x6164
  55a99c:	e3462365 	movt	r2, #25445	; 0x6365
  55a9a0:	e1a00007 	mov	r0, r7
  55a9a4:	eb04f813 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  55a9a8:	e59d607c 	ldr	r6, [sp, #124]
  55a9ac:	e1a00007 	mov	r0, r7
  55a9b0:	ebfa68c2 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  55a9b4:	e3560000 	cmp	r6, #0	; 0x0
  55a9b8:	0affff01 	beq	55a5c4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90c>
  55a9bc:	eafffeee 	b	55a57c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c4>
  55a9c0:	e51f093c 	ldr	r0, [pc, #-2364]	; 55a08c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3d4>
  55a9c4:	e3a010a6 	mov	r1, #166	; 0xa6
  55a9c8:	e51f2940 	ldr	r2, [pc, #-2368]	; 55a090 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3d8>
  55a9cc:	e51f3940 	ldr	r3, [pc, #-2368]	; 55a094 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3dc>
  55a9d0:	e08f0000 	add	r0, pc, r0
  55a9d4:	e08f2002 	add	r2, pc, r2
  55a9d8:	e08f3003 	add	r3, pc, r3
  55a9dc:	ebf85a67 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55a9e0:	e5951540 	ldr	r1, [r5, #1344]
  55a9e4:	eafffed9 	b	55a550 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x898>
  55a9e8:	e51f0958 	ldr	r0, [pc, #-2392]	; 55a098 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3e0>
  55a9ec:	e3a010a6 	mov	r1, #166	; 0xa6
  55a9f0:	e51f295c 	ldr	r2, [pc, #-2396]	; 55a09c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3e4>
  55a9f4:	e51f395c 	ldr	r3, [pc, #-2396]	; 55a0a0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3e8>
  55a9f8:	e08f0000 	add	r0, pc, r0
  55a9fc:	e08f2002 	add	r2, pc, r2
  55aa00:	e08f3003 	add	r3, pc, r3
  55aa04:	ebf85a5d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55aa08:	e5950540 	ldr	r0, [r5, #1344]
  55aa0c:	eafffeb2 	b	55a4dc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x824>
  55aa10:	e51f0974 	ldr	r0, [pc, #-2420]	; 55a0a4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3ec>
  55aa14:	e3a010a6 	mov	r1, #166	; 0xa6
  55aa18:	e51f2978 	ldr	r2, [pc, #-2424]	; 55a0a8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3f0>
  55aa1c:	e51f3978 	ldr	r3, [pc, #-2424]	; 55a0ac <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3f4>
  55aa20:	e08f0000 	add	r0, pc, r0
  55aa24:	e08f2002 	add	r2, pc, r2
  55aa28:	e08f3003 	add	r3, pc, r3
  55aa2c:	ebf85a53 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55aa30:	e5959544 	ldr	r9, [r5, #1348]
  55aa34:	eafffe60 	b	55a3bc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x704>
  55aa38:	e51f0990 	ldr	r0, [pc, #-2448]	; 55a0b0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3f8>
  55aa3c:	e3a010a6 	mov	r1, #166	; 0xa6
  55aa40:	e51f2994 	ldr	r2, [pc, #-2452]	; 55a0b4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3fc>
  55aa44:	e51f3994 	ldr	r3, [pc, #-2452]	; 55a0b8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x400>
  55aa48:	e08f0000 	add	r0, pc, r0
  55aa4c:	e08f2002 	add	r2, pc, r2
  55aa50:	e08f3003 	add	r3, pc, r3
  55aa54:	ebf85a49 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55aa58:	e5953544 	ldr	r3, [r5, #1348]
  55aa5c:	eafffe6e 	b	55a41c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x764>
  55aa60:	e51f09ac 	ldr	r0, [pc, #-2476]	; 55a0bc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x404>
  55aa64:	e3a010a6 	mov	r1, #166	; 0xa6
  55aa68:	e51f29b0 	ldr	r2, [pc, #-2480]	; 55a0c0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x408>
  55aa6c:	e51f39b0 	ldr	r3, [pc, #-2480]	; 55a0c4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x40c>
  55aa70:	e08f0000 	add	r0, pc, r0
  55aa74:	e08f2002 	add	r2, pc, r2
  55aa78:	e08f3003 	add	r3, pc, r3
  55aa7c:	ebf85a3f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55aa80:	e5959544 	ldr	r9, [r5, #1348]
  55aa84:	eafffe40 	b	55a38c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6d4>
  55aa88:	e51f09c8 	ldr	r0, [pc, #-2504]	; 55a0c8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x410>
  55aa8c:	e3a010a6 	mov	r1, #166	; 0xa6
  55aa90:	e51f29cc 	ldr	r2, [pc, #-2508]	; 55a0cc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x414>
  55aa94:	e51f39cc 	ldr	r3, [pc, #-2508]	; 55a0d0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x418>
  55aa98:	e08f0000 	add	r0, pc, r0
  55aa9c:	e08f2002 	add	r2, pc, r2
  55aaa0:	e08f3003 	add	r3, pc, r3
  55aaa4:	ebf85a35 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55aaa8:	e5950540 	ldr	r0, [r5, #1344]
  55aaac:	eafffe79 	b	55a498 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7e0>
  55aab0:	e51f19e4 	ldr	r1, [pc, #-2532]	; 55a0d4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x41c>
  55aab4:	e3a02ec5 	mov	r2, #3152	; 0xc50
  55aab8:	e3a03001 	mov	r3, #1	; 0x1
  55aabc:	e3a00f4a 	mov	r0, #296	; 0x128
  55aac0:	e08f1001 	add	r1, pc, r1
  55aac4:	ebf8c5f8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  55aac8:	e1a01006 	mov	r1, r6
  55aacc:	e1a07000 	mov	r7, r0
  55aad0:	eb049db0 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  55aad4:	e3570000 	cmp	r7, #0	; 0x0
  55aad8:	0a000005 	beq	55aaf4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe3c>
  55aadc:	e5973000 	ldr	r3, [r7]
  55aae0:	e3a01001 	mov	r1, #1	; 0x1
  55aae4:	e513000c 	ldr	r0, [r3, #-12]
  55aae8:	e2800004 	add	r0, r0, #4	; 0x4
  55aaec:	e0870000 	add	r0, r7, r0
  55aaf0:	ebf8b052 	bl	386c40 <__aeabi_uwrite8+0x610>
  55aaf4:	e5956544 	ldr	r6, [r5, #1348]
  55aaf8:	e5857544 	str	r7, [r5, #1348]
  55aafc:	e3560000 	cmp	r6, #0	; 0x0
  55ab00:	0a00000f 	beq	55ab44 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8c>
  55ab04:	e5963000 	ldr	r3, [r6]
  55ab08:	e3a01001 	mov	r1, #1	; 0x1
  55ab0c:	e513700c 	ldr	r7, [r3, #-12]
  55ab10:	e0868007 	add	r8, r6, r7
  55ab14:	e2880004 	add	r0, r8, #4	; 0x4
  55ab18:	ebf8b056 	bl	386c78 <__aeabi_uwrite8+0x648>
  55ab1c:	e3500000 	cmp	r0, #0	; 0x0
  55ab20:	1a000007 	bne	55ab44 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8c>
  55ab24:	e1a00008 	mov	r0, r8
  55ab28:	e7963007 	ldr	r3, [r6, r7]
  55ab2c:	e1a0e00f 	mov	lr, pc
  55ab30:	e593f008 	ldr	pc, [r3, #8]
  55ab34:	e7963007 	ldr	r3, [r6, r7]
  55ab38:	e1a00008 	mov	r0, r8
  55ab3c:	e1a0e00f 	mov	lr, pc
  55ab40:	e593f004 	ldr	pc, [r3, #4]
  55ab44:	e51f7a74 	ldr	r7, [pc, #-2676]	; 55a0d8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x420>
  55ab48:	e2858d15 	add	r8, r5, #1344	; 0x540
  55ab4c:	e7940007 	ldr	r0, [r4, r7]
  55ab50:	ebfa4da8 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  55ab54:	e2881004 	add	r1, r8, #4	; 0x4
  55ab58:	e5903000 	ldr	r3, [r0]
  55ab5c:	e1a0e00f 	mov	lr, pc
  55ab60:	e593f070 	ldr	pc, [r3, #112]
  55ab64:	eafffdec 	b	55a31c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x664>
  55ab68:	e51f0a94 	ldr	r0, [pc, #-2708]	; 55a0dc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x424>
  55ab6c:	e3a010a6 	mov	r1, #166	; 0xa6
  55ab70:	e51f2a98 	ldr	r2, [pc, #-2712]	; 55a0e0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x428>
  55ab74:	e51f3a98 	ldr	r3, [pc, #-2712]	; 55a0e4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x42c>
  55ab78:	e08f0000 	add	r0, pc, r0
  55ab7c:	e08f2002 	add	r2, pc, r2
  55ab80:	e08f3003 	add	r3, pc, r3
  55ab84:	ebf859fd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55ab88:	e5973000 	ldr	r3, [r7]
  55ab8c:	eafffe5d 	b	55a508 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x850>
  55ab90:	e51f0ab0 	ldr	r0, [pc, #-2736]	; 55a0e8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x430>
  55ab94:	e3a010a6 	mov	r1, #166	; 0xa6
  55ab98:	e51f2ab4 	ldr	r2, [pc, #-2740]	; 55a0ec <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x434>
  55ab9c:	e51f3ab4 	ldr	r3, [pc, #-2740]	; 55a0f0 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x438>
  55aba0:	e08f0000 	add	r0, pc, r0
  55aba4:	e08f2002 	add	r2, pc, r2
  55aba8:	e08f3003 	add	r3, pc, r3
  55abac:	ebf859f3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55abb0:	e5950540 	ldr	r0, [r5, #1344]
  55abb4:	eaffff32 	b	55a884 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbcc>
  55abb8:	e51f0acc 	ldr	r0, [pc, #-2764]	; 55a0f4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x43c>
  55abbc:	e3a010a6 	mov	r1, #166	; 0xa6
  55abc0:	e51f2ad0 	ldr	r2, [pc, #-2768]	; 55a0f8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x440>
  55abc4:	e51f3ad0 	ldr	r3, [pc, #-2768]	; 55a0fc <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x444>
  55abc8:	e08f0000 	add	r0, pc, r0
  55abcc:	e08f2002 	add	r2, pc, r2
  55abd0:	e08f3003 	add	r3, pc, r3
  55abd4:	ebf859e9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55abd8:	e5956540 	ldr	r6, [r5, #1344]
  55abdc:	eaffff1b 	b	55a850 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb98>
  55abe0:	e51f0ae8 	ldr	r0, [pc, #-2792]	; 55a100 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x448>
  55abe4:	e3a010a6 	mov	r1, #166	; 0xa6
  55abe8:	e51f2aec 	ldr	r2, [pc, #-2796]	; 55a104 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  55abec:	e51f3aec 	ldr	r3, [pc, #-2796]	; 55a108 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x450>
  55abf0:	e08f0000 	add	r0, pc, r0
  55abf4:	e08f2002 	add	r2, pc, r2
  55abf8:	e08f3003 	add	r3, pc, r3
  55abfc:	ebf859df 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55ac00:	e595a540 	ldr	sl, [r5, #1344]
  55ac04:	eaffff02 	b	55a814 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb5c>
  55ac08:	e51f0b04 	ldr	r0, [pc, #-2820]	; 55a10c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x454>
  55ac0c:	e28110a6 	add	r1, r1, #166	; 0xa6
  55ac10:	e51f2b08 	ldr	r2, [pc, #-2824]	; 55a110 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x458>
  55ac14:	e51f3b08 	ldr	r3, [pc, #-2824]	; 55a114 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x45c>
  55ac18:	e08f0000 	add	r0, pc, r0
  55ac1c:	e08f2002 	add	r2, pc, r2
  55ac20:	e08f3003 	add	r3, pc, r3
  55ac24:	ebf859d5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55ac28:	e5951540 	ldr	r1, [r5, #1344]
  55ac2c:	eaffff58 	b	55a994 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcdc>
  55ac30:	e51f0b20 	ldr	r0, [pc, #-2848]	; 55a118 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x460>
  55ac34:	e28110a6 	add	r1, r1, #166	; 0xa6
  55ac38:	e51f2b24 	ldr	r2, [pc, #-2852]	; 55a11c <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x464>
  55ac3c:	e51f3b24 	ldr	r3, [pc, #-2852]	; 55a120 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x468>
  55ac40:	e08f0000 	add	r0, pc, r0
  55ac44:	e08f2002 	add	r2, pc, r2
  55ac48:	e08f3003 	add	r3, pc, r3
  55ac4c:	ebf859cb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55ac50:	e5951540 	ldr	r1, [r5, #1344]
  55ac54:	eaffff3e 	b	55a954 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc9c>
  55ac58:	e2870008 	add	r0, r7, #8	; 0x8
  55ac5c:	e3e01000 	mvn	r1, #0	; 0x0
  55ac60:	eb1ca49e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55ac64:	e3500000 	cmp	r0, #0	; 0x0
  55ac68:	cafffc36 	bgt	559d48 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  55ac6c:	e1a00007 	mov	r0, r7
  55ac70:	e3a01000 	mov	r1, #0	; 0x0
  55ac74:	ebf8c5c1 	bl	38c380 <_Z10CustomFreePvi>
  55ac78:	eafffc32 	b	559d48 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  55ac7c:	e2860008 	add	r0, r6, #8	; 0x8
  55ac80:	e3a01001 	mov	r1, #1	; 0x1
  55ac84:	eb1ca4de 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  55ac88:	e5957570 	ldr	r7, [r5, #1392]
  55ac8c:	eafffc28 	b	559d34 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c>
  55ac90:	e2840008 	add	r0, r4, #8	; 0x8
  55ac94:	e3e01000 	mvn	r1, #0	; 0x0
  55ac98:	eb1ca490 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55ac9c:	e3500000 	cmp	r0, #0	; 0x0
  55aca0:	cafffe88 	bgt	55a6c8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa10>
  55aca4:	e1a00004 	mov	r0, r4
  55aca8:	e3a01000 	mov	r1, #0	; 0x0
  55acac:	ebf8c5b3 	bl	38c380 <_Z10CustomFreePvi>
  55acb0:	eafffe84 	b	55a6c8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa10>
  55acb4:	e2840008 	add	r0, r4, #8	; 0x8
  55acb8:	e3e01000 	mvn	r1, #0	; 0x0
  55acbc:	eb1ca487 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55acc0:	e3500000 	cmp	r0, #0	; 0x0
  55acc4:	cafffe86 	bgt	55a6e4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa2c>
  55acc8:	e1a00004 	mov	r0, r4
  55accc:	e3a01000 	mov	r1, #0	; 0x0
  55acd0:	ebf8c5aa 	bl	38c380 <_Z10CustomFreePvi>
  55acd4:	eafffe82 	b	55a6e4 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa2c>
