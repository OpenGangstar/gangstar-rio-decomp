/* _ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi
 * LightZoneInfo::getCubeMapValues(long long, CubeMapValues&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26290
 * Address: 0x0050ff5c  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26290
 * Status: analysis listing
 */

0050ff5c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi>:
  50ff5c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50ff60:	ed2d8b02 	vstmdb	sp!, {d8}
  50ff64:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  50ff68:	e1a05000 	mov	r5, r0
  50ff6c:	e28d6014 	add	r6, sp, #20	; 0x14
  50ff70:	e1a00006 	mov	r0, r6
  50ff74:	e1cd20f8 	strd	r2, [sp, #8]
  50ff78:	e59d705c 	ldr	r7, [sp, #92]
  50ff7c:	ebfff32b 	bl	50cc30 <_ZN13CubeMapValuesC1Ev>
  50ff80:	e5958018 	ldr	r8, [r5, #24]
  50ff84:	e595301c 	ldr	r3, [r5, #28]
  50ff88:	e59f9298 	ldr	r9, [pc, #664]	; 510228 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x2cc>
  50ff8c:	e0683003 	rsb	r3, r8, r3
  50ff90:	e08f9009 	add	r9, pc, r9
  50ff94:	e1a031c3 	asr	r3, r3, #3
  50ff98:	e083a183 	add	sl, r3, r3, lsl #3
  50ff9c:	e083a08a 	add	sl, r3, sl, lsl #1
  50ffa0:	e06aa48a 	rsb	sl, sl, sl, lsl #9
  50ffa4:	e08aa90a 	add	sl, sl, sl, lsl #18
  50ffa8:	e26aa000 	rsb	sl, sl, #0	; 0x0
  50ffac:	e35a0000 	cmp	sl, #0	; 0x0
  50ffb0:	0a000023 	beq	510044 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xe8>
  50ffb4:	e35a0001 	cmp	sl, #1	; 0x1
  50ffb8:	0a000038 	beq	5100a0 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x144>
  50ffbc:	e3770001 	cmn	r7, #1	; 0x1
  50ffc0:	1a000025 	bne	51005c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x100>
  50ffc4:	e35a0000 	cmp	sl, #0	; 0x0
  50ffc8:	da000010 	ble	510010 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xb4>
  50ffcc:	e3a02000 	mov	r2, #0	; 0x0
  50ffd0:	e1a0e006 	mov	lr, r6
  50ffd4:	e1cd60d8 	ldrd	r6, [sp, #8]
  50ffd8:	e24ac001 	sub	ip, sl, #1	; 0x1
  50ffdc:	e1a03002 	mov	r3, r2
  50ffe0:	e0881002 	add	r1, r8, r2
  50ffe4:	e28220d8 	add	r2, r2, #216	; 0xd8
  50ffe8:	e5d100a4 	ldrb	r0, [r1, #164]
  50ffec:	e3500000 	cmp	r0, #0	; 0x0
  50fff0:	0a000023 	beq	510084 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x128>
  50fff4:	e591000c 	ldr	r0, [r1, #12]
  50fff8:	e1500007 	cmp	r0, r7
  50fffc:	da00001c 	ble	510074 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x118>
  510000:	e3530000 	cmp	r3, #0	; 0x0
  510004:	e1a0600e 	mov	r6, lr
  510008:	024a4001 	subeq	r4, sl, #1	; 0x1
  51000c:	12434001 	subne	r4, r3, #1	; 0x1
  510010:	e1a07004 	mov	r7, r4
  510014:	e3a010d8 	mov	r1, #216	; 0xd8
  510018:	e24a0001 	sub	r0, sl, #1	; 0x1
  51001c:	e02b8791 	mla	fp, r1, r7, r8
  510020:	e3a030d8 	mov	r3, #216	; 0xd8
  510024:	e5db20a4 	ldrb	r2, [fp, #164]
  510028:	e3520000 	cmp	r2, #0	; 0x0
  51002c:	1a000022 	bne	5100bc <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x160>
  510030:	e2477001 	sub	r7, r7, #1	; 0x1
  510034:	e3770001 	cmn	r7, #1	; 0x1
  510038:	01a07000 	moveq	r7, r0
  51003c:	e1540007 	cmp	r4, r7
  510040:	1afffff5 	bne	51001c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xc0>
  510044:	e59d0058 	ldr	r0, [sp, #88]
  510048:	e1a01006 	mov	r1, r6
  51004c:	ebfff305 	bl	50cc68 <_ZN13CubeMapValuesaSERKS_>
  510050:	e28dd02c 	add	sp, sp, #44	; 0x2c
  510054:	ecbd8b02 	vldmia	sp!, {d8}
  510058:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  51005c:	e3a010d8 	mov	r1, #216	; 0xd8
  510060:	e59d0058 	ldr	r0, [sp, #88]
  510064:	e0218791 	mla	r1, r1, r7, r8
  510068:	e28110a4 	add	r1, r1, #164	; 0xa4
  51006c:	ebfff2fd 	bl	50cc68 <_ZN13CubeMapValuesaSERKS_>
  510070:	eafffff6 	b	510050 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xf4>
  510074:	1a000002 	bne	510084 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x128>
  510078:	e5911008 	ldr	r1, [r1, #8]
  51007c:	e1510006 	cmp	r1, r6
  510080:	8affffde 	bhi	510000 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xa4>
  510084:	e15c0003 	cmp	ip, r3
  510088:	01a04003 	moveq	r4, r3
  51008c:	e2833001 	add	r3, r3, #1	; 0x1
  510090:	e153000a 	cmp	r3, sl
  510094:	1affffd1 	bne	50ffe0 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x84>
  510098:	e1a0600e 	mov	r6, lr
  51009c:	eaffffdb 	b	510010 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xb4>
  5100a0:	e5d830a4 	ldrb	r3, [r8, #164]
  5100a4:	e3530000 	cmp	r3, #0	; 0x0
  5100a8:	0affffe5 	beq	510044 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xe8>
  5100ac:	e59d0058 	ldr	r0, [sp, #88]
  5100b0:	e28810a4 	add	r1, r8, #164	; 0xa4
  5100b4:	ebfff2eb 	bl	50cc68 <_ZN13CubeMapValuesaSERKS_>
  5100b8:	eaffffe4 	b	510050 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xf4>
  5100bc:	e5d52008 	ldrb	r2, [r5, #8]
  5100c0:	e3520000 	cmp	r2, #0	; 0x0
  5100c4:	1a000028 	bne	51016c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x210>
  5100c8:	e2870001 	add	r0, r7, #1	; 0x1
  5100cc:	e1a0100a 	mov	r1, sl
  5100d0:	e58d3004 	str	r3, [sp, #4]
  5100d4:	ebf9c54c 	bl	38160c <__aeabi_idivmod>
  5100d8:	e59d3004 	ldr	r3, [sp, #4]
  5100dc:	e1510007 	cmp	r1, r7
  5100e0:	0a000021 	beq	51016c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x210>
  5100e4:	e0248193 	mla	r4, r3, r1, r8
  5100e8:	e5d420a4 	ldrb	r2, [r4, #164]
  5100ec:	e3520000 	cmp	r2, #0	; 0x0
  5100f0:	01a05003 	moveq	r5, r3
  5100f4:	0a000016 	beq	510154 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x1f8>
  5100f8:	e1570001 	cmp	r7, r1
  5100fc:	aa00001e 	bge	51017c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x220>
  510100:	e1cb60d8 	ldrd	r6, [fp, #8]
  510104:	e1cd00d8 	ldrd	r0, [sp, #8]
  510108:	e0500006 	subs	r0, r0, r6
  51010c:	e0c11007 	sbc	r1, r1, r7
  510110:	ebf9c9d3 	bl	382864 <__aeabi_l2f>
  510114:	ee080a10 	fmsr	s16, r0
  510118:	e1c400d8 	ldrd	r0, [r4, #8]
  51011c:	e0500006 	subs	r0, r0, r6
  510120:	e0c11007 	sbc	r1, r1, r7
  510124:	ebf9c9ce 	bl	382864 <__aeabi_l2f>
  510128:	ee070a10 	fmsr	s14, r0
  51012c:	eec87a07 	fdivs	s15, s16, s14
  510130:	e59d0058 	ldr	r0, [sp, #88]
  510134:	e28b10a4 	add	r1, fp, #164	; 0xa4
  510138:	e28420a4 	add	r2, r4, #164	; 0xa4
  51013c:	ee173a90 	fmrs	r3, s15
  510140:	ebfff2d3 	bl	50cc94 <_ZN13CubeMapValues4lerpERS_S0_S0_f>
  510144:	eaffffc1 	b	510050 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xf4>
  510148:	e5d430a4 	ldrb	r3, [r4, #164]
  51014c:	e3530000 	cmp	r3, #0	; 0x0
  510150:	1affffe8 	bne	5100f8 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x19c>
  510154:	e2810001 	add	r0, r1, #1	; 0x1
  510158:	e1a0100a 	mov	r1, sl
  51015c:	ebf9c52a 	bl	38160c <__aeabi_idivmod>
  510160:	e1510007 	cmp	r1, r7
  510164:	e0248195 	mla	r4, r5, r1, r8
  510168:	1afffff6 	bne	510148 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x1ec>
  51016c:	e59d0058 	ldr	r0, [sp, #88]
  510170:	e28b10a4 	add	r1, fp, #164	; 0xa4
  510174:	ebfff2bb 	bl	50cc68 <_ZN13CubeMapValuesaSERKS_>
  510178:	eaffffb4 	b	510050 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0xf4>
  51017c:	e59f30a8 	ldr	r3, [pc, #168]	; 51022c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x2d0>
  510180:	e5942000 	ldr	r2, [r4]
  510184:	e59d100c 	ldr	r1, [sp, #12]
  510188:	e7993003 	ldr	r3, [r9, r3]
  51018c:	e5933000 	ldr	r3, [r3]
  510190:	e0020392 	mul	r2, r2, r3
  510194:	e1a03fc2 	asr	r3, r2, #31
  510198:	e1530001 	cmp	r3, r1
  51019c:	ca000016 	bgt	5101fc <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x2a0>
  5101a0:	0a000012 	beq	5101f0 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x294>
  5101a4:	e59f3084 	ldr	r3, [pc, #132]	; 510230 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x2d4>
  5101a8:	e1cd00d8 	ldrd	r0, [sp, #8]
  5101ac:	e7993003 	ldr	r3, [r9, r3]
  5101b0:	e5936000 	ldr	r6, [r3]
  5101b4:	e1a07fc6 	asr	r7, r6, #31
  5101b8:	e1cb80d8 	ldrd	r8, [fp, #8]
  5101bc:	e0500008 	subs	r0, r0, r8
  5101c0:	e0c11009 	sbc	r1, r1, r9
  5101c4:	ebf9c9a6 	bl	382864 <__aeabi_l2f>
  5101c8:	ee080a10 	fmsr	s16, r0
  5101cc:	e1c400d8 	ldrd	r0, [r4, #8]
  5101d0:	e0500008 	subs	r0, r0, r8
  5101d4:	e0c11009 	sbc	r1, r1, r9
  5101d8:	e0900006 	adds	r0, r0, r6
  5101dc:	e0a11007 	adc	r1, r1, r7
  5101e0:	ebf9c99f 	bl	382864 <__aeabi_l2f>
  5101e4:	ee070a10 	fmsr	s14, r0
  5101e8:	eec87a07 	fdivs	s15, s16, s14
  5101ec:	eaffffcf 	b	510130 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x1d4>
  5101f0:	e59d1008 	ldr	r1, [sp, #8]
  5101f4:	e1520001 	cmp	r2, r1
  5101f8:	9affffe9 	bls	5101a4 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x248>
  5101fc:	e59f302c 	ldr	r3, [pc, #44]	; 510230 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x2d4>
  510200:	e7993003 	ldr	r3, [r9, r3]
  510204:	e5936000 	ldr	r6, [r3]
  510208:	e1cd20d8 	ldrd	r2, [sp, #8]
  51020c:	e1a07fc6 	asr	r7, r6, #31
  510210:	e0922006 	adds	r2, r2, r6
  510214:	e0a33007 	adc	r3, r3, r7
  510218:	e1a00002 	mov	r0, r2
  51021c:	e1cd20f8 	strd	r2, [sp, #8]
  510220:	e1a01003 	mov	r1, r3
  510224:	eaffffe3 	b	5101b8 <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi+0x25c>
  510228:	00975514 	.word	0x00975514
  51022c:	0000276c 	.word	0x0000276c
  510230:	00001610 	.word	0x00001610
