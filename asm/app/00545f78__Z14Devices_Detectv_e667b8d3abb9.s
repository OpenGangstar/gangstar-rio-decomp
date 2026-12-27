/* _Z14Devices_Detectv
 * Devices_Detect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2355
 * Address: 0x00545f78  Size: 0x220
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Devices_Detect
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2355
 * Status: analysis listing
 */

00545f78 <_Z14Devices_Detectv>:
  545f78:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  545f7c:	e59f41dc 	ldr	r4, [pc, #476]	; 546160 <_Z14Devices_Detectv+0x1e8>
  545f80:	e59f71dc 	ldr	r7, [pc, #476]	; 546164 <_Z14Devices_Detectv+0x1ec>
  545f84:	e24dd048 	sub	sp, sp, #72	; 0x48
  545f88:	e59f31d8 	ldr	r3, [pc, #472]	; 546168 <_Z14Devices_Detectv+0x1f0>
  545f8c:	e08f4004 	add	r4, pc, r4
  545f90:	e1a0100d 	mov	r1, sp
  545f94:	e3a02000 	mov	r2, #0	; 0x0
  545f98:	e7940007 	ldr	r0, [r4, r7]
  545f9c:	e7943003 	ldr	r3, [r4, r3]
  545fa0:	e5900000 	ldr	r0, [r0]
  545fa4:	e5933000 	ldr	r3, [r3]
  545fa8:	e58d0044 	str	r0, [sp, #68]
  545fac:	e1a00003 	mov	r0, r3
  545fb0:	e5933000 	ldr	r3, [r3]
  545fb4:	e1a0e00f 	mov	lr, pc
  545fb8:	e593f010 	ldr	pc, [r3, #16]
  545fbc:	e59f01a8 	ldr	r0, [pc, #424]	; 54616c <_Z14Devices_Detectv+0x1f4>
  545fc0:	e59d1000 	ldr	r1, [sp]
  545fc4:	e08f0000 	add	r0, pc, r0
  545fc8:	eb0efbce 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  545fcc:	e59d3000 	ldr	r3, [sp]
  545fd0:	e3530000 	cmp	r3, #0	; 0x0
  545fd4:	0a000047 	beq	5460f8 <_Z14Devices_Detectv+0x180>
  545fd8:	e59f1190 	ldr	r1, [pc, #400]	; 546170 <_Z14Devices_Detectv+0x1f8>
  545fdc:	e28d5004 	add	r5, sp, #4	; 0x4
  545fe0:	e59f218c 	ldr	r2, [pc, #396]	; 546174 <_Z14Devices_Detectv+0x1fc>
  545fe4:	e1a00005 	mov	r0, r5
  545fe8:	e08f1001 	add	r1, pc, r1
  545fec:	e59f6184 	ldr	r6, [pc, #388]	; 546178 <_Z14Devices_Detectv+0x200>
  545ff0:	e08f2002 	add	r2, pc, r2
  545ff4:	ebf8ac84 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  545ff8:	e59d3000 	ldr	r3, [sp]
  545ffc:	e1a01005 	mov	r1, r5
  546000:	e08f6006 	add	r6, pc, r6
  546004:	e1a00003 	mov	r0, r3
  546008:	e5933000 	ldr	r3, [r3]
  54600c:	e1a0e00f 	mov	lr, pc
  546010:	e593f018 	ldr	pc, [r3, #24]
  546014:	e59d3000 	ldr	r3, [sp]
  546018:	e1a01000 	mov	r1, r0
  54601c:	e1a00003 	mov	r0, r3
  546020:	e5933000 	ldr	r3, [r3]
  546024:	e1a0e00f 	mov	lr, pc
  546028:	e593f064 	ldr	pc, [r3, #100]
  54602c:	e59dc000 	ldr	ip, [sp]
  546030:	e59f2144 	ldr	r2, [pc, #324]	; 54617c <_Z14Devices_Detectv+0x204>
  546034:	e1a03006 	mov	r3, r6
  546038:	e08f2002 	add	r2, pc, r2
  54603c:	e1a05000 	mov	r5, r0
  546040:	e1a01000 	mov	r1, r0
  546044:	e1a0000c 	mov	r0, ip
  546048:	e59cc000 	ldr	ip, [ip]
  54604c:	e1a0e00f 	mov	lr, pc
  546050:	e59cf1c4 	ldr	pc, [ip, #452]
  546054:	e1a01005 	mov	r1, r5
  546058:	e1a02000 	mov	r2, r0
  54605c:	e59d0000 	ldr	r0, [sp]
  546060:	ebf8adc9 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  546064:	e59dc000 	ldr	ip, [sp]
  546068:	e59f2110 	ldr	r2, [pc, #272]	; 546180 <_Z14Devices_Detectv+0x208>
  54606c:	e1a01005 	mov	r1, r5
  546070:	e1a03006 	mov	r3, r6
  546074:	e08f2002 	add	r2, pc, r2
  546078:	e1a08000 	mov	r8, r0
  54607c:	e1a0000c 	mov	r0, ip
  546080:	e59cc000 	ldr	ip, [ip]
  546084:	e1a0e00f 	mov	lr, pc
  546088:	e59cf1c4 	ldr	pc, [ip, #452]
  54608c:	e1a01005 	mov	r1, r5
  546090:	e1a02000 	mov	r2, r0
  546094:	e59d0000 	ldr	r0, [sp]
  546098:	ebf8adbb 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  54609c:	e3580001 	cmp	r8, #1	; 0x1
  5460a0:	e1a05000 	mov	r5, r0
  5460a4:	0a00001a 	beq	546114 <_Z14Devices_Detectv+0x19c>
  5460a8:	ebf8bca3 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5460ac:	e59f30d0 	ldr	r3, [pc, #208]	; 546184 <_Z14Devices_Detectv+0x20c>
  5460b0:	e59f00d0 	ldr	r0, [pc, #208]	; 546188 <_Z14Devices_Detectv+0x210>
  5460b4:	e3a02000 	mov	r2, #0	; 0x0
  5460b8:	e7943003 	ldr	r3, [r4, r3]
  5460bc:	e08f0000 	add	r0, pc, r0
  5460c0:	e5c32000 	strb	r2, [r3]
  5460c4:	eb0efb8f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5460c8:	e3550001 	cmp	r5, #1	; 0x1
  5460cc:	0a000019 	beq	546138 <_Z14Devices_Detectv+0x1c0>
  5460d0:	ebf8bc99 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5460d4:	e59f30b0 	ldr	r3, [pc, #176]	; 54618c <_Z14Devices_Detectv+0x214>
  5460d8:	e3a02001 	mov	r2, #1	; 0x1
  5460dc:	e7943003 	ldr	r3, [r4, r3]
  5460e0:	e5c32000 	strb	r2, [r3]
  5460e4:	ebf8bc94 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5460e8:	e59f30a0 	ldr	r3, [pc, #160]	; 546190 <_Z14Devices_Detectv+0x218>
  5460ec:	e3a02000 	mov	r2, #0	; 0x0
  5460f0:	e7943003 	ldr	r3, [r4, r3]
  5460f4:	e5c32000 	strb	r2, [r3]
  5460f8:	e7943007 	ldr	r3, [r4, r7]
  5460fc:	e59d2044 	ldr	r2, [sp, #68]
  546100:	e5933000 	ldr	r3, [r3]
  546104:	e1520003 	cmp	r2, r3
  546108:	1a000013 	bne	54615c <_Z14Devices_Detectv+0x1e4>
  54610c:	e28dd048 	add	sp, sp, #72	; 0x48
  546110:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  546114:	ebf8bc88 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  546118:	e59f3064 	ldr	r3, [pc, #100]	; 546184 <_Z14Devices_Detectv+0x20c>
  54611c:	e59f0070 	ldr	r0, [pc, #112]	; 546194 <_Z14Devices_Detectv+0x21c>
  546120:	e7943003 	ldr	r3, [r4, r3]
  546124:	e08f0000 	add	r0, pc, r0
  546128:	e5c38000 	strb	r8, [r3]
  54612c:	eb0efb75 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546130:	e3550001 	cmp	r5, #1	; 0x1
  546134:	1affffe5 	bne	5460d0 <_Z14Devices_Detectv+0x158>
  546138:	ebf8bc7f 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  54613c:	e59f3048 	ldr	r3, [pc, #72]	; 54618c <_Z14Devices_Detectv+0x214>
  546140:	e7943003 	ldr	r3, [r4, r3]
  546144:	e5c35000 	strb	r5, [r3]
  546148:	ebf8bc7b 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  54614c:	e59f303c 	ldr	r3, [pc, #60]	; 546190 <_Z14Devices_Detectv+0x218>
  546150:	e7943003 	ldr	r3, [r4, r3]
  546154:	e5c35000 	strb	r5, [r3]
  546158:	eaffffe6 	b	5460f8 <_Z14Devices_Detectv+0x180>
  54615c:	ebf8aa32 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  546160:	0093f518 	.word	0x0093f518
  546164:	00004038 	.word	0x00004038
  546168:	00001cfc 	.word	0x00001cfc
  54616c:	00800b88 	.word	0x00800b88
  546170:	00800b6c 	.word	0x00800b6c
  546174:	007e38c8 	.word	0x007e38c8
  546178:	00749990 	.word	0x00749990
  54617c:	00800b2c 	.word	0x00800b2c
  546180:	00800b00 	.word	0x00800b00
  546184:	000009c0 	.word	0x000009c0
  546188:	00800ae0 	.word	0x00800ae0
  54618c:	00003790 	.word	0x00003790
  546190:	00003c28 	.word	0x00003c28
  546194:	00800a60 	.word	0x00800a60
