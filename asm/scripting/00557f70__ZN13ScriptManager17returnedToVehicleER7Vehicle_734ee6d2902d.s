/* _ZN13ScriptManager17returnedToVehicleER7Vehicle
 * ScriptManager::returnedToVehicle(Vehicle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33497
 * Address: 0x00557f70  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 33497
 * Status: analysis listing
 */

00557f70 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>:
  557f70:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  557f74:	e59f41bc 	ldr	r4, [pc, #444]	; 558138 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1c8>
  557f78:	e59f31bc 	ldr	r3, [pc, #444]	; 55813c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1cc>
  557f7c:	e1a05001 	mov	r5, r1
  557f80:	e08f4004 	add	r4, pc, r4
  557f84:	e7947003 	ldr	r7, [r4, r3]
  557f88:	e5973000 	ldr	r3, [r7]
  557f8c:	e3130001 	tst	r3, #1	; 0x1
  557f90:	0a000046 	beq	5580b0 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x140>
  557f94:	e59f61a4 	ldr	r6, [pc, #420]	; 558140 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1d0>
  557f98:	e7943006 	ldr	r3, [r4, r6]
  557f9c:	e5933004 	ldr	r3, [r3, #4]
  557fa0:	e3530000 	cmp	r3, #0	; 0x0
  557fa4:	ba000006 	blt	557fc4 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x54>
  557fa8:	ebfc23bb 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  557fac:	e1a06000 	mov	r6, r0
  557fb0:	ebf8e31a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  557fb4:	e3a02000 	mov	r2, #0	; 0x0
  557fb8:	e5901004 	ldr	r1, [r0, #4]
  557fbc:	e1a00006 	mov	r0, r6
  557fc0:	ebfc2745 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  557fc4:	e1a00005 	mov	r0, r5
  557fc8:	e3e01000 	mvn	r1, #0	; 0x0
  557fcc:	ebf9cd8b 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  557fd0:	e59f316c 	ldr	r3, [pc, #364]	; 558144 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1d4>
  557fd4:	e7946003 	ldr	r6, [r4, r3]
  557fd8:	e5963000 	ldr	r3, [r6]
  557fdc:	e3130001 	tst	r3, #1	; 0x1
  557fe0:	0a000043 	beq	5580f4 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x184>
  557fe4:	e1a00005 	mov	r0, r5
  557fe8:	e3a01000 	mov	r1, #0	; 0x0
  557fec:	e3a02001 	mov	r2, #1	; 0x1
  557ff0:	ebfb2144 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  557ff4:	e59f314c 	ldr	r3, [pc, #332]	; 558148 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1d8>
  557ff8:	e7947003 	ldr	r7, [r4, r3]
  557ffc:	e5973000 	ldr	r3, [r7]
  558000:	e3130001 	tst	r3, #1	; 0x1
  558004:	0a000014 	beq	55805c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0xec>
  558008:	e59f613c 	ldr	r6, [pc, #316]	; 55814c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1dc>
  55800c:	e7943006 	ldr	r3, [r4, r6]
  558010:	e5b380fc 	ldr	r8, [r3, #252]!
  558014:	e1580003 	cmp	r8, r3
  558018:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  55801c:	e5983008 	ldr	r3, [r8, #8]
  558020:	e5987000 	ldr	r7, [r8]
  558024:	e1550003 	cmp	r5, r3
  558028:	0a000005 	beq	558044 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0xd4>
  55802c:	e7943006 	ldr	r3, [r4, r6]
  558030:	e1a08007 	mov	r8, r7
  558034:	e28330fc 	add	r3, r3, #252	; 0xfc
  558038:	e1570003 	cmp	r7, r3
  55803c:	1afffff6 	bne	55801c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0xac>
  558040:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  558044:	e1a00008 	mov	r0, r8
  558048:	eb1b8cfa 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  55804c:	e1a00008 	mov	r0, r8
  558050:	e3a01000 	mov	r1, #0	; 0x0
  558054:	ebf8d0c9 	bl	38c380 <_Z10CustomFreePvi>
  558058:	eafffff3 	b	55802c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0xbc>
  55805c:	e1a00007 	mov	r0, r7
  558060:	ebf86394 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  558064:	e3500000 	cmp	r0, #0	; 0x0
  558068:	0affffe6 	beq	558008 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x98>
  55806c:	e59f60d8 	ldr	r6, [pc, #216]	; 55814c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1dc>
  558070:	e7948006 	ldr	r8, [r4, r6]
  558074:	e1a00008 	mov	r0, r8
  558078:	eb0187f2 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  55807c:	e1a00007 	mov	r0, r7
  558080:	ebf8643a 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  558084:	e59f30c4 	ldr	r3, [pc, #196]	; 558150 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1e0>
  558088:	e1a00008 	mov	r0, r8
  55808c:	e7941003 	ldr	r1, [r4, r3]
  558090:	e59f30bc 	ldr	r3, [pc, #188]	; 558154 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1e4>
  558094:	e7942003 	ldr	r2, [r4, r3]
  558098:	ebf86260 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  55809c:	e7943006 	ldr	r3, [r4, r6]
  5580a0:	e5b380fc 	ldr	r8, [r3, #252]!
  5580a4:	e1580003 	cmp	r8, r3
  5580a8:	1affffdb 	bne	55801c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0xac>
  5580ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5580b0:	e1a00007 	mov	r0, r7
  5580b4:	ebf8637f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5580b8:	e3500000 	cmp	r0, #0	; 0x0
  5580bc:	0affffb4 	beq	557f94 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x24>
  5580c0:	e59f6078 	ldr	r6, [pc, #120]	; 558140 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1d0>
  5580c4:	e7948006 	ldr	r8, [r4, r6]
  5580c8:	e1a00008 	mov	r0, r8
  5580cc:	ebffe443 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5580d0:	e1a00007 	mov	r0, r7
  5580d4:	ebf86425 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5580d8:	e59f3078 	ldr	r3, [pc, #120]	; 558158 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1e8>
  5580dc:	e1a00008 	mov	r0, r8
  5580e0:	e7941003 	ldr	r1, [r4, r3]
  5580e4:	e59f3068 	ldr	r3, [pc, #104]	; 558154 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1e4>
  5580e8:	e7942003 	ldr	r2, [r4, r3]
  5580ec:	ebf8624b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5580f0:	eaffffa8 	b	557f98 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x28>
  5580f4:	e1a00006 	mov	r0, r6
  5580f8:	ebf8636e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5580fc:	e3500000 	cmp	r0, #0	; 0x0
  558100:	0affffb7 	beq	557fe4 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x74>
  558104:	e59f3050 	ldr	r3, [pc, #80]	; 55815c <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1ec>
  558108:	e7947003 	ldr	r7, [r4, r3]
  55810c:	e1a00007 	mov	r0, r7
  558110:	ebfb2078 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  558114:	e1a00006 	mov	r0, r6
  558118:	ebf86414 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  55811c:	e59f303c 	ldr	r3, [pc, #60]	; 558160 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1f0>
  558120:	e1a00007 	mov	r0, r7
  558124:	e7941003 	ldr	r1, [r4, r3]
  558128:	e59f3024 	ldr	r3, [pc, #36]	; 558154 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x1e4>
  55812c:	e7942003 	ldr	r2, [r4, r3]
  558130:	ebf8623a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  558134:	eaffffaa 	b	557fe4 <_ZN13ScriptManager17returnedToVehicleER7Vehicle+0x74>
  558138:	0092d524 	.word	0x0092d524
  55813c:	00001684 	.word	0x00001684
  558140:	00000e9c 	.word	0x00000e9c
  558144:	00002200 	.word	0x00002200
  558148:	00000fd4 	.word	0x00000fd4
  55814c:	00002a7c 	.word	0x00002a7c
  558150:	00003998 	.word	0x00003998
  558154:	00001838 	.word	0x00001838
  558158:	00004830 	.word	0x00004830
  55815c:	00002558 	.word	0x00002558
  558160:	00002714 	.word	0x00002714
