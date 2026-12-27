/* _ZN7Vehicle4LoadERKN7Structs7VehicleE
 * Vehicle::Load(Structs::Vehicle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31815
 * Address: 0x0061d990  Size: 0xf80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31815
 * Status: analysis listing
 */

0061d990 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>:
  61d990:	e59f346c 	ldr	r3, [pc, #1132]	; 61de04 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x474>
  61d994:	e3a02000 	mov	r2, #0	; 0x0
  61d998:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61d99c:	ed2d8b02 	vstmdb	sp!, {d8}
  61d9a0:	e24dd064 	sub	sp, sp, #100	; 0x64
  61d9a4:	e1a04000 	mov	r4, r0
  61d9a8:	e1a05001 	mov	r5, r1
  61d9ac:	e58d300c 	str	r3, [sp, #12]
  61d9b0:	e59dc00c 	ldr	ip, [sp, #12]
  61d9b4:	e5913018 	ldr	r3, [r1, #24]
  61d9b8:	e08fc00c 	add	ip, pc, ip
  61d9bc:	e58dc00c 	str	ip, [sp, #12]
  61d9c0:	e3833b01 	orr	r3, r3, #1024	; 0x400
  61d9c4:	e5813018 	str	r3, [r1, #24]
  61d9c8:	ebf6b4d2 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  61d9cc:	e1a00004 	mov	r0, r4
  61d9d0:	e3a01002 	mov	r1, #2	; 0x2
  61d9d4:	ebf6c11c 	bl	3cde4c <_ZN11LevelObject11setTypeFlagEi>
  61d9d8:	e1a00004 	mov	r0, r4
  61d9dc:	eb00362a 	bl	62b28c <_ZN7Vehicle11getLodNodesEv>
  61d9e0:	e5943050 	ldr	r3, [r4, #80]
  61d9e4:	e3530f7b 	cmp	r3, #492	; 0x1ec
  61d9e8:	ca000327 	bgt	61e68c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xcfc>
  61d9ec:	e30021eb 	movw	r2, #491	; 0x1eb
  61d9f0:	e1530002 	cmp	r3, r2
  61d9f4:	ba000328 	blt	61e69c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xd0c>
  61d9f8:	e3a03000 	mov	r3, #0	; 0x0
  61d9fc:	e5c43460 	strb	r3, [r4, #1120]
  61da00:	e5d53074 	ldrb	r3, [r5, #116]
  61da04:	e3a01000 	mov	r1, #0	; 0x0
  61da08:	e5c43351 	strb	r3, [r4, #849]
  61da0c:	e5d53076 	ldrb	r3, [r5, #118]
  61da10:	e5c43352 	strb	r3, [r4, #850]
  61da14:	edd57a59 	flds	s15, [r5, #356]
  61da18:	edc47ad5 	fsts	s15, [r4, #852]
  61da1c:	e595010c 	ldr	r0, [r5, #268]
  61da20:	ebf8b9f8 	bl	44c208 <_ZN13WeaponManager12createWeaponEib>
  61da24:	e5840364 	str	r0, [r4, #868]
  61da28:	e1a00004 	mov	r0, r4
  61da2c:	e5d530e5 	ldrb	r3, [r5, #229]
  61da30:	e5c43368 	strb	r3, [r4, #872]
  61da34:	e5d530e4 	ldrb	r3, [r5, #228]
  61da38:	e5c43369 	strb	r3, [r4, #873]
  61da3c:	edd57a23 	flds	s15, [r5, #140]
  61da40:	edc47adb 	fsts	s15, [r4, #876]
  61da44:	e5d53064 	ldrb	r3, [r5, #100]
  61da48:	e5c431a8 	strb	r3, [r4, #424]
  61da4c:	e5d53075 	ldrb	r3, [r5, #117]
  61da50:	e5c431aa 	strb	r3, [r4, #426]
  61da54:	e5d53116 	ldrb	r3, [r5, #278]
  61da58:	e5c43378 	strb	r3, [r4, #888]
  61da5c:	e5d53115 	ldrb	r3, [r5, #277]
  61da60:	e5c43379 	strb	r3, [r4, #889]
  61da64:	e595111c 	ldr	r1, [r5, #284]
  61da68:	eb003566 	bl	62b008 <_ZN7Vehicle17initDoorsAndSeatsEi>
  61da6c:	e595307c 	ldr	r3, [r5, #124]
  61da70:	e5843570 	str	r3, [r4, #1392]
  61da74:	e5953154 	ldr	r3, [r5, #340]
  61da78:	e58433a8 	str	r3, [r4, #936]
  61da7c:	e5953020 	ldr	r3, [r5, #32]
  61da80:	e0030393 	mul	r3, r3, r3
  61da84:	e58435f0 	str	r3, [r4, #1520]
  61da88:	e59530d0 	ldr	r3, [r5, #208]
  61da8c:	e58434e8 	str	r3, [r4, #1256]
  61da90:	edd57a2b 	flds	s15, [r5, #172]
  61da94:	eef87ae7 	fsitos	s15, s15
  61da98:	edc47ab9 	fsts	s15, [r4, #740]
  61da9c:	edd57a46 	flds	s15, [r5, #280]
  61daa0:	eef87ae7 	fsitos	s15, s15
  61daa4:	edc47aba 	fsts	s15, [r4, #744]
  61daa8:	ed957a1b 	flds	s14, [r5, #108]
  61daac:	eeb87ac7 	fsitos	s14, s14
  61dab0:	edd57a1c 	flds	s15, [r5, #112]
  61dab4:	ee677a27 	fmuls	s15, s14, s15
  61dab8:	edc47abb 	fsts	s15, [r4, #748]
  61dabc:	e59530f4 	ldr	r3, [r5, #244]
  61dac0:	ee073a10 	fmsr	s14, r3
  61dac4:	eeb86b47 	fuitod	d6, s14
  61dac8:	ed9f7bc8 	vldr	d7, [pc, #800]	; 61ddf0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x460>
  61dacc:	e58432f0 	str	r3, [r4, #752]
  61dad0:	ee267b07 	fmuld	d7, d6, d7
  61dad4:	eef77bc7 	fcvtsd	s15, d7
  61dad8:	edc47ac1 	fsts	s15, [r4, #772]
  61dadc:	edd57a31 	flds	s15, [r5, #196]
  61dae0:	edc47ac2 	fsts	s15, [r4, #776]
  61dae4:	edd57a32 	flds	s15, [r5, #200]
  61dae8:	edc47ac3 	fsts	s15, [r4, #780]
  61daec:	edd57a33 	flds	s15, [r5, #204]
  61daf0:	edc47ac4 	fsts	s15, [r4, #784]
  61daf4:	edd57a20 	flds	s15, [r5, #128]
  61daf8:	eef87ae7 	fsitos	s15, s15
  61dafc:	edc47ac5 	fsts	s15, [r4, #788]
  61db00:	edd57a56 	flds	s15, [r5, #344]
  61db04:	eef87ae7 	fsitos	s15, s15
  61db08:	edc47ac0 	fsts	s15, [r4, #768]
  61db0c:	edd57a52 	flds	s15, [r5, #328]
  61db10:	edc47abd 	fsts	s15, [r4, #756]
  61db14:	edd57a53 	flds	s15, [r5, #332]
  61db18:	edc47abe 	fsts	s15, [r4, #760]
  61db1c:	edd57a25 	flds	s15, [r5, #148]
  61db20:	edc47abf 	fsts	s15, [r4, #764]
  61db24:	ed957a40 	flds	s14, [r5, #256]
  61db28:	eeb87ac7 	fsitos	s14, s14
  61db2c:	eddf7ab1 	flds	s15, [pc, #708]
  61db30:	ee277a27 	fmuls	s14, s14, s15
  61db34:	eddf7ab0 	flds	s15, [pc, #704]
  61db38:	eec77a27 	fdivs	s15, s14, s15
  61db3c:	edc47a3e 	fsts	s15, [r4, #248]
  61db40:	edc47a3d 	fsts	s15, [r4, #244]
  61db44:	e5953090 	ldr	r3, [r5, #144]
  61db48:	e58434f0 	str	r3, [r4, #1264]
  61db4c:	edd57a4f 	flds	s15, [r5, #316]
  61db50:	ee172a90 	fmrs	r2, s15
  61db54:	e5842470 	str	r2, [r4, #1136]
  61db58:	edd57a4c 	flds	s15, [r5, #304]
  61db5c:	ee173a90 	fmrs	r3, s15
  61db60:	e5843474 	str	r3, [r4, #1140]
  61db64:	edd57a4d 	flds	s15, [r5, #308]
  61db68:	ee17ca90 	fmrs	ip, s15
  61db6c:	e584c478 	str	ip, [r4, #1144]
  61db70:	edd57a4e 	flds	s15, [r5, #312]
  61db74:	ee172a90 	fmrs	r2, s15
  61db78:	e584247c 	str	r2, [r4, #1148]
  61db7c:	edd57a57 	flds	s15, [r5, #348]
  61db80:	ee173a90 	fmrs	r3, s15
  61db84:	e5843480 	str	r3, [r4, #1152]
  61db88:	e5953160 	ldr	r3, [r5, #352]
  61db8c:	e5843484 	str	r3, [r4, #1156]
  61db90:	edd57a30 	flds	s15, [r5, #192]
  61db94:	eef87ae7 	fsitos	s15, s15
  61db98:	edc47ac8 	fsts	s15, [r4, #800]
  61db9c:	e5953088 	ldr	r3, [r5, #136]
  61dba0:	e5843318 	str	r3, [r4, #792]
  61dba4:	edd57a50 	flds	s15, [r5, #320]
  61dba8:	ee17ca90 	fmrs	ip, s15
  61dbac:	e584c494 	str	ip, [r4, #1172]
  61dbb0:	edd57a51 	flds	s15, [r5, #324]
  61dbb4:	ee172a90 	fmrs	r2, s15
  61dbb8:	e5842498 	str	r2, [r4, #1176]
  61dbbc:	e5d530f0 	ldrb	r3, [r5, #240]
  61dbc0:	e5c434f5 	strb	r3, [r4, #1269]
  61dbc4:	e5953068 	ldr	r3, [r5, #104]
  61dbc8:	e58430e4 	str	r3, [r4, #228]
  61dbcc:	edd57a54 	flds	s15, [r5, #336]
  61dbd0:	ee173a90 	fmrs	r3, s15
  61dbd4:	e58435d4 	str	r3, [r4, #1492]
  61dbd8:	e59530fc 	ldr	r3, [r5, #252]
  61dbdc:	e58435d8 	str	r3, [r4, #1496]
  61dbe0:	e58435e4 	str	r3, [r4, #1508]
  61dbe4:	e58435dc 	str	r3, [r4, #1500]
  61dbe8:	e5953078 	ldr	r3, [r5, #120]
  61dbec:	e58435e8 	str	r3, [r4, #1512]
  61dbf0:	e5953108 	ldr	r3, [r5, #264]
  61dbf4:	e5843698 	str	r3, [r4, #1688]
  61dbf8:	e59530f8 	ldr	r3, [r5, #248]
  61dbfc:	ee063a10 	fmsr	s12, r3
  61dc00:	eeb87ac6 	fsitos	s14, s12
  61dc04:	e584369c 	str	r3, [r4, #1692]
  61dc08:	e59530a8 	ldr	r3, [r5, #168]
  61dc0c:	ee063a90 	fmsr	s13, r3
  61dc10:	e58436a0 	str	r3, [r4, #1696]
  61dc14:	eeb88ae6 	fsitos	s16, s13
  61dc18:	e59520ec 	ldr	r2, [r5, #236]
  61dc1c:	e58426a4 	str	r2, [r4, #1700]
  61dc20:	e59530e8 	ldr	r3, [r5, #232]
  61dc24:	eeb76ac8 	fcvtds	d6, s16
  61dc28:	e58436a8 	str	r3, [r4, #1704]
  61dc2c:	ee266b06 	fmuld	d6, d6, d6
  61dc30:	eeb77ac7 	fcvtds	d7, s14
  61dc34:	ee176b07 	fmscd	d6, d7, d7
  61dc38:	eeb17bc6 	fsqrtd	d7, d6
  61dc3c:	eeb47b47 	fcmpd	d7, d7
  61dc40:	eef1fa10 	fmstat
  61dc44:	0a000002 	beq	61dc54 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2c4>
  61dc48:	ec510b16 	vmov	r0, r1, d6
  61dc4c:	ebf54b25 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  61dc50:	ec410b17 	vmov	d7, r0, r1
  61dc54:	eef78bc7 	fcvtsd	s17, d7
  61dc58:	ed9f7a68 	flds	s14, [pc, #416]
  61dc5c:	eef07a47 	fcpys	s15, s14
  61dc60:	ee487aa8 	fmacs	s15, s17, s17
  61dc64:	ee487a08 	fmacs	s15, s16, s16
  61dc68:	eef47a47 	fcmps	s15, s14
  61dc6c:	eef1fa10 	fmstat
  61dc70:	1a00028c 	bne	61e6a8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xd18>
  61dc74:	eddf7a61 	flds	s15, [pc, #388]
  61dc78:	ee478a27 	fmacs	s17, s14, s15
  61dc7c:	e3a03000 	mov	r3, #0	; 0x0
  61dc80:	e5843548 	str	r3, [r4, #1352]
  61dc84:	ee488a27 	fmacs	s17, s16, s15
  61dc88:	eef77a00 	fconsts	s15, #112
  61dc8c:	eef48ae7 	fcmpes	s17, s15
  61dc90:	eef1fa10 	fmstat
  61dc94:	cef08a67 	fcpysgt	s17, s15
  61dc98:	ca000003 	bgt	61dcac <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x31c>
  61dc9c:	eeff7a00 	fconsts	s15, #240
  61dca0:	eef48a67 	fcmps	s17, s15
  61dca4:	eef1fa10 	fmstat
  61dca8:	4ef08a67 	fcpysmi	s17, s15
  61dcac:	eeb77ae8 	fcvtds	d7, s17
  61dcb0:	ec510b17 	vmov	r0, r1, d7
  61dcb4:	ebf54ca6 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  61dcb8:	ec410b16 	vmov	d6, r0, r1
  61dcbc:	eef77bc6 	fcvtsd	s15, d6
  61dcc0:	e1a00004 	mov	r0, r4
  61dcc4:	ee172a90 	fmrs	r2, s15
  61dcc8:	e58426ac 	str	r2, [r4, #1708]
  61dccc:	edd57a2c 	flds	s15, [r5, #176]
  61dcd0:	edc47a3b 	fsts	s15, [r4, #236]
  61dcd4:	edd57a2e 	flds	s15, [r5, #184]
  61dcd8:	edc47a3c 	fsts	s15, [r4, #240]
  61dcdc:	edd57a21 	flds	s15, [r5, #132]
  61dce0:	eef87ae7 	fsitos	s15, s15
  61dce4:	edc47ad8 	fsts	s15, [r4, #864]
  61dce8:	ebf6b731 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  61dcec:	e2507000 	subs	r7, r0, #0	; 0x0
  61dcf0:	1a00017d 	bne	61e2ec <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x95c>
  61dcf4:	e3a03066 	mov	r3, #102	; 0x66
  61dcf8:	e3a01000 	mov	r1, #0	; 0x0
  61dcfc:	e7c71013 	bfi	r1, r3, #0, #8
  61dd00:	e5940024 	ldr	r0, [r4, #36]
  61dd04:	e7cf1413 	bfi	r1, r3, #8, #8
  61dd08:	e3a02003 	mov	r2, #3	; 0x3
  61dd0c:	e7d71813 	bfi	r1, r3, #16, #8
  61dd10:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  61dd14:	ebf62eaa 	bl	3a97c4 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  61dd18:	e3e0301a 	mvn	r3, #26	; 0x1a
  61dd1c:	e3a01000 	mov	r1, #0	; 0x0
  61dd20:	e3a02002 	mov	r2, #2	; 0x2
  61dd24:	e7c71013 	bfi	r1, r3, #0, #8
  61dd28:	e5940024 	ldr	r0, [r4, #36]
  61dd2c:	e7cf1413 	bfi	r1, r3, #8, #8
  61dd30:	e7d71813 	bfi	r1, r3, #16, #8
  61dd34:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  61dd38:	ebf62ea1 	bl	3a97c4 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  61dd3c:	eddf7a2f 	flds	s15, [pc, #188]
  61dd40:	e1a00004 	mov	r0, r4
  61dd44:	edcd7a0c 	fsts	s15, [sp, #48]
  61dd48:	edcd7a0a 	fsts	s15, [sp, #40]
  61dd4c:	edcd7a0b 	fsts	s15, [sp, #44]
  61dd50:	e5943000 	ldr	r3, [r4]
  61dd54:	e1a0e00f 	mov	lr, pc
  61dd58:	e593f070 	ldr	pc, [r3, #112]
  61dd5c:	e28d1028 	add	r1, sp, #40	; 0x28
  61dd60:	ebfa15dc 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  61dd64:	e594a024 	ldr	sl, [r4, #36]
  61dd68:	eddd7a0a 	flds	s15, [sp, #40]
  61dd6c:	edc47ab5 	fsts	s15, [r4, #724]
  61dd70:	eddd7a0b 	flds	s15, [sp, #44]
  61dd74:	edc47ab6 	fsts	s15, [r4, #728]
  61dd78:	eddd7a0c 	flds	s15, [sp, #48]
  61dd7c:	edc47ab4 	fsts	s15, [r4, #720]
  61dd80:	e59a314c 	ldr	r3, [sl, #332]
  61dd84:	e59427d4 	ldr	r2, [r4, #2004]
  61dd88:	e5933008 	ldr	r3, [r3, #8]
  61dd8c:	e3520000 	cmp	r2, #0	; 0x0
  61dd90:	d1a08007 	movle	r8, r7
  61dd94:	e58435cc 	str	r3, [r4, #1484]
  61dd98:	da0000e3 	ble	61e12c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x79c>
  61dd9c:	e59f3064 	ldr	r3, [pc, #100]	; 61de08 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x478>
  61dda0:	e1a09007 	mov	r9, r7
  61dda4:	e1a06007 	mov	r6, r7
  61dda8:	e58d5010 	str	r5, [sp, #16]
  61ddac:	e08f3003 	add	r3, pc, r3
  61ddb0:	e58d3014 	str	r3, [sp, #20]
  61ddb4:	e59f3050 	ldr	r3, [pc, #80]	; 61de0c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x47c>
  61ddb8:	e08f3003 	add	r3, pc, r3
  61ddbc:	e58d3018 	str	r3, [sp, #24]
  61ddc0:	e59f3048 	ldr	r3, [pc, #72]	; 61de10 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x480>
  61ddc4:	e58d3024 	str	r3, [sp, #36]
  61ddc8:	e59f3044 	ldr	r3, [pc, #68]	; 61de14 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x484>
  61ddcc:	e08f3003 	add	r3, pc, r3
  61ddd0:	e58d301c 	str	r3, [sp, #28]
  61ddd4:	e59f303c 	ldr	r3, [pc, #60]	; 61de18 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x488>
  61ddd8:	e08f3003 	add	r3, pc, r3
  61dddc:	e58d3020 	str	r3, [sp, #32]
  61dde0:	e28d3048 	add	r3, sp, #72	; 0x48
  61dde4:	e1a0b003 	mov	fp, r3
  61dde8:	ea000016 	b	61de48 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x4b8>
  61ddec:	e320f000 	nop	{0}
  61ddf0:	40000000 	.word	0x40000000
  61ddf4:	40239d01 	.word	0x40239d01
  61ddf8:	447a0000 	.word	0x447a0000
  61ddfc:	45610000 	.word	0x45610000
  61de00:	00000000 	.word	0x00000000
  61de04:	00867aec 	.word	0x00867aec
  61de08:	0070bfe8 	.word	0x0070bfe8
  61de0c:	00737f18 	.word	0x00737f18
  61de10:	007378a0 	.word	0x007378a0
  61de14:	0070c004 	.word	0x0070c004
  61de18:	0070bfbc 	.word	0x0070bfbc
  61de1c:	007252ac 	.word	0x007252ac
  61de20:	007303a8 	.word	0x007303a8
  61de24:	000041b8 	.word	0x000041b8
  61de28:	0070b9d0 	.word	0x0070b9d0
  61de2c:	e59437d4 	ldr	r3, [r4, #2004]
  61de30:	e2866001 	add	r6, r6, #1	; 0x1
  61de34:	e287702c 	add	r7, r7, #44	; 0x2c
  61de38:	e1530006 	cmp	r3, r6
  61de3c:	da0000b8 	ble	61e124 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x794>
  61de40:	e594a024 	ldr	sl, [r4, #36]
  61de44:	e1a09008 	mov	r9, r8
  61de48:	e59457e8 	ldr	r5, [r4, #2024]
  61de4c:	ebffedf9 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61de50:	e59417cc 	ldr	r1, [r4, #1996]
  61de54:	e1a02006 	mov	r2, r6
  61de58:	ebffee25 	bl	6196f4 <_ZNK7Vehicle13DoorsAndSeats12getDoorDummyEii>
  61de5c:	e1a0100a 	mov	r1, sl
  61de60:	e0855007 	add	r5, r5, r7
  61de64:	e1a02000 	mov	r2, r0
  61de68:	e1a0000b 	mov	r0, fp
  61de6c:	eb01ead3 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61de70:	e59d3048 	ldr	r3, [sp, #72]
  61de74:	e585301c 	str	r3, [r5, #28]
  61de78:	e59d5048 	ldr	r5, [sp, #72]
  61de7c:	e3550000 	cmp	r5, #0	; 0x0
  61de80:	0a00000f 	beq	61dec4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x534>
  61de84:	e5953000 	ldr	r3, [r5]
  61de88:	e3a01001 	mov	r1, #1	; 0x1
  61de8c:	e513a00c 	ldr	sl, [r3, #-12]
  61de90:	e085800a 	add	r8, r5, sl
  61de94:	e2880004 	add	r0, r8, #4	; 0x4
  61de98:	ebf5a376 	bl	386c78 <__aeabi_uwrite8+0x648>
  61de9c:	e3500000 	cmp	r0, #0	; 0x0
  61dea0:	1a000007 	bne	61dec4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x534>
  61dea4:	e1a00008 	mov	r0, r8
  61dea8:	e795300a 	ldr	r3, [r5, sl]
  61deac:	e1a0e00f 	mov	lr, pc
  61deb0:	e593f008 	ldr	pc, [r3, #8]
  61deb4:	e795300a 	ldr	r3, [r5, sl]
  61deb8:	e1a00008 	mov	r0, r8
  61debc:	e1a0e00f 	mov	lr, pc
  61dec0:	e593f004 	ldr	pc, [r3, #4]
  61dec4:	ebffeddb 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61dec8:	e59417cc 	ldr	r1, [r4, #1996]
  61decc:	e1a02006 	mov	r2, r6
  61ded0:	ebffee0c 	bl	619708 <_ZNK7Vehicle13DoorsAndSeats16getAnimationFileEii>
  61ded4:	e1d030d0 	ldrsb	r3, [r0]
  61ded8:	e3530000 	cmp	r3, #0	; 0x0
  61dedc:	01a08009 	moveq	r8, r9
  61dee0:	0affffd1 	beq	61de2c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x49c>
  61dee4:	ebffedd3 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61dee8:	e59417cc 	ldr	r1, [r4, #1996]
  61deec:	e1a02006 	mov	r2, r6
  61def0:	ebffee04 	bl	619708 <_ZNK7Vehicle13DoorsAndSeats16getAnimationFileEii>
  61def4:	e3a02000 	mov	r2, #0	; 0x0
  61def8:	e1a01000 	mov	r1, r0
  61defc:	e28d0044 	add	r0, sp, #68	; 0x44
  61df00:	eb065fc2 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  61df04:	e59d8044 	ldr	r8, [sp, #68]
  61df08:	e3580000 	cmp	r8, #0	; 0x0
  61df0c:	0a000005 	beq	61df28 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x598>
  61df10:	e5983000 	ldr	r3, [r8]
  61df14:	e3a01001 	mov	r1, #1	; 0x1
  61df18:	e513000c 	ldr	r0, [r3, #-12]
  61df1c:	e2800004 	add	r0, r0, #4	; 0x4
  61df20:	e0880000 	add	r0, r8, r0
  61df24:	ebf5a345 	bl	386c40 <__aeabi_uwrite8+0x610>
  61df28:	e3590000 	cmp	r9, #0	; 0x0
  61df2c:	0a00000f 	beq	61df70 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5e0>
  61df30:	e5993000 	ldr	r3, [r9]
  61df34:	e3a01001 	mov	r1, #1	; 0x1
  61df38:	e513a00c 	ldr	sl, [r3, #-12]
  61df3c:	e089500a 	add	r5, r9, sl
  61df40:	e2850004 	add	r0, r5, #4	; 0x4
  61df44:	ebf5a34b 	bl	386c78 <__aeabi_uwrite8+0x648>
  61df48:	e3500000 	cmp	r0, #0	; 0x0
  61df4c:	1a000007 	bne	61df70 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5e0>
  61df50:	e1a00005 	mov	r0, r5
  61df54:	e799300a 	ldr	r3, [r9, sl]
  61df58:	e1a0e00f 	mov	lr, pc
  61df5c:	e593f008 	ldr	pc, [r3, #8]
  61df60:	e799300a 	ldr	r3, [r9, sl]
  61df64:	e1a00005 	mov	r0, r5
  61df68:	e1a0e00f 	mov	lr, pc
  61df6c:	e593f004 	ldr	pc, [r3, #4]
  61df70:	e59d5044 	ldr	r5, [sp, #68]
  61df74:	e3550000 	cmp	r5, #0	; 0x0
  61df78:	0a00000f 	beq	61dfbc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x62c>
  61df7c:	e5953000 	ldr	r3, [r5]
  61df80:	e3a01001 	mov	r1, #1	; 0x1
  61df84:	e513900c 	ldr	r9, [r3, #-12]
  61df88:	e085a009 	add	sl, r5, r9
  61df8c:	e28a0004 	add	r0, sl, #4	; 0x4
  61df90:	ebf5a338 	bl	386c78 <__aeabi_uwrite8+0x648>
  61df94:	e3500000 	cmp	r0, #0	; 0x0
  61df98:	1a000007 	bne	61dfbc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x62c>
  61df9c:	e1a0000a 	mov	r0, sl
  61dfa0:	e7953009 	ldr	r3, [r5, r9]
  61dfa4:	e1a0e00f 	mov	lr, pc
  61dfa8:	e593f008 	ldr	pc, [r3, #8]
  61dfac:	e7953009 	ldr	r3, [r5, r9]
  61dfb0:	e1a0000a 	mov	r0, sl
  61dfb4:	e1a0e00f 	mov	lr, pc
  61dfb8:	e593f004 	ldr	pc, [r3, #4]
  61dfbc:	e59437e8 	ldr	r3, [r4, #2024]
  61dfc0:	e0833007 	add	r3, r3, r7
  61dfc4:	e5838020 	str	r8, [r3, #32]
  61dfc8:	e59437e8 	ldr	r3, [r4, #2024]
  61dfcc:	e0833007 	add	r3, r3, r7
  61dfd0:	e5933020 	ldr	r3, [r3, #32]
  61dfd4:	e1a00003 	mov	r0, r3
  61dfd8:	e5933000 	ldr	r3, [r3]
  61dfdc:	e1a0e00f 	mov	lr, pc
  61dfe0:	e593f044 	ldr	pc, [r3, #68]
  61dfe4:	e5903000 	ldr	r3, [r0]
  61dfe8:	e1a05000 	mov	r5, r0
  61dfec:	e3530000 	cmp	r3, #0	; 0x0
  61dff0:	0a0001fb 	beq	61e7e4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xe54>
  61dff4:	e1a00003 	mov	r0, r3
  61dff8:	e3a01000 	mov	r1, #0	; 0x0
  61dffc:	e5933000 	ldr	r3, [r3]
  61e000:	e1a0e00f 	mov	lr, pc
  61e004:	e593f044 	ldr	pc, [r3, #68]
  61e008:	e59437e8 	ldr	r3, [r4, #2024]
  61e00c:	e0833007 	add	r3, r3, r7
  61e010:	e5933020 	ldr	r3, [r3, #32]
  61e014:	e1a00003 	mov	r0, r3
  61e018:	e5933000 	ldr	r3, [r3]
  61e01c:	e1a0e00f 	mov	lr, pc
  61e020:	e593f044 	ldr	pc, [r3, #68]
  61e024:	e5905000 	ldr	r5, [r0]
  61e028:	e1a0a000 	mov	sl, r0
  61e02c:	e3550000 	cmp	r5, #0	; 0x0
  61e030:	0a0001e1 	beq	61e7bc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xe2c>
  61e034:	e59437e8 	ldr	r3, [r4, #2024]
  61e038:	e5952000 	ldr	r2, [r5]
  61e03c:	e0833007 	add	r3, r3, r7
  61e040:	e5933020 	ldr	r3, [r3, #32]
  61e044:	e5929010 	ldr	r9, [r2, #16]
  61e048:	e1a00003 	mov	r0, r3
  61e04c:	e5933000 	ldr	r3, [r3]
  61e050:	e1a0e00f 	mov	lr, pc
  61e054:	e593f044 	ldr	pc, [r3, #68]
  61e058:	e5903000 	ldr	r3, [r0]
  61e05c:	e1a0a000 	mov	sl, r0
  61e060:	e3530000 	cmp	r3, #0	; 0x0
  61e064:	0a0001cb 	beq	61e798 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xe08>
  61e068:	e1a00005 	mov	r0, r5
  61e06c:	e5931014 	ldr	r1, [r3, #20]
  61e070:	e12fff39 	blx	r9
  61e074:	e5945024 	ldr	r5, [r4, #36]
  61e078:	e3550000 	cmp	r5, #0	; 0x0
  61e07c:	0a0001be 	beq	61e77c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xdec>
  61e080:	e59437e8 	ldr	r3, [r4, #2024]
  61e084:	e5952000 	ldr	r2, [r5]
  61e088:	e0833007 	add	r3, r3, r7
  61e08c:	e5933020 	ldr	r3, [r3, #32]
  61e090:	e592a080 	ldr	sl, [r2, #128]
  61e094:	e3530000 	cmp	r3, #0	; 0x0
  61e098:	e58d3040 	str	r3, [sp, #64]
  61e09c:	0a000005 	beq	61e0b8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x728>
  61e0a0:	e5932000 	ldr	r2, [r3]
  61e0a4:	e3a01001 	mov	r1, #1	; 0x1
  61e0a8:	e512000c 	ldr	r0, [r2, #-12]
  61e0ac:	e2800004 	add	r0, r0, #4	; 0x4
  61e0b0:	e0830000 	add	r0, r3, r0
  61e0b4:	ebf5a2e1 	bl	386c40 <__aeabi_uwrite8+0x610>
  61e0b8:	e1a00005 	mov	r0, r5
  61e0bc:	e28d1040 	add	r1, sp, #64	; 0x40
  61e0c0:	e12fff3a 	blx	sl
  61e0c4:	e59d5040 	ldr	r5, [sp, #64]
  61e0c8:	e3550000 	cmp	r5, #0	; 0x0
  61e0cc:	0affff56 	beq	61de2c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x49c>
  61e0d0:	e5953000 	ldr	r3, [r5]
  61e0d4:	e3a01001 	mov	r1, #1	; 0x1
  61e0d8:	e513900c 	ldr	r9, [r3, #-12]
  61e0dc:	e085a009 	add	sl, r5, r9
  61e0e0:	e28a0004 	add	r0, sl, #4	; 0x4
  61e0e4:	ebf5a2e3 	bl	386c78 <__aeabi_uwrite8+0x648>
  61e0e8:	e3500000 	cmp	r0, #0	; 0x0
  61e0ec:	1affff4e 	bne	61de2c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x49c>
  61e0f0:	e1a0000a 	mov	r0, sl
  61e0f4:	e7953009 	ldr	r3, [r5, r9]
  61e0f8:	e1a0e00f 	mov	lr, pc
  61e0fc:	e593f008 	ldr	pc, [r3, #8]
  61e100:	e7953009 	ldr	r3, [r5, r9]
  61e104:	e1a0000a 	mov	r0, sl
  61e108:	e2866001 	add	r6, r6, #1	; 0x1
  61e10c:	e1a0e00f 	mov	lr, pc
  61e110:	e593f004 	ldr	pc, [r3, #4]
  61e114:	e59437d4 	ldr	r3, [r4, #2004]
  61e118:	e287702c 	add	r7, r7, #44	; 0x2c
  61e11c:	e1530006 	cmp	r3, r6
  61e120:	caffff46 	bgt	61de40 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x4b0>
  61e124:	e59d5010 	ldr	r5, [sp, #16]
  61e128:	e594a024 	ldr	sl, [r4, #36]
  61e12c:	e59437d0 	ldr	r3, [r4, #2000]
  61e130:	e3530000 	cmp	r3, #0	; 0x0
  61e134:	da00002e 	ble	61e1f4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x864>
  61e138:	e3a07000 	mov	r7, #0	; 0x0
  61e13c:	e28d303c 	add	r3, sp, #60	; 0x3c
  61e140:	e58d8010 	str	r8, [sp, #16]
  61e144:	e1a06007 	mov	r6, r7
  61e148:	e1a09005 	mov	r9, r5
  61e14c:	e1a08003 	mov	r8, r3
  61e150:	ea000000 	b	61e158 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x7c8>
  61e154:	e594a024 	ldr	sl, [r4, #36]
  61e158:	e59457dc 	ldr	r5, [r4, #2012]
  61e15c:	ebffed35 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61e160:	e1a02006 	mov	r2, r6
  61e164:	e59417cc 	ldr	r1, [r4, #1996]
  61e168:	ebffed5c 	bl	6196e0 <_ZNK7Vehicle13DoorsAndSeats12getSeatDummyEii>
  61e16c:	e1a0100a 	mov	r1, sl
  61e170:	e0855007 	add	r5, r5, r7
  61e174:	e2866001 	add	r6, r6, #1	; 0x1
  61e178:	e2877014 	add	r7, r7, #20	; 0x14
  61e17c:	e1a02000 	mov	r2, r0
  61e180:	e1a00008 	mov	r0, r8
  61e184:	eb01ea0d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61e188:	e59d303c 	ldr	r3, [sp, #60]
  61e18c:	e3a01001 	mov	r1, #1	; 0x1
  61e190:	e5853004 	str	r3, [r5, #4]
  61e194:	e59d503c 	ldr	r5, [sp, #60]
  61e198:	e3550000 	cmp	r5, #0	; 0x0
  61e19c:	0a00000e 	beq	61e1dc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x84c>
  61e1a0:	e5953000 	ldr	r3, [r5]
  61e1a4:	e513b00c 	ldr	fp, [r3, #-12]
  61e1a8:	e085a00b 	add	sl, r5, fp
  61e1ac:	e28a0004 	add	r0, sl, #4	; 0x4
  61e1b0:	ebf5a2b0 	bl	386c78 <__aeabi_uwrite8+0x648>
  61e1b4:	e3500000 	cmp	r0, #0	; 0x0
  61e1b8:	1a000007 	bne	61e1dc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x84c>
  61e1bc:	e1a0000a 	mov	r0, sl
  61e1c0:	e795300b 	ldr	r3, [r5, fp]
  61e1c4:	e1a0e00f 	mov	lr, pc
  61e1c8:	e593f008 	ldr	pc, [r3, #8]
  61e1cc:	e795300b 	ldr	r3, [r5, fp]
  61e1d0:	e1a0000a 	mov	r0, sl
  61e1d4:	e1a0e00f 	mov	lr, pc
  61e1d8:	e593f004 	ldr	pc, [r3, #4]
  61e1dc:	e59437d0 	ldr	r3, [r4, #2000]
  61e1e0:	e1530006 	cmp	r3, r6
  61e1e4:	caffffda 	bgt	61e154 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x7c4>
  61e1e8:	e59d8010 	ldr	r8, [sp, #16]
  61e1ec:	e1a05009 	mov	r5, r9
  61e1f0:	e594a024 	ldr	sl, [r4, #36]
  61e1f4:	e51f23e0 	ldr	r2, [pc, #-992]	; 61de1c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x48c>
  61e1f8:	e1a0100a 	mov	r1, sl
  61e1fc:	e28d0038 	add	r0, sp, #56	; 0x38
  61e200:	e08f2002 	add	r2, pc, r2
  61e204:	eb01e9ed 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61e208:	e59d3038 	ldr	r3, [sp, #56]
  61e20c:	e3530000 	cmp	r3, #0	; 0x0
  61e210:	e5843568 	str	r3, [r4, #1384]
  61e214:	0a000003 	beq	61e228 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x898>
  61e218:	e5932000 	ldr	r2, [r3]
  61e21c:	e512000c 	ldr	r0, [r2, #-12]
  61e220:	e0830000 	add	r0, r3, r0
  61e224:	ebf5acec 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61e228:	e5941024 	ldr	r1, [r4, #36]
  61e22c:	e3510000 	cmp	r1, #0	; 0x0
  61e230:	0a000147 	beq	61e754 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xdc4>
  61e234:	e51f241c 	ldr	r2, [pc, #-1052]	; 61de20 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x490>
  61e238:	e28d0034 	add	r0, sp, #52	; 0x34
  61e23c:	e08f2002 	add	r2, pc, r2
  61e240:	eb01e9de 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61e244:	e59d3034 	ldr	r3, [sp, #52]
  61e248:	e3530000 	cmp	r3, #0	; 0x0
  61e24c:	e58430e0 	str	r3, [r4, #224]
  61e250:	0a000004 	beq	61e268 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x8d8>
  61e254:	e5932000 	ldr	r2, [r3]
  61e258:	e512000c 	ldr	r0, [r2, #-12]
  61e25c:	e0830000 	add	r0, r3, r0
  61e260:	ebf5acdd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61e264:	e59430e0 	ldr	r3, [r4, #224]
  61e268:	e3530000 	cmp	r3, #0	; 0x0
  61e26c:	0a000007 	beq	61e290 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x900>
  61e270:	e59330dc 	ldr	r3, [r3, #220]
  61e274:	e3a01001 	mov	r1, #1	; 0x1
  61e278:	e3530000 	cmp	r3, #0	; 0x0
  61e27c:	12433004 	subne	r3, r3, #4	; 0x4
  61e280:	e1a00003 	mov	r0, r3
  61e284:	e5933000 	ldr	r3, [r3]
  61e288:	e1a0e00f 	mov	lr, pc
  61e28c:	e593f0d4 	ldr	pc, [r3, #212]
  61e290:	e5943000 	ldr	r3, [r4]
  61e294:	e1a00004 	mov	r0, r4
  61e298:	e1a0e00f 	mov	lr, pc
  61e29c:	e593f114 	ldr	pc, [r3, #276]
  61e2a0:	e5943008 	ldr	r3, [r4, #8]
  61e2a4:	e3130001 	tst	r3, #1	; 0x1
  61e2a8:	1a00011c 	bne	61e720 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xd90>
  61e2ac:	e3a01000 	mov	r1, #0	; 0x0
  61e2b0:	e1a00004 	mov	r0, r4
  61e2b4:	eb001bc3 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  61e2b8:	e1a00004 	mov	r0, r4
  61e2bc:	e3a01001 	mov	r1, #1	; 0x1
  61e2c0:	eb001bc4 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  61e2c4:	e3580000 	cmp	r8, #0	; 0x0
  61e2c8:	0a000007 	beq	61e2ec <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x95c>
  61e2cc:	e5983000 	ldr	r3, [r8]
  61e2d0:	e3a01001 	mov	r1, #1	; 0x1
  61e2d4:	e513700c 	ldr	r7, [r3, #-12]
  61e2d8:	e0886007 	add	r6, r8, r7
  61e2dc:	e2860004 	add	r0, r6, #4	; 0x4
  61e2e0:	ebf5a264 	bl	386c78 <__aeabi_uwrite8+0x648>
  61e2e4:	e3500000 	cmp	r0, #0	; 0x0
  61e2e8:	0a000103 	beq	61e6fc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xd6c>
  61e2ec:	e59520bc 	ldr	r2, [r5, #188]
  61e2f0:	e1a00004 	mov	r0, r4
  61e2f4:	e5943000 	ldr	r3, [r4]
  61e2f8:	e5842574 	str	r2, [r4, #1396]
  61e2fc:	e1a0e00f 	mov	lr, pc
  61e300:	e593f184 	ldr	pc, [r3, #388]
  61e304:	e5950124 	ldr	r0, [r5, #292]
  61e308:	e5943464 	ldr	r3, [r4, #1124]
  61e30c:	e1530000 	cmp	r3, r0
  61e310:	0a00000c 	beq	61e348 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x9b8>
  61e314:	e28d205c 	add	r2, sp, #92	; 0x5c
  61e318:	e240000c 	sub	r0, r0, #12	; 0xc
  61e31c:	e28d1028 	add	r1, sp, #40	; 0x28
  61e320:	ebf79b5e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  61e324:	e51f3508 	ldr	r3, [pc, #-1288]	; 61de24 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x494>
  61e328:	e59d200c 	ldr	r2, [sp, #12]
  61e32c:	e5946464 	ldr	r6, [r4, #1124]
  61e330:	e7923003 	ldr	r3, [r2, r3]
  61e334:	e246600c 	sub	r6, r6, #12	; 0xc
  61e338:	e1560003 	cmp	r6, r3
  61e33c:	e1a07000 	mov	r7, r0
  61e340:	1a000143 	bne	61e854 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xec4>
  61e344:	e5847464 	str	r7, [r4, #1124]
  61e348:	e5950104 	ldr	r0, [r5, #260]
  61e34c:	e5943468 	ldr	r3, [r4, #1128]
  61e350:	e1530000 	cmp	r3, r0
  61e354:	0a00000c 	beq	61e38c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x9fc>
  61e358:	e240000c 	sub	r0, r0, #12	; 0xc
  61e35c:	e28d1028 	add	r1, sp, #40	; 0x28
  61e360:	e28d2058 	add	r2, sp, #88	; 0x58
  61e364:	ebf79b4d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  61e368:	e51f354c 	ldr	r3, [pc, #-1356]	; 61de24 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x494>
  61e36c:	e59dc00c 	ldr	ip, [sp, #12]
  61e370:	e5946468 	ldr	r6, [r4, #1128]
  61e374:	e79c3003 	ldr	r3, [ip, r3]
  61e378:	e246600c 	sub	r6, r6, #12	; 0xc
  61e37c:	e1560003 	cmp	r6, r3
  61e380:	e1a07000 	mov	r7, r0
  61e384:	1a000129 	bne	61e830 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xea0>
  61e388:	e5847468 	str	r7, [r4, #1128]
  61e38c:	e59500d4 	ldr	r0, [r5, #212]
  61e390:	e594346c 	ldr	r3, [r4, #1132]
  61e394:	e1530000 	cmp	r3, r0
  61e398:	0a00000c 	beq	61e3d0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xa40>
  61e39c:	e28d2054 	add	r2, sp, #84	; 0x54
  61e3a0:	e240000c 	sub	r0, r0, #12	; 0xc
  61e3a4:	e28d1028 	add	r1, sp, #40	; 0x28
  61e3a8:	ebf79b3c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  61e3ac:	e51f3590 	ldr	r3, [pc, #-1424]	; 61de24 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x494>
  61e3b0:	e59d200c 	ldr	r2, [sp, #12]
  61e3b4:	e594646c 	ldr	r6, [r4, #1132]
  61e3b8:	e7923003 	ldr	r3, [r2, r3]
  61e3bc:	e246600c 	sub	r6, r6, #12	; 0xc
  61e3c0:	e1560003 	cmp	r6, r3
  61e3c4:	e1a07000 	mov	r7, r0
  61e3c8:	1a000133 	bne	61e89c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf0c>
  61e3cc:	e584746c 	str	r7, [r4, #1132]
  61e3d0:	e59530e0 	ldr	r3, [r5, #224]
  61e3d4:	e5843578 	str	r3, [r4, #1400]
  61e3d8:	edd57a4b 	flds	s15, [r5, #300]
  61e3dc:	ee173a90 	fmrs	r3, s15
  61e3e0:	e58436e8 	str	r3, [r4, #1768]
  61e3e4:	e5950128 	ldr	r0, [r5, #296]
  61e3e8:	ebfc93ab 	bl	54329c <_ZN12SoundManager19getVehicleSoundPackEi>
  61e3ec:	e58406f8 	str	r0, [r4, #1784]
  61e3f0:	e5950110 	ldr	r0, [r5, #272]
  61e3f4:	ebfc93c5 	bl	543310 <_ZN12SoundManager22getNPCVehicleSoundPackEi>
  61e3f8:	e2506000 	subs	r6, r0, #0	; 0x0
  61e3fc:	0a000021 	beq	61e488 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xaf8>
  61e400:	e5960000 	ldr	r0, [r6]
  61e404:	e59433b0 	ldr	r3, [r4, #944]
  61e408:	e1530000 	cmp	r3, r0
  61e40c:	0a00000c 	beq	61e444 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xab4>
  61e410:	e240000c 	sub	r0, r0, #12	; 0xc
  61e414:	e28d1028 	add	r1, sp, #40	; 0x28
  61e418:	e28d2050 	add	r2, sp, #80	; 0x50
  61e41c:	ebf79b1f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  61e420:	e51f3604 	ldr	r3, [pc, #-1540]	; 61de24 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x494>
  61e424:	e59dc00c 	ldr	ip, [sp, #12]
  61e428:	e59473b0 	ldr	r7, [r4, #944]
  61e42c:	e79c3003 	ldr	r3, [ip, r3]
  61e430:	e247700c 	sub	r7, r7, #12	; 0xc
  61e434:	e1570003 	cmp	r7, r3
  61e438:	e1a08000 	mov	r8, r0
  61e43c:	1a00010d 	bne	61e878 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xee8>
  61e440:	e58483b0 	str	r8, [r4, #944]
  61e444:	e5960008 	ldr	r0, [r6, #8]
  61e448:	e59433b4 	ldr	r3, [r4, #948]
  61e44c:	e1530000 	cmp	r3, r0
  61e450:	0a00000c 	beq	61e488 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xaf8>
  61e454:	e28d204c 	add	r2, sp, #76	; 0x4c
  61e458:	e240000c 	sub	r0, r0, #12	; 0xc
  61e45c:	e28d1028 	add	r1, sp, #40	; 0x28
  61e460:	ebf79b0e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  61e464:	e51f3648 	ldr	r3, [pc, #-1608]	; 61de24 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x494>
  61e468:	e59d200c 	ldr	r2, [sp, #12]
  61e46c:	e59463b4 	ldr	r6, [r4, #948]
  61e470:	e7923003 	ldr	r3, [r2, r3]
  61e474:	e246600c 	sub	r6, r6, #12	; 0xc
  61e478:	e1560003 	cmp	r6, r3
  61e47c:	e1a07000 	mov	r7, r0
  61e480:	1a00010e 	bne	61e8c0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf30>
  61e484:	e58473b4 	str	r7, [r4, #948]
  61e488:	edd57a40 	flds	s15, [r5, #256]
  61e48c:	eef87ae7 	fsitos	s15, s15
  61e490:	ee173a90 	fmrs	r3, s15
  61e494:	e58435a8 	str	r3, [r4, #1448]
  61e498:	edd57a40 	flds	s15, [r5, #256]
  61e49c:	eef87ae7 	fsitos	s15, s15
  61e4a0:	ee17ca90 	fmrs	ip, s15
  61e4a4:	e584c5ac 	str	ip, [r4, #1452]
  61e4a8:	e595309c 	ldr	r3, [r5, #156]
  61e4ac:	e59520a0 	ldr	r2, [r5, #160]
  61e4b0:	e0632002 	rsb	r2, r3, r2
  61e4b4:	e1b02122 	lsrs	r2, r2, #2
  61e4b8:	0a00005c 	beq	61e630 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xca0>
  61e4bc:	e51f269c 	ldr	r2, [pc, #-1692]	; 61de28 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x498>
  61e4c0:	e3a0a000 	mov	sl, #0	; 0x0
  61e4c4:	e5946288 	ldr	r6, [r4, #648]
  61e4c8:	e2849fa1 	add	r9, r4, #644	; 0x284
  61e4cc:	e08f2002 	add	r2, pc, r2
  61e4d0:	e1a0700a 	mov	r7, sl
  61e4d4:	e58d200c 	str	r2, [sp, #12]
  61e4d8:	ea00000c 	b	61e510 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xb80>
  61e4dc:	e3560000 	cmp	r6, #0	; 0x0
  61e4e0:	e2877001 	add	r7, r7, #1	; 0x1
  61e4e4:	159a3000 	ldrne	r3, [sl]
  61e4e8:	e1a0a007 	mov	sl, r7
  61e4ec:	15863000 	strne	r3, [r6]
  61e4f0:	15946288 	ldrne	r6, [r4, #648]
  61e4f4:	e2866004 	add	r6, r6, #4	; 0x4
  61e4f8:	e5846288 	str	r6, [r4, #648]
  61e4fc:	e595309c 	ldr	r3, [r5, #156]
  61e500:	e59520a0 	ldr	r2, [r5, #160]
  61e504:	e0632002 	rsb	r2, r3, r2
  61e508:	e1570142 	cmp	r7, r2, asr #2
  61e50c:	2a000047 	bcs	61e630 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xca0>
  61e510:	e594828c 	ldr	r8, [r4, #652]
  61e514:	e083a10a 	add	sl, r3, sl, lsl #2
  61e518:	e1580006 	cmp	r8, r6
  61e51c:	1affffee 	bne	61e4dc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xb4c>
  61e520:	e59d200c 	ldr	r2, [sp, #12]
  61e524:	e1a00009 	mov	r0, r9
  61e528:	e3a01001 	mov	r1, #1	; 0x1
  61e52c:	ebf7b056 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  61e530:	e5942284 	ldr	r2, [r4, #644]
  61e534:	e0622006 	rsb	r2, r2, r6
  61e538:	e1a02142 	asr	r2, r2, #2
  61e53c:	e3500000 	cmp	r0, #0	; 0x0
  61e540:	01a03000 	moveq	r3, r0
  61e544:	01a0b003 	moveq	fp, r3
  61e548:	1a0000af 	bne	61e80c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xe7c>
  61e54c:	e08b1102 	add	r1, fp, r2, lsl #2
  61e550:	e3510000 	cmp	r1, #0	; 0x0
  61e554:	159a1000 	ldrne	r1, [sl]
  61e558:	178b1102 	strne	r1, [fp, r2, lsl #2]
  61e55c:	e5940284 	ldr	r0, [r4, #644]
  61e560:	e1500008 	cmp	r0, r8
  61e564:	01a0200b 	moveq	r2, fp
  61e568:	0a00000c 	beq	61e5a0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xc10>
  61e56c:	e280c004 	add	ip, r0, #4	; 0x4
  61e570:	e3a02000 	mov	r2, #0	; 0x0
  61e574:	e06cc006 	rsb	ip, ip, r6
  61e578:	e3ccc003 	bic	ip, ip, #3	; 0x3
  61e57c:	e28cc004 	add	ip, ip, #4	; 0x4
  61e580:	e08b1002 	add	r1, fp, r2
  61e584:	e3510000 	cmp	r1, #0	; 0x0
  61e588:	17901002 	ldrne	r1, [r0, r2]
  61e58c:	178b1002 	strne	r1, [fp, r2]
  61e590:	e2822004 	add	r2, r2, #4	; 0x4
  61e594:	e152000c 	cmp	r2, ip
  61e598:	1afffff8 	bne	61e580 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xbf0>
  61e59c:	e08b2002 	add	r2, fp, r2
  61e5a0:	e594c288 	ldr	ip, [r4, #648]
  61e5a4:	e2826004 	add	r6, r2, #4	; 0x4
  61e5a8:	e15c0008 	cmp	ip, r8
  61e5ac:	0a00000d 	beq	61e5e8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xc58>
  61e5b0:	e1a01008 	mov	r1, r8
  61e5b4:	e1a02006 	mov	r2, r6
  61e5b8:	e3520000 	cmp	r2, #0	; 0x0
  61e5bc:	15910000 	ldrne	r0, [r1]
  61e5c0:	e2811004 	add	r1, r1, #4	; 0x4
  61e5c4:	15820000 	strne	r0, [r2]
  61e5c8:	e15c0001 	cmp	ip, r1
  61e5cc:	e2822004 	add	r2, r2, #4	; 0x4
  61e5d0:	1afffff8 	bne	61e5b8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xc28>
  61e5d4:	e2882004 	add	r2, r8, #4	; 0x4
  61e5d8:	e062200c 	rsb	r2, r2, ip
  61e5dc:	e3c22003 	bic	r2, r2, #3	; 0x3
  61e5e0:	e2822004 	add	r2, r2, #4	; 0x4
  61e5e4:	e0866002 	add	r6, r6, r2
  61e5e8:	e5940284 	ldr	r0, [r4, #644]
  61e5ec:	e3500000 	cmp	r0, #0	; 0x0
  61e5f0:	0a000003 	beq	61e604 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xc74>
  61e5f4:	e3a01000 	mov	r1, #0	; 0x0
  61e5f8:	e58d3004 	str	r3, [sp, #4]
  61e5fc:	ebf5b75f 	bl	38c380 <_Z10CustomFreePvi>
  61e600:	e59d3004 	ldr	r3, [sp, #4]
  61e604:	e08b3003 	add	r3, fp, r3
  61e608:	e584b284 	str	fp, [r4, #644]
  61e60c:	e584328c 	str	r3, [r4, #652]
  61e610:	e2877001 	add	r7, r7, #1	; 0x1
  61e614:	e5846288 	str	r6, [r4, #648]
  61e618:	e1a0a007 	mov	sl, r7
  61e61c:	e595309c 	ldr	r3, [r5, #156]
  61e620:	e59520a0 	ldr	r2, [r5, #160]
  61e624:	e0632002 	rsb	r2, r3, r2
  61e628:	e1570142 	cmp	r7, r2, asr #2
  61e62c:	3affffb7 	bcc	61e510 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xb80>
  61e630:	e58530a0 	str	r3, [r5, #160]
  61e634:	e1a00004 	mov	r0, r4
  61e638:	e3a01000 	mov	r1, #0	; 0x0
  61e63c:	eb003af0 	bl	62d204 <_ZN7Vehicle11setAttackedEb>
  61e640:	e5d530d8 	ldrb	r3, [r5, #216]
  61e644:	e5c43700 	strb	r3, [r4, #1792]
  61e648:	edd57a37 	flds	s15, [r5, #220]
  61e64c:	eef87ae7 	fsitos	s15, s15
  61e650:	ee172a90 	fmrs	r2, s15
  61e654:	e5842704 	str	r2, [r4, #1796]
  61e658:	edd57a48 	flds	s15, [r5, #288]
  61e65c:	eef87ae7 	fsitos	s15, s15
  61e660:	ee173a90 	fmrs	r3, s15
  61e664:	e5843708 	str	r3, [r4, #1800]
  61e668:	edd57a2d 	flds	s15, [r5, #180]
  61e66c:	eef87ae7 	fsitos	s15, s15
  61e670:	ee17ca90 	fmrs	ip, s15
  61e674:	e584c7f4 	str	ip, [r4, #2036]
  61e678:	e5d53098 	ldrb	r3, [r5, #152]
  61e67c:	e5c4370c 	strb	r3, [r4, #1804]
  61e680:	e28dd064 	add	sp, sp, #100	; 0x64
  61e684:	ecbd8b02 	vldmia	sp!, {d8}
  61e688:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61e68c:	e300220d 	movw	r2, #525	; 0x20d
  61e690:	e1530002 	cmp	r3, r2
  61e694:	1afffcd9 	bne	61da00 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x70>
  61e698:	eafffcd6 	b	61d9f8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x68>
  61e69c:	e35300a0 	cmp	r3, #160	; 0xa0
  61e6a0:	1afffcd6 	bne	61da00 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x70>
  61e6a4:	eafffcd3 	b	61d9f8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x68>
  61e6a8:	eeb17ae7 	fsqrts	s14, s15
  61e6ac:	eeb47a47 	fcmps	s14, s14
  61e6b0:	eef1fa10 	fmstat
  61e6b4:	1a000006 	bne	61e6d4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xd44>
  61e6b8:	eef77a00 	fconsts	s15, #112
  61e6bc:	eec77a87 	fdivs	s15, s15, s14
  61e6c0:	ed9f7a87 	flds	s14, [pc, #540]
  61e6c4:	ee288a27 	fmuls	s16, s16, s15
  61e6c8:	ee277a87 	fmuls	s14, s15, s14
  61e6cc:	ee688aa7 	fmuls	s17, s17, s15
  61e6d0:	eafffd67 	b	61dc74 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2e4>
  61e6d4:	ee170a90 	fmrs	r0, s15
  61e6d8:	ebf54852 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  61e6dc:	eef77a00 	fconsts	s15, #112
  61e6e0:	ee070a10 	fmsr	s14, r0
  61e6e4:	eec77a87 	fdivs	s15, s15, s14
  61e6e8:	ed9f7a7d 	flds	s14, [pc, #500]
  61e6ec:	ee288a27 	fmuls	s16, s16, s15
  61e6f0:	ee277a87 	fmuls	s14, s15, s14
  61e6f4:	ee688aa7 	fmuls	s17, s17, s15
  61e6f8:	eafffd5d 	b	61dc74 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2e4>
  61e6fc:	e1a00006 	mov	r0, r6
  61e700:	e7983007 	ldr	r3, [r8, r7]
  61e704:	e1a0e00f 	mov	lr, pc
  61e708:	e593f008 	ldr	pc, [r3, #8]
  61e70c:	e7983007 	ldr	r3, [r8, r7]
  61e710:	e1a00006 	mov	r0, r6
  61e714:	e1a0e00f 	mov	lr, pc
  61e718:	e593f004 	ldr	pc, [r3, #4]
  61e71c:	eafffef2 	b	61e2ec <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x95c>
  61e720:	e5943000 	ldr	r3, [r4]
  61e724:	e1a00004 	mov	r0, r4
  61e728:	e1a0e00f 	mov	lr, pc
  61e72c:	e593f138 	ldr	pc, [r3, #312]
  61e730:	e3a01000 	mov	r1, #0	; 0x0
  61e734:	e1a00004 	mov	r0, r4
  61e738:	eb001aa2 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  61e73c:	e1a00004 	mov	r0, r4
  61e740:	e3a01001 	mov	r1, #1	; 0x1
  61e744:	eb001aa3 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  61e748:	e3580000 	cmp	r8, #0	; 0x0
  61e74c:	1afffede 	bne	61e2cc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x93c>
  61e750:	eafffee5 	b	61e2ec <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x95c>
  61e754:	e59f018c 	ldr	r0, [pc, #396]	; 61e8e8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf58>
  61e758:	e3a010a6 	mov	r1, #166	; 0xa6
  61e75c:	e59f2188 	ldr	r2, [pc, #392]	; 61e8ec <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf5c>
  61e760:	e59f3188 	ldr	r3, [pc, #392]	; 61e8f0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf60>
  61e764:	e08f0000 	add	r0, pc, r0
  61e768:	e08f2002 	add	r2, pc, r2
  61e76c:	e08f3003 	add	r3, pc, r3
  61e770:	ebf54b02 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61e774:	e5941024 	ldr	r1, [r4, #36]
  61e778:	eafffead 	b	61e234 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x8a4>
  61e77c:	e59d0014 	ldr	r0, [sp, #20]
  61e780:	e3a010a6 	mov	r1, #166	; 0xa6
  61e784:	e59d2018 	ldr	r2, [sp, #24]
  61e788:	e59d301c 	ldr	r3, [sp, #28]
  61e78c:	ebf54afb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61e790:	e5945024 	ldr	r5, [r4, #36]
  61e794:	eafffe39 	b	61e080 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x6f0>
  61e798:	e59dc024 	ldr	ip, [sp, #36]
  61e79c:	e3a010a6 	mov	r1, #166	; 0xa6
  61e7a0:	e59f314c 	ldr	r3, [pc, #332]	; 61e8f4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf64>
  61e7a4:	e59d0020 	ldr	r0, [sp, #32]
  61e7a8:	e08f200c 	add	r2, pc, ip
  61e7ac:	e08f3003 	add	r3, pc, r3
  61e7b0:	ebf54af2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61e7b4:	e59a3000 	ldr	r3, [sl]
  61e7b8:	eafffe2a 	b	61e068 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x6d8>
  61e7bc:	e59f0134 	ldr	r0, [pc, #308]	; 61e8f8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf68>
  61e7c0:	e3a010a6 	mov	r1, #166	; 0xa6
  61e7c4:	e59f2130 	ldr	r2, [pc, #304]	; 61e8fc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf6c>
  61e7c8:	e59f3130 	ldr	r3, [pc, #304]	; 61e900 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf70>
  61e7cc:	e08f0000 	add	r0, pc, r0
  61e7d0:	e08f2002 	add	r2, pc, r2
  61e7d4:	e08f3003 	add	r3, pc, r3
  61e7d8:	ebf54ae8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61e7dc:	e59a5000 	ldr	r5, [sl]
  61e7e0:	eafffe13 	b	61e034 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x6a4>
  61e7e4:	e59f0118 	ldr	r0, [pc, #280]	; 61e904 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf74>
  61e7e8:	e3a010a6 	mov	r1, #166	; 0xa6
  61e7ec:	e59f2114 	ldr	r2, [pc, #276]	; 61e908 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf78>
  61e7f0:	e59f3114 	ldr	r3, [pc, #276]	; 61e90c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xf7c>
  61e7f4:	e08f0000 	add	r0, pc, r0
  61e7f8:	e08f2002 	add	r2, pc, r2
  61e7fc:	e08f3003 	add	r3, pc, r3
  61e800:	ebf54ade 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61e804:	e5953000 	ldr	r3, [r5]
  61e808:	eafffdf9 	b	61dff4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x664>
  61e80c:	e1a03100 	lsl	r3, r0, #2
  61e810:	e58d2008 	str	r2, [sp, #8]
  61e814:	e1a00003 	mov	r0, r3
  61e818:	e58d3004 	str	r3, [sp, #4]
  61e81c:	ebf5b6d1 	bl	38c368 <_Z11CustomAllocj>
  61e820:	e59d3004 	ldr	r3, [sp, #4]
  61e824:	e59d2008 	ldr	r2, [sp, #8]
  61e828:	e1a0b000 	mov	fp, r0
  61e82c:	eaffff46 	b	61e54c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xbbc>
  61e830:	e2860008 	add	r0, r6, #8	; 0x8
  61e834:	e3e01000 	mvn	r1, #0	; 0x0
  61e838:	eb1995a8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61e83c:	e3500000 	cmp	r0, #0	; 0x0
  61e840:	cafffed0 	bgt	61e388 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x9f8>
  61e844:	e1a00006 	mov	r0, r6
  61e848:	e3a01000 	mov	r1, #0	; 0x0
  61e84c:	ebf5b6cb 	bl	38c380 <_Z10CustomFreePvi>
  61e850:	eafffecc 	b	61e388 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x9f8>
  61e854:	e2860008 	add	r0, r6, #8	; 0x8
  61e858:	e3e01000 	mvn	r1, #0	; 0x0
  61e85c:	eb19959f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61e860:	e3500000 	cmp	r0, #0	; 0x0
  61e864:	cafffeb6 	bgt	61e344 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x9b4>
  61e868:	e1a00006 	mov	r0, r6
  61e86c:	e3a01000 	mov	r1, #0	; 0x0
  61e870:	ebf5b6c2 	bl	38c380 <_Z10CustomFreePvi>
  61e874:	eafffeb2 	b	61e344 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x9b4>
  61e878:	e2870008 	add	r0, r7, #8	; 0x8
  61e87c:	e3e01000 	mvn	r1, #0	; 0x0
  61e880:	eb199596 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61e884:	e3500000 	cmp	r0, #0	; 0x0
  61e888:	cafffeec 	bgt	61e440 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xab0>
  61e88c:	e1a00007 	mov	r0, r7
  61e890:	e3a01000 	mov	r1, #0	; 0x0
  61e894:	ebf5b6b9 	bl	38c380 <_Z10CustomFreePvi>
  61e898:	eafffee8 	b	61e440 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xab0>
  61e89c:	e2860008 	add	r0, r6, #8	; 0x8
  61e8a0:	e3e01000 	mvn	r1, #0	; 0x0
  61e8a4:	eb19958d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61e8a8:	e3500000 	cmp	r0, #0	; 0x0
  61e8ac:	cafffec6 	bgt	61e3cc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xa3c>
  61e8b0:	e1a00006 	mov	r0, r6
  61e8b4:	e3a01000 	mov	r1, #0	; 0x0
  61e8b8:	ebf5b6b0 	bl	38c380 <_Z10CustomFreePvi>
  61e8bc:	eafffec2 	b	61e3cc <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xa3c>
  61e8c0:	e2860008 	add	r0, r6, #8	; 0x8
  61e8c4:	e3e01000 	mvn	r1, #0	; 0x0
  61e8c8:	eb199584 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61e8cc:	e3500000 	cmp	r0, #0	; 0x0
  61e8d0:	cafffeeb 	bgt	61e484 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xaf4>
  61e8d4:	e1a00006 	mov	r0, r6
  61e8d8:	e3a01000 	mov	r1, #0	; 0x0
  61e8dc:	ebf5b6a7 	bl	38c380 <_Z10CustomFreePvi>
  61e8e0:	eafffee7 	b	61e484 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0xaf4>
  61e8e4:	00000000 	.word	0x00000000
  61e8e8:	0070b630 	.word	0x0070b630
  61e8ec:	00737568 	.word	0x00737568
  61e8f0:	0070b664 	.word	0x0070b664
  61e8f4:	0070b624 	.word	0x0070b624
  61e8f8:	0070b5c8 	.word	0x0070b5c8
  61e8fc:	00737878 	.word	0x00737878
  61e900:	0070b5fc 	.word	0x0070b5fc
  61e904:	0070b5a0 	.word	0x0070b5a0
  61e908:	00737850 	.word	0x00737850
  61e90c:	0070b5d4 	.word	0x0070b5d4
