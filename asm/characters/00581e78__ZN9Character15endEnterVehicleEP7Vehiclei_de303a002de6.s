/* _ZN9Character15endEnterVehicleEP7Vehiclei
 * Character::endEnterVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24551
 * Address: 0x00581e78  Size: 0x2b4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24551
 * Status: analysis listing
 */

00581e78 <_ZN9Character15endEnterVehicleEP7Vehiclei>:
  581e78:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  581e7c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  581e80:	e2516000 	subs	r6, r1, #0	; 0x0
  581e84:	e59f4274 	ldr	r4, [pc, #628]	; 582100 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x288>
  581e88:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  581e8c:	e1a05000 	mov	r5, r0
  581e90:	e08f4004 	add	r4, pc, r4
  581e94:	0a00002e 	beq	581f54 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xdc>
  581e98:	e59038a8 	ldr	r3, [r0, #2216]
  581e9c:	e3530000 	cmp	r3, #0	; 0x0
  581ea0:	da000013 	ble	581ef4 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x7c>
  581ea4:	e59f3258 	ldr	r3, [pc, #600]	; 582104 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x28c>
  581ea8:	e5960050 	ldr	r0, [r6, #80]
  581eac:	e7942003 	ldr	r2, [r4, r3]
  581eb0:	e1a03300 	lsl	r3, r0, #6
  581eb4:	e5922010 	ldr	r2, [r2, #16]
  581eb8:	e0433180 	sub	r3, r3, r0, lsl #3
  581ebc:	e0823003 	add	r3, r2, r3
  581ec0:	e5933010 	ldr	r3, [r3, #16]
  581ec4:	e3530005 	cmp	r3, #5	; 0x5
  581ec8:	0a000038 	beq	581fb0 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x138>
  581ecc:	e3500005 	cmp	r0, #5	; 0x5
  581ed0:	0a000036 	beq	581fb0 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x138>
  581ed4:	eb0162ca 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  581ed8:	e3500000 	cmp	r0, #0	; 0x0
  581edc:	1a000030 	bne	581fa4 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x12c>
  581ee0:	e5963050 	ldr	r3, [r6, #80]
  581ee4:	e3530f66 	cmp	r3, #408	; 0x198
  581ee8:	0a00002d 	beq	581fa4 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x12c>
  581eec:	e1a00005 	mov	r0, r5
  581ef0:	ebffcd94 	bl	575548 <_ZN9Character19stopShieldParticlesEv>
  581ef4:	e1a01006 	mov	r1, r6
  581ef8:	e5953000 	ldr	r3, [r5]
  581efc:	e1a00005 	mov	r0, r5
  581f00:	e1a0e00f 	mov	lr, pc
  581f04:	e593f13c 	ldr	pc, [r3, #316]
  581f08:	e1a00005 	mov	r0, r5
  581f0c:	ebffff2d 	bl	581bc8 <_ZN9Character9setInSeatEv>
  581f10:	e5950884 	ldr	r0, [r5, #2180]
  581f14:	eb029901 	bl	628320 <_ZN7Vehicle8mobilizeEv>
  581f18:	e59f31e8 	ldr	r3, [pc, #488]	; 582108 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x290>
  581f1c:	e7946003 	ldr	r6, [r4, r3]
  581f20:	e5963000 	ldr	r3, [r6]
  581f24:	e3130001 	tst	r3, #1	; 0x1
  581f28:	0a00000c 	beq	581f60 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xe8>
  581f2c:	e59f51d8 	ldr	r5, [pc, #472]	; 58210c <_ZN9Character15endEnterVehicleEP7Vehiclei+0x294>
  581f30:	e7940005 	ldr	r0, [r4, r5]
  581f34:	ebff5274 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  581f38:	e3500000 	cmp	r0, #0	; 0x0
  581f3c:	1a000004 	bne	581f54 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xdc>
  581f40:	e59f31c8 	ldr	r3, [pc, #456]	; 582110 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x298>
  581f44:	e7943003 	ldr	r3, [r4, r3]
  581f48:	e5933000 	ldr	r3, [r3]
  581f4c:	e3530000 	cmp	r3, #0	; 0x0
  581f50:	da00002c 	ble	582008 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x190>
  581f54:	e28dd01c 	add	sp, sp, #28	; 0x1c
  581f58:	ecbd8b04 	vldmia	sp!, {d8-d9}
  581f5c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  581f60:	e1a00006 	mov	r0, r6
  581f64:	ebf7bbd3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  581f68:	e3500000 	cmp	r0, #0	; 0x0
  581f6c:	0affffee 	beq	581f2c <_ZN9Character15endEnterVehicleEP7Vehiclei+0xb4>
  581f70:	e59f5194 	ldr	r5, [pc, #404]	; 58210c <_ZN9Character15endEnterVehicleEP7Vehiclei+0x294>
  581f74:	e7947005 	ldr	r7, [r4, r5]
  581f78:	e1a00007 	mov	r0, r7
  581f7c:	ebff3c97 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  581f80:	e1a00006 	mov	r0, r6
  581f84:	ebf7bc79 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  581f88:	e59f3184 	ldr	r3, [pc, #388]	; 582114 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x29c>
  581f8c:	e1a00007 	mov	r0, r7
  581f90:	e7941003 	ldr	r1, [r4, r3]
  581f94:	e59f317c 	ldr	r3, [pc, #380]	; 582118 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2a0>
  581f98:	e7942003 	ldr	r2, [r4, r3]
  581f9c:	ebf7ba9f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  581fa0:	eaffffe2 	b	581f30 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xb8>
  581fa4:	e59538a8 	ldr	r3, [r5, #2216]
  581fa8:	e3530000 	cmp	r3, #0	; 0x0
  581fac:	daffffd0 	ble	581ef4 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x7c>
  581fb0:	eefb8a04 	fconsts	s17, #180
  581fb4:	e5953814 	ldr	r3, [r5, #2068]
  581fb8:	ed9f8a4e 	flds	s16, [pc, #312]
  581fbc:	ed9f9a4e 	flds	s18, [pc, #312]
  581fc0:	e1a00003 	mov	r0, r3
  581fc4:	e28d100c 	add	r1, sp, #12	; 0xc
  581fc8:	e5933000 	ldr	r3, [r3]
  581fcc:	e59330a8 	ldr	r3, [r3, #168]
  581fd0:	ed8d8a03 	fsts	s16, [sp, #12]
  581fd4:	ed8d9a05 	fsts	s18, [sp, #20]
  581fd8:	edcd8a04 	fsts	s17, [sp, #16]
  581fdc:	e12fff33 	blx	r3
  581fe0:	e5953824 	ldr	r3, [r5, #2084]
  581fe4:	e1a0100d 	mov	r1, sp
  581fe8:	e1a00003 	mov	r0, r3
  581fec:	e5933000 	ldr	r3, [r3]
  581ff0:	e59330a8 	ldr	r3, [r3, #168]
  581ff4:	ed8d8a00 	fsts	s16, [sp]
  581ff8:	edcd8a01 	fsts	s17, [sp, #4]
  581ffc:	ed8d9a02 	fsts	s18, [sp, #8]
  582000:	e12fff33 	blx	r3
  582004:	eaffffba 	b	581ef4 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x7c>
  582008:	e59f310c 	ldr	r3, [pc, #268]	; 58211c <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2a4>
  58200c:	e7943003 	ldr	r3, [r4, r3]
  582010:	e5933000 	ldr	r3, [r3]
  582014:	e1a00003 	mov	r0, r3
  582018:	e5933000 	ldr	r3, [r3]
  58201c:	e1a0e00f 	mov	lr, pc
  582020:	e593f140 	ldr	pc, [r3, #320]
  582024:	e2507000 	subs	r7, r0, #0	; 0x0
  582028:	0affffc9 	beq	581f54 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xdc>
  58202c:	e59f50ec 	ldr	r5, [pc, #236]	; 582120 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2a8>
  582030:	e7948005 	ldr	r8, [r4, r5]
  582034:	e5983000 	ldr	r3, [r8]
  582038:	e3130001 	tst	r3, #1	; 0x1
  58203c:	0a00000b 	beq	582070 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x1f8>
  582040:	e59f60dc 	ldr	r6, [pc, #220]	; 582124 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2ac>
  582044:	e7946006 	ldr	r6, [r4, r6]
  582048:	e5960004 	ldr	r0, [r6, #4]
  58204c:	e3500000 	cmp	r0, #0	; 0x0
  582050:	0affffbf 	beq	581f54 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xdc>
  582054:	e7945005 	ldr	r5, [r4, r5]
  582058:	e5953000 	ldr	r3, [r5]
  58205c:	e3130001 	tst	r3, #1	; 0x1
  582060:	0a000013 	beq	5820b4 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x23c>
  582064:	e5971570 	ldr	r1, [r7, #1392]
  582068:	eb00ec84 	bl	5bd280 <_ZN16InGameTextLayout10setCarNameEi>
  58206c:	eaffffb8 	b	581f54 <_ZN9Character15endEnterVehicleEP7Vehiclei+0xdc>
  582070:	e1a00008 	mov	r0, r8
  582074:	ebf7bb8f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  582078:	e3500000 	cmp	r0, #0	; 0x0
  58207c:	0affffef 	beq	582040 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x1c8>
  582080:	e59f609c 	ldr	r6, [pc, #156]	; 582124 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2ac>
  582084:	e794a006 	ldr	sl, [r4, r6]
  582088:	e1a0000a 	mov	r0, sl
  58208c:	eb00dfed 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  582090:	e1a00008 	mov	r0, r8
  582094:	ebf7bc35 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  582098:	e59f3088 	ldr	r3, [pc, #136]	; 582128 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2b0>
  58209c:	e1a0000a 	mov	r0, sl
  5820a0:	e7941003 	ldr	r1, [r4, r3]
  5820a4:	e59f306c 	ldr	r3, [pc, #108]	; 582118 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2a0>
  5820a8:	e7942003 	ldr	r2, [r4, r3]
  5820ac:	ebf7ba5b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5820b0:	eaffffe3 	b	582044 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x1cc>
  5820b4:	e1a00005 	mov	r0, r5
  5820b8:	ebf7bb7e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5820bc:	e3500000 	cmp	r0, #0	; 0x0
  5820c0:	05960004 	ldreq	r0, [r6, #4]
  5820c4:	0affffe6 	beq	582064 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x1ec>
  5820c8:	e1a00006 	mov	r0, r6
  5820cc:	eb00dfdd 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  5820d0:	e1a00005 	mov	r0, r5
  5820d4:	ebf7bc25 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5820d8:	e59f3048 	ldr	r3, [pc, #72]	; 582128 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2b0>
  5820dc:	e1a00006 	mov	r0, r6
  5820e0:	e7941003 	ldr	r1, [r4, r3]
  5820e4:	e59f302c 	ldr	r3, [pc, #44]	; 582118 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x2a0>
  5820e8:	e7942003 	ldr	r2, [r4, r3]
  5820ec:	ebf7ba4b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5820f0:	e5960004 	ldr	r0, [r6, #4]
  5820f4:	eaffffda 	b	582064 <_ZN9Character15endEnterVehicleEP7Vehiclei+0x1ec>
  5820f8:	00000000 	.word	0x00000000
  5820fc:	c2a00000 	.word	0xc2a00000
  582100:	00903614 	.word	0x00903614
  582104:	00003600 	.word	0x00003600
  582108:	00001684 	.word	0x00001684
  58210c:	00000e9c 	.word	0x00000e9c
  582110:	000015a4 	.word	0x000015a4
  582114:	00004830 	.word	0x00004830
  582118:	00001838 	.word	0x00001838
  58211c:	00003748 	.word	0x00003748
  582120:	00000fd4 	.word	0x00000fd4
  582124:	00002a7c 	.word	0x00002a7c
  582128:	00003998 	.word	0x00003998
