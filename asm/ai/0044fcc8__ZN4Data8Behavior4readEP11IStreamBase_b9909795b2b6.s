/* _ZN4Data8Behavior4readEP11IStreamBase
 * Data::Behavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22055
 * Address: 0x0044fcc8  Size: 0x5b4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::Behavior
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22055
 * Status: analysis listing
 */

0044fcc8 <_ZN4Data8Behavior4readEP11IStreamBase>:
  44fcc8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44fccc:	e1a05001 	mov	r5, r1
  44fcd0:	e24dd008 	sub	sp, sp, #8	; 0x8
  44fcd4:	e1a04000 	mov	r4, r0
  44fcd8:	ebffff5e 	bl	44fa58 <_ZN4Data9IBehavior4readEP11IStreamBase>
  44fcdc:	e3a03000 	mov	r3, #0	; 0x0
  44fce0:	e1a00005 	mov	r0, r5
  44fce4:	e595c000 	ldr	ip, [r5]
  44fce8:	e284100c 	add	r1, r4, #12	; 0xc
  44fcec:	e3a02004 	mov	r2, #4	; 0x4
  44fcf0:	e1a0e00f 	mov	lr, pc
  44fcf4:	e59cf014 	ldr	pc, [ip, #20]
  44fcf8:	e3a03001 	mov	r3, #1	; 0x1
  44fcfc:	e3530000 	cmp	r3, #0	; 0x0
  44fd00:	e58d3004 	str	r3, [sp, #4]
  44fd04:	1a00000f 	bne	44fd48 <_ZN4Data8Behavior4readEP11IStreamBase+0x80>
  44fd08:	e284300d 	add	r3, r4, #13	; 0xd
  44fd0c:	e284200e 	add	r2, r4, #14	; 0xe
  44fd10:	e5d20001 	ldrb	r0, [r2, #1]
  44fd14:	e1530002 	cmp	r3, r2
  44fd18:	e5531001 	ldrb	r1, [r3, #-1]
  44fd1c:	e0201001 	eor	r1, r0, r1
  44fd20:	e5431001 	strb	r1, [r3, #-1]
  44fd24:	e5d20001 	ldrb	r0, [r2, #1]
  44fd28:	e0211000 	eor	r1, r1, r0
  44fd2c:	e5c21001 	strb	r1, [r2, #1]
  44fd30:	e5530001 	ldrb	r0, [r3, #-1]
  44fd34:	e2422001 	sub	r2, r2, #1	; 0x1
  44fd38:	e0211000 	eor	r1, r1, r0
  44fd3c:	e5431001 	strb	r1, [r3, #-1]
  44fd40:	e2833001 	add	r3, r3, #1	; 0x1
  44fd44:	3afffff1 	bcc	44fd10 <_ZN4Data8Behavior4readEP11IStreamBase+0x48>
  44fd48:	e5943010 	ldr	r3, [r4, #16]
  44fd4c:	e3530000 	cmp	r3, #0	; 0x0
  44fd50:	0a000010 	beq	44fd98 <_ZN4Data8Behavior4readEP11IStreamBase+0xd0>
  44fd54:	e5130004 	ldr	r0, [r3, #-4]
  44fd58:	e0800080 	add	r0, r0, r0, lsl #1
  44fd5c:	e0830180 	add	r0, r3, r0, lsl #3
  44fd60:	e1530000 	cmp	r3, r0
  44fd64:	1a000001 	bne	44fd70 <_ZN4Data8Behavior4readEP11IStreamBase+0xa8>
  44fd68:	ea000008 	b	44fd90 <_ZN4Data8Behavior4readEP11IStreamBase+0xc8>
  44fd6c:	e1a00006 	mov	r0, r6
  44fd70:	e2406018 	sub	r6, r0, #24	; 0x18
  44fd74:	e5103018 	ldr	r3, [r0, #-24]
  44fd78:	e1a00006 	mov	r0, r6
  44fd7c:	e1a0e00f 	mov	lr, pc
  44fd80:	e593f000 	ldr	pc, [r3]
  44fd84:	e5940010 	ldr	r0, [r4, #16]
  44fd88:	e1500006 	cmp	r0, r6
  44fd8c:	1afffff6 	bne	44fd6c <_ZN4Data8Behavior4readEP11IStreamBase+0xa4>
  44fd90:	e2400008 	sub	r0, r0, #8	; 0x8
  44fd94:	ebfcf234 	bl	38c66c <_ZdaPv>
  44fd98:	e594600c 	ldr	r6, [r4, #12]
  44fd9c:	e3a03002 	mov	r3, #2	; 0x2
  44fda0:	e59f14c4 	ldr	r1, [pc, #1220]	; 45026c <_ZN4Data8Behavior4readEP11IStreamBase+0x5a4>
  44fda4:	e3a02044 	mov	r2, #68	; 0x44
  44fda8:	e0206396 	mla	r0, r6, r3, r6
  44fdac:	e08f1001 	add	r1, pc, r1
  44fdb0:	e2800001 	add	r0, r0, #1	; 0x1
  44fdb4:	e1a00180 	lsl	r0, r0, #3
  44fdb8:	ebfcf13b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44fdbc:	e3560000 	cmp	r6, #0	; 0x0
  44fdc0:	e3a03018 	mov	r3, #24	; 0x18
  44fdc4:	e8800048 	stm	r0, {r3, r6}
  44fdc8:	e2803008 	add	r3, r0, #8	; 0x8
  44fdcc:	0a00000a 	beq	44fdfc <_ZN4Data8Behavior4readEP11IStreamBase+0x134>
  44fdd0:	e59f1498 	ldr	r1, [pc, #1176]	; 450270 <_ZN4Data8Behavior4readEP11IStreamBase+0x5a8>
  44fdd4:	e3a02000 	mov	r2, #0	; 0x0
  44fdd8:	e1a0c002 	mov	ip, r2
  44fddc:	e79f1001 	ldr	r1, [pc, r1]
  44fde0:	e2811008 	add	r1, r1, #8	; 0x8
  44fde4:	e2822001 	add	r2, r2, #1	; 0x1
  44fde8:	e5801008 	str	r1, [r0, #8]
  44fdec:	e1520006 	cmp	r2, r6
  44fdf0:	e580c014 	str	ip, [r0, #20]
  44fdf4:	e2800018 	add	r0, r0, #24	; 0x18
  44fdf8:	1afffff9 	bne	44fde4 <_ZN4Data8Behavior4readEP11IStreamBase+0x11c>
  44fdfc:	e594200c 	ldr	r2, [r4, #12]
  44fe00:	e5843010 	str	r3, [r4, #16]
  44fe04:	e3520000 	cmp	r2, #0	; 0x0
  44fe08:	0a00000d 	beq	44fe44 <_ZN4Data8Behavior4readEP11IStreamBase+0x17c>
  44fe0c:	e3a06000 	mov	r6, #0	; 0x0
  44fe10:	e1a07006 	mov	r7, r6
  44fe14:	ea000000 	b	44fe1c <_ZN4Data8Behavior4readEP11IStreamBase+0x154>
  44fe18:	e5943010 	ldr	r3, [r4, #16]
  44fe1c:	e0830006 	add	r0, r3, r6
  44fe20:	e1a01005 	mov	r1, r5
  44fe24:	e7933006 	ldr	r3, [r3, r6]
  44fe28:	e2877001 	add	r7, r7, #1	; 0x1
  44fe2c:	e1a0e00f 	mov	lr, pc
  44fe30:	e593f00c 	ldr	pc, [r3, #12]
  44fe34:	e594300c 	ldr	r3, [r4, #12]
  44fe38:	e2866018 	add	r6, r6, #24	; 0x18
  44fe3c:	e1530007 	cmp	r3, r7
  44fe40:	8afffff4 	bhi	44fe18 <_ZN4Data8Behavior4readEP11IStreamBase+0x150>
  44fe44:	e3a03000 	mov	r3, #0	; 0x0
  44fe48:	e595c000 	ldr	ip, [r5]
  44fe4c:	e1a00005 	mov	r0, r5
  44fe50:	e2841014 	add	r1, r4, #20	; 0x14
  44fe54:	e3a02004 	mov	r2, #4	; 0x4
  44fe58:	e1a0e00f 	mov	lr, pc
  44fe5c:	e59cf014 	ldr	pc, [ip, #20]
  44fe60:	e3a03001 	mov	r3, #1	; 0x1
  44fe64:	e3530000 	cmp	r3, #0	; 0x0
  44fe68:	e58d3004 	str	r3, [sp, #4]
  44fe6c:	1a00000f 	bne	44feb0 <_ZN4Data8Behavior4readEP11IStreamBase+0x1e8>
  44fe70:	e2843015 	add	r3, r4, #21	; 0x15
  44fe74:	e2842016 	add	r2, r4, #22	; 0x16
  44fe78:	e5d20001 	ldrb	r0, [r2, #1]
  44fe7c:	e1530002 	cmp	r3, r2
  44fe80:	e5531001 	ldrb	r1, [r3, #-1]
  44fe84:	e0201001 	eor	r1, r0, r1
  44fe88:	e5431001 	strb	r1, [r3, #-1]
  44fe8c:	e5d20001 	ldrb	r0, [r2, #1]
  44fe90:	e0211000 	eor	r1, r1, r0
  44fe94:	e5c21001 	strb	r1, [r2, #1]
  44fe98:	e5530001 	ldrb	r0, [r3, #-1]
  44fe9c:	e2422001 	sub	r2, r2, #1	; 0x1
  44fea0:	e0211000 	eor	r1, r1, r0
  44fea4:	e5431001 	strb	r1, [r3, #-1]
  44fea8:	e2833001 	add	r3, r3, #1	; 0x1
  44feac:	3afffff1 	bcc	44fe78 <_ZN4Data8Behavior4readEP11IStreamBase+0x1b0>
  44feb0:	e3a03000 	mov	r3, #0	; 0x0
  44feb4:	e595c000 	ldr	ip, [r5]
  44feb8:	e1a00005 	mov	r0, r5
  44febc:	e2841018 	add	r1, r4, #24	; 0x18
  44fec0:	e3a02004 	mov	r2, #4	; 0x4
  44fec4:	e1a0e00f 	mov	lr, pc
  44fec8:	e59cf014 	ldr	pc, [ip, #20]
  44fecc:	e3a03001 	mov	r3, #1	; 0x1
  44fed0:	e3530000 	cmp	r3, #0	; 0x0
  44fed4:	e58d3004 	str	r3, [sp, #4]
  44fed8:	1a00000f 	bne	44ff1c <_ZN4Data8Behavior4readEP11IStreamBase+0x254>
  44fedc:	e2843019 	add	r3, r4, #25	; 0x19
  44fee0:	e284201a 	add	r2, r4, #26	; 0x1a
  44fee4:	e5d20001 	ldrb	r0, [r2, #1]
  44fee8:	e1530002 	cmp	r3, r2
  44feec:	e5531001 	ldrb	r1, [r3, #-1]
  44fef0:	e0201001 	eor	r1, r0, r1
  44fef4:	e5431001 	strb	r1, [r3, #-1]
  44fef8:	e5d20001 	ldrb	r0, [r2, #1]
  44fefc:	e0211000 	eor	r1, r1, r0
  44ff00:	e5c21001 	strb	r1, [r2, #1]
  44ff04:	e5530001 	ldrb	r0, [r3, #-1]
  44ff08:	e2422001 	sub	r2, r2, #1	; 0x1
  44ff0c:	e0211000 	eor	r1, r1, r0
  44ff10:	e5431001 	strb	r1, [r3, #-1]
  44ff14:	e2833001 	add	r3, r3, #1	; 0x1
  44ff18:	3afffff1 	bcc	44fee4 <_ZN4Data8Behavior4readEP11IStreamBase+0x21c>
  44ff1c:	e594001c 	ldr	r0, [r4, #28]
  44ff20:	e3500000 	cmp	r0, #0	; 0x0
  44ff24:	0a000000 	beq	44ff2c <_ZN4Data8Behavior4readEP11IStreamBase+0x264>
  44ff28:	ebfcf1cf 	bl	38c66c <_ZdaPv>
  44ff2c:	e5940018 	ldr	r0, [r4, #24]
  44ff30:	e3a03002 	mov	r3, #2	; 0x2
  44ff34:	e59f1338 	ldr	r1, [pc, #824]	; 450274 <_ZN4Data8Behavior4readEP11IStreamBase+0x5ac>
  44ff38:	e3a02056 	mov	r2, #86	; 0x56
  44ff3c:	e1a00310 	lsl	r0, r0, r3
  44ff40:	e08f1001 	add	r1, pc, r1
  44ff44:	ebfcf0d8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44ff48:	e5943018 	ldr	r3, [r4, #24]
  44ff4c:	e3530000 	cmp	r3, #0	; 0x0
  44ff50:	e584001c 	str	r0, [r4, #28]
  44ff54:	0a000023 	beq	44ffe8 <_ZN4Data8Behavior4readEP11IStreamBase+0x320>
  44ff58:	e3a06000 	mov	r6, #0	; 0x0
  44ff5c:	e3a08001 	mov	r8, #1	; 0x1
  44ff60:	e1a07106 	lsl	r7, r6, #2
  44ff64:	e3a03000 	mov	r3, #0	; 0x0
  44ff68:	e0801007 	add	r1, r0, r7
  44ff6c:	e595c000 	ldr	ip, [r5]
  44ff70:	e1a00005 	mov	r0, r5
  44ff74:	e3a02004 	mov	r2, #4	; 0x4
  44ff78:	e1a0e00f 	mov	lr, pc
  44ff7c:	e59cf014 	ldr	pc, [ip, #20]
  44ff80:	e3580000 	cmp	r8, #0	; 0x0
  44ff84:	e58d8004 	str	r8, [sp, #4]
  44ff88:	e594301c 	ldr	r3, [r4, #28]
  44ff8c:	1a000010 	bne	44ffd4 <_ZN4Data8Behavior4readEP11IStreamBase+0x30c>
  44ff90:	e0837007 	add	r7, r3, r7
  44ff94:	e2873002 	add	r3, r7, #2	; 0x2
  44ff98:	e2877001 	add	r7, r7, #1	; 0x1
  44ff9c:	e5d31001 	ldrb	r1, [r3, #1]
  44ffa0:	e1570003 	cmp	r7, r3
  44ffa4:	e5572001 	ldrb	r2, [r7, #-1]
  44ffa8:	e0212002 	eor	r2, r1, r2
  44ffac:	e5472001 	strb	r2, [r7, #-1]
  44ffb0:	e5d31001 	ldrb	r1, [r3, #1]
  44ffb4:	e0222001 	eor	r2, r2, r1
  44ffb8:	e5c32001 	strb	r2, [r3, #1]
  44ffbc:	e5571001 	ldrb	r1, [r7, #-1]
  44ffc0:	e2433001 	sub	r3, r3, #1	; 0x1
  44ffc4:	e0222001 	eor	r2, r2, r1
  44ffc8:	e5472001 	strb	r2, [r7, #-1]
  44ffcc:	e2877001 	add	r7, r7, #1	; 0x1
  44ffd0:	3afffff1 	bcc	44ff9c <_ZN4Data8Behavior4readEP11IStreamBase+0x2d4>
  44ffd4:	e5943018 	ldr	r3, [r4, #24]
  44ffd8:	e2866001 	add	r6, r6, #1	; 0x1
  44ffdc:	e1530006 	cmp	r3, r6
  44ffe0:	8594001c 	ldrhi	r0, [r4, #28]
  44ffe4:	8affffdd 	bhi	44ff60 <_ZN4Data8Behavior4readEP11IStreamBase+0x298>
  44ffe8:	e3a03000 	mov	r3, #0	; 0x0
  44ffec:	e595c000 	ldr	ip, [r5]
  44fff0:	e1a00005 	mov	r0, r5
  44fff4:	e2841020 	add	r1, r4, #32	; 0x20
  44fff8:	e3a02004 	mov	r2, #4	; 0x4
  44fffc:	e1a0e00f 	mov	lr, pc
  450000:	e59cf014 	ldr	pc, [ip, #20]
  450004:	e3a03001 	mov	r3, #1	; 0x1
  450008:	e3530000 	cmp	r3, #0	; 0x0
  45000c:	e58d3004 	str	r3, [sp, #4]
  450010:	1a00000f 	bne	450054 <_ZN4Data8Behavior4readEP11IStreamBase+0x38c>
  450014:	e2843021 	add	r3, r4, #33	; 0x21
  450018:	e2842022 	add	r2, r4, #34	; 0x22
  45001c:	e5d20001 	ldrb	r0, [r2, #1]
  450020:	e1530002 	cmp	r3, r2
  450024:	e5531001 	ldrb	r1, [r3, #-1]
  450028:	e0201001 	eor	r1, r0, r1
  45002c:	e5431001 	strb	r1, [r3, #-1]
  450030:	e5d20001 	ldrb	r0, [r2, #1]
  450034:	e0211000 	eor	r1, r1, r0
  450038:	e5c21001 	strb	r1, [r2, #1]
  45003c:	e5530001 	ldrb	r0, [r3, #-1]
  450040:	e2422001 	sub	r2, r2, #1	; 0x1
  450044:	e0211000 	eor	r1, r1, r0
  450048:	e5431001 	strb	r1, [r3, #-1]
  45004c:	e2833001 	add	r3, r3, #1	; 0x1
  450050:	3afffff1 	bcc	45001c <_ZN4Data8Behavior4readEP11IStreamBase+0x354>
  450054:	e5940024 	ldr	r0, [r4, #36]
  450058:	e3500000 	cmp	r0, #0	; 0x0
  45005c:	0a000000 	beq	450064 <_ZN4Data8Behavior4readEP11IStreamBase+0x39c>
  450060:	ebfcf181 	bl	38c66c <_ZdaPv>
  450064:	e5940020 	ldr	r0, [r4, #32]
  450068:	e3a03002 	mov	r3, #2	; 0x2
  45006c:	e59f1204 	ldr	r1, [pc, #516]	; 450278 <_ZN4Data8Behavior4readEP11IStreamBase+0x5b0>
  450070:	e3a02065 	mov	r2, #101	; 0x65
  450074:	e1a00310 	lsl	r0, r0, r3
  450078:	e08f1001 	add	r1, pc, r1
  45007c:	ebfcf08a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  450080:	e5943020 	ldr	r3, [r4, #32]
  450084:	e3530000 	cmp	r3, #0	; 0x0
  450088:	e5840024 	str	r0, [r4, #36]
  45008c:	0a000023 	beq	450120 <_ZN4Data8Behavior4readEP11IStreamBase+0x458>
  450090:	e3a06000 	mov	r6, #0	; 0x0
  450094:	e3a08001 	mov	r8, #1	; 0x1
  450098:	e1a07106 	lsl	r7, r6, #2
  45009c:	e3a03000 	mov	r3, #0	; 0x0
  4500a0:	e0801007 	add	r1, r0, r7
  4500a4:	e595c000 	ldr	ip, [r5]
  4500a8:	e1a00005 	mov	r0, r5
  4500ac:	e3a02004 	mov	r2, #4	; 0x4
  4500b0:	e1a0e00f 	mov	lr, pc
  4500b4:	e59cf014 	ldr	pc, [ip, #20]
  4500b8:	e3580000 	cmp	r8, #0	; 0x0
  4500bc:	e58d8004 	str	r8, [sp, #4]
  4500c0:	e5943024 	ldr	r3, [r4, #36]
  4500c4:	1a000010 	bne	45010c <_ZN4Data8Behavior4readEP11IStreamBase+0x444>
  4500c8:	e0837007 	add	r7, r3, r7
  4500cc:	e2873002 	add	r3, r7, #2	; 0x2
  4500d0:	e2877001 	add	r7, r7, #1	; 0x1
  4500d4:	e5d31001 	ldrb	r1, [r3, #1]
  4500d8:	e1570003 	cmp	r7, r3
  4500dc:	e5572001 	ldrb	r2, [r7, #-1]
  4500e0:	e0212002 	eor	r2, r1, r2
  4500e4:	e5472001 	strb	r2, [r7, #-1]
  4500e8:	e5d31001 	ldrb	r1, [r3, #1]
  4500ec:	e0222001 	eor	r2, r2, r1
  4500f0:	e5c32001 	strb	r2, [r3, #1]
  4500f4:	e5571001 	ldrb	r1, [r7, #-1]
  4500f8:	e2433001 	sub	r3, r3, #1	; 0x1
  4500fc:	e0222001 	eor	r2, r2, r1
  450100:	e5472001 	strb	r2, [r7, #-1]
  450104:	e2877001 	add	r7, r7, #1	; 0x1
  450108:	3afffff1 	bcc	4500d4 <_ZN4Data8Behavior4readEP11IStreamBase+0x40c>
  45010c:	e5943020 	ldr	r3, [r4, #32]
  450110:	e2866001 	add	r6, r6, #1	; 0x1
  450114:	e1530006 	cmp	r3, r6
  450118:	85940024 	ldrhi	r0, [r4, #36]
  45011c:	8affffdd 	bhi	450098 <_ZN4Data8Behavior4readEP11IStreamBase+0x3d0>
  450120:	e3a03000 	mov	r3, #0	; 0x0
  450124:	e595c000 	ldr	ip, [r5]
  450128:	e1a00005 	mov	r0, r5
  45012c:	e2841028 	add	r1, r4, #40	; 0x28
  450130:	e3a02004 	mov	r2, #4	; 0x4
  450134:	e1a0e00f 	mov	lr, pc
  450138:	e59cf014 	ldr	pc, [ip, #20]
  45013c:	e3a03001 	mov	r3, #1	; 0x1
  450140:	e3530000 	cmp	r3, #0	; 0x0
  450144:	e58d3004 	str	r3, [sp, #4]
  450148:	1a00000f 	bne	45018c <_ZN4Data8Behavior4readEP11IStreamBase+0x4c4>
  45014c:	e2843029 	add	r3, r4, #41	; 0x29
  450150:	e284202a 	add	r2, r4, #42	; 0x2a
  450154:	e5d20001 	ldrb	r0, [r2, #1]
  450158:	e1530002 	cmp	r3, r2
  45015c:	e5531001 	ldrb	r1, [r3, #-1]
  450160:	e0201001 	eor	r1, r0, r1
  450164:	e5431001 	strb	r1, [r3, #-1]
  450168:	e5d20001 	ldrb	r0, [r2, #1]
  45016c:	e0211000 	eor	r1, r1, r0
  450170:	e5c21001 	strb	r1, [r2, #1]
  450174:	e5530001 	ldrb	r0, [r3, #-1]
  450178:	e2422001 	sub	r2, r2, #1	; 0x1
  45017c:	e0211000 	eor	r1, r1, r0
  450180:	e5431001 	strb	r1, [r3, #-1]
  450184:	e2833001 	add	r3, r3, #1	; 0x1
  450188:	3afffff1 	bcc	450154 <_ZN4Data8Behavior4readEP11IStreamBase+0x48c>
  45018c:	e3a03000 	mov	r3, #0	; 0x0
  450190:	e595c000 	ldr	ip, [r5]
  450194:	e1a00005 	mov	r0, r5
  450198:	e284102c 	add	r1, r4, #44	; 0x2c
  45019c:	e3a02004 	mov	r2, #4	; 0x4
  4501a0:	e1a0e00f 	mov	lr, pc
  4501a4:	e59cf014 	ldr	pc, [ip, #20]
  4501a8:	e3a03001 	mov	r3, #1	; 0x1
  4501ac:	e3530000 	cmp	r3, #0	; 0x0
  4501b0:	e58d3004 	str	r3, [sp, #4]
  4501b4:	1a00000f 	bne	4501f8 <_ZN4Data8Behavior4readEP11IStreamBase+0x530>
  4501b8:	e284302d 	add	r3, r4, #45	; 0x2d
  4501bc:	e284202e 	add	r2, r4, #46	; 0x2e
  4501c0:	e5d20001 	ldrb	r0, [r2, #1]
  4501c4:	e1530002 	cmp	r3, r2
  4501c8:	e5531001 	ldrb	r1, [r3, #-1]
  4501cc:	e0201001 	eor	r1, r0, r1
  4501d0:	e5431001 	strb	r1, [r3, #-1]
  4501d4:	e5d20001 	ldrb	r0, [r2, #1]
  4501d8:	e0211000 	eor	r1, r1, r0
  4501dc:	e5c21001 	strb	r1, [r2, #1]
  4501e0:	e5530001 	ldrb	r0, [r3, #-1]
  4501e4:	e2422001 	sub	r2, r2, #1	; 0x1
  4501e8:	e0211000 	eor	r1, r1, r0
  4501ec:	e5431001 	strb	r1, [r3, #-1]
  4501f0:	e2833001 	add	r3, r3, #1	; 0x1
  4501f4:	3afffff1 	bcc	4501c0 <_ZN4Data8Behavior4readEP11IStreamBase+0x4f8>
  4501f8:	e3a03000 	mov	r3, #0	; 0x0
  4501fc:	e1a00005 	mov	r0, r5
  450200:	e595c000 	ldr	ip, [r5]
  450204:	e2841030 	add	r1, r4, #48	; 0x30
  450208:	e3a02004 	mov	r2, #4	; 0x4
  45020c:	e1a0e00f 	mov	lr, pc
  450210:	e59cf014 	ldr	pc, [ip, #20]
  450214:	e3a03001 	mov	r3, #1	; 0x1
  450218:	e3530000 	cmp	r3, #0	; 0x0
  45021c:	e58d3004 	str	r3, [sp, #4]
  450220:	1a00000f 	bne	450264 <_ZN4Data8Behavior4readEP11IStreamBase+0x59c>
  450224:	e2843032 	add	r3, r4, #50	; 0x32
  450228:	e2844031 	add	r4, r4, #49	; 0x31
  45022c:	e5d31001 	ldrb	r1, [r3, #1]
  450230:	e1540003 	cmp	r4, r3
  450234:	e5542001 	ldrb	r2, [r4, #-1]
  450238:	e0212002 	eor	r2, r1, r2
  45023c:	e5442001 	strb	r2, [r4, #-1]
  450240:	e5d31001 	ldrb	r1, [r3, #1]
  450244:	e0222001 	eor	r2, r2, r1
  450248:	e5c32001 	strb	r2, [r3, #1]
  45024c:	e5541001 	ldrb	r1, [r4, #-1]
  450250:	e2433001 	sub	r3, r3, #1	; 0x1
  450254:	e0222001 	eor	r2, r2, r1
  450258:	e5442001 	strb	r2, [r4, #-1]
  45025c:	e2844001 	add	r4, r4, #1	; 0x1
  450260:	3afffff1 	bcc	45022c <_ZN4Data8Behavior4readEP11IStreamBase+0x564>
  450264:	e28dd008 	add	sp, sp, #8	; 0x8
  450268:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  45026c:	008e6f94 	.word	0x008e6f94
  450270:	00a36f24 	.word	0x00a36f24
  450274:	008e6e00 	.word	0x008e6e00
  450278:	008e6cc8 	.word	0x008e6cc8
