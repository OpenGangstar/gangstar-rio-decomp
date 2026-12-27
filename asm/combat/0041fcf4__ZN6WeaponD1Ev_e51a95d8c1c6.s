/* _ZN6WeaponD1Ev
 * Weapon::~Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8557
 * Address: 0x0041fcf4  Size: 0x490
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8557
 * Status: analysis listing
 */

0041fcf4 <_ZN6WeaponD1Ev>:
  41fcf4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  41fcf8:	e59f5478 	ldr	r5, [pc, #1144]	; 420178 <_ZN6WeaponD1Ev+0x484>
  41fcfc:	e59f3478 	ldr	r3, [pc, #1144]	; 42017c <_ZN6WeaponD1Ev+0x488>
  41fd00:	e1a04000 	mov	r4, r0
  41fd04:	e08f5005 	add	r5, pc, r5
  41fd08:	e5906184 	ldr	r6, [r0, #388]
  41fd0c:	e7953003 	ldr	r3, [r5, r3]
  41fd10:	e3560000 	cmp	r6, #0	; 0x0
  41fd14:	e2832f46 	add	r2, r3, #280	; 0x118
  41fd18:	e2833008 	add	r3, r3, #8	; 0x8
  41fd1c:	e5802004 	str	r2, [r0, #4]
  41fd20:	e5803000 	str	r3, [r0]
  41fd24:	0a000007 	beq	41fd48 <_ZN6WeaponD1Ev+0x54>
  41fd28:	e5963000 	ldr	r3, [r6]
  41fd2c:	e3a01001 	mov	r1, #1	; 0x1
  41fd30:	e513800c 	ldr	r8, [r3, #-12]
  41fd34:	e0867008 	add	r7, r6, r8
  41fd38:	e2870004 	add	r0, r7, #4	; 0x4
  41fd3c:	ebfd9bcd 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fd40:	e3500000 	cmp	r0, #0	; 0x0
  41fd44:	0a0000c3 	beq	420058 <_ZN6WeaponD1Ev+0x364>
  41fd48:	e5946180 	ldr	r6, [r4, #384]
  41fd4c:	e3560000 	cmp	r6, #0	; 0x0
  41fd50:	0a000007 	beq	41fd74 <_ZN6WeaponD1Ev+0x80>
  41fd54:	e5963000 	ldr	r3, [r6]
  41fd58:	e3a01001 	mov	r1, #1	; 0x1
  41fd5c:	e513800c 	ldr	r8, [r3, #-12]
  41fd60:	e0867008 	add	r7, r6, r8
  41fd64:	e2870004 	add	r0, r7, #4	; 0x4
  41fd68:	ebfd9bc2 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fd6c:	e3500000 	cmp	r0, #0	; 0x0
  41fd70:	0a0000af 	beq	420034 <_ZN6WeaponD1Ev+0x340>
  41fd74:	e594617c 	ldr	r6, [r4, #380]
  41fd78:	e3560000 	cmp	r6, #0	; 0x0
  41fd7c:	0a000007 	beq	41fda0 <_ZN6WeaponD1Ev+0xac>
  41fd80:	e5963000 	ldr	r3, [r6]
  41fd84:	e3a01001 	mov	r1, #1	; 0x1
  41fd88:	e513800c 	ldr	r8, [r3, #-12]
  41fd8c:	e0867008 	add	r7, r6, r8
  41fd90:	e2870004 	add	r0, r7, #4	; 0x4
  41fd94:	ebfd9bb7 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fd98:	e3500000 	cmp	r0, #0	; 0x0
  41fd9c:	0a00009b 	beq	420010 <_ZN6WeaponD1Ev+0x31c>
  41fda0:	e5946178 	ldr	r6, [r4, #376]
  41fda4:	e3560000 	cmp	r6, #0	; 0x0
  41fda8:	0a000007 	beq	41fdcc <_ZN6WeaponD1Ev+0xd8>
  41fdac:	e5963000 	ldr	r3, [r6]
  41fdb0:	e3a01001 	mov	r1, #1	; 0x1
  41fdb4:	e513800c 	ldr	r8, [r3, #-12]
  41fdb8:	e0867008 	add	r7, r6, r8
  41fdbc:	e2870004 	add	r0, r7, #4	; 0x4
  41fdc0:	ebfd9bac 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fdc4:	e3500000 	cmp	r0, #0	; 0x0
  41fdc8:	0a000087 	beq	41ffec <_ZN6WeaponD1Ev+0x2f8>
  41fdcc:	e5946174 	ldr	r6, [r4, #372]
  41fdd0:	e3560000 	cmp	r6, #0	; 0x0
  41fdd4:	0a000007 	beq	41fdf8 <_ZN6WeaponD1Ev+0x104>
  41fdd8:	e5963000 	ldr	r3, [r6]
  41fddc:	e3a01001 	mov	r1, #1	; 0x1
  41fde0:	e513800c 	ldr	r8, [r3, #-12]
  41fde4:	e0867008 	add	r7, r6, r8
  41fde8:	e2870004 	add	r0, r7, #4	; 0x4
  41fdec:	ebfd9ba1 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fdf0:	e3500000 	cmp	r0, #0	; 0x0
  41fdf4:	0a000073 	beq	41ffc8 <_ZN6WeaponD1Ev+0x2d4>
  41fdf8:	e5946170 	ldr	r6, [r4, #368]
  41fdfc:	e3560000 	cmp	r6, #0	; 0x0
  41fe00:	0a000007 	beq	41fe24 <_ZN6WeaponD1Ev+0x130>
  41fe04:	e5963000 	ldr	r3, [r6]
  41fe08:	e3a01001 	mov	r1, #1	; 0x1
  41fe0c:	e513800c 	ldr	r8, [r3, #-12]
  41fe10:	e0867008 	add	r7, r6, r8
  41fe14:	e2870004 	add	r0, r7, #4	; 0x4
  41fe18:	ebfd9b96 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fe1c:	e3500000 	cmp	r0, #0	; 0x0
  41fe20:	0a00005f 	beq	41ffa4 <_ZN6WeaponD1Ev+0x2b0>
  41fe24:	e594616c 	ldr	r6, [r4, #364]
  41fe28:	e3560000 	cmp	r6, #0	; 0x0
  41fe2c:	0a000007 	beq	41fe50 <_ZN6WeaponD1Ev+0x15c>
  41fe30:	e5963000 	ldr	r3, [r6]
  41fe34:	e3a01001 	mov	r1, #1	; 0x1
  41fe38:	e513800c 	ldr	r8, [r3, #-12]
  41fe3c:	e0867008 	add	r7, r6, r8
  41fe40:	e2870004 	add	r0, r7, #4	; 0x4
  41fe44:	ebfd9b8b 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fe48:	e3500000 	cmp	r0, #0	; 0x0
  41fe4c:	0a00004b 	beq	41ff80 <_ZN6WeaponD1Ev+0x28c>
  41fe50:	e5946168 	ldr	r6, [r4, #360]
  41fe54:	e3560000 	cmp	r6, #0	; 0x0
  41fe58:	0a000007 	beq	41fe7c <_ZN6WeaponD1Ev+0x188>
  41fe5c:	e5963000 	ldr	r3, [r6]
  41fe60:	e3a01001 	mov	r1, #1	; 0x1
  41fe64:	e513800c 	ldr	r8, [r3, #-12]
  41fe68:	e0867008 	add	r7, r6, r8
  41fe6c:	e2870004 	add	r0, r7, #4	; 0x4
  41fe70:	ebfd9b80 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fe74:	e3500000 	cmp	r0, #0	; 0x0
  41fe78:	0a000037 	beq	41ff5c <_ZN6WeaponD1Ev+0x268>
  41fe7c:	e5946160 	ldr	r6, [r4, #352]
  41fe80:	e3560000 	cmp	r6, #0	; 0x0
  41fe84:	0a000007 	beq	41fea8 <_ZN6WeaponD1Ev+0x1b4>
  41fe88:	e5963000 	ldr	r3, [r6]
  41fe8c:	e3a01001 	mov	r1, #1	; 0x1
  41fe90:	e513800c 	ldr	r8, [r3, #-12]
  41fe94:	e0867008 	add	r7, r6, r8
  41fe98:	e2870004 	add	r0, r7, #4	; 0x4
  41fe9c:	ebfd9b75 	bl	386c78 <__aeabi_uwrite8+0x648>
  41fea0:	e3500000 	cmp	r0, #0	; 0x0
  41fea4:	0a000023 	beq	41ff38 <_ZN6WeaponD1Ev+0x244>
  41fea8:	e59f32d0 	ldr	r3, [pc, #720]	; 420180 <_ZN6WeaponD1Ev+0x48c>
  41feac:	e5946148 	ldr	r6, [r4, #328]
  41feb0:	e7955003 	ldr	r5, [r5, r3]
  41feb4:	e246600c 	sub	r6, r6, #12	; 0xc
  41feb8:	e1560005 	cmp	r6, r5
  41febc:	1a0000a4 	bne	420154 <_ZN6WeaponD1Ev+0x460>
  41fec0:	e2840e12 	add	r0, r4, #288	; 0x120
  41fec4:	eb13e24b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  41fec8:	e594611c 	ldr	r6, [r4, #284]
  41fecc:	e246600c 	sub	r6, r6, #12	; 0xc
  41fed0:	e1560005 	cmp	r6, r5
  41fed4:	1a000095 	bne	420130 <_ZN6WeaponD1Ev+0x43c>
  41fed8:	e5946118 	ldr	r6, [r4, #280]
  41fedc:	e246600c 	sub	r6, r6, #12	; 0xc
  41fee0:	e1560005 	cmp	r6, r5
  41fee4:	1a000088 	bne	42010c <_ZN6WeaponD1Ev+0x418>
  41fee8:	e5946114 	ldr	r6, [r4, #276]
  41feec:	e246600c 	sub	r6, r6, #12	; 0xc
  41fef0:	e1560005 	cmp	r6, r5
  41fef4:	1a00007b 	bne	4200e8 <_ZN6WeaponD1Ev+0x3f4>
  41fef8:	e5946110 	ldr	r6, [r4, #272]
  41fefc:	e246600c 	sub	r6, r6, #12	; 0xc
  41ff00:	e1560005 	cmp	r6, r5
  41ff04:	1a00006e 	bne	4200c4 <_ZN6WeaponD1Ev+0x3d0>
  41ff08:	e594610c 	ldr	r6, [r4, #268]
  41ff0c:	e246600c 	sub	r6, r6, #12	; 0xc
  41ff10:	e1560005 	cmp	r6, r5
  41ff14:	1a000061 	bne	4200a0 <_ZN6WeaponD1Ev+0x3ac>
  41ff18:	e5946108 	ldr	r6, [r4, #264]
  41ff1c:	e246600c 	sub	r6, r6, #12	; 0xc
  41ff20:	e1560005 	cmp	r6, r5
  41ff24:	1a000054 	bne	42007c <_ZN6WeaponD1Ev+0x388>
  41ff28:	e1a00004 	mov	r0, r4
  41ff2c:	ebfeaa8c 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  41ff30:	e1a00004 	mov	r0, r4
  41ff34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  41ff38:	e1a00007 	mov	r0, r7
  41ff3c:	e7963008 	ldr	r3, [r6, r8]
  41ff40:	e1a0e00f 	mov	lr, pc
  41ff44:	e593f008 	ldr	pc, [r3, #8]
  41ff48:	e7963008 	ldr	r3, [r6, r8]
  41ff4c:	e1a00007 	mov	r0, r7
  41ff50:	e1a0e00f 	mov	lr, pc
  41ff54:	e593f004 	ldr	pc, [r3, #4]
  41ff58:	eaffffd2 	b	41fea8 <_ZN6WeaponD1Ev+0x1b4>
  41ff5c:	e1a00007 	mov	r0, r7
  41ff60:	e7963008 	ldr	r3, [r6, r8]
  41ff64:	e1a0e00f 	mov	lr, pc
  41ff68:	e593f008 	ldr	pc, [r3, #8]
  41ff6c:	e7963008 	ldr	r3, [r6, r8]
  41ff70:	e1a00007 	mov	r0, r7
  41ff74:	e1a0e00f 	mov	lr, pc
  41ff78:	e593f004 	ldr	pc, [r3, #4]
  41ff7c:	eaffffbe 	b	41fe7c <_ZN6WeaponD1Ev+0x188>
  41ff80:	e1a00007 	mov	r0, r7
  41ff84:	e7963008 	ldr	r3, [r6, r8]
  41ff88:	e1a0e00f 	mov	lr, pc
  41ff8c:	e593f008 	ldr	pc, [r3, #8]
  41ff90:	e7963008 	ldr	r3, [r6, r8]
  41ff94:	e1a00007 	mov	r0, r7
  41ff98:	e1a0e00f 	mov	lr, pc
  41ff9c:	e593f004 	ldr	pc, [r3, #4]
  41ffa0:	eaffffaa 	b	41fe50 <_ZN6WeaponD1Ev+0x15c>
  41ffa4:	e1a00007 	mov	r0, r7
  41ffa8:	e7963008 	ldr	r3, [r6, r8]
  41ffac:	e1a0e00f 	mov	lr, pc
  41ffb0:	e593f008 	ldr	pc, [r3, #8]
  41ffb4:	e7963008 	ldr	r3, [r6, r8]
  41ffb8:	e1a00007 	mov	r0, r7
  41ffbc:	e1a0e00f 	mov	lr, pc
  41ffc0:	e593f004 	ldr	pc, [r3, #4]
  41ffc4:	eaffff96 	b	41fe24 <_ZN6WeaponD1Ev+0x130>
  41ffc8:	e1a00007 	mov	r0, r7
  41ffcc:	e7963008 	ldr	r3, [r6, r8]
  41ffd0:	e1a0e00f 	mov	lr, pc
  41ffd4:	e593f008 	ldr	pc, [r3, #8]
  41ffd8:	e7963008 	ldr	r3, [r6, r8]
  41ffdc:	e1a00007 	mov	r0, r7
  41ffe0:	e1a0e00f 	mov	lr, pc
  41ffe4:	e593f004 	ldr	pc, [r3, #4]
  41ffe8:	eaffff82 	b	41fdf8 <_ZN6WeaponD1Ev+0x104>
  41ffec:	e1a00007 	mov	r0, r7
  41fff0:	e7963008 	ldr	r3, [r6, r8]
  41fff4:	e1a0e00f 	mov	lr, pc
  41fff8:	e593f008 	ldr	pc, [r3, #8]
  41fffc:	e7963008 	ldr	r3, [r6, r8]
  420000:	e1a00007 	mov	r0, r7
  420004:	e1a0e00f 	mov	lr, pc
  420008:	e593f004 	ldr	pc, [r3, #4]
  42000c:	eaffff6e 	b	41fdcc <_ZN6WeaponD1Ev+0xd8>
  420010:	e1a00007 	mov	r0, r7
  420014:	e7963008 	ldr	r3, [r6, r8]
  420018:	e1a0e00f 	mov	lr, pc
  42001c:	e593f008 	ldr	pc, [r3, #8]
  420020:	e7963008 	ldr	r3, [r6, r8]
  420024:	e1a00007 	mov	r0, r7
  420028:	e1a0e00f 	mov	lr, pc
  42002c:	e593f004 	ldr	pc, [r3, #4]
  420030:	eaffff5a 	b	41fda0 <_ZN6WeaponD1Ev+0xac>
  420034:	e1a00007 	mov	r0, r7
  420038:	e7963008 	ldr	r3, [r6, r8]
  42003c:	e1a0e00f 	mov	lr, pc
  420040:	e593f008 	ldr	pc, [r3, #8]
  420044:	e7963008 	ldr	r3, [r6, r8]
  420048:	e1a00007 	mov	r0, r7
  42004c:	e1a0e00f 	mov	lr, pc
  420050:	e593f004 	ldr	pc, [r3, #4]
  420054:	eaffff46 	b	41fd74 <_ZN6WeaponD1Ev+0x80>
  420058:	e1a00007 	mov	r0, r7
  42005c:	e7963008 	ldr	r3, [r6, r8]
  420060:	e1a0e00f 	mov	lr, pc
  420064:	e593f008 	ldr	pc, [r3, #8]
  420068:	e7963008 	ldr	r3, [r6, r8]
  42006c:	e1a00007 	mov	r0, r7
  420070:	e1a0e00f 	mov	lr, pc
  420074:	e593f004 	ldr	pc, [r3, #4]
  420078:	eaffff32 	b	41fd48 <_ZN6WeaponD1Ev+0x54>
  42007c:	e2860008 	add	r0, r6, #8	; 0x8
  420080:	e3e01000 	mvn	r1, #0	; 0x0
  420084:	eb218f95 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  420088:	e3500000 	cmp	r0, #0	; 0x0
  42008c:	caffffa5 	bgt	41ff28 <_ZN6WeaponD1Ev+0x234>
  420090:	e1a00006 	mov	r0, r6
  420094:	e3a01000 	mov	r1, #0	; 0x0
  420098:	ebfdb0b8 	bl	38c380 <_Z10CustomFreePvi>
  42009c:	eaffffa1 	b	41ff28 <_ZN6WeaponD1Ev+0x234>
  4200a0:	e2860008 	add	r0, r6, #8	; 0x8
  4200a4:	e3e01000 	mvn	r1, #0	; 0x0
  4200a8:	eb218f8c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4200ac:	e3500000 	cmp	r0, #0	; 0x0
  4200b0:	caffff98 	bgt	41ff18 <_ZN6WeaponD1Ev+0x224>
  4200b4:	e1a00006 	mov	r0, r6
  4200b8:	e3a01000 	mov	r1, #0	; 0x0
  4200bc:	ebfdb0af 	bl	38c380 <_Z10CustomFreePvi>
  4200c0:	eaffff94 	b	41ff18 <_ZN6WeaponD1Ev+0x224>
  4200c4:	e2860008 	add	r0, r6, #8	; 0x8
  4200c8:	e3e01000 	mvn	r1, #0	; 0x0
  4200cc:	eb218f83 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4200d0:	e3500000 	cmp	r0, #0	; 0x0
  4200d4:	caffff8b 	bgt	41ff08 <_ZN6WeaponD1Ev+0x214>
  4200d8:	e1a00006 	mov	r0, r6
  4200dc:	e3a01000 	mov	r1, #0	; 0x0
  4200e0:	ebfdb0a6 	bl	38c380 <_Z10CustomFreePvi>
  4200e4:	eaffff87 	b	41ff08 <_ZN6WeaponD1Ev+0x214>
  4200e8:	e2860008 	add	r0, r6, #8	; 0x8
  4200ec:	e3e01000 	mvn	r1, #0	; 0x0
  4200f0:	eb218f7a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4200f4:	e3500000 	cmp	r0, #0	; 0x0
  4200f8:	caffff7e 	bgt	41fef8 <_ZN6WeaponD1Ev+0x204>
  4200fc:	e1a00006 	mov	r0, r6
  420100:	e3a01000 	mov	r1, #0	; 0x0
  420104:	ebfdb09d 	bl	38c380 <_Z10CustomFreePvi>
  420108:	eaffff7a 	b	41fef8 <_ZN6WeaponD1Ev+0x204>
  42010c:	e2860008 	add	r0, r6, #8	; 0x8
  420110:	e3e01000 	mvn	r1, #0	; 0x0
  420114:	eb218f71 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  420118:	e3500000 	cmp	r0, #0	; 0x0
  42011c:	caffff71 	bgt	41fee8 <_ZN6WeaponD1Ev+0x1f4>
  420120:	e1a00006 	mov	r0, r6
  420124:	e3a01000 	mov	r1, #0	; 0x0
  420128:	ebfdb094 	bl	38c380 <_Z10CustomFreePvi>
  42012c:	eaffff6d 	b	41fee8 <_ZN6WeaponD1Ev+0x1f4>
  420130:	e2860008 	add	r0, r6, #8	; 0x8
  420134:	e3e01000 	mvn	r1, #0	; 0x0
  420138:	eb218f68 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  42013c:	e3500000 	cmp	r0, #0	; 0x0
  420140:	caffff64 	bgt	41fed8 <_ZN6WeaponD1Ev+0x1e4>
  420144:	e1a00006 	mov	r0, r6
  420148:	e3a01000 	mov	r1, #0	; 0x0
  42014c:	ebfdb08b 	bl	38c380 <_Z10CustomFreePvi>
  420150:	eaffff60 	b	41fed8 <_ZN6WeaponD1Ev+0x1e4>
  420154:	e2860008 	add	r0, r6, #8	; 0x8
  420158:	e3e01000 	mvn	r1, #0	; 0x0
  42015c:	eb218f5f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  420160:	e3500000 	cmp	r0, #0	; 0x0
  420164:	caffff55 	bgt	41fec0 <_ZN6WeaponD1Ev+0x1cc>
  420168:	e1a00006 	mov	r0, r6
  42016c:	e3a01000 	mov	r1, #0	; 0x0
  420170:	ebfdb082 	bl	38c380 <_Z10CustomFreePvi>
  420174:	eaffff51 	b	41fec0 <_ZN6WeaponD1Ev+0x1cc>
  420178:	00a657a0 	.word	0x00a657a0
  42017c:	0000451c 	.word	0x0000451c
  420180:	000041b8 	.word	0x000041b8
