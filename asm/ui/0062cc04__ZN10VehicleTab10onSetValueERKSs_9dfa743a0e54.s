/* _ZN10VehicleTab10onSetValueERKSs
 * VehicleTab::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34911
 * Address: 0x0062cc04  Size: 0x4d0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34911
 * Status: analysis listing
 */

0062cc04 <_ZN10VehicleTab10onSetValueERKSs>:
  62cc04:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  62cc08:	e1a06001 	mov	r6, r1
  62cc0c:	e1a04000 	mov	r4, r0
  62cc10:	e1a00001 	mov	r0, r1
  62cc14:	e59f1458 	ldr	r1, [pc, #1112]	; 62d074 <_ZN10VehicleTab10onSetValueERKSs+0x470>
  62cc18:	e24dd00c 	sub	sp, sp, #12	; 0xc
  62cc1c:	e59f5454 	ldr	r5, [pc, #1108]	; 62d078 <_ZN10VehicleTab10onSetValueERKSs+0x474>
  62cc20:	e08f1001 	add	r1, pc, r1
  62cc24:	eb190697 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cc28:	e08f5005 	add	r5, pc, r5
  62cc2c:	e3500000 	cmp	r0, #0	; 0x0
  62cc30:	1a000008 	bne	62cc58 <_ZN10VehicleTab10onSetValueERKSs+0x54>
  62cc34:	e5943058 	ldr	r3, [r4, #88]
  62cc38:	e5d42065 	ldrb	r2, [r4, #101]
  62cc3c:	e3520000 	cmp	r2, #0	; 0x0
  62cc40:	e5932008 	ldr	r2, [r3, #8]
  62cc44:	13822080 	orrne	r2, r2, #128	; 0x80
  62cc48:	03c22080 	biceq	r2, r2, #128	; 0x80
  62cc4c:	e5832008 	str	r2, [r3, #8]
  62cc50:	e28dd00c 	add	sp, sp, #12	; 0xc
  62cc54:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  62cc58:	e59f141c 	ldr	r1, [pc, #1052]	; 62d07c <_ZN10VehicleTab10onSetValueERKSs+0x478>
  62cc5c:	e1a00006 	mov	r0, r6
  62cc60:	e08f1001 	add	r1, pc, r1
  62cc64:	eb190687 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cc68:	e2503000 	subs	r3, r0, #0	; 0x0
  62cc6c:	1a00000c 	bne	62cca4 <_ZN10VehicleTab10onSetValueERKSs+0xa0>
  62cc70:	e5940058 	ldr	r0, [r4, #88]
  62cc74:	e59027d4 	ldr	r2, [r0, #2004]
  62cc78:	e3520000 	cmp	r2, #0	; 0x0
  62cc7c:	dafffff3 	ble	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cc80:	e1a05003 	mov	r5, r3
  62cc84:	e1a01005 	mov	r1, r5
  62cc88:	e2855001 	add	r5, r5, #1	; 0x1
  62cc8c:	ebffdfe9 	bl	624c38 <_ZN7Vehicle8openDoorEi>
  62cc90:	e5940058 	ldr	r0, [r4, #88]
  62cc94:	e59037d4 	ldr	r3, [r0, #2004]
  62cc98:	e1550003 	cmp	r5, r3
  62cc9c:	bafffff8 	blt	62cc84 <_ZN10VehicleTab10onSetValueERKSs+0x80>
  62cca0:	eaffffea 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cca4:	e59f13d4 	ldr	r1, [pc, #980]	; 62d080 <_ZN10VehicleTab10onSetValueERKSs+0x47c>
  62cca8:	e1a00006 	mov	r0, r6
  62ccac:	e08f1001 	add	r1, pc, r1
  62ccb0:	eb190674 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62ccb4:	e2503000 	subs	r3, r0, #0	; 0x0
  62ccb8:	1a00000c 	bne	62ccf0 <_ZN10VehicleTab10onSetValueERKSs+0xec>
  62ccbc:	e5940058 	ldr	r0, [r4, #88]
  62ccc0:	e59027d4 	ldr	r2, [r0, #2004]
  62ccc4:	e3520000 	cmp	r2, #0	; 0x0
  62ccc8:	daffffe0 	ble	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cccc:	e1a05003 	mov	r5, r3
  62ccd0:	e1a01005 	mov	r1, r5
  62ccd4:	e2855001 	add	r5, r5, #1	; 0x1
  62ccd8:	ebffdf99 	bl	624b44 <_ZN7Vehicle9closeDoorEi>
  62ccdc:	e5940058 	ldr	r0, [r4, #88]
  62cce0:	e59037d4 	ldr	r3, [r0, #2004]
  62cce4:	e1550003 	cmp	r5, r3
  62cce8:	bafffff8 	blt	62ccd0 <_ZN10VehicleTab10onSetValueERKSs+0xcc>
  62ccec:	eaffffd7 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62ccf0:	e59f138c 	ldr	r1, [pc, #908]	; 62d084 <_ZN10VehicleTab10onSetValueERKSs+0x480>
  62ccf4:	e1a00006 	mov	r0, r6
  62ccf8:	e08f1001 	add	r1, pc, r1
  62ccfc:	eb190661 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd00:	e3500000 	cmp	r0, #0	; 0x0
  62cd04:	0a00003e 	beq	62ce04 <_ZN10VehicleTab10onSetValueERKSs+0x200>
  62cd08:	e59f1378 	ldr	r1, [pc, #888]	; 62d088 <_ZN10VehicleTab10onSetValueERKSs+0x484>
  62cd0c:	e1a00006 	mov	r0, r6
  62cd10:	e08f1001 	add	r1, pc, r1
  62cd14:	eb19065b 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd18:	e2503000 	subs	r3, r0, #0	; 0x0
  62cd1c:	0a00003c 	beq	62ce14 <_ZN10VehicleTab10onSetValueERKSs+0x210>
  62cd20:	e59f1364 	ldr	r1, [pc, #868]	; 62d08c <_ZN10VehicleTab10onSetValueERKSs+0x488>
  62cd24:	e1a00006 	mov	r0, r6
  62cd28:	e08f1001 	add	r1, pc, r1
  62cd2c:	eb190655 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd30:	e2502000 	subs	r2, r0, #0	; 0x0
  62cd34:	0a000040 	beq	62ce3c <_ZN10VehicleTab10onSetValueERKSs+0x238>
  62cd38:	e59f1350 	ldr	r1, [pc, #848]	; 62d090 <_ZN10VehicleTab10onSetValueERKSs+0x48c>
  62cd3c:	e1a00006 	mov	r0, r6
  62cd40:	e08f1001 	add	r1, pc, r1
  62cd44:	eb19064f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd48:	e2502000 	subs	r2, r0, #0	; 0x0
  62cd4c:	0a00003a 	beq	62ce3c <_ZN10VehicleTab10onSetValueERKSs+0x238>
  62cd50:	e59f133c 	ldr	r1, [pc, #828]	; 62d094 <_ZN10VehicleTab10onSetValueERKSs+0x490>
  62cd54:	e1a00006 	mov	r0, r6
  62cd58:	e08f1001 	add	r1, pc, r1
  62cd5c:	eb190649 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd60:	e3500000 	cmp	r0, #0	; 0x0
  62cd64:	0a00003a 	beq	62ce54 <_ZN10VehicleTab10onSetValueERKSs+0x250>
  62cd68:	e59f1328 	ldr	r1, [pc, #808]	; 62d098 <_ZN10VehicleTab10onSetValueERKSs+0x494>
  62cd6c:	e1a00006 	mov	r0, r6
  62cd70:	e08f1001 	add	r1, pc, r1
  62cd74:	eb190643 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd78:	e2501000 	subs	r1, r0, #0	; 0x0
  62cd7c:	0a00003c 	beq	62ce74 <_ZN10VehicleTab10onSetValueERKSs+0x270>
  62cd80:	e59f1314 	ldr	r1, [pc, #788]	; 62d09c <_ZN10VehicleTab10onSetValueERKSs+0x498>
  62cd84:	e1a00006 	mov	r0, r6
  62cd88:	e08f1001 	add	r1, pc, r1
  62cd8c:	eb19063d 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cd90:	e3500000 	cmp	r0, #0	; 0x0
  62cd94:	0a00003d 	beq	62ce90 <_ZN10VehicleTab10onSetValueERKSs+0x28c>
  62cd98:	e59f1300 	ldr	r1, [pc, #768]	; 62d0a0 <_ZN10VehicleTab10onSetValueERKSs+0x49c>
  62cd9c:	e1a00006 	mov	r0, r6
  62cda0:	e08f1001 	add	r1, pc, r1
  62cda4:	eb190637 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cda8:	e2503000 	subs	r3, r0, #0	; 0x0
  62cdac:	1a00003c 	bne	62cea4 <_ZN10VehicleTab10onSetValueERKSs+0x2a0>
  62cdb0:	e5940058 	ldr	r0, [r4, #88]
  62cdb4:	e59027d0 	ldr	r2, [r0, #2000]
  62cdb8:	e3520000 	cmp	r2, #0	; 0x0
  62cdbc:	daffffa3 	ble	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cdc0:	e1a05003 	mov	r5, r3
  62cdc4:	e1a01005 	mov	r1, r5
  62cdc8:	ebffcc06 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  62cdcc:	e1a01005 	mov	r1, r5
  62cdd0:	e2855001 	add	r5, r5, #1	; 0x1
  62cdd4:	e3500000 	cmp	r0, #0	; 0x0
  62cdd8:	0a000004 	beq	62cdf0 <_ZN10VehicleTab10onSetValueERKSs+0x1ec>
  62cddc:	e5940058 	ldr	r0, [r4, #88]
  62cde0:	ebffcc00 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  62cde4:	e5903000 	ldr	r3, [r0]
  62cde8:	e1a0e00f 	mov	lr, pc
  62cdec:	e593f0fc 	ldr	pc, [r3, #252]
  62cdf0:	e5940058 	ldr	r0, [r4, #88]
  62cdf4:	e59037d0 	ldr	r3, [r0, #2000]
  62cdf8:	e1550003 	cmp	r5, r3
  62cdfc:	bafffff0 	blt	62cdc4 <_ZN10VehicleTab10onSetValueERKSs+0x1c0>
  62ce00:	eaffff92 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62ce04:	e5940058 	ldr	r0, [r4, #88]
  62ce08:	e28dd00c 	add	sp, sp, #12	; 0xc
  62ce0c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62ce10:	eaffdffe 	b	624e10 <_ZN7Vehicle20resetDoorsAnimationsEv>
  62ce14:	e594c058 	ldr	ip, [r4, #88]
  62ce18:	e3e0e000 	mvn	lr, #0	; 0x0
  62ce1c:	e5941060 	ldr	r1, [r4, #96]
  62ce20:	e3a0200d 	mov	r2, #13	; 0xd
  62ce24:	e1a0000c 	mov	r0, ip
  62ce28:	e59cc000 	ldr	ip, [ip]
  62ce2c:	e58de000 	str	lr, [sp]
  62ce30:	e1a0e00f 	mov	lr, pc
  62ce34:	e59cf0d0 	ldr	pc, [ip, #208]
  62ce38:	eaffff84 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62ce3c:	e59f3260 	ldr	r3, [pc, #608]	; 62d0a4 <_ZN10VehicleTab10onSetValueERKSs+0x4a0>
  62ce40:	e5941058 	ldr	r1, [r4, #88]
  62ce44:	e7950003 	ldr	r0, [r5, r3]
  62ce48:	e28dd00c 	add	sp, sp, #12	; 0xc
  62ce4c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62ce50:	eafec877 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  62ce54:	e5943058 	ldr	r3, [r4, #88]
  62ce58:	e3a01001 	mov	r1, #1	; 0x1
  62ce5c:	e1a02001 	mov	r2, r1
  62ce60:	e1a00003 	mov	r0, r3
  62ce64:	e5933000 	ldr	r3, [r3]
  62ce68:	e1a0e00f 	mov	lr, pc
  62ce6c:	e593f190 	ldr	pc, [r3, #400]
  62ce70:	eaffff76 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62ce74:	e5943058 	ldr	r3, [r4, #88]
  62ce78:	e1a02001 	mov	r2, r1
  62ce7c:	e1a00003 	mov	r0, r3
  62ce80:	e5933000 	ldr	r3, [r3]
  62ce84:	e1a0e00f 	mov	lr, pc
  62ce88:	e593f190 	ldr	pc, [r3, #400]
  62ce8c:	eaffff6f 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62ce90:	e5d41064 	ldrb	r1, [r4, #100]
  62ce94:	e5940058 	ldr	r0, [r4, #88]
  62ce98:	e28dd00c 	add	sp, sp, #12	; 0xc
  62ce9c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62cea0:	eaffdcc8 	b	6241c8 <_ZN7Vehicle13setFireSwitchEb>
  62cea4:	e59f11fc 	ldr	r1, [pc, #508]	; 62d0a8 <_ZN10VehicleTab10onSetValueERKSs+0x4a4>
  62cea8:	e1a00006 	mov	r0, r6
  62ceac:	e08f1001 	add	r1, pc, r1
  62ceb0:	eb1905f4 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62ceb4:	e3500000 	cmp	r0, #0	; 0x0
  62ceb8:	1a00001c 	bne	62cf30 <_ZN10VehicleTab10onSetValueERKSs+0x32c>
  62cebc:	e1a05000 	mov	r5, r0
  62cec0:	e59f01e4 	ldr	r0, [pc, #484]	; 62d0ac <_ZN10VehicleTab10onSetValueERKSs+0x4a8>
  62cec4:	e59f71e4 	ldr	r7, [pc, #484]	; 62d0b0 <_ZN10VehicleTab10onSetValueERKSs+0x4ac>
  62cec8:	e08f0000 	add	r0, pc, r0
  62cecc:	e59f61e0 	ldr	r6, [pc, #480]	; 62d0b4 <_ZN10VehicleTab10onSetValueERKSs+0x4b0>
  62ced0:	eb0b600c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62ced4:	e08f7007 	add	r7, pc, r7
  62ced8:	e08f6006 	add	r6, pc, r6
  62cedc:	e5943058 	ldr	r3, [r4, #88]
  62cee0:	e1a01005 	mov	r1, r5
  62cee4:	e1a00007 	mov	r0, r7
  62cee8:	e59337d0 	ldr	r3, [r3, #2000]
  62ceec:	e1550003 	cmp	r5, r3
  62cef0:	aaffff56 	bge	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cef4:	eb0b6003 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62cef8:	e1a01005 	mov	r1, r5
  62cefc:	e5940058 	ldr	r0, [r4, #88]
  62cf00:	ebffcbb8 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  62cf04:	e1a01005 	mov	r1, r5
  62cf08:	e3500000 	cmp	r0, #0	; 0x0
  62cf0c:	0a000003 	beq	62cf20 <_ZN10VehicleTab10onSetValueERKSs+0x31c>
  62cf10:	e5940058 	ldr	r0, [r4, #88]
  62cf14:	e2855001 	add	r5, r5, #1	; 0x1
  62cf18:	ebffcbb2 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  62cf1c:	eaffffee 	b	62cedc <_ZN10VehicleTab10onSetValueERKSs+0x2d8>
  62cf20:	e1a00006 	mov	r0, r6
  62cf24:	e2855001 	add	r5, r5, #1	; 0x1
  62cf28:	eb0b5ff6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62cf2c:	eaffffea 	b	62cedc <_ZN10VehicleTab10onSetValueERKSs+0x2d8>
  62cf30:	e59f1180 	ldr	r1, [pc, #384]	; 62d0b8 <_ZN10VehicleTab10onSetValueERKSs+0x4b4>
  62cf34:	e1a00006 	mov	r0, r6
  62cf38:	e08f1001 	add	r1, pc, r1
  62cf3c:	eb1905d1 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cf40:	e3500000 	cmp	r0, #0	; 0x0
  62cf44:	0a00001f 	beq	62cfc8 <_ZN10VehicleTab10onSetValueERKSs+0x3c4>
  62cf48:	e59f116c 	ldr	r1, [pc, #364]	; 62d0bc <_ZN10VehicleTab10onSetValueERKSs+0x4b8>
  62cf4c:	e1a00006 	mov	r0, r6
  62cf50:	e08f1001 	add	r1, pc, r1
  62cf54:	eb1905cb 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cf58:	e3500000 	cmp	r0, #0	; 0x0
  62cf5c:	0a00003a 	beq	62d04c <_ZN10VehicleTab10onSetValueERKSs+0x448>
  62cf60:	e59f1158 	ldr	r1, [pc, #344]	; 62d0c0 <_ZN10VehicleTab10onSetValueERKSs+0x4bc>
  62cf64:	e1a00006 	mov	r0, r6
  62cf68:	e08f1001 	add	r1, pc, r1
  62cf6c:	eb1905c5 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cf70:	e3500000 	cmp	r0, #0	; 0x0
  62cf74:	0a00002e 	beq	62d034 <_ZN10VehicleTab10onSetValueERKSs+0x430>
  62cf78:	e59f1144 	ldr	r1, [pc, #324]	; 62d0c4 <_ZN10VehicleTab10onSetValueERKSs+0x4c0>
  62cf7c:	e1a00006 	mov	r0, r6
  62cf80:	e08f1001 	add	r1, pc, r1
  62cf84:	eb1905bf 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62cf88:	e2507000 	subs	r7, r0, #0	; 0x0
  62cf8c:	1a000018 	bne	62cff4 <_ZN10VehicleTab10onSetValueERKSs+0x3f0>
  62cf90:	ebfb5183 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62cf94:	e3a01005 	mov	r1, #5	; 0x5
  62cf98:	ebfb5484 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  62cf9c:	e2506000 	subs	r6, r0, #0	; 0x0
  62cfa0:	0a00000c 	beq	62cfd8 <_ZN10VehicleTab10onSetValueERKSs+0x3d4>
  62cfa4:	ebfb517e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62cfa8:	e59f2118 	ldr	r2, [pc, #280]	; 62d0c8 <_ZN10VehicleTab10onSetValueERKSs+0x4c4>
  62cfac:	e58d7000 	str	r7, [sp]
  62cfb0:	e1a01007 	mov	r1, r7
  62cfb4:	e3a03000 	mov	r3, #0	; 0x0
  62cfb8:	e7952002 	ldr	r2, [r5, r2]
  62cfbc:	e5922000 	ldr	r2, [r2]
  62cfc0:	ebfb54be 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  62cfc4:	eaffff21 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cfc8:	e5940058 	ldr	r0, [r4, #88]
  62cfcc:	e28dd00c 	add	sp, sp, #12	; 0xc
  62cfd0:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62cfd4:	ea00026b 	b	62d988 <_ZN7Vehicle10debugDoorsEv>
  62cfd8:	ebfb5171 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62cfdc:	e5942058 	ldr	r2, [r4, #88]
  62cfe0:	e3a01005 	mov	r1, #5	; 0x5
  62cfe4:	e3a03000 	mov	r3, #0	; 0x0
  62cfe8:	e58d6000 	str	r6, [sp]
  62cfec:	ebfb54b3 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  62cff0:	eaffff16 	b	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62cff4:	e59f10d0 	ldr	r1, [pc, #208]	; 62d0cc <_ZN10VehicleTab10onSetValueERKSs+0x4c8>
  62cff8:	e1a00006 	mov	r0, r6
  62cffc:	e08f1001 	add	r1, pc, r1
  62d000:	eb1905a0 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62d004:	e3500000 	cmp	r0, #0	; 0x0
  62d008:	0a000015 	beq	62d064 <_ZN10VehicleTab10onSetValueERKSs+0x460>
  62d00c:	e59f10bc 	ldr	r1, [pc, #188]	; 62d0d0 <_ZN10VehicleTab10onSetValueERKSs+0x4cc>
  62d010:	e1a00006 	mov	r0, r6
  62d014:	e08f1001 	add	r1, pc, r1
  62d018:	eb19059a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  62d01c:	e3500000 	cmp	r0, #0	; 0x0
  62d020:	1affff0a 	bne	62cc50 <_ZN10VehicleTab10onSetValueERKSs+0x4c>
  62d024:	e5940058 	ldr	r0, [r4, #88]
  62d028:	e28dd00c 	add	sp, sp, #12	; 0xc
  62d02c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62d030:	eaffecba 	b	628320 <_ZN7Vehicle8mobilizeEv>
  62d034:	e5943058 	ldr	r3, [r4, #88]
  62d038:	e594106c 	ldr	r1, [r4, #108]
  62d03c:	e59305cc 	ldr	r0, [r3, #1484]
  62d040:	e28dd00c 	add	sp, sp, #12	; 0xc
  62d044:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62d048:	eaf9006e 	b	46d208 <_ZN16CCarMorphingMesh13setBackWeightEf>
  62d04c:	e5943058 	ldr	r3, [r4, #88]
  62d050:	e5941068 	ldr	r1, [r4, #104]
  62d054:	e59305cc 	ldr	r0, [r3, #1484]
  62d058:	e28dd00c 	add	sp, sp, #12	; 0xc
  62d05c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62d060:	eaf90058 	b	46d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>
  62d064:	e5940058 	ldr	r0, [r4, #88]
  62d068:	e28dd00c 	add	sp, sp, #12	; 0xc
  62d06c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  62d070:	eaffecbc 	b	628368 <_ZN7Vehicle10immobilizeEv>
  62d074:	006feb74 	.word	0x006feb74
  62d078:	0085887c 	.word	0x0085887c
  62d07c:	00728988 	.word	0x00728988
  62d080:	0072894c 	.word	0x0072894c
  62d084:	00728910 	.word	0x00728910
  62d088:	00728904 	.word	0x00728904
  62d08c:	0071b034 	.word	0x0071b034
  62d090:	00721dac 	.word	0x00721dac
  62d094:	00728938 	.word	0x00728938
  62d098:	00728928 	.word	0x00728928
  62d09c:	00721ec4 	.word	0x00721ec4
  62d0a0:	007288b8 	.word	0x007288b8
  62d0a4:	00003600 	.word	0x00003600
  62d0a8:	007287c0 	.word	0x007287c0
  62d0ac:	007287d8 	.word	0x007287d8
  62d0b0:	007287d8 	.word	0x007287d8
  62d0b4:	007287dc 	.word	0x007287dc
  62d0b8:	00728744 	.word	0x00728744
  62d0bc:	007286d4 	.word	0x007286d4
  62d0c0:	007286cc 	.word	0x007286cc
  62d0c4:	00721b40 	.word	0x00721b40
  62d0c8:	00003748 	.word	0x00003748
  62d0cc:	00728644 	.word	0x00728644
  62d0d0:	00728638 	.word	0x00728638
