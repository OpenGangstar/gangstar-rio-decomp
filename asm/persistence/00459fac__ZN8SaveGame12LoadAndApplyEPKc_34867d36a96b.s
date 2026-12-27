/* _ZN8SaveGame12LoadAndApplyEPKc
 * SaveGame::LoadAndApply(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14481
 * Address: 0x00459fac  Size: 0x2064
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14481
 * Status: analysis listing
 */

00459fac <_ZN8SaveGame12LoadAndApplyEPKc>:
  459fac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  459fb0:	e59f4f90 	ldr	r4, [pc, #3984]	; 45af48 <_ZN8SaveGame12LoadAndApplyEPKc+0xf9c>
  459fb4:	e59f3f90 	ldr	r3, [pc, #3984]	; 45af4c <_ZN8SaveGame12LoadAndApplyEPKc+0xfa0>
  459fb8:	e24ddeaf 	sub	sp, sp, #2800	; 0xaf0
  459fbc:	e24dd004 	sub	sp, sp, #4	; 0x4
  459fc0:	e08f4004 	add	r4, pc, r4
  459fc4:	e28d2e12 	add	r2, sp, #288	; 0x120
  459fc8:	e1a07000 	mov	r7, r0
  459fcc:	e58d3020 	str	r3, [sp, #32]
  459fd0:	e2425004 	sub	r5, r2, #4	; 0x4
  459fd4:	e7943003 	ldr	r3, [r4, r3]
  459fd8:	e1a00005 	mov	r0, r5
  459fdc:	e58d201c 	str	r2, [sp, #28]
  459fe0:	e3a02081 	mov	r2, #129	; 0x81
  459fe4:	e58d5018 	str	r5, [sp, #24]
  459fe8:	e5933000 	ldr	r3, [r3]
  459fec:	e58d3aec 	str	r3, [sp, #2796]
  459ff0:	eb036ed2 	bl	535b40 <_ZN10FileStreamC1EPKci>
  459ff4:	e59d0018 	ldr	r0, [sp, #24]
  459ff8:	eb036fa9 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  459ffc:	e250b000 	subs	fp, r0, #0	; 0x0
  45a000:	1a00000b 	bne	45a034 <_ZN8SaveGame12LoadAndApplyEPKc+0x88>
  45a004:	e59d0018 	ldr	r0, [sp, #24]
  45a008:	eb036ef6 	bl	535be8 <_ZN10FileStreamD1Ev>
  45a00c:	e59d1020 	ldr	r1, [sp, #32]
  45a010:	e59d2aec 	ldr	r2, [sp, #2796]
  45a014:	e1a0000b 	mov	r0, fp
  45a018:	e7943001 	ldr	r3, [r4, r1]
  45a01c:	e5933000 	ldr	r3, [r3]
  45a020:	e1520003 	cmp	r2, r3
  45a024:	1a0007f8 	bne	45c00c <_ZN8SaveGame12LoadAndApplyEPKc+0x2060>
  45a028:	e28ddfbd 	add	sp, sp, #756	; 0x2f4
  45a02c:	e28ddb02 	add	sp, sp, #2048	; 0x800
  45a030:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45a034:	e59faf14 	ldr	sl, [pc, #3860]	; 45af50 <_ZN8SaveGame12LoadAndApplyEPKc+0xfa4>
  45a038:	e59d0018 	ldr	r0, [sp, #24]
  45a03c:	e58da030 	str	sl, [sp, #48]
  45a040:	eb036fe2 	bl	535fd0 <_ZN10FileStream4SizeEv>
  45a044:	e28d3e6a 	add	r3, sp, #1696	; 0x6a0
  45a048:	e3a01003 	mov	r1, #3	; 0x3
  45a04c:	e2433008 	sub	r3, r3, #8	; 0x8
  45a050:	e58d3028 	str	r3, [sp, #40]
  45a054:	e3a03000 	mov	r3, #0	; 0x0
  45a058:	e1a02000 	mov	r2, r0
  45a05c:	e59d0028 	ldr	r0, [sp, #40]
  45a060:	eb036153 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  45a064:	e59fcee8 	ldr	ip, [pc, #3816]	; 45af54 <_ZN8SaveGame12LoadAndApplyEPKc+0xfa8>
  45a068:	e59d0018 	ldr	r0, [sp, #24]
  45a06c:	e59d5aa4 	ldr	r5, [sp, #2724]
  45a070:	e58dc038 	str	ip, [sp, #56]
  45a074:	eb036fd5 	bl	535fd0 <_ZN10FileStream4SizeEv>
  45a078:	e59feed8 	ldr	lr, [pc, #3800]	; 45af58 <_ZN8SaveGame12LoadAndApplyEPKc+0xfac>
  45a07c:	e1a01005 	mov	r1, r5
  45a080:	e28d50b0 	add	r5, sp, #176	; 0xb0
  45a084:	e2455004 	sub	r5, r5, #4	; 0x4
  45a088:	e58de034 	str	lr, [sp, #52]
  45a08c:	e1a02000 	mov	r2, r0
  45a090:	e59d0018 	ldr	r0, [sp, #24]
  45a094:	eb036f4f 	bl	535dd8 <_ZN10FileStream4ReadEPvi>
  45a098:	e59d0018 	ldr	r0, [sp, #24]
  45a09c:	eb036f3d 	bl	535d98 <_ZN10FileStream5CloseEv>
  45a0a0:	e59f0eb4 	ldr	r0, [pc, #3764]	; 45af5c <_ZN8SaveGame12LoadAndApplyEPKc+0xfb0>
  45a0a4:	e59f3eb4 	ldr	r3, [pc, #3764]	; 45af60 <_ZN8SaveGame12LoadAndApplyEPKc+0xfb4>
  45a0a8:	e3a02000 	mov	r2, #0	; 0x0
  45a0ac:	e59d1028 	ldr	r1, [sp, #40]
  45a0b0:	e58d002c 	str	r0, [sp, #44]
  45a0b4:	e1a00005 	mov	r0, r5
  45a0b8:	e58d303c 	str	r3, [sp, #60]
  45a0bc:	eb036c6a 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45a0c0:	e1a01005 	mov	r1, r5
  45a0c4:	e1a00007 	mov	r0, r7
  45a0c8:	ebffe0fc 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45a0cc:	e59d5038 	ldr	r5, [sp, #56]
  45a0d0:	e794000a 	ldr	r0, [r4, sl]
  45a0d4:	e59dc02c 	ldr	ip, [sp, #44]
  45a0d8:	e7941005 	ldr	r1, [r4, r5]
  45a0dc:	e59da034 	ldr	sl, [sp, #52]
  45a0e0:	e794300c 	ldr	r3, [r4, ip]
  45a0e4:	e59de03c 	ldr	lr, [sp, #60]
  45a0e8:	e794200a 	ldr	r2, [r4, sl]
  45a0ec:	e3a0a001 	mov	sl, #1	; 0x1
  45a0f0:	e8900240 	ldm	r0, {r6, r9}
  45a0f4:	e8910820 	ldm	r1, {r5, fp}
  45a0f8:	e794800e 	ldr	r8, [r4, lr]
  45a0fc:	e593c000 	ldr	ip, [r3]
  45a100:	e592e000 	ldr	lr, [r2]
  45a104:	e5806008 	str	r6, [r0, #8]
  45a108:	e5815008 	str	r5, [r1, #8]
  45a10c:	e580900c 	str	r9, [r0, #12]
  45a110:	e581b00c 	str	fp, [r1, #12]
  45a114:	e5920004 	ldr	r0, [r2, #4]
  45a118:	e5931004 	ldr	r1, [r3, #4]
  45a11c:	e5c8a000 	strb	sl, [r8]
  45a120:	e582e008 	str	lr, [r2, #8]
  45a124:	e583c008 	str	ip, [r3, #8]
  45a128:	e582000c 	str	r0, [r2, #12]
  45a12c:	e583100c 	str	r1, [r3, #12]
  45a130:	ebfcdd2c 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a134:	e3500000 	cmp	r0, #0	; 0x0
  45a138:	1a0001a5 	bne	45a7d4 <_ZN8SaveGame12LoadAndApplyEPKc+0x828>
  45a13c:	e58d004c 	str	r0, [sp, #76]
  45a140:	e59f0e1c 	ldr	r0, [pc, #3612]	; 45af64 <_ZN8SaveGame12LoadAndApplyEPKc+0xfb8>
  45a144:	e08f0000 	add	r0, pc, r0
  45a148:	eb12ab6e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45a14c:	e59d3aa8 	ldr	r3, [sp, #2728]
  45a150:	e3530000 	cmp	r3, #0	; 0x0
  45a154:	da00015b 	ble	45a6c8 <_ZN8SaveGame12LoadAndApplyEPKc+0x71c>
  45a158:	ebfcdd22 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a15c:	e3500000 	cmp	r0, #0	; 0x0
  45a160:	1a000153 	bne	45a6b4 <_ZN8SaveGame12LoadAndApplyEPKc+0x708>
  45a164:	e59f6dfc 	ldr	r6, [pc, #3580]	; 45af68 <_ZN8SaveGame12LoadAndApplyEPKc+0xfbc>
  45a168:	e28d2eaf 	add	r2, sp, #2800	; 0xaf0
  45a16c:	e58d2024 	str	r2, [sp, #36]
  45a170:	e3a03001 	mov	r3, #1	; 0x1
  45a174:	e59da024 	ldr	sl, [sp, #36]
  45a178:	e3a08001 	mov	r8, #1	; 0x1
  45a17c:	e58d3050 	str	r3, [sp, #80]
  45a180:	e3a05000 	mov	r5, #0	; 0x0
  45a184:	e7943006 	ldr	r3, [r4, r6]
  45a188:	e3e0c000 	mvn	ip, #0	; 0x0
  45a18c:	e59f2dd8 	ldr	r2, [pc, #3544]	; 45af6c <_ZN8SaveGame12LoadAndApplyEPKc+0xfc0>
  45a190:	e2833008 	add	r3, r3, #8	; 0x8
  45a194:	e52a3a34 	str	r3, [sl, #-2612]!
  45a198:	e59f3dd0 	ldr	r3, [pc, #3536]	; 45af70 <_ZN8SaveGame12LoadAndApplyEPKc+0xfc4>
  45a19c:	e08f2002 	add	r2, pc, r2
  45a1a0:	e58da024 	str	sl, [sp, #36]
  45a1a4:	e59fae58 	ldr	sl, [pc, #3672]	; 45b004 <_ZN8SaveGame12LoadAndApplyEPKc+0x1058>
  45a1a8:	e08f3003 	add	r3, pc, r3
  45a1ac:	e58d2054 	str	r2, [sp, #84]
  45a1b0:	e58d305c 	str	r3, [sp, #92]
  45a1b4:	e59f2db8 	ldr	r2, [pc, #3512]	; 45af74 <_ZN8SaveGame12LoadAndApplyEPKc+0xfc8>
  45a1b8:	e59f3db8 	ldr	r3, [pc, #3512]	; 45af78 <_ZN8SaveGame12LoadAndApplyEPKc+0xfcc>
  45a1bc:	e08f2002 	add	r2, pc, r2
  45a1c0:	e58d5014 	str	r5, [sp, #20]
  45a1c4:	e08f3003 	add	r3, pc, r3
  45a1c8:	e58d2058 	str	r2, [sp, #88]
  45a1cc:	e58d3060 	str	r3, [sp, #96]
  45a1d0:	e58dc040 	str	ip, [sp, #64]
  45a1d4:	e1a00007 	mov	r0, r7
  45a1d8:	e59d1024 	ldr	r1, [sp, #36]
  45a1dc:	ebffe0dd 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  45a1e0:	e3500000 	cmp	r0, #0	; 0x0
  45a1e4:	1a00002a 	bne	45a294 <_ZN8SaveGame12LoadAndApplyEPKc+0x2e8>
  45a1e8:	e3a05001 	mov	r5, #1	; 0x1
  45a1ec:	e58d0014 	str	r0, [sp, #20]
  45a1f0:	e2483001 	sub	r3, r8, #1	; 0x1
  45a1f4:	e7942006 	ldr	r2, [r4, r6]
  45a1f8:	e353002a 	cmp	r3, #42	; 0x2a
  45a1fc:	e2822008 	add	r2, r2, #8	; 0x8
  45a200:	e58d20bc 	str	r2, [sp, #188]
  45a204:	9a000135 	bls	45a6e0 <_ZN8SaveGame12LoadAndApplyEPKc+0x734>
  45a208:	e59d1030 	ldr	r1, [sp, #48]
  45a20c:	e3a06000 	mov	r6, #0	; 0x0
  45a210:	e59f3d6c 	ldr	r3, [pc, #3436]	; 45af84 <_ZN8SaveGame12LoadAndApplyEPKc+0xfd8>
  45a214:	e3a09001 	mov	r9, #1	; 0x1
  45a218:	e58d701c 	str	r7, [sp, #28]
  45a21c:	e1a07005 	mov	r7, r5
  45a220:	e7948001 	ldr	r8, [r4, r1]
  45a224:	e1a05003 	mov	r5, r3
  45a228:	e5982008 	ldr	r2, [r8, #8]
  45a22c:	e5983000 	ldr	r3, [r8]
  45a230:	e598000c 	ldr	r0, [r8, #12]
  45a234:	e5981004 	ldr	r1, [r8, #4]
  45a238:	e0632002 	rsb	r2, r3, r2
  45a23c:	e0611000 	rsb	r1, r1, r0
  45a240:	e0811182 	add	r1, r1, r2, lsl #3
  45a244:	e1510006 	cmp	r1, r6
  45a248:	9a00003e 	bls	45a348 <_ZN8SaveGame12LoadAndApplyEPKc+0x39c>
  45a24c:	e1a012a6 	lsr	r1, r6, #5
  45a250:	e7942005 	ldr	r2, [r4, r5]
  45a254:	e206b01f 	and	fp, r6, #31	; 0x1f
  45a258:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  45a25c:	e5922000 	ldr	r2, [r2]
  45a260:	e013bb19 	ands	fp, r3, r9, lsl fp
  45a264:	e792a106 	ldr	sl, [r2, r6, lsl #2]
  45a268:	0a000004 	beq	45a280 <_ZN8SaveGame12LoadAndApplyEPKc+0x2d4>
  45a26c:	e1a0000a 	mov	r0, sl
  45a270:	e2866001 	add	r6, r6, #1	; 0x1
  45a274:	eb00c532 	bl	48b744 <_ZN4Item4lockEv>
  45a278:	e5ca909c 	strb	r9, [sl, #156]
  45a27c:	eaffffe9 	b	45a228 <_ZN8SaveGame12LoadAndApplyEPKc+0x27c>
  45a280:	e1a0000a 	mov	r0, sl
  45a284:	e2866001 	add	r6, r6, #1	; 0x1
  45a288:	eb00c543 	bl	48b79c <_ZN4Item6unlockEv>
  45a28c:	e5cab09c 	strb	fp, [sl, #156]
  45a290:	eaffffe4 	b	45a228 <_ZN8SaveGame12LoadAndApplyEPKc+0x27c>
  45a294:	e59d30c0 	ldr	r3, [sp, #192]
  45a298:	e3052553 	movw	r2, #21843	; 0x5553
  45a29c:	e3452043 	movt	r2, #20547	; 0x5043
  45a2a0:	e1530002 	cmp	r3, r2
  45a2a4:	0a00012a 	beq	45a754 <_ZN8SaveGame12LoadAndApplyEPKc+0x7a8>
  45a2a8:	ca0000ad 	bgt	45a564 <_ZN8SaveGame12LoadAndApplyEPKc+0x5b8>
  45a2ac:	e304214c 	movw	r2, #16716	; 0x414c
  45a2b0:	e3442346 	movt	r2, #17222	; 0x4346
  45a2b4:	e1530002 	cmp	r3, r2
  45a2b8:	0a0000e9 	beq	45a664 <_ZN8SaveGame12LoadAndApplyEPKc+0x6b8>
  45a2bc:	ca000149 	bgt	45a7e8 <_ZN8SaveGame12LoadAndApplyEPKc+0x83c>
  45a2c0:	e3042d52 	movw	r2, #19794	; 0x4d52
  45a2c4:	e3442152 	movt	r2, #16722	; 0x4152
  45a2c8:	e1530002 	cmp	r3, r2
  45a2cc:	0a00012d 	beq	45a788 <_ZN8SaveGame12LoadAndApplyEPKc+0x7dc>
  45a2d0:	ca000262 	bgt	45ac60 <_ZN8SaveGame12LoadAndApplyEPKc+0xcb4>
  45a2d4:	e3730001 	cmn	r3, #1	; 0x1
  45a2d8:	0a0003c7 	beq	45b1fc <_ZN8SaveGame12LoadAndApplyEPKc+0x1250>
  45a2dc:	da000712 	ble	45bf2c <_ZN8SaveGame12LoadAndApplyEPKc+0x1f80>
  45a2e0:	e3042d4f 	movw	r2, #19791	; 0x4d4f
  45a2e4:	e344214d 	movt	r2, #16717	; 0x414d
  45a2e8:	e1530002 	cmp	r3, r2
  45a2ec:	0a0003ac 	beq	45b1a4 <_ZN8SaveGame12LoadAndApplyEPKc+0x11f8>
  45a2f0:	e3042142 	movw	r2, #16706	; 0x4142
  45a2f4:	e3442152 	movt	r2, #16722	; 0x4152
  45a2f8:	e1530002 	cmp	r3, r2
  45a2fc:	1a000219 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45a300:	e794300a 	ldr	r3, [r4, sl]
  45a304:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a308:	e241100c 	sub	r1, r1, #12	; 0xc
  45a30c:	e1a00007 	mov	r0, r7
  45a310:	e2833008 	add	r3, r3, #8	; 0x8
  45a314:	e58d3094 	str	r3, [sp, #148]
  45a318:	ebffe0b9 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a31c:	e2505000 	subs	r5, r0, #0	; 0x0
  45a320:	0a0000c8 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a324:	ebfcdcaf 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a328:	e3500000 	cmp	r0, #0	; 0x0
  45a32c:	0a0000c5 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a330:	e59f3cec 	ldr	r3, [pc, #3308]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45a334:	e59d20a0 	ldr	r2, [sp, #160]
  45a338:	e7943003 	ldr	r3, [r4, r3]
  45a33c:	e5933000 	ldr	r3, [r3]
  45a340:	e583260c 	str	r2, [r3, #1548]
  45a344:	ea0000bf 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a348:	e59d2034 	ldr	r2, [sp, #52]
  45a34c:	e3a06000 	mov	r6, #0	; 0x0
  45a350:	e59f3c30 	ldr	r3, [pc, #3120]	; 45af88 <_ZN8SaveGame12LoadAndApplyEPKc+0xfdc>
  45a354:	e3a09001 	mov	r9, #1	; 0x1
  45a358:	e7948002 	ldr	r8, [r4, r2]
  45a35c:	e1a05003 	mov	r5, r3
  45a360:	e5982008 	ldr	r2, [r8, #8]
  45a364:	e5983000 	ldr	r3, [r8]
  45a368:	e598000c 	ldr	r0, [r8, #12]
  45a36c:	e5981004 	ldr	r1, [r8, #4]
  45a370:	e0632002 	rsb	r2, r3, r2
  45a374:	e0611000 	rsb	r1, r1, r0
  45a378:	e0811182 	add	r1, r1, r2, lsl #3
  45a37c:	e1510006 	cmp	r1, r6
  45a380:	9a000011 	bls	45a3cc <_ZN8SaveGame12LoadAndApplyEPKc+0x420>
  45a384:	e1a012a6 	lsr	r1, r6, #5
  45a388:	e7942005 	ldr	r2, [r4, r5]
  45a38c:	e206b01f 	and	fp, r6, #31	; 0x1f
  45a390:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  45a394:	e5922000 	ldr	r2, [r2]
  45a398:	e013bb19 	ands	fp, r3, r9, lsl fp
  45a39c:	e792a106 	ldr	sl, [r2, r6, lsl #2]
  45a3a0:	0a000004 	beq	45a3b8 <_ZN8SaveGame12LoadAndApplyEPKc+0x40c>
  45a3a4:	e1a0000a 	mov	r0, sl
  45a3a8:	e2866001 	add	r6, r6, #1	; 0x1
  45a3ac:	eb00c4e4 	bl	48b744 <_ZN4Item4lockEv>
  45a3b0:	e5ca909c 	strb	r9, [sl, #156]
  45a3b4:	eaffffe9 	b	45a360 <_ZN8SaveGame12LoadAndApplyEPKc+0x3b4>
  45a3b8:	e1a0000a 	mov	r0, sl
  45a3bc:	e2866001 	add	r6, r6, #1	; 0x1
  45a3c0:	eb00c4f5 	bl	48b79c <_ZN4Item6unlockEv>
  45a3c4:	e5cab09c 	strb	fp, [sl, #156]
  45a3c8:	eaffffe4 	b	45a360 <_ZN8SaveGame12LoadAndApplyEPKc+0x3b4>
  45a3cc:	e59d302c 	ldr	r3, [sp, #44]
  45a3d0:	e3a06000 	mov	r6, #0	; 0x0
  45a3d4:	e3a09001 	mov	r9, #1	; 0x1
  45a3d8:	e7948003 	ldr	r8, [r4, r3]
  45a3dc:	e59f3ba8 	ldr	r3, [pc, #2984]	; 45af8c <_ZN8SaveGame12LoadAndApplyEPKc+0xfe0>
  45a3e0:	e1a05003 	mov	r5, r3
  45a3e4:	e5982008 	ldr	r2, [r8, #8]
  45a3e8:	e5983000 	ldr	r3, [r8]
  45a3ec:	e598000c 	ldr	r0, [r8, #12]
  45a3f0:	e5981004 	ldr	r1, [r8, #4]
  45a3f4:	e0632002 	rsb	r2, r3, r2
  45a3f8:	e0611000 	rsb	r1, r1, r0
  45a3fc:	e0811182 	add	r1, r1, r2, lsl #3
  45a400:	e1510006 	cmp	r1, r6
  45a404:	9a000015 	bls	45a460 <_ZN8SaveGame12LoadAndApplyEPKc+0x4b4>
  45a408:	e1a012a6 	lsr	r1, r6, #5
  45a40c:	e7942005 	ldr	r2, [r4, r5]
  45a410:	e206b01f 	and	fp, r6, #31	; 0x1f
  45a414:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  45a418:	e5922000 	ldr	r2, [r2]
  45a41c:	e013bb19 	ands	fp, r3, r9, lsl fp
  45a420:	e792a106 	ldr	sl, [r2, r6, lsl #2]
  45a424:	0a000006 	beq	45a444 <_ZN8SaveGame12LoadAndApplyEPKc+0x498>
  45a428:	e59a3000 	ldr	r3, [sl]
  45a42c:	e1a0000a 	mov	r0, sl
  45a430:	e1a0e00f 	mov	lr, pc
  45a434:	e593f014 	ldr	pc, [r3, #20]
  45a438:	e2866001 	add	r6, r6, #1	; 0x1
  45a43c:	e5ca90fc 	strb	r9, [sl, #252]
  45a440:	eaffffe7 	b	45a3e4 <_ZN8SaveGame12LoadAndApplyEPKc+0x438>
  45a444:	e59a3000 	ldr	r3, [sl]
  45a448:	e1a0000a 	mov	r0, sl
  45a44c:	e1a0e00f 	mov	lr, pc
  45a450:	e593f010 	ldr	pc, [r3, #16]
  45a454:	e2866001 	add	r6, r6, #1	; 0x1
  45a458:	e5cab0fc 	strb	fp, [sl, #252]
  45a45c:	eaffffe0 	b	45a3e4 <_ZN8SaveGame12LoadAndApplyEPKc+0x438>
  45a460:	e59da038 	ldr	sl, [sp, #56]
  45a464:	e3a06000 	mov	r6, #0	; 0x0
  45a468:	e59f3b20 	ldr	r3, [pc, #2848]	; 45af90 <_ZN8SaveGame12LoadAndApplyEPKc+0xfe4>
  45a46c:	e3a09001 	mov	r9, #1	; 0x1
  45a470:	e794800a 	ldr	r8, [r4, sl]
  45a474:	e1a05003 	mov	r5, r3
  45a478:	e5982008 	ldr	r2, [r8, #8]
  45a47c:	e5983000 	ldr	r3, [r8]
  45a480:	e598000c 	ldr	r0, [r8, #12]
  45a484:	e5981004 	ldr	r1, [r8, #4]
  45a488:	e0632002 	rsb	r2, r3, r2
  45a48c:	e0611000 	rsb	r1, r1, r0
  45a490:	e0811182 	add	r1, r1, r2, lsl #3
  45a494:	e1510006 	cmp	r1, r6
  45a498:	9a000011 	bls	45a4e4 <_ZN8SaveGame12LoadAndApplyEPKc+0x538>
  45a49c:	e1a012a6 	lsr	r1, r6, #5
  45a4a0:	e7942005 	ldr	r2, [r4, r5]
  45a4a4:	e206b01f 	and	fp, r6, #31	; 0x1f
  45a4a8:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  45a4ac:	e5922000 	ldr	r2, [r2]
  45a4b0:	e013bb19 	ands	fp, r3, r9, lsl fp
  45a4b4:	e792a106 	ldr	sl, [r2, r6, lsl #2]
  45a4b8:	0a000004 	beq	45a4d0 <_ZN8SaveGame12LoadAndApplyEPKc+0x524>
  45a4bc:	e1a0000a 	mov	r0, sl
  45a4c0:	e2866001 	add	r6, r6, #1	; 0x1
  45a4c4:	eb00c49e 	bl	48b744 <_ZN4Item4lockEv>
  45a4c8:	e5ca909c 	strb	r9, [sl, #156]
  45a4cc:	eaffffe9 	b	45a478 <_ZN8SaveGame12LoadAndApplyEPKc+0x4cc>
  45a4d0:	e1a0000a 	mov	r0, sl
  45a4d4:	e2866001 	add	r6, r6, #1	; 0x1
  45a4d8:	eb00c4af 	bl	48b79c <_ZN4Item6unlockEv>
  45a4dc:	e5cab09c 	strb	fp, [sl, #156]
  45a4e0:	eaffffe4 	b	45a478 <_ZN8SaveGame12LoadAndApplyEPKc+0x4cc>
  45a4e4:	e1a05007 	mov	r5, r7
  45a4e8:	e59d701c 	ldr	r7, [sp, #28]
  45a4ec:	e3a01000 	mov	r1, #0	; 0x0
  45a4f0:	e1a00007 	mov	r0, r7
  45a4f4:	ebffdff1 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45a4f8:	e59dc040 	ldr	ip, [sp, #64]
  45a4fc:	e37c0001 	cmn	ip, #1	; 0x1
  45a500:	0a0000b5 	beq	45a7dc <_ZN8SaveGame12LoadAndApplyEPKc+0x830>
  45a504:	e59f0a88 	ldr	r0, [pc, #2696]	; 45af94 <_ZN8SaveGame12LoadAndApplyEPKc+0xfe8>
  45a508:	e08f0000 	add	r0, pc, r0
  45a50c:	eb12aa7d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45a510:	e3550000 	cmp	r5, #0	; 0x0
  45a514:	0a00003b 	beq	45a608 <_ZN8SaveGame12LoadAndApplyEPKc+0x65c>
  45a518:	e59f0a78 	ldr	r0, [pc, #2680]	; 45af98 <_ZN8SaveGame12LoadAndApplyEPKc+0xfec>
  45a51c:	e08f0000 	add	r0, pc, r0
  45a520:	eb12aa78 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45a524:	e59de03c 	ldr	lr, [sp, #60]
  45a528:	e59d0014 	ldr	r0, [sp, #20]
  45a52c:	e3a02000 	mov	r2, #0	; 0x0
  45a530:	e794300e 	ldr	r3, [r4, lr]
  45a534:	e3500000 	cmp	r0, #0	; 0x0
  45a538:	03a0b001 	moveq	fp, #1	; 0x1
  45a53c:	e5c32000 	strb	r2, [r3]
  45a540:	0a000000 	beq	45a548 <_ZN8SaveGame12LoadAndApplyEPKc+0x59c>
  45a544:	e3a0b000 	mov	fp, #0	; 0x0
  45a548:	e59f3a4c 	ldr	r3, [pc, #2636]	; 45af9c <_ZN8SaveGame12LoadAndApplyEPKc+0xff0>
  45a54c:	e59d0028 	ldr	r0, [sp, #40]
  45a550:	e7943003 	ldr	r3, [r4, r3]
  45a554:	e2833008 	add	r3, r3, #8	; 0x8
  45a558:	e58d30ac 	str	r3, [sp, #172]
  45a55c:	eb03603c 	bl	532654 <_ZN12BufferStreamD1Ev>
  45a560:	eafffea7 	b	45a004 <_ZN8SaveGame12LoadAndApplyEPKc+0x58>
  45a564:	e3042f56 	movw	r2, #20310	; 0x4f56
  45a568:	e3452443 	movt	r2, #21571	; 0x5443
  45a56c:	e1530002 	cmp	r3, r2
  45a570:	0a00002b 	beq	45a624 <_ZN8SaveGame12LoadAndApplyEPKc+0x678>
  45a574:	ca0000e6 	bgt	45a914 <_ZN8SaveGame12LoadAndApplyEPKc+0x968>
  45a578:	e3042f4e 	movw	r2, #20302	; 0x4f4e
  45a57c:	e3452244 	movt	r2, #21060	; 0x5244
  45a580:	e1530002 	cmp	r3, r2
  45a584:	0a00005c 	beq	45a6fc <_ZN8SaveGame12LoadAndApplyEPKc+0x750>
  45a588:	ca00017a 	bgt	45ab78 <_ZN8SaveGame12LoadAndApplyEPKc+0xbcc>
  45a58c:	e3042f53 	movw	r2, #20307	; 0x4f53
  45a590:	e3452050 	movt	r2, #20560	; 0x5050
  45a594:	e1530002 	cmp	r3, r2
  45a598:	0a000205 	beq	45adb4 <_ZN8SaveGame12LoadAndApplyEPKc+0xe08>
  45a59c:	ca0005cc 	bgt	45bcd4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1d28>
  45a5a0:	e304274f 	movw	r2, #18255	; 0x474f
  45a5a4:	e3452045 	movt	r2, #20549	; 0x5045
  45a5a8:	e1530002 	cmp	r3, r2
  45a5ac:	0a000326 	beq	45b24c <_ZN8SaveGame12LoadAndApplyEPKc+0x12a0>
  45a5b0:	e3042944 	movw	r2, #18756	; 0x4944
  45a5b4:	e345204e 	movt	r2, #20558	; 0x504e
  45a5b8:	e1530002 	cmp	r3, r2
  45a5bc:	1a000169 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45a5c0:	e794300a 	ldr	r3, [r4, sl]
  45a5c4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a5c8:	e241100c 	sub	r1, r1, #12	; 0xc
  45a5cc:	e1a00007 	mov	r0, r7
  45a5d0:	e2833008 	add	r3, r3, #8	; 0x8
  45a5d4:	e58d3094 	str	r3, [sp, #148]
  45a5d8:	ebffe009 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a5dc:	e2505000 	subs	r5, r0, #0	; 0x0
  45a5e0:	0a000018 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a5e4:	ebfcdbff 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a5e8:	e3500000 	cmp	r0, #0	; 0x0
  45a5ec:	0a000015 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a5f0:	e59f3a2c 	ldr	r3, [pc, #2604]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45a5f4:	e59d10a0 	ldr	r1, [sp, #160]
  45a5f8:	e7943003 	ldr	r3, [r4, r3]
  45a5fc:	e5930000 	ldr	r0, [r3]
  45a600:	eb049a97 	bl	581064 <_ZN9Character12setNameStrIDEi>
  45a604:	ea00000f 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a608:	e59f0990 	ldr	r0, [pc, #2448]	; 45afa0 <_ZN8SaveGame12LoadAndApplyEPKc+0xff4>
  45a60c:	e08f0000 	add	r0, pc, r0
  45a610:	eb12aa3c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45a614:	e59da03c 	ldr	sl, [sp, #60]
  45a618:	e794300a 	ldr	r3, [r4, sl]
  45a61c:	e5c35000 	strb	r5, [r3]
  45a620:	eaffffc7 	b	45a544 <_ZN8SaveGame12LoadAndApplyEPKc+0x598>
  45a624:	e794300a 	ldr	r3, [r4, sl]
  45a628:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a62c:	e241100c 	sub	r1, r1, #12	; 0xc
  45a630:	e1a00007 	mov	r0, r7
  45a634:	e2833008 	add	r3, r3, #8	; 0x8
  45a638:	e58d3094 	str	r3, [sp, #148]
  45a63c:	ebffdff0 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a640:	e2505000 	subs	r5, r0, #0	; 0x0
  45a644:	1a0000e1 	bne	45a9d0 <_ZN8SaveGame12LoadAndApplyEPKc+0xa24>
  45a648:	e7943006 	ldr	r3, [r4, r6]
  45a64c:	e2833008 	add	r3, r3, #8	; 0x8
  45a650:	e58d3094 	str	r3, [sp, #148]
  45a654:	e3550000 	cmp	r5, #0	; 0x0
  45a658:	1afffedd 	bne	45a1d4 <_ZN8SaveGame12LoadAndApplyEPKc+0x228>
  45a65c:	e58d5014 	str	r5, [sp, #20]
  45a660:	eafffee2 	b	45a1f0 <_ZN8SaveGame12LoadAndApplyEPKc+0x244>
  45a664:	e794300a 	ldr	r3, [r4, sl]
  45a668:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a66c:	e241100c 	sub	r1, r1, #12	; 0xc
  45a670:	e1a00007 	mov	r0, r7
  45a674:	e2833008 	add	r3, r3, #8	; 0x8
  45a678:	e58d3094 	str	r3, [sp, #148]
  45a67c:	ebffdfe0 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a680:	e2505000 	subs	r5, r0, #0	; 0x0
  45a684:	0affffef 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a688:	ebfcdbd6 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a68c:	e3500000 	cmp	r0, #0	; 0x0
  45a690:	0affffec 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a694:	e59f3908 	ldr	r3, [pc, #2312]	; 45afa4 <_ZN8SaveGame12LoadAndApplyEPKc+0xff8>
  45a698:	e59d20a0 	ldr	r2, [sp, #160]
  45a69c:	e7943003 	ldr	r3, [r4, r3]
  45a6a0:	e3520000 	cmp	r2, #0	; 0x0
  45a6a4:	d3a02000 	movle	r2, #0	; 0x0
  45a6a8:	c3a02001 	movgt	r2, #1	; 0x1
  45a6ac:	e5c32000 	strb	r2, [r3]
  45a6b0:	eaffffe4 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a6b4:	eb0019f8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a6b8:	e3a01001 	mov	r1, #1	; 0x1
  45a6bc:	e3e02000 	mvn	r2, #0	; 0x0
  45a6c0:	eb001a1e 	bl	460f40 <_ZN12StoryManager9gameResetEbi>
  45a6c4:	eafffea6 	b	45a164 <_ZN8SaveGame12LoadAndApplyEPKc+0x1b8>
  45a6c8:	e3a0e000 	mov	lr, #0	; 0x0
  45a6cc:	e3a08001 	mov	r8, #1	; 0x1
  45a6d0:	e1a0500e 	mov	r5, lr
  45a6d4:	e3e00000 	mvn	r0, #0	; 0x0
  45a6d8:	e58de014 	str	lr, [sp, #20]
  45a6dc:	e58d0040 	str	r0, [sp, #64]
  45a6e0:	e59f393c 	ldr	r3, [pc, #2364]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45a6e4:	e1a01008 	mov	r1, r8
  45a6e8:	e3a02001 	mov	r2, #1	; 0x1
  45a6ec:	e7943003 	ldr	r3, [r4, r3]
  45a6f0:	e5930000 	ldr	r0, [r3]
  45a6f4:	eb016731 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  45a6f8:	eafffec2 	b	45a208 <_ZN8SaveGame12LoadAndApplyEPKc+0x25c>
  45a6fc:	e794300a 	ldr	r3, [r4, sl]
  45a700:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a704:	e241100c 	sub	r1, r1, #12	; 0xc
  45a708:	e1a00007 	mov	r0, r7
  45a70c:	e2833008 	add	r3, r3, #8	; 0x8
  45a710:	e58d3094 	str	r3, [sp, #148]
  45a714:	ebffdfba 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a718:	e2505000 	subs	r5, r0, #0	; 0x0
  45a71c:	0affffc9 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a720:	eb0019dd 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a724:	e59db0a0 	ldr	fp, [sp, #160]
  45a728:	e5909008 	ldr	r9, [r0, #8]
  45a72c:	e5990030 	ldr	r0, [r9, #48]
  45a730:	e599102c 	ldr	r1, [r9, #44]
  45a734:	ebfc9b7d 	bl	381530 <__aeabi_idiv>
  45a738:	e5993028 	ldr	r3, [r9, #40]
  45a73c:	e1500003 	cmp	r0, r3
  45a740:	15890028 	strne	r0, [r9, #40]
  45a744:	e589b028 	str	fp, [r9, #40]
  45a748:	e1a00009 	mov	r0, r9
  45a74c:	ebfff327 	bl	4573f0 <_ZN4Race6encodeEv>
  45a750:	eaffffbc 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a754:	e59f384c 	ldr	r3, [pc, #2124]	; 45afa8 <_ZN8SaveGame12LoadAndApplyEPKc+0xffc>
  45a758:	e28d1eaf 	add	r1, sp, #2800	; 0xaf0
  45a75c:	e1a00007 	mov	r0, r7
  45a760:	e7943003 	ldr	r3, [r4, r3]
  45a764:	e2833008 	add	r3, r3, #8	; 0x8
  45a768:	e5213a80 	str	r3, [r1, #-2688]!
  45a76c:	ebffdfa4 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a770:	e2505000 	subs	r5, r0, #0	; 0x0
  45a774:	1a0000a0 	bne	45a9fc <_ZN8SaveGame12LoadAndApplyEPKc+0xa50>
  45a778:	e7943006 	ldr	r3, [r4, r6]
  45a77c:	e2833008 	add	r3, r3, #8	; 0x8
  45a780:	e58d3070 	str	r3, [sp, #112]
  45a784:	eaffffb2 	b	45a654 <_ZN8SaveGame12LoadAndApplyEPKc+0x6a8>
  45a788:	e59f3860 	ldr	r3, [pc, #2144]	; 45aff0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1044>
  45a78c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a790:	e241100c 	sub	r1, r1, #12	; 0xc
  45a794:	e1a00007 	mov	r0, r7
  45a798:	e7943003 	ldr	r3, [r4, r3]
  45a79c:	e2833008 	add	r3, r3, #8	; 0x8
  45a7a0:	e58d3094 	str	r3, [sp, #148]
  45a7a4:	ebffdf96 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a7a8:	e2505000 	subs	r5, r0, #0	; 0x0
  45a7ac:	0affffa5 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a7b0:	ebfcdb8c 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a7b4:	e3500000 	cmp	r0, #0	; 0x0
  45a7b8:	0affffa2 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a7bc:	e59f3860 	ldr	r3, [pc, #2144]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45a7c0:	e59d10a4 	ldr	r1, [sp, #164]
  45a7c4:	e7943003 	ldr	r3, [r4, r3]
  45a7c8:	e5930000 	ldr	r0, [r3]
  45a7cc:	eb016b3d 	bl	4b54c8 <_ZN6Player8setArmorEi>
  45a7d0:	eaffff9c 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a7d4:	ebfcd992 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  45a7d8:	eafffe57 	b	45a13c <_ZN8SaveGame12LoadAndApplyEPKc+0x190>
  45a7dc:	e59f07c8 	ldr	r0, [pc, #1992]	; 45afac <_ZN8SaveGame12LoadAndApplyEPKc+0x1000>
  45a7e0:	e08f0000 	add	r0, pc, r0
  45a7e4:	eaffff48 	b	45a50c <_ZN8SaveGame12LoadAndApplyEPKc+0x560>
  45a7e8:	e3042c20 	movw	r2, #19488	; 0x4c20
  45a7ec:	e3442c56 	movt	r2, #19542	; 0x4c56
  45a7f0:	e1530002 	cmp	r3, r2
  45a7f4:	0a000020 	beq	45a87c <_ZN8SaveGame12LoadAndApplyEPKc+0x8d0>
  45a7f8:	da0000cd 	ble	45ab34 <_ZN8SaveGame12LoadAndApplyEPKc+0xb88>
  45a7fc:	e3052452 	movw	r2, #21586	; 0x5452
  45a800:	e3442e49 	movt	r2, #20041	; 0x4e49
  45a804:	e1530002 	cmp	r3, r2
  45a808:	0a0001b8 	beq	45aef0 <_ZN8SaveGame12LoadAndApplyEPKc+0xf44>
  45a80c:	ca000442 	bgt	45b91c <_ZN8SaveGame12LoadAndApplyEPKc+0x1970>
  45a810:	e3042f4e 	movw	r2, #20302	; 0x4f4e
  45a814:	e3442d44 	movt	r2, #19780	; 0x4d44
  45a818:	e1530002 	cmp	r3, r2
  45a81c:	0a00024e 	beq	45b15c <_ZN8SaveGame12LoadAndApplyEPKc+0x11b0>
  45a820:	e304244b 	movw	r2, #17483	; 0x444b
  45a824:	e3442d45 	movt	r2, #19781	; 0x4d45
  45a828:	e1530002 	cmp	r3, r2
  45a82c:	1a0000cd 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45a830:	e794300a 	ldr	r3, [r4, sl]
  45a834:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a838:	e241100c 	sub	r1, r1, #12	; 0xc
  45a83c:	e1a00007 	mov	r0, r7
  45a840:	e2833008 	add	r3, r3, #8	; 0x8
  45a844:	e58d3094 	str	r3, [sp, #148]
  45a848:	ebffdf6d 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a84c:	e2505000 	subs	r5, r0, #0	; 0x0
  45a850:	0affff7c 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a854:	ebfcdb63 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a858:	e3500000 	cmp	r0, #0	; 0x0
  45a85c:	0affff79 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a860:	e59f37bc 	ldr	r3, [pc, #1980]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45a864:	e59d10a0 	ldr	r1, [sp, #160]
  45a868:	e7943003 	ldr	r3, [r4, r3]
  45a86c:	e5933000 	ldr	r3, [r3]
  45a870:	e5930b54 	ldr	r0, [r3, #2900]
  45a874:	eb00b160 	bl	486dfc <_ZN14ConsumableItem9setAmountEi>
  45a878:	eaffff72 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a87c:	e794300a 	ldr	r3, [r4, sl]
  45a880:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a884:	e241100c 	sub	r1, r1, #12	; 0xc
  45a888:	e1a00007 	mov	r0, r7
  45a88c:	e2833008 	add	r3, r3, #8	; 0x8
  45a890:	e58d3094 	str	r3, [sp, #148]
  45a894:	ebffdf5a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a898:	e2505000 	subs	r5, r0, #0	; 0x0
  45a89c:	0affff69 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a8a0:	e59f377c 	ldr	r3, [pc, #1916]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45a8a4:	e3a02001 	mov	r2, #1	; 0x1
  45a8a8:	e59d10a0 	ldr	r1, [sp, #160]
  45a8ac:	e7943003 	ldr	r3, [r4, r3]
  45a8b0:	e5930000 	ldr	r0, [r3]
  45a8b4:	eb01741c 	bl	4b792c <_ZN6Player8setLevelEib>
  45a8b8:	e59d30a0 	ldr	r3, [sp, #160]
  45a8bc:	e3530000 	cmp	r3, #0	; 0x0
  45a8c0:	ba000102 	blt	45acd0 <_ZN8SaveGame12LoadAndApplyEPKc+0xd24>
  45a8c4:	eb001974 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a8c8:	eb002545 	bl	463de4 <_ZNK12StoryManager17LockAllSafeHousesEv>
  45a8cc:	eb001972 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a8d0:	eb002452 	bl	463a20 <_ZN12StoryManager15LockAllShopItemEv>
  45a8d4:	e59d30a0 	ldr	r3, [sp, #160]
  45a8d8:	e3530000 	cmp	r3, #0	; 0x0
  45a8dc:	baffff59 	blt	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a8e0:	e3a09000 	mov	r9, #0	; 0x0
  45a8e4:	eb00196c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a8e8:	e1a01009 	mov	r1, r9
  45a8ec:	e3a02000 	mov	r2, #0	; 0x0
  45a8f0:	eb002386 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  45a8f4:	eb001968 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a8f8:	e1a01009 	mov	r1, r9
  45a8fc:	eb00245f 	bl	463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>
  45a900:	e59d30a0 	ldr	r3, [sp, #160]
  45a904:	e2899001 	add	r9, r9, #1	; 0x1
  45a908:	e1530009 	cmp	r3, r9
  45a90c:	aafffff4 	bge	45a8e4 <_ZN8SaveGame12LoadAndApplyEPKc+0x938>
  45a910:	eaffff4c 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a914:	e3042550 	movw	r2, #17744	; 0x4550
  45a918:	e3452457 	movt	r2, #21591	; 0x5457
  45a91c:	e1530002 	cmp	r3, r2
  45a920:	0a00001a 	beq	45a990 <_ZN8SaveGame12LoadAndApplyEPKc+0x9e4>
  45a924:	da0000b7 	ble	45ac08 <_ZN8SaveGame12LoadAndApplyEPKc+0xc5c>
  45a928:	e305204e 	movw	r2, #20558	; 0x504e
  45a92c:	e3452745 	movt	r2, #22341	; 0x5745
  45a930:	e1530002 	cmp	r3, r2
  45a934:	0a0000e8 	beq	45acdc <_ZN8SaveGame12LoadAndApplyEPKc+0xd30>
  45a938:	ca000491 	bgt	45bb84 <_ZN8SaveGame12LoadAndApplyEPKc+0x1bd8>
  45a93c:	e3042850 	movw	r2, #18512	; 0x4850
  45a940:	e3452553 	movt	r2, #21843	; 0x5553
  45a944:	e1530002 	cmp	r3, r2
  45a948:	0a00010e 	beq	45ad88 <_ZN8SaveGame12LoadAndApplyEPKc+0xddc>
  45a94c:	e3052645 	movw	r2, #22085	; 0x5645
  45a950:	e3452741 	movt	r2, #22337	; 0x5741
  45a954:	e1530002 	cmp	r3, r2
  45a958:	1a000082 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45a95c:	e794300a 	ldr	r3, [r4, sl]
  45a960:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a964:	e241100c 	sub	r1, r1, #12	; 0xc
  45a968:	e1a00007 	mov	r0, r7
  45a96c:	e2833008 	add	r3, r3, #8	; 0x8
  45a970:	e58d3094 	str	r3, [sp, #148]
  45a974:	ebffdf22 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a978:	e2505000 	subs	r5, r0, #0	; 0x0
  45a97c:	0affff31 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a980:	eb001945 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45a984:	e59d10a0 	ldr	r1, [sp, #160]
  45a988:	eb001ebc 	bl	462480 <_ZN12StoryManager20setBestWavesSurvivedEi>
  45a98c:	eaffff2d 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a990:	e794300a 	ldr	r3, [r4, sl]
  45a994:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45a998:	e241100c 	sub	r1, r1, #12	; 0xc
  45a99c:	e1a00007 	mov	r0, r7
  45a9a0:	e2833008 	add	r3, r3, #8	; 0x8
  45a9a4:	e58d3094 	str	r3, [sp, #148]
  45a9a8:	ebffdf15 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45a9ac:	e2505000 	subs	r5, r0, #0	; 0x0
  45a9b0:	0affff24 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a9b4:	ebfcdb0b 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a9b8:	e3500000 	cmp	r0, #0	; 0x0
  45a9bc:	159f35ec 	ldrne	r3, [pc, #1516]	; 45afb0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1004>
  45a9c0:	13a02001 	movne	r2, #1	; 0x1
  45a9c4:	17943003 	ldrne	r3, [r4, r3]
  45a9c8:	15c32000 	strbne	r2, [r3]
  45a9cc:	eaffff1d 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a9d0:	ebfcdb04 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45a9d4:	e3500000 	cmp	r0, #0	; 0x0
  45a9d8:	0affff1a 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a9dc:	e59f35d0 	ldr	r3, [pc, #1488]	; 45afb4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1008>
  45a9e0:	e59d20a0 	ldr	r2, [sp, #160]
  45a9e4:	e7943003 	ldr	r3, [r4, r3]
  45a9e8:	e3520000 	cmp	r2, #0	; 0x0
  45a9ec:	d3a02000 	movle	r2, #0	; 0x0
  45a9f0:	c3a02001 	movgt	r2, #1	; 0x1
  45a9f4:	e5c32000 	strb	r2, [r3]
  45a9f8:	eaffff12 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45a9fc:	ebfcdaf9 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45aa00:	e3500000 	cmp	r0, #0	; 0x0
  45aa04:	0affff5b 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45aa08:	e28d2c01 	add	r2, sp, #256	; 0x100
  45aa0c:	e58d2048 	str	r2, [sp, #72]
  45aa10:	e59f2604 	ldr	r2, [pc, #1540]	; 45b01c <_ZN8SaveGame12LoadAndApplyEPKc+0x1070>
  45aa14:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  45aa18:	e59f1604 	ldr	r1, [pc, #1540]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45aa1c:	e3403001 	movt	r3, #1	; 0x1
  45aa20:	e28d90e0 	add	r9, sp, #224	; 0xe0
  45aa24:	e7942002 	ldr	r2, [r4, r2]
  45aa28:	e249e008 	sub	lr, r9, #8	; 0x8
  45aa2c:	e794b001 	ldr	fp, [r4, r1]
  45aa30:	e249c004 	sub	ip, r9, #4	; 0x4
  45aa34:	e58de068 	str	lr, [sp, #104]
  45aa38:	e5922000 	ldr	r2, [r2]
  45aa3c:	e58dc064 	str	ip, [sp, #100]
  45aa40:	e59b0000 	ldr	r0, [fp]
  45aa44:	e7923003 	ldr	r3, [r2, r3]
  45aa48:	e58d3044 	str	r3, [sp, #68]
  45aa4c:	eb0171fa 	bl	4b723c <_ZNK6Player10getCustomsEv>
  45aa50:	e59d107c 	ldr	r1, [sp, #124]
  45aa54:	e1a03000 	mov	r3, r0
  45aa58:	e59d0044 	ldr	r0, [sp, #68]
  45aa5c:	e58d300c 	str	r3, [sp, #12]
  45aa60:	eb0326b8 	bl	524548 <_ZNK13StringManager9getStringEi>
  45aa64:	e1a01000 	mov	r1, r0
  45aa68:	e59d001c 	ldr	r0, [sp, #28]
  45aa6c:	e2402008 	sub	r2, r0, #8	; 0x8
  45aa70:	e1a00009 	mov	r0, r9
  45aa74:	ebfe6973 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45aa78:	e59d300c 	ldr	r3, [sp, #12]
  45aa7c:	e1a01009 	mov	r1, r9
  45aa80:	e1a00003 	mov	r0, r3
  45aa84:	ebffeb73 	bl	455858 <_ZN13PlayerCustoms5EquipERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45aa88:	e59d2048 	ldr	r2, [sp, #72]
  45aa8c:	e59d00e0 	ldr	r0, [sp, #224]
  45aa90:	e2421004 	sub	r1, r2, #4	; 0x4
  45aa94:	e240000c 	sub	r0, r0, #12	; 0xc
  45aa98:	ebfea970 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45aa9c:	e59b0000 	ldr	r0, [fp]
  45aaa0:	eb0171e5 	bl	4b723c <_ZNK6Player10getCustomsEv>
  45aaa4:	e59d1080 	ldr	r1, [sp, #128]
  45aaa8:	e1a09000 	mov	r9, r0
  45aaac:	e59d0044 	ldr	r0, [sp, #68]
  45aab0:	eb0326a4 	bl	524548 <_ZNK13StringManager9getStringEi>
  45aab4:	e59d301c 	ldr	r3, [sp, #28]
  45aab8:	e243200c 	sub	r2, r3, #12	; 0xc
  45aabc:	e1a01000 	mov	r1, r0
  45aac0:	e59d0064 	ldr	r0, [sp, #100]
  45aac4:	ebfe695f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45aac8:	e1a00009 	mov	r0, r9
  45aacc:	e59d1064 	ldr	r1, [sp, #100]
  45aad0:	ebffeb60 	bl	455858 <_ZN13PlayerCustoms5EquipERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45aad4:	e59dc048 	ldr	ip, [sp, #72]
  45aad8:	e59d00dc 	ldr	r0, [sp, #220]
  45aadc:	e24c1008 	sub	r1, ip, #8	; 0x8
  45aae0:	e240000c 	sub	r0, r0, #12	; 0xc
  45aae4:	ebfea95d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45aae8:	e59b0000 	ldr	r0, [fp]
  45aaec:	eb0171d2 	bl	4b723c <_ZNK6Player10getCustomsEv>
  45aaf0:	e59d1084 	ldr	r1, [sp, #132]
  45aaf4:	e1a09000 	mov	r9, r0
  45aaf8:	e59d0044 	ldr	r0, [sp, #68]
  45aafc:	eb032691 	bl	524548 <_ZNK13StringManager9getStringEi>
  45ab00:	e28d2e11 	add	r2, sp, #272	; 0x110
  45ab04:	e1a01000 	mov	r1, r0
  45ab08:	e59d0068 	ldr	r0, [sp, #104]
  45ab0c:	ebfe694d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45ab10:	e1a00009 	mov	r0, r9
  45ab14:	e59d1068 	ldr	r1, [sp, #104]
  45ab18:	ebffeb4e 	bl	455858 <_ZN13PlayerCustoms5EquipERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45ab1c:	e59de048 	ldr	lr, [sp, #72]
  45ab20:	e59d00d8 	ldr	r0, [sp, #216]
  45ab24:	e24e100c 	sub	r1, lr, #12	; 0xc
  45ab28:	e240000c 	sub	r0, r0, #12	; 0xc
  45ab2c:	ebfea94b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45ab30:	eaffff10 	b	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ab34:	e3042152 	movw	r2, #16722	; 0x4152
  45ab38:	e3442543 	movt	r2, #17731	; 0x4543
  45ab3c:	e1530002 	cmp	r3, r2
  45ab40:	0a000170 	beq	45b108 <_ZN8SaveGame12LoadAndApplyEPKc+0x115c>
  45ab44:	ca0003b6 	bgt	45ba24 <_ZN8SaveGame12LoadAndApplyEPKc+0x1a78>
  45ab48:	e3042d42 	movw	r2, #19778	; 0x4d42
  45ab4c:	e3442353 	movt	r2, #17235	; 0x4353
  45ab50:	e1530002 	cmp	r3, r2
  45ab54:	0a000155 	beq	45b0b0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1104>
  45ab58:	e3052620 	movw	r2, #22048	; 0x5620
  45ab5c:	e3442446 	movt	r2, #17478	; 0x4446
  45ab60:	e1530002 	cmp	r3, r2
  45ab64:	0a000132 	beq	45b034 <_ZN8SaveGame12LoadAndApplyEPKc+0x1088>
  45ab68:	e3a0c000 	mov	ip, #0	; 0x0
  45ab6c:	e58dc014 	str	ip, [sp, #20]
  45ab70:	e1a0500c 	mov	r5, ip
  45ab74:	eafffd9d 	b	45a1f0 <_ZN8SaveGame12LoadAndApplyEPKc+0x244>
  45ab78:	e304244e 	movw	r2, #17486	; 0x444e
  45ab7c:	e345234d 	movt	r2, #21325	; 0x534d
  45ab80:	e1530002 	cmp	r3, r2
  45ab84:	0a0000c7 	beq	45aea8 <_ZN8SaveGame12LoadAndApplyEPKc+0xefc>
  45ab88:	ca000313 	bgt	45b7dc <_ZN8SaveGame12LoadAndApplyEPKc+0x1830>
  45ab8c:	e3052645 	movw	r2, #22085	; 0x5645
  45ab90:	e3452245 	movt	r2, #21061	; 0x5245
  45ab94:	e1530002 	cmp	r3, r2
  45ab98:	0a0001e3 	beq	45b32c <_ZN8SaveGame12LoadAndApplyEPKc+0x1380>
  45ab9c:	e3042950 	movw	r2, #18768	; 0x4950
  45aba0:	e345234b 	movt	r2, #21323	; 0x534b
  45aba4:	e1530002 	cmp	r3, r2
  45aba8:	1affffee 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45abac:	e794300a 	ldr	r3, [r4, sl]
  45abb0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45abb4:	e241100c 	sub	r1, r1, #12	; 0xc
  45abb8:	e1a00007 	mov	r0, r7
  45abbc:	e2833008 	add	r3, r3, #8	; 0x8
  45abc0:	e58d3094 	str	r3, [sp, #148]
  45abc4:	ebffde8e 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45abc8:	e2505000 	subs	r5, r0, #0	; 0x0
  45abcc:	0afffe9d 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45abd0:	eb0018b1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45abd4:	e59db0a0 	ldr	fp, [sp, #160]
  45abd8:	e5909004 	ldr	r9, [r0, #4]
  45abdc:	e1a00009 	mov	r0, r9
  45abe0:	ebfcd771 	bl	3909ac <_ZN7Mission6decodeEv>
  45abe4:	e5993038 	ldr	r3, [r9, #56]
  45abe8:	e1a00009 	mov	r0, r9
  45abec:	e08b3003 	add	r3, fp, r3
  45abf0:	e5893038 	str	r3, [r9, #56]
  45abf4:	e3530063 	cmp	r3, #99	; 0x63
  45abf8:	c3a03063 	movgt	r3, #99	; 0x63
  45abfc:	c5893038 	strgt	r3, [r9, #56]
  45ac00:	ebffeb1c 	bl	455878 <_ZN7Mission6encodeEv>
  45ac04:	eafffe8f 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45ac08:	e3042f54 	movw	r2, #20308	; 0x4f54
  45ac0c:	e345244d 	movt	r2, #21581	; 0x544d
  45ac10:	e1530002 	cmp	r3, r2
  45ac14:	0a0001f3 	beq	45b3e8 <_ZN8SaveGame12LoadAndApplyEPKc+0x143c>
  45ac18:	ca0002ab 	bgt	45b6cc <_ZN8SaveGame12LoadAndApplyEPKc+0x1720>
  45ac1c:	e304254c 	movw	r2, #17740	; 0x454c
  45ac20:	e3452448 	movt	r2, #21576	; 0x5448
  45ac24:	e1530002 	cmp	r3, r2
  45ac28:	0a000202 	beq	45b438 <_ZN8SaveGame12LoadAndApplyEPKc+0x148c>
  45ac2c:	e3042d45 	movw	r2, #19781	; 0x4d45
  45ac30:	e3452449 	movt	r2, #21577	; 0x5449
  45ac34:	e1530002 	cmp	r3, r2
  45ac38:	1affffca 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45ac3c:	e794300a 	ldr	r3, [r4, sl]
  45ac40:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45ac44:	e241100c 	sub	r1, r1, #12	; 0xc
  45ac48:	e1a00007 	mov	r0, r7
  45ac4c:	e2833008 	add	r3, r3, #8	; 0x8
  45ac50:	e58d3094 	str	r3, [sp, #148]
  45ac54:	ebffde6a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45ac58:	e1a05000 	mov	r5, r0
  45ac5c:	eafffe79 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45ac60:	e3052348 	movw	r2, #21320	; 0x5348
  45ac64:	e3442341 	movt	r2, #17217	; 0x4341
  45ac68:	e1530002 	cmp	r3, r2
  45ac6c:	0a0001cb 	beq	45b3a0 <_ZN8SaveGame12LoadAndApplyEPKc+0x13f4>
  45ac70:	ca000252 	bgt	45b5c0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1614>
  45ac74:	e3042f4c 	movw	r2, #20300	; 0x4f4c
  45ac78:	e3442243 	movt	r2, #16963	; 0x4243
  45ac7c:	e1530002 	cmp	r3, r2
  45ac80:	0a0001b7 	beq	45b364 <_ZN8SaveGame12LoadAndApplyEPKc+0x13b8>
  45ac84:	e304234f 	movw	r2, #17231	; 0x434f
  45ac88:	e3442341 	movt	r2, #17217	; 0x4341
  45ac8c:	e1530002 	cmp	r3, r2
  45ac90:	1affffb4 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45ac94:	e794300a 	ldr	r3, [r4, sl]
  45ac98:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45ac9c:	e241100c 	sub	r1, r1, #12	; 0xc
  45aca0:	e1a00007 	mov	r0, r7
  45aca4:	e2833008 	add	r3, r3, #8	; 0x8
  45aca8:	e58d3094 	str	r3, [sp, #148]
  45acac:	ebffde54 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45acb0:	e2505000 	subs	r5, r0, #0	; 0x0
  45acb4:	0afffe63 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45acb8:	e59d1034 	ldr	r1, [sp, #52]
  45acbc:	e7940001 	ldr	r0, [r4, r1]
  45acc0:	e59d10a0 	ldr	r1, [sp, #160]
  45acc4:	e2011001 	and	r1, r1, #1	; 0x1
  45acc8:	eb00c70b 	bl	48c8fc <_ZNSt6vectorIb13GameAllocatorIbEE9push_backEb>
  45accc:	eafffe5d 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45acd0:	eb001871 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45acd4:	eb0019ff 	bl	4614d8 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv>
  45acd8:	eafffe5a 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45acdc:	e59f32d4 	ldr	r3, [pc, #724]	; 45afb8 <_ZN8SaveGame12LoadAndApplyEPKc+0x100c>
  45ace0:	e28d1eaf 	add	r1, sp, #2800	; 0xaf0
  45ace4:	e1a00007 	mov	r0, r7
  45ace8:	e7943003 	ldr	r3, [r4, r3]
  45acec:	e2833008 	add	r3, r3, #8	; 0x8
  45acf0:	e5213a80 	str	r3, [r1, #-2688]!
  45acf4:	ebffde42 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45acf8:	e2505000 	subs	r5, r0, #0	; 0x0
  45acfc:	0afffe9d 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ad00:	ebfcda38 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45ad04:	e3500000 	cmp	r0, #0	; 0x0
  45ad08:	0afffe9a 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ad0c:	e59fb310 	ldr	fp, [pc, #784]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45ad10:	e59d1050 	ldr	r1, [sp, #80]
  45ad14:	e794300b 	ldr	r3, [r4, fp]
  45ad18:	e3510001 	cmp	r1, #1	; 0x1
  45ad1c:	e5933000 	ldr	r3, [r3]
  45ad20:	e5939700 	ldr	r9, [r3, #1792]
  45ad24:	0a000221 	beq	45b5b0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1604>
  45ad28:	ebfcd83d 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  45ad2c:	e59d107c 	ldr	r1, [sp, #124]
  45ad30:	e1a02009 	mov	r2, r9
  45ad34:	ebffcc06 	bl	44dd54 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos>
  45ad38:	e58d007c 	str	r0, [sp, #124]
  45ad3c:	e3700001 	cmn	r0, #1	; 0x1
  45ad40:	0afffe8c 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ad44:	e1a01000 	mov	r1, r0
  45ad48:	e1a02009 	mov	r2, r9
  45ad4c:	e59d004c 	ldr	r0, [sp, #76]
  45ad50:	ebffc4c4 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  45ad54:	e59d3088 	ldr	r3, [sp, #136]
  45ad58:	e580309c 	str	r3, [r0, #156]
  45ad5c:	e59d1084 	ldr	r1, [sp, #132]
  45ad60:	ebffbc17 	bl	449dc4 <_ZN6Weapon11setClipSizeEi>
  45ad64:	e5dd208c 	ldrb	r2, [sp, #140]
  45ad68:	e6af2072 	sxtb	r2, r2
  45ad6c:	e3520000 	cmp	r2, #0	; 0x0
  45ad70:	1afffe80 	bne	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ad74:	e794300b 	ldr	r3, [r4, fp]
  45ad78:	e59d107c 	ldr	r1, [sp, #124]
  45ad7c:	e5930000 	ldr	r0, [r3]
  45ad80:	eb01658e 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  45ad84:	eafffe7b 	b	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ad88:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45ad8c:	e241900c 	sub	r9, r1, #12	; 0xc
  45ad90:	e1a00009 	mov	r0, r9
  45ad94:	ebffdd03 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45ad98:	e1a00007 	mov	r0, r7
  45ad9c:	e1a01009 	mov	r1, r9
  45ada0:	ebffde17 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45ada4:	e1a05000 	mov	r5, r0
  45ada8:	e1a00009 	mov	r0, r9
  45adac:	ebffdd27 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45adb0:	eafffe27 	b	45a654 <_ZN8SaveGame12LoadAndApplyEPKc+0x6a8>
  45adb4:	e59f3200 	ldr	r3, [pc, #512]	; 45afbc <_ZN8SaveGame12LoadAndApplyEPKc+0x1010>
  45adb8:	e28d1eaf 	add	r1, sp, #2800	; 0xaf0
  45adbc:	e1a00007 	mov	r0, r7
  45adc0:	e7943003 	ldr	r3, [r4, r3]
  45adc4:	e2833008 	add	r3, r3, #8	; 0x8
  45adc8:	e5213a80 	str	r3, [r1, #-2688]!
  45adcc:	ebffde0c 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45add0:	e2505000 	subs	r5, r0, #0	; 0x0
  45add4:	0afffe67 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45add8:	ebfcda02 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45addc:	e3500000 	cmp	r0, #0	; 0x0
  45ade0:	0afffe64 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45ade4:	eddd6a1f 	flds	s13, [sp, #124]
  45ade8:	ed9f6a63 	flds	s12, [pc, #396]
  45adec:	eef46ac6 	fcmpes	s13, s12
  45adf0:	ed9d7a20 	flds	s14, [sp, #128]
  45adf4:	eddd7a21 	flds	s15, [sp, #132]
  45adf8:	eef1fa10 	fmstat
  45adfc:	cef06a46 	fcpysgt	s13, s12
  45ae00:	ca000003 	bgt	45ae14 <_ZN8SaveGame12LoadAndApplyEPKc+0xe68>
  45ae04:	ed9f6a5d 	flds	s12, [pc, #372]
  45ae08:	eef46a46 	fcmps	s13, s12
  45ae0c:	eef1fa10 	fmstat
  45ae10:	4ef06a46 	fcpysmi	s13, s12
  45ae14:	ed9f6a58 	flds	s12, [pc, #352]
  45ae18:	eeb47ac6 	fcmpes	s14, s12
  45ae1c:	eef1fa10 	fmstat
  45ae20:	ceb07a46 	fcpysgt	s14, s12
  45ae24:	ca000003 	bgt	45ae38 <_ZN8SaveGame12LoadAndApplyEPKc+0xe8c>
  45ae28:	ed9f6a54 	flds	s12, [pc, #336]
  45ae2c:	eeb47a46 	fcmps	s14, s12
  45ae30:	eef1fa10 	fmstat
  45ae34:	4eb07a46 	fcpysmi	s14, s12
  45ae38:	ed9f6a4f 	flds	s12, [pc, #316]
  45ae3c:	eef47ac6 	fcmpes	s15, s12
  45ae40:	eef1fa10 	fmstat
  45ae44:	cef07a46 	fcpysgt	s15, s12
  45ae48:	ca000003 	bgt	45ae5c <_ZN8SaveGame12LoadAndApplyEPKc+0xeb0>
  45ae4c:	ed9f6a4b 	flds	s12, [pc, #300]
  45ae50:	eef47a46 	fcmps	s15, s12
  45ae54:	eef1fa10 	fmstat
  45ae58:	4ef07a46 	fcpysmi	s15, s12
  45ae5c:	e59f31c0 	ldr	r3, [pc, #448]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45ae60:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45ae64:	edcd6a25 	fsts	s13, [sp, #148]
  45ae68:	ed8d7a26 	fsts	s14, [sp, #152]
  45ae6c:	edcd7a27 	fsts	s15, [sp, #156]
  45ae70:	e241100c 	sub	r1, r1, #12	; 0xc
  45ae74:	e7949003 	ldr	r9, [r4, r3]
  45ae78:	e5993000 	ldr	r3, [r9]
  45ae7c:	e1a00003 	mov	r0, r3
  45ae80:	e5933000 	ldr	r3, [r3]
  45ae84:	e1a0e00f 	mov	lr, pc
  45ae88:	e593f07c 	ldr	pc, [r3, #124]
  45ae8c:	e5990000 	ldr	r0, [r9]
  45ae90:	e3001182 	movw	r1, #386	; 0x182
  45ae94:	e3a02001 	mov	r2, #1	; 0x1
  45ae98:	eb0166c0 	bl	4b49a0 <_ZN6Player7RespawnEib>
  45ae9c:	e5990000 	ldr	r0, [r9]
  45aea0:	eb0178ba 	bl	4b9190 <_ZN6Player9miniResetEv>
  45aea4:	eafffe33 	b	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45aea8:	e794300a 	ldr	r3, [r4, sl]
  45aeac:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45aeb0:	e241100c 	sub	r1, r1, #12	; 0xc
  45aeb4:	e1a00007 	mov	r0, r7
  45aeb8:	e2833008 	add	r3, r3, #8	; 0x8
  45aebc:	e58d3094 	str	r3, [sp, #148]
  45aec0:	ebffddcf 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45aec4:	e2505000 	subs	r5, r0, #0	; 0x0
  45aec8:	0afffdde 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45aecc:	eb0017f2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45aed0:	e59db0a0 	ldr	fp, [sp, #160]
  45aed4:	e5909004 	ldr	r9, [r0, #4]
  45aed8:	e1a00009 	mov	r0, r9
  45aedc:	ebfcd6b2 	bl	3909ac <_ZN7Mission6decodeEv>
  45aee0:	e589b034 	str	fp, [r9, #52]
  45aee4:	e1a00009 	mov	r0, r9
  45aee8:	ebffea62 	bl	455878 <_ZN7Mission6encodeEv>
  45aeec:	eafffdd5 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45aef0:	e794300a 	ldr	r3, [r4, sl]
  45aef4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45aef8:	e241100c 	sub	r1, r1, #12	; 0xc
  45aefc:	e1a00007 	mov	r0, r7
  45af00:	e2833008 	add	r3, r3, #8	; 0x8
  45af04:	e58d3094 	str	r3, [sp, #148]
  45af08:	ebffddbd 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45af0c:	e2505000 	subs	r5, r0, #0	; 0x0
  45af10:	0afffdcc 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45af14:	ebfcd9b3 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45af18:	e3500000 	cmp	r0, #0	; 0x0
  45af1c:	0afffdc9 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45af20:	e59f30fc 	ldr	r3, [pc, #252]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45af24:	e59db0a0 	ldr	fp, [sp, #160]
  45af28:	e7943003 	ldr	r3, [r4, r3]
  45af2c:	e5939000 	ldr	r9, [r3]
  45af30:	e1a00009 	mov	r0, r9
  45af34:	eb016926 	bl	4b53d4 <_ZN6Player6decodeEv>
  45af38:	e589bb3c 	str	fp, [r9, #2876]
  45af3c:	e1a00009 	mov	r0, r9
  45af40:	eb016900 	bl	4b5348 <_ZN6Player6encodeEv>
  45af44:	eafffdbf 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45af48:	00a2b4e4 	.word	0x00a2b4e4
  45af4c:	00004038 	.word	0x00004038
  45af50:	00004440 	.word	0x00004440
  45af54:	000031f0 	.word	0x000031f0
  45af58:	00002920 	.word	0x00002920
  45af5c:	00002208 	.word	0x00002208
  45af60:	00002770 	.word	0x00002770
  45af64:	008dd7a8 	.word	0x008dd7a8
  45af68:	00003e40 	.word	0x00003e40
  45af6c:	008d3554 	.word	0x008d3554
  45af70:	008d3564 	.word	0x008d3564
  45af74:	008d353c 	.word	0x008d353c
  45af78:	008d3540 	.word	0x008d3540
  45af7c:	48435000 	.word	0x48435000
  45af80:	c8435000 	.word	0xc8435000
  45af84:	00001480 	.word	0x00001480
  45af88:	000045dc 	.word	0x000045dc
  45af8c:	00003130 	.word	0x00003130
  45af90:	000005a4 	.word	0x000005a4
  45af94:	00919fdc 	.word	0x00919fdc
  45af98:	008dd350 	.word	0x008dd350
  45af9c:	00003058 	.word	0x00003058
  45afa0:	008dd258 	.word	0x008dd258
  45afa4:	000042a4 	.word	0x000042a4
  45afa8:	00002c28 	.word	0x00002c28
  45afac:	008dd13c 	.word	0x008dd13c
  45afb0:	000038b0 	.word	0x000038b0
  45afb4:	00002d44 	.word	0x00002d44
  45afb8:	00000638 	.word	0x00000638
  45afbc:	00004b3c 	.word	0x00004b3c
  45afc0:	00002328 	.word	0x00002328
  45afc4:	008dc6d4 	.word	0x008dc6d4
  45afc8:	00003600 	.word	0x00003600
  45afcc:	0000216c 	.word	0x0000216c
  45afd0:	0000421c 	.word	0x0000421c
  45afd4:	00001d1c 	.word	0x00001d1c
  45afd8:	0000086c 	.word	0x0000086c
  45afdc:	00004aa0 	.word	0x00004aa0
  45afe0:	000049c0 	.word	0x000049c0
  45afe4:	00002348 	.word	0x00002348
  45afe8:	00002100 	.word	0x00002100
  45afec:	00002c14 	.word	0x00002c14
  45aff0:	00004aa8 	.word	0x00004aa8
  45aff4:	000048f4 	.word	0x000048f4
  45aff8:	00002504 	.word	0x00002504
  45affc:	00000968 	.word	0x00000968
  45b000:	00003dfc 	.word	0x00003dfc
  45b004:	000009d8 	.word	0x000009d8
  45b008:	00004b34 	.word	0x00004b34
  45b00c:	0000294c 	.word	0x0000294c
  45b010:	00002cac 	.word	0x00002cac
  45b014:	00001670 	.word	0x00001670
  45b018:	00001bcc 	.word	0x00001bcc
  45b01c:	000047e0 	.word	0x000047e0
  45b020:	00002424 	.word	0x00002424
  45b024:	00003748 	.word	0x00003748
  45b028:	0000448c 	.word	0x0000448c
  45b02c:	00002f78 	.word	0x00002f78
  45b030:	000040f0 	.word	0x000040f0
  45b034:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b038:	e241900c 	sub	r9, r1, #12	; 0xc
  45b03c:	e1a00009 	mov	r0, r9
  45b040:	ebffdc58 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45b044:	e1a01009 	mov	r1, r9
  45b048:	e1a00007 	mov	r0, r7
  45b04c:	ebffdd6c 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b050:	e59db0a0 	ldr	fp, [sp, #160]
  45b054:	e1a05000 	mov	r5, r0
  45b058:	eb1f54f6 	bl	c30438 <_ZN4glot15GetDeviceHDIDFVEv>
  45b05c:	e3550000 	cmp	r5, #0	; 0x0
  45b060:	e1a01000 	mov	r1, r0
  45b064:	0affff4f 	beq	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b068:	e1a0000b 	mov	r0, fp
  45b06c:	ebfc58a2 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  45b070:	e250b000 	subs	fp, r0, #0	; 0x0
  45b074:	1affff4b 	bne	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b078:	eb0004d3 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  45b07c:	e1a01000 	mov	r1, r0
  45b080:	e1a00007 	mov	r0, r7
  45b084:	eb000554 	bl	45c5dc <_ZN8SaveGame10DeleteFileEPKc>
  45b088:	ebfcd65f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  45b08c:	e3041007 	movw	r1, #16391	; 0x4007
  45b090:	e5900010 	ldr	r0, [r0, #16]
  45b094:	eb059435 	bl	5c0170 <_ZN14MainMenuLayout9showAlertEi>
  45b098:	e1a00009 	mov	r0, r9
  45b09c:	ebffdc6b 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45b0a0:	e7943006 	ldr	r3, [r4, r6]
  45b0a4:	e2833008 	add	r3, r3, #8	; 0x8
  45b0a8:	e58d30bc 	str	r3, [sp, #188]
  45b0ac:	eafffd25 	b	45a548 <_ZN8SaveGame12LoadAndApplyEPKc+0x59c>
  45b0b0:	e794300a 	ldr	r3, [r4, sl]
  45b0b4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b0b8:	e241100c 	sub	r1, r1, #12	; 0xc
  45b0bc:	e1a00007 	mov	r0, r7
  45b0c0:	e2833008 	add	r3, r3, #8	; 0x8
  45b0c4:	e58d3094 	str	r3, [sp, #148]
  45b0c8:	ebffdd4d 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b0cc:	e2505000 	subs	r5, r0, #0	; 0x0
  45b0d0:	0afffd5c 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b0d4:	ebfcd943 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b0d8:	e3500000 	cmp	r0, #0	; 0x0
  45b0dc:	0afffd59 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b0e0:	e51f30c4 	ldr	r3, [pc, #-196]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45b0e4:	e59d10a0 	ldr	r1, [sp, #160]
  45b0e8:	e7943003 	ldr	r3, [r4, r3]
  45b0ec:	e6ff2071 	uxth	r2, r1
  45b0f0:	e1a01821 	lsr	r1, r1, #16
  45b0f4:	e5933000 	ldr	r3, [r3]
  45b0f8:	e0833102 	add	r3, r3, r2, lsl #2
  45b0fc:	e5930b54 	ldr	r0, [r3, #2900]
  45b100:	eb00af3d 	bl	486dfc <_ZN14ConsumableItem9setAmountEi>
  45b104:	eafffd4f 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b108:	e794300a 	ldr	r3, [r4, sl]
  45b10c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b110:	e241100c 	sub	r1, r1, #12	; 0xc
  45b114:	e1a00007 	mov	r0, r7
  45b118:	e2833008 	add	r3, r3, #8	; 0x8
  45b11c:	e58d3094 	str	r3, [sp, #148]
  45b120:	ebffdd37 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b124:	e2505000 	subs	r5, r0, #0	; 0x0
  45b128:	0afffd46 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b12c:	e51f2118 	ldr	r2, [pc, #-280]	; 45b01c <_ZN8SaveGame12LoadAndApplyEPKc+0x1070>
  45b130:	e3073aec 	movw	r3, #31468	; 0x7aec
  45b134:	e3403001 	movt	r3, #1	; 0x1
  45b138:	e59d10a0 	ldr	r1, [sp, #160]
  45b13c:	e7940002 	ldr	r0, [r4, r2]
  45b140:	e51f2124 	ldr	r2, [pc, #-292]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45b144:	e5900000 	ldr	r0, [r0]
  45b148:	e7942002 	ldr	r2, [r4, r2]
  45b14c:	e7900003 	ldr	r0, [r0, r3]
  45b150:	e5922000 	ldr	r2, [r2]
  45b154:	ebfe3568 	bl	3e86fc <_ZN15ShopItemManager3BuyEiP6Player>
  45b158:	eafffd3a 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b15c:	e794300a 	ldr	r3, [r4, sl]
  45b160:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b164:	e241100c 	sub	r1, r1, #12	; 0xc
  45b168:	e1a00007 	mov	r0, r7
  45b16c:	e2833008 	add	r3, r3, #8	; 0x8
  45b170:	e58d3094 	str	r3, [sp, #148]
  45b174:	ebffdd22 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b178:	e2505000 	subs	r5, r0, #0	; 0x0
  45b17c:	0afffd31 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b180:	eb001745 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45b184:	e59db0a0 	ldr	fp, [sp, #160]
  45b188:	e5909004 	ldr	r9, [r0, #4]
  45b18c:	e1a00009 	mov	r0, r9
  45b190:	ebfcd605 	bl	3909ac <_ZN7Mission6decodeEv>
  45b194:	e589b02c 	str	fp, [r9, #44]
  45b198:	e1a00009 	mov	r0, r9
  45b19c:	ebffe9b5 	bl	455878 <_ZN7Mission6encodeEv>
  45b1a0:	eafffd28 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b1a4:	e51f31ec 	ldr	r3, [pc, #-492]	; 45afc0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1014>
  45b1a8:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b1ac:	e241100c 	sub	r1, r1, #12	; 0xc
  45b1b0:	e1a00007 	mov	r0, r7
  45b1b4:	e7943003 	ldr	r3, [r4, r3]
  45b1b8:	e2833008 	add	r3, r3, #8	; 0x8
  45b1bc:	e58d3094 	str	r3, [sp, #148]
  45b1c0:	ebffdd0f 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b1c4:	e2505000 	subs	r5, r0, #0	; 0x0
  45b1c8:	0afffd1e 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b1cc:	ebfcd905 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b1d0:	e3500000 	cmp	r0, #0	; 0x0
  45b1d4:	0afffd1b 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b1d8:	e51f31bc 	ldr	r3, [pc, #-444]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45b1dc:	e59d004c 	ldr	r0, [sp, #76]
  45b1e0:	e59d10a0 	ldr	r1, [sp, #160]
  45b1e4:	e7943003 	ldr	r3, [r4, r3]
  45b1e8:	e59d20a8 	ldr	r2, [sp, #168]
  45b1ec:	e5933000 	ldr	r3, [r3]
  45b1f0:	e5933700 	ldr	r3, [r3, #1792]
  45b1f4:	ebffc1e8 	bl	44b99c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  45b1f8:	eafffd12 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b1fc:	e794300a 	ldr	r3, [r4, sl]
  45b200:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b204:	e241100c 	sub	r1, r1, #12	; 0xc
  45b208:	e1a00007 	mov	r0, r7
  45b20c:	e2833008 	add	r3, r3, #8	; 0x8
  45b210:	e58d3094 	str	r3, [sp, #148]
  45b214:	ebffdcfa 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b218:	e2505000 	subs	r5, r0, #0	; 0x0
  45b21c:	0afffd09 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b220:	e59de0a0 	ldr	lr, [sp, #160]
  45b224:	e51f0268 	ldr	r0, [pc, #-616]	; 45afc4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1018>
  45b228:	e7e7285e 	ubfx	r2, lr, #16, #8
  45b22c:	e7e7345e 	ubfx	r3, lr, #8, #8
  45b230:	e08f0000 	add	r0, pc, r0
  45b234:	e1a01c2e 	lsr	r1, lr, #24
  45b238:	e6efc07e 	uxtb	ip, lr
  45b23c:	e58de040 	str	lr, [sp, #64]
  45b240:	e58dc000 	str	ip, [sp]
  45b244:	eb12a72f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45b248:	eafffcfe 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b24c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b250:	e241900c 	sub	r9, r1, #12	; 0xc
  45b254:	e1a00009 	mov	r0, r9
  45b258:	ebffdbd2 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45b25c:	e1a00007 	mov	r0, r7
  45b260:	e1a01009 	mov	r1, r9
  45b264:	ebffdce6 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b268:	e2505000 	subs	r5, r0, #0	; 0x0
  45b26c:	0afffecd 	beq	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b270:	e51f32b0 	ldr	r3, [pc, #-688]	; 45afc8 <_ZN8SaveGame12LoadAndApplyEPKc+0x101c>
  45b274:	e3a01000 	mov	r1, #0	; 0x0
  45b278:	e59dc0a0 	ldr	ip, [sp, #160]
  45b27c:	e58d3048 	str	r3, [sp, #72]
  45b280:	e7943003 	ldr	r3, [r4, r3]
  45b284:	e58dc044 	str	ip, [sp, #68]
  45b288:	e1a00003 	mov	r0, r3
  45b28c:	e58d300c 	str	r3, [sp, #12]
  45b290:	eb060a92 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45b294:	e59d300c 	ldr	r3, [sp, #12]
  45b298:	e250b000 	subs	fp, r0, #0	; 0x0
  45b29c:	158d5064 	strne	r5, [sp, #100]
  45b2a0:	158d4068 	strne	r4, [sp, #104]
  45b2a4:	1a000003 	bne	45b2b8 <_ZN8SaveGame12LoadAndApplyEPKc+0x130c>
  45b2a8:	ea00031a 	b	45bf18 <_ZN8SaveGame12LoadAndApplyEPKc+0x1f6c>
  45b2ac:	e59bb014 	ldr	fp, [fp, #20]
  45b2b0:	e35b0000 	cmp	fp, #0	; 0x0
  45b2b4:	0a000073 	beq	45b488 <_ZN8SaveGame12LoadAndApplyEPKc+0x14dc>
  45b2b8:	e59b304c 	ldr	r3, [fp, #76]
  45b2bc:	e3a05000 	mov	r5, #0	; 0x0
  45b2c0:	e3a04008 	mov	r4, #8	; 0x8
  45b2c4:	e1c301d8 	ldrd	r0, [r3, #24]
  45b2c8:	e0002004 	and	r2, r0, r4
  45b2cc:	e0013005 	and	r3, r1, r5
  45b2d0:	e1925003 	orrs	r5, r2, r3
  45b2d4:	0afffff4 	beq	45b2ac <_ZN8SaveGame12LoadAndApplyEPKc+0x1300>
  45b2d8:	e59b0030 	ldr	r0, [fp, #48]
  45b2dc:	e59d1044 	ldr	r1, [sp, #68]
  45b2e0:	ebfc55d4 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  45b2e4:	e3500000 	cmp	r0, #0	; 0x0
  45b2e8:	1affffef 	bne	45b2ac <_ZN8SaveGame12LoadAndApplyEPKc+0x1300>
  45b2ec:	e1a0000b 	mov	r0, fp
  45b2f0:	e3a01001 	mov	r1, #1	; 0x1
  45b2f4:	e59b3000 	ldr	r3, [fp]
  45b2f8:	e59d4068 	ldr	r4, [sp, #104]
  45b2fc:	e59d5064 	ldr	r5, [sp, #100]
  45b300:	e1a0e00f 	mov	lr, pc
  45b304:	e593f140 	ldr	pc, [r3, #320]
  45b308:	e59de048 	ldr	lr, [sp, #72]
  45b30c:	e3a01001 	mov	r1, #1	; 0x1
  45b310:	e794000e 	ldr	r0, [r4, lr]
  45b314:	eb060a71 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45b318:	e59dc048 	ldr	ip, [sp, #72]
  45b31c:	e3a01002 	mov	r1, #2	; 0x2
  45b320:	e794000c 	ldr	r0, [r4, ip]
  45b324:	eb060a6d 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45b328:	eafffe9e 	b	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b32c:	e51f3368 	ldr	r3, [pc, #-872]	; 45afcc <_ZN8SaveGame12LoadAndApplyEPKc+0x1020>
  45b330:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b334:	e241100c 	sub	r1, r1, #12	; 0xc
  45b338:	e1a00007 	mov	r0, r7
  45b33c:	e7943003 	ldr	r3, [r4, r3]
  45b340:	e2833008 	add	r3, r3, #8	; 0x8
  45b344:	e58d3094 	str	r3, [sp, #148]
  45b348:	ebffdcad 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b34c:	e2505000 	subs	r5, r0, #0	; 0x0
  45b350:	151f3388 	ldrne	r3, [pc, #-904]	; 45afd0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1024>
  45b354:	15dd20a0 	ldrbne	r2, [sp, #160]
  45b358:	17943003 	ldrne	r3, [r4, r3]
  45b35c:	15c32000 	strbne	r2, [r3]
  45b360:	eafffcb8 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b364:	e794300a 	ldr	r3, [r4, sl]
  45b368:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b36c:	e241100c 	sub	r1, r1, #12	; 0xc
  45b370:	e1a00007 	mov	r0, r7
  45b374:	e2833008 	add	r3, r3, #8	; 0x8
  45b378:	e58d3094 	str	r3, [sp, #148]
  45b37c:	ebffdca0 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b380:	e2505000 	subs	r5, r0, #0	; 0x0
  45b384:	0afffcaf 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b388:	e59dc038 	ldr	ip, [sp, #56]
  45b38c:	e59d10a0 	ldr	r1, [sp, #160]
  45b390:	e794000c 	ldr	r0, [r4, ip]
  45b394:	e2011001 	and	r1, r1, #1	; 0x1
  45b398:	eb00c557 	bl	48c8fc <_ZNSt6vectorIb13GameAllocatorIbEE9push_backEb>
  45b39c:	eafffca9 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b3a0:	e794300a 	ldr	r3, [r4, sl]
  45b3a4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b3a8:	e241100c 	sub	r1, r1, #12	; 0xc
  45b3ac:	e1a00007 	mov	r0, r7
  45b3b0:	e2833008 	add	r3, r3, #8	; 0x8
  45b3b4:	e58d3094 	str	r3, [sp, #148]
  45b3b8:	ebffdc91 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b3bc:	e2505000 	subs	r5, r0, #0	; 0x0
  45b3c0:	0afffca0 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b3c4:	ebfcd887 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b3c8:	e3500000 	cmp	r0, #0	; 0x0
  45b3cc:	0afffc9d 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b3d0:	e51f33b4 	ldr	r3, [pc, #-948]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45b3d4:	e59d10a0 	ldr	r1, [sp, #160]
  45b3d8:	e7943003 	ldr	r3, [r4, r3]
  45b3dc:	e5930000 	ldr	r0, [r3]
  45b3e0:	eb016760 	bl	4b5168 <_ZN6Player7setCashEi>
  45b3e4:	eafffc97 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b3e8:	e794300a 	ldr	r3, [r4, sl]
  45b3ec:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b3f0:	e241100c 	sub	r1, r1, #12	; 0xc
  45b3f4:	e1a00007 	mov	r0, r7
  45b3f8:	e2833008 	add	r3, r3, #8	; 0x8
  45b3fc:	e58d3094 	str	r3, [sp, #148]
  45b400:	ebffdc7f 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b404:	e2505000 	subs	r5, r0, #0	; 0x0
  45b408:	0afffc8e 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b40c:	ebfcd875 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b410:	e3500000 	cmp	r0, #0	; 0x0
  45b414:	0afffc8b 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b418:	e51f344c 	ldr	r3, [pc, #-1100]	; 45afd4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1028>
  45b41c:	e59d20a0 	ldr	r2, [sp, #160]
  45b420:	e7943003 	ldr	r3, [r4, r3]
  45b424:	e3520000 	cmp	r2, #0	; 0x0
  45b428:	d3a02000 	movle	r2, #0	; 0x0
  45b42c:	c3a02001 	movgt	r2, #1	; 0x1
  45b430:	e5c32000 	strb	r2, [r3]
  45b434:	eafffc83 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b438:	e794300a 	ldr	r3, [r4, sl]
  45b43c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b440:	e241100c 	sub	r1, r1, #12	; 0xc
  45b444:	e1a00007 	mov	r0, r7
  45b448:	e2833008 	add	r3, r3, #8	; 0x8
  45b44c:	e58d3094 	str	r3, [sp, #148]
  45b450:	ebffdc6b 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b454:	e2505000 	subs	r5, r0, #0	; 0x0
  45b458:	0afffc7a 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b45c:	ebfcd861 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b460:	e3500000 	cmp	r0, #0	; 0x0
  45b464:	0afffc77 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b468:	e51f3498 	ldr	r3, [pc, #-1176]	; 45afd8 <_ZN8SaveGame12LoadAndApplyEPKc+0x102c>
  45b46c:	e59d20a0 	ldr	r2, [sp, #160]
  45b470:	e7943003 	ldr	r3, [r4, r3]
  45b474:	e3520000 	cmp	r2, #0	; 0x0
  45b478:	d3a02000 	movle	r2, #0	; 0x0
  45b47c:	c3a02001 	movgt	r2, #1	; 0x1
  45b480:	e5c32000 	strb	r2, [r3]
  45b484:	eafffc6f 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b488:	e59d4068 	ldr	r4, [sp, #104]
  45b48c:	e3a01001 	mov	r1, #1	; 0x1
  45b490:	e59d2048 	ldr	r2, [sp, #72]
  45b494:	e59d5064 	ldr	r5, [sp, #100]
  45b498:	e7940002 	ldr	r0, [r4, r2]
  45b49c:	eb060a0f 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45b4a0:	e1a0b000 	mov	fp, r0
  45b4a4:	e35b0000 	cmp	fp, #0	; 0x0
  45b4a8:	158d5064 	strne	r5, [sp, #100]
  45b4ac:	158d4068 	strne	r4, [sp, #104]
  45b4b0:	1a000003 	bne	45b4c4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1518>
  45b4b4:	ea000019 	b	45b520 <_ZN8SaveGame12LoadAndApplyEPKc+0x1574>
  45b4b8:	e59bb014 	ldr	fp, [fp, #20]
  45b4bc:	e35b0000 	cmp	fp, #0	; 0x0
  45b4c0:	0a000014 	beq	45b518 <_ZN8SaveGame12LoadAndApplyEPKc+0x156c>
  45b4c4:	e59b304c 	ldr	r3, [fp, #76]
  45b4c8:	e3a05000 	mov	r5, #0	; 0x0
  45b4cc:	e3a04008 	mov	r4, #8	; 0x8
  45b4d0:	e1c301d8 	ldrd	r0, [r3, #24]
  45b4d4:	e0002004 	and	r2, r0, r4
  45b4d8:	e0013005 	and	r3, r1, r5
  45b4dc:	e1925003 	orrs	r5, r2, r3
  45b4e0:	0afffff4 	beq	45b4b8 <_ZN8SaveGame12LoadAndApplyEPKc+0x150c>
  45b4e4:	e59b0030 	ldr	r0, [fp, #48]
  45b4e8:	e59d1044 	ldr	r1, [sp, #68]
  45b4ec:	ebfc5551 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  45b4f0:	e3500000 	cmp	r0, #0	; 0x0
  45b4f4:	1affffef 	bne	45b4b8 <_ZN8SaveGame12LoadAndApplyEPKc+0x150c>
  45b4f8:	e1a0000b 	mov	r0, fp
  45b4fc:	e59b3000 	ldr	r3, [fp]
  45b500:	e3a01001 	mov	r1, #1	; 0x1
  45b504:	e59d5064 	ldr	r5, [sp, #100]
  45b508:	e59d4068 	ldr	r4, [sp, #104]
  45b50c:	e1a0e00f 	mov	lr, pc
  45b510:	e593f140 	ldr	pc, [r3, #320]
  45b514:	eaffff7f 	b	45b318 <_ZN8SaveGame12LoadAndApplyEPKc+0x136c>
  45b518:	e59d5064 	ldr	r5, [sp, #100]
  45b51c:	e59d4068 	ldr	r4, [sp, #104]
  45b520:	e59dc048 	ldr	ip, [sp, #72]
  45b524:	e3a01002 	mov	r1, #2	; 0x2
  45b528:	e794000c 	ldr	r0, [r4, ip]
  45b52c:	eb0609eb 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45b530:	e250b000 	subs	fp, r0, #0	; 0x0
  45b534:	158d5048 	strne	r5, [sp, #72]
  45b538:	158d4064 	strne	r4, [sp, #100]
  45b53c:	1a000003 	bne	45b550 <_ZN8SaveGame12LoadAndApplyEPKc+0x15a4>
  45b540:	eafffe18 	b	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b544:	e59bb014 	ldr	fp, [fp, #20]
  45b548:	e35b0000 	cmp	fp, #0	; 0x0
  45b54c:	0a000014 	beq	45b5a4 <_ZN8SaveGame12LoadAndApplyEPKc+0x15f8>
  45b550:	e59b304c 	ldr	r3, [fp, #76]
  45b554:	e3a05000 	mov	r5, #0	; 0x0
  45b558:	e3a04008 	mov	r4, #8	; 0x8
  45b55c:	e1c301d8 	ldrd	r0, [r3, #24]
  45b560:	e0002004 	and	r2, r0, r4
  45b564:	e0013005 	and	r3, r1, r5
  45b568:	e1925003 	orrs	r5, r2, r3
  45b56c:	0afffff4 	beq	45b544 <_ZN8SaveGame12LoadAndApplyEPKc+0x1598>
  45b570:	e59b0030 	ldr	r0, [fp, #48]
  45b574:	e59d1044 	ldr	r1, [sp, #68]
  45b578:	ebfc552e 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  45b57c:	e3500000 	cmp	r0, #0	; 0x0
  45b580:	1affffef 	bne	45b544 <_ZN8SaveGame12LoadAndApplyEPKc+0x1598>
  45b584:	e1a0000b 	mov	r0, fp
  45b588:	e59b3000 	ldr	r3, [fp]
  45b58c:	e3a01001 	mov	r1, #1	; 0x1
  45b590:	e59d5048 	ldr	r5, [sp, #72]
  45b594:	e59d4064 	ldr	r4, [sp, #100]
  45b598:	e1a0e00f 	mov	lr, pc
  45b59c:	e593f140 	ldr	pc, [r3, #320]
  45b5a0:	eafffe00 	b	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b5a4:	e59d5048 	ldr	r5, [sp, #72]
  45b5a8:	e59d4064 	ldr	r4, [sp, #100]
  45b5ac:	eafffdfd 	b	45ada8 <_ZN8SaveGame12LoadAndApplyEPKc+0xdfc>
  45b5b0:	e59d007c 	ldr	r0, [sp, #124]
  45b5b4:	eb0006db 	bl	45d128 <_Z36translateWeaponTypeFromGoldToUpdate1i>
  45b5b8:	e58d007c 	str	r0, [sp, #124]
  45b5bc:	eafffdde 	b	45ad3c <_ZN8SaveGame12LoadAndApplyEPKc+0xd90>
  45b5c0:	e3042f4c 	movw	r2, #20300	; 0x4f4c
  45b5c4:	e3442343 	movt	r2, #17219	; 0x4343
  45b5c8:	e1530002 	cmp	r3, r2
  45b5cc:	0a00001b 	beq	45b640 <_ZN8SaveGame12LoadAndApplyEPKc+0x1694>
  45b5d0:	e3042945 	movw	r2, #18757	; 0x4945
  45b5d4:	e3442344 	movt	r2, #17220	; 0x4344
  45b5d8:	e1530002 	cmp	r3, r2
  45b5dc:	0a000026 	beq	45b67c <_ZN8SaveGame12LoadAndApplyEPKc+0x16d0>
  45b5e0:	e3052553 	movw	r2, #21843	; 0x5553
  45b5e4:	e3442342 	movt	r2, #17218	; 0x4342
  45b5e8:	e1530002 	cmp	r3, r2
  45b5ec:	1afffd5d 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45b5f0:	e794300a 	ldr	r3, [r4, sl]
  45b5f4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b5f8:	e241100c 	sub	r1, r1, #12	; 0xc
  45b5fc:	e1a00007 	mov	r0, r7
  45b600:	e2833008 	add	r3, r3, #8	; 0x8
  45b604:	e58d3094 	str	r3, [sp, #148]
  45b608:	ebffdbfd 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b60c:	e2505000 	subs	r5, r0, #0	; 0x0
  45b610:	0afffc0c 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b614:	ebfcd7f3 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b618:	e3500000 	cmp	r0, #0	; 0x0
  45b61c:	0afffc09 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b620:	e51f364c 	ldr	r3, [pc, #-1612]	; 45afdc <_ZN8SaveGame12LoadAndApplyEPKc+0x1030>
  45b624:	e59d20a0 	ldr	r2, [sp, #160]
  45b628:	e7943003 	ldr	r3, [r4, r3]
  45b62c:	e3520000 	cmp	r2, #0	; 0x0
  45b630:	d3a02000 	movle	r2, #0	; 0x0
  45b634:	c3a02001 	movgt	r2, #1	; 0x1
  45b638:	e5c32000 	strb	r2, [r3]
  45b63c:	eafffc01 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b640:	e794300a 	ldr	r3, [r4, sl]
  45b644:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b648:	e241100c 	sub	r1, r1, #12	; 0xc
  45b64c:	e1a00007 	mov	r0, r7
  45b650:	e2833008 	add	r3, r3, #8	; 0x8
  45b654:	e58d3094 	str	r3, [sp, #148]
  45b658:	ebffdbe9 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b65c:	e2505000 	subs	r5, r0, #0	; 0x0
  45b660:	0afffbf8 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b664:	e59de030 	ldr	lr, [sp, #48]
  45b668:	e59d10a0 	ldr	r1, [sp, #160]
  45b66c:	e794000e 	ldr	r0, [r4, lr]
  45b670:	e2011001 	and	r1, r1, #1	; 0x1
  45b674:	eb00c4a0 	bl	48c8fc <_ZNSt6vectorIb13GameAllocatorIbEE9push_backEb>
  45b678:	eafffbf2 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b67c:	e794300a 	ldr	r3, [r4, sl]
  45b680:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b684:	e241100c 	sub	r1, r1, #12	; 0xc
  45b688:	e1a00007 	mov	r0, r7
  45b68c:	e2833008 	add	r3, r3, #8	; 0x8
  45b690:	e58d3094 	str	r3, [sp, #148]
  45b694:	ebffdbda 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b698:	e2505000 	subs	r5, r0, #0	; 0x0
  45b69c:	0afffbe9 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b6a0:	ebfcd7d0 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b6a4:	e3500000 	cmp	r0, #0	; 0x0
  45b6a8:	0afffbe6 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b6ac:	e51f36d4 	ldr	r3, [pc, #-1748]	; 45afe0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1034>
  45b6b0:	e59d20a0 	ldr	r2, [sp, #160]
  45b6b4:	e7943003 	ldr	r3, [r4, r3]
  45b6b8:	e3520000 	cmp	r2, #0	; 0x0
  45b6bc:	d3a02000 	movle	r2, #0	; 0x0
  45b6c0:	c3a02001 	movgt	r2, #1	; 0x1
  45b6c4:	e5c32000 	strb	r2, [r3]
  45b6c8:	eafffbde 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b6cc:	e3042e49 	movw	r2, #20041	; 0x4e49
  45b6d0:	e3452453 	movt	r2, #21587	; 0x5453
  45b6d4:	e1530002 	cmp	r3, r2
  45b6d8:	0a000017 	beq	45b73c <_ZN8SaveGame12LoadAndApplyEPKc+0x1790>
  45b6dc:	e304214e 	movw	r2, #16718	; 0x414e
  45b6e0:	e3452457 	movt	r2, #21591	; 0x5457
  45b6e4:	e1530002 	cmp	r3, r2
  45b6e8:	0a000027 	beq	45b78c <_ZN8SaveGame12LoadAndApplyEPKc+0x17e0>
  45b6ec:	e3042156 	movw	r2, #16726	; 0x4156
  45b6f0:	e3452453 	movt	r2, #21587	; 0x5453
  45b6f4:	e1530002 	cmp	r3, r2
  45b6f8:	1afffd1a 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45b6fc:	e794300a 	ldr	r3, [r4, sl]
  45b700:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b704:	e241100c 	sub	r1, r1, #12	; 0xc
  45b708:	e1a00007 	mov	r0, r7
  45b70c:	e2833008 	add	r3, r3, #8	; 0x8
  45b710:	e58d3094 	str	r3, [sp, #148]
  45b714:	ebffdbba 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b718:	e2505000 	subs	r5, r0, #0	; 0x0
  45b71c:	0afffbc9 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b720:	ebfcd7b0 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b724:	e3500000 	cmp	r0, #0	; 0x0
  45b728:	151f374c 	ldrne	r3, [pc, #-1868]	; 45afe4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1038>
  45b72c:	13a02001 	movne	r2, #1	; 0x1
  45b730:	17943003 	ldrne	r3, [r4, r3]
  45b734:	15c32000 	strbne	r2, [r3]
  45b738:	eafffbc2 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b73c:	e794300a 	ldr	r3, [r4, sl]
  45b740:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b744:	e241100c 	sub	r1, r1, #12	; 0xc
  45b748:	e1a00007 	mov	r0, r7
  45b74c:	e2833008 	add	r3, r3, #8	; 0x8
  45b750:	e58d3094 	str	r3, [sp, #148]
  45b754:	ebffdbaa 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b758:	e2505000 	subs	r5, r0, #0	; 0x0
  45b75c:	0afffbb9 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b760:	ebfcd7a0 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b764:	e3500000 	cmp	r0, #0	; 0x0
  45b768:	0afffbb6 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b76c:	e51f378c 	ldr	r3, [pc, #-1932]	; 45afe8 <_ZN8SaveGame12LoadAndApplyEPKc+0x103c>
  45b770:	e59d20a0 	ldr	r2, [sp, #160]
  45b774:	e7943003 	ldr	r3, [r4, r3]
  45b778:	e3520000 	cmp	r2, #0	; 0x0
  45b77c:	d3a02000 	movle	r2, #0	; 0x0
  45b780:	c3a02001 	movgt	r2, #1	; 0x1
  45b784:	e5c32000 	strb	r2, [r3]
  45b788:	eafffbae 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b78c:	e794300a 	ldr	r3, [r4, sl]
  45b790:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b794:	e241100c 	sub	r1, r1, #12	; 0xc
  45b798:	e1a00007 	mov	r0, r7
  45b79c:	e2833008 	add	r3, r3, #8	; 0x8
  45b7a0:	e58d3094 	str	r3, [sp, #148]
  45b7a4:	ebffdb96 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b7a8:	e2505000 	subs	r5, r0, #0	; 0x0
  45b7ac:	0afffba5 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b7b0:	ebfcd78c 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b7b4:	e3500000 	cmp	r0, #0	; 0x0
  45b7b8:	0afffba2 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b7bc:	e51f37d8 	ldr	r3, [pc, #-2008]	; 45afec <_ZN8SaveGame12LoadAndApplyEPKc+0x1040>
  45b7c0:	e59d20a0 	ldr	r2, [sp, #160]
  45b7c4:	e7943003 	ldr	r3, [r4, r3]
  45b7c8:	e3520000 	cmp	r2, #0	; 0x0
  45b7cc:	d3a02000 	movle	r2, #0	; 0x0
  45b7d0:	c3a02001 	movgt	r2, #1	; 0x1
  45b7d4:	e5c32000 	strb	r2, [r3]
  45b7d8:	eafffb9a 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b7dc:	e304214d 	movw	r2, #16717	; 0x414d
  45b7e0:	e3452443 	movt	r2, #21571	; 0x5443
  45b7e4:	e1530002 	cmp	r3, r2
  45b7e8:	0a000023 	beq	45b87c <_ZN8SaveGame12LoadAndApplyEPKc+0x18d0>
  45b7ec:	e3042f4e 	movw	r2, #20302	; 0x4f4e
  45b7f0:	e3452443 	movt	r2, #21571	; 0x5443
  45b7f4:	e1530002 	cmp	r3, r2
  45b7f8:	0a000033 	beq	45b8cc <_ZN8SaveGame12LoadAndApplyEPKc+0x1920>
  45b7fc:	e3042154 	movw	r2, #16724	; 0x4154
  45b800:	e3452354 	movt	r2, #21332	; 0x5354
  45b804:	e1530002 	cmp	r3, r2
  45b808:	1afffcd6 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45b80c:	e51f3824 	ldr	r3, [pc, #-2084]	; 45aff0 <_ZN8SaveGame12LoadAndApplyEPKc+0x1044>
  45b810:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b814:	e241100c 	sub	r1, r1, #12	; 0xc
  45b818:	e1a00007 	mov	r0, r7
  45b81c:	e7943003 	ldr	r3, [r4, r3]
  45b820:	e2833008 	add	r3, r3, #8	; 0x8
  45b824:	e58d3094 	str	r3, [sp, #148]
  45b828:	ebffdb75 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b82c:	e2505000 	subs	r5, r0, #0	; 0x0
  45b830:	0afffb84 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b834:	e51f3848 	ldr	r3, [pc, #-2120]	; 45aff4 <_ZN8SaveGame12LoadAndApplyEPKc+0x1048>
  45b838:	e59d00a0 	ldr	r0, [sp, #160]
  45b83c:	e7943003 	ldr	r3, [r4, r3]
  45b840:	e5933000 	ldr	r3, [r3]
  45b844:	e1500003 	cmp	r0, r3
  45b848:	aafffb7e 	bge	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b84c:	e51f385c 	ldr	r3, [pc, #-2140]	; 45aff8 <_ZN8SaveGame12LoadAndApplyEPKc+0x104c>
  45b850:	e0800180 	add	r0, r0, r0, lsl #3
  45b854:	e59d10a4 	ldr	r1, [sp, #164]
  45b858:	e7943003 	ldr	r3, [r4, r3]
  45b85c:	e5933000 	ldr	r3, [r3]
  45b860:	e0830100 	add	r0, r3, r0, lsl #2
  45b864:	eb000860 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  45b868:	e51f385c 	ldr	r3, [pc, #-2140]	; 45b014 <_ZN8SaveGame12LoadAndApplyEPKc+0x1068>
  45b86c:	e59d10a0 	ldr	r1, [sp, #160]
  45b870:	e7940003 	ldr	r0, [r4, r3]
  45b874:	eb000ce7 	bl	45ec18 <_ZN18AchievementManager10updateStatEi>
  45b878:	eafffb72 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b87c:	e794300a 	ldr	r3, [r4, sl]
  45b880:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b884:	e241100c 	sub	r1, r1, #12	; 0xc
  45b888:	e1a00007 	mov	r0, r7
  45b88c:	e2833008 	add	r3, r3, #8	; 0x8
  45b890:	e58d3094 	str	r3, [sp, #148]
  45b894:	ebffdb5a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b898:	e2505000 	subs	r5, r0, #0	; 0x0
  45b89c:	0afffb69 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b8a0:	ebfcd750 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b8a4:	e3500000 	cmp	r0, #0	; 0x0
  45b8a8:	0afffb66 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b8ac:	e51f38b8 	ldr	r3, [pc, #-2232]	; 45affc <_ZN8SaveGame12LoadAndApplyEPKc+0x1050>
  45b8b0:	e59d20a0 	ldr	r2, [sp, #160]
  45b8b4:	e7943003 	ldr	r3, [r4, r3]
  45b8b8:	e3520000 	cmp	r2, #0	; 0x0
  45b8bc:	d3a02000 	movle	r2, #0	; 0x0
  45b8c0:	c3a02001 	movgt	r2, #1	; 0x1
  45b8c4:	e5c32000 	strb	r2, [r3]
  45b8c8:	eafffb5e 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b8cc:	e794300a 	ldr	r3, [r4, sl]
  45b8d0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b8d4:	e241100c 	sub	r1, r1, #12	; 0xc
  45b8d8:	e1a00007 	mov	r0, r7
  45b8dc:	e2833008 	add	r3, r3, #8	; 0x8
  45b8e0:	e58d3094 	str	r3, [sp, #148]
  45b8e4:	ebffdb46 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b8e8:	e2505000 	subs	r5, r0, #0	; 0x0
  45b8ec:	0afffb55 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b8f0:	ebfcd73c 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45b8f4:	e3500000 	cmp	r0, #0	; 0x0
  45b8f8:	0afffb52 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b8fc:	e51f3904 	ldr	r3, [pc, #-2308]	; 45b000 <_ZN8SaveGame12LoadAndApplyEPKc+0x1054>
  45b900:	e59d20a0 	ldr	r2, [sp, #160]
  45b904:	e7943003 	ldr	r3, [r4, r3]
  45b908:	e3520000 	cmp	r2, #0	; 0x0
  45b90c:	d3a02000 	movle	r2, #0	; 0x0
  45b910:	c3a02001 	movgt	r2, #1	; 0x1
  45b914:	e5c32000 	strb	r2, [r3]
  45b918:	eafffb4a 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b91c:	e3042f4c 	movw	r2, #20300	; 0x4f4c
  45b920:	e3452043 	movt	r2, #20547	; 0x5043
  45b924:	e1530002 	cmp	r3, r2
  45b928:	0a00001b 	beq	45b99c <_ZN8SaveGame12LoadAndApplyEPKc+0x19f0>
  45b92c:	e3042f4e 	movw	r2, #20302	; 0x4f4e
  45b930:	e3452043 	movt	r2, #20547	; 0x5043
  45b934:	e1530002 	cmp	r3, r2
  45b938:	0a000026 	beq	45b9d8 <_ZN8SaveGame12LoadAndApplyEPKc+0x1a2c>
  45b93c:	e3042c54 	movw	r2, #19540	; 0x4c54
  45b940:	e3442f43 	movt	r2, #20291	; 0x4f43
  45b944:	e1530002 	cmp	r3, r2
  45b948:	1afffc86 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45b94c:	e794300a 	ldr	r3, [r4, sl]
  45b950:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b954:	e241100c 	sub	r1, r1, #12	; 0xc
  45b958:	e1a00007 	mov	r0, r7
  45b95c:	e2833008 	add	r3, r3, #8	; 0x8
  45b960:	e58d3094 	str	r3, [sp, #148]
  45b964:	ebffdb26 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b968:	e2505000 	subs	r5, r0, #0	; 0x0
  45b96c:	0afffb35 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b970:	e51f295c 	ldr	r2, [pc, #-2396]	; 45b01c <_ZN8SaveGame12LoadAndApplyEPKc+0x1070>
  45b974:	e3073aec 	movw	r3, #31468	; 0x7aec
  45b978:	e3403001 	movt	r3, #1	; 0x1
  45b97c:	e59d10a0 	ldr	r1, [sp, #160]
  45b980:	e7942002 	ldr	r2, [r4, r2]
  45b984:	e5922000 	ldr	r2, [r2]
  45b988:	e7920003 	ldr	r0, [r2, r3]
  45b98c:	ebfe3263 	bl	3e8320 <_ZN15ShopItemManager13getCustomItemEi>
  45b990:	e3a03001 	mov	r3, #1	; 0x1
  45b994:	e5c03010 	strb	r3, [r0, #16]
  45b998:	eafffb2a 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b99c:	e794300a 	ldr	r3, [r4, sl]
  45b9a0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b9a4:	e241100c 	sub	r1, r1, #12	; 0xc
  45b9a8:	e1a00007 	mov	r0, r7
  45b9ac:	e2833008 	add	r3, r3, #8	; 0x8
  45b9b0:	e58d3094 	str	r3, [sp, #148]
  45b9b4:	ebffdb12 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b9b8:	e2505000 	subs	r5, r0, #0	; 0x0
  45b9bc:	0afffb21 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b9c0:	e59d202c 	ldr	r2, [sp, #44]
  45b9c4:	e59d10a0 	ldr	r1, [sp, #160]
  45b9c8:	e7940002 	ldr	r0, [r4, r2]
  45b9cc:	e2011001 	and	r1, r1, #1	; 0x1
  45b9d0:	eb00c3c9 	bl	48c8fc <_ZNSt6vectorIb13GameAllocatorIbEE9push_backEb>
  45b9d4:	eafffb1b 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b9d8:	e794300a 	ldr	r3, [r4, sl]
  45b9dc:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45b9e0:	e241100c 	sub	r1, r1, #12	; 0xc
  45b9e4:	e1a00007 	mov	r0, r7
  45b9e8:	e2833008 	add	r3, r3, #8	; 0x8
  45b9ec:	e58d3094 	str	r3, [sp, #148]
  45b9f0:	ebffdb03 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45b9f4:	e2505000 	subs	r5, r0, #0	; 0x0
  45b9f8:	0afffb12 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45b9fc:	ebfcd6f9 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45ba00:	e3500000 	cmp	r0, #0	; 0x0
  45ba04:	0afffb0f 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45ba08:	e51f39ec 	ldr	r3, [pc, #-2540]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45ba0c:	e3a02000 	mov	r2, #0	; 0x0
  45ba10:	e59d10a0 	ldr	r1, [sp, #160]
  45ba14:	e7943003 	ldr	r3, [r4, r3]
  45ba18:	e5930000 	ldr	r0, [r3]
  45ba1c:	eb015fc7 	bl	4b3940 <_ZN6Player13switchContextENS_8eContextEb>
  45ba20:	eafffb08 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45ba24:	e3042f47 	movw	r2, #20295	; 0x4f47
  45ba28:	e3442641 	movt	r2, #17985	; 0x4641
  45ba2c:	e1530002 	cmp	r3, r2
  45ba30:	0a000018 	beq	45ba98 <_ZN8SaveGame12LoadAndApplyEPKc+0x1aec>
  45ba34:	e3042d50 	movw	r2, #19792	; 0x4d50
  45ba38:	e3442a55 	movt	r2, #19029	; 0x4a55
  45ba3c:	e1530002 	cmp	r3, r2
  45ba40:	0a000020 	beq	45bac8 <_ZN8SaveGame12LoadAndApplyEPKc+0x1b1c>
  45ba44:	e3042458 	movw	r2, #17496	; 0x4458
  45ba48:	e344254e 	movt	r2, #17742	; 0x454e
  45ba4c:	e1530002 	cmp	r3, r2
  45ba50:	1afffc44 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45ba54:	e51f3a58 	ldr	r3, [pc, #-2648]	; 45b004 <_ZN8SaveGame12LoadAndApplyEPKc+0x1058>
  45ba58:	e59da014 	ldr	sl, [sp, #20]
  45ba5c:	e7943003 	ldr	r3, [r4, r3]
  45ba60:	e35a0000 	cmp	sl, #0	; 0x0
  45ba64:	028d90a0 	addeq	r9, sp, #160	; 0xa0
  45ba68:	e2833008 	add	r3, r3, #8	; 0x8
  45ba6c:	0249900c 	subeq	r9, r9, #12	; 0xc
  45ba70:	e58d3094 	str	r3, [sp, #148]
  45ba74:	1a000034 	bne	45bb4c <_ZN8SaveGame12LoadAndApplyEPKc+0x1ba0>
  45ba78:	e1a01009 	mov	r1, r9
  45ba7c:	e1a00007 	mov	r0, r7
  45ba80:	ebffdadf 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45ba84:	e7943006 	ldr	r3, [r4, r6]
  45ba88:	e3a05001 	mov	r5, #1	; 0x1
  45ba8c:	e2833008 	add	r3, r3, #8	; 0x8
  45ba90:	e58d3094 	str	r3, [sp, #148]
  45ba94:	eafff9d5 	b	45a1f0 <_ZN8SaveGame12LoadAndApplyEPKc+0x244>
  45ba98:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45ba9c:	e241900c 	sub	r9, r1, #12	; 0xc
  45baa0:	e1a00009 	mov	r0, r9
  45baa4:	ebffd9bf 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45baa8:	e1a01009 	mov	r1, r9
  45baac:	e1a00007 	mov	r0, r7
  45bab0:	ebffdad3 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bab4:	e1a05000 	mov	r5, r0
  45bab8:	eb1f5222 	bl	c30348 <_ZN4glot13GetDeviceUDIDEv>
  45babc:	e1a00009 	mov	r0, r9
  45bac0:	ebffd9e2 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45bac4:	eafffae2 	b	45a654 <_ZN8SaveGame12LoadAndApplyEPKc+0x6a8>
  45bac8:	e51f3ac8 	ldr	r3, [pc, #-2760]	; 45b008 <_ZN8SaveGame12LoadAndApplyEPKc+0x105c>
  45bacc:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45bad0:	e241100c 	sub	r1, r1, #12	; 0xc
  45bad4:	e1a00007 	mov	r0, r7
  45bad8:	e7943003 	ldr	r3, [r4, r3]
  45badc:	e2833008 	add	r3, r3, #8	; 0x8
  45bae0:	e58d3094 	str	r3, [sp, #148]
  45bae4:	ebffdac6 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bae8:	e2505000 	subs	r5, r0, #0	; 0x0
  45baec:	0afffad5 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45baf0:	ebfcd6bc 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45baf4:	e3500000 	cmp	r0, #0	; 0x0
  45baf8:	0afffad2 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bafc:	e51f2af8 	ldr	r2, [pc, #-2808]	; 45b00c <_ZN8SaveGame12LoadAndApplyEPKc+0x1060>
  45bb00:	e59d30a0 	ldr	r3, [sp, #160]
  45bb04:	e7942002 	ldr	r2, [r4, r2]
  45bb08:	e5922000 	ldr	r2, [r2]
  45bb0c:	e1530002 	cmp	r3, r2
  45bb10:	aafffacc 	bge	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bb14:	e51f2b0c 	ldr	r2, [pc, #-2828]	; 45b010 <_ZN8SaveGame12LoadAndApplyEPKc+0x1064>
  45bb18:	e5dd10a4 	ldrb	r1, [sp, #164]
  45bb1c:	e7942002 	ldr	r2, [r4, r2]
  45bb20:	e2511000 	subs	r1, r1, #0	; 0x0
  45bb24:	13a01001 	movne	r1, #1	; 0x1
  45bb28:	e5922000 	ldr	r2, [r2]
  45bb2c:	e7c21003 	strb	r1, [r2, r3]
  45bb30:	e5dd30a4 	ldrb	r3, [sp, #164]
  45bb34:	e3530000 	cmp	r3, #0	; 0x0
  45bb38:	0afffac2 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bb3c:	e51f3b30 	ldr	r3, [pc, #-2864]	; 45b014 <_ZN8SaveGame12LoadAndApplyEPKc+0x1068>
  45bb40:	e7940003 	ldr	r0, [r4, r3]
  45bb44:	eb001236 	bl	460424 <_ZN18AchievementManager11recordStuntEv>
  45bb48:	eafffabe 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bb4c:	e28d90a0 	add	r9, sp, #160	; 0xa0
  45bb50:	e1a00007 	mov	r0, r7
  45bb54:	e249900c 	sub	r9, r9, #12	; 0xc
  45bb58:	e1a01009 	mov	r1, r9
  45bb5c:	ebffda7d 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  45bb60:	e59d0aa4 	ldr	r0, [sp, #2724]
  45bb64:	e59d1ab0 	ldr	r1, [sp, #2736]
  45bb68:	e3a02000 	mov	r2, #0	; 0x0
  45bb6c:	eb03593e 	bl	53206c <_Z4HashPKvii>
  45bb70:	e59d30a0 	ldr	r3, [sp, #160]
  45bb74:	e0503003 	subs	r3, r0, r3
  45bb78:	13a03001 	movne	r3, #1	; 0x1
  45bb7c:	e58d3014 	str	r3, [sp, #20]
  45bb80:	eaffffbc 	b	45ba78 <_ZN8SaveGame12LoadAndApplyEPKc+0x1acc>
  45bb84:	e3052155 	movw	r2, #20821	; 0x5155
  45bb88:	e3452745 	movt	r2, #22341	; 0x5745
  45bb8c:	e1530002 	cmp	r3, r2
  45bb90:	0a000015 	beq	45bbec <_ZN8SaveGame12LoadAndApplyEPKc+0x1c40>
  45bb94:	e304294d 	movw	r2, #18765	; 0x494d
  45bb98:	e345274c 	movt	r2, #22348	; 0x574c
  45bb9c:	e1530002 	cmp	r3, r2
  45bba0:	0a000040 	beq	45bca8 <_ZN8SaveGame12LoadAndApplyEPKc+0x1cfc>
  45bba4:	e3052056 	movw	r2, #20566	; 0x5056
  45bba8:	e3452745 	movt	r2, #22341	; 0x5745
  45bbac:	e1530002 	cmp	r3, r2
  45bbb0:	1afffbec 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45bbb4:	e794300a 	ldr	r3, [r4, sl]
  45bbb8:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45bbbc:	e241100c 	sub	r1, r1, #12	; 0xc
  45bbc0:	e1a00007 	mov	r0, r7
  45bbc4:	e2833008 	add	r3, r3, #8	; 0x8
  45bbc8:	e58d3094 	str	r3, [sp, #148]
  45bbcc:	ebffda8c 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bbd0:	e2505000 	subs	r5, r0, #0	; 0x0
  45bbd4:	0afffa9b 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bbd8:	ebfcd682 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45bbdc:	e3500000 	cmp	r0, #0	; 0x0
  45bbe0:	159d00a0 	ldrne	r0, [sp, #160]
  45bbe4:	158d0050 	strne	r0, [sp, #80]
  45bbe8:	eafffa96 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bbec:	e51f3bdc 	ldr	r3, [pc, #-3036]	; 45b018 <_ZN8SaveGame12LoadAndApplyEPKc+0x106c>
  45bbf0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45bbf4:	e241100c 	sub	r1, r1, #12	; 0xc
  45bbf8:	e1a00007 	mov	r0, r7
  45bbfc:	e7943003 	ldr	r3, [r4, r3]
  45bc00:	e2833008 	add	r3, r3, #8	; 0x8
  45bc04:	e58d3094 	str	r3, [sp, #148]
  45bc08:	ebffda7d 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bc0c:	e2505000 	subs	r5, r0, #0	; 0x0
  45bc10:	0afffa8c 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc14:	ebfcd673 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45bc18:	e3500000 	cmp	r0, #0	; 0x0
  45bc1c:	0afffa89 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc20:	e51f3c04 	ldr	r3, [pc, #-3076]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45bc24:	e59d10a0 	ldr	r1, [sp, #160]
  45bc28:	e59d004c 	ldr	r0, [sp, #76]
  45bc2c:	e7949003 	ldr	r9, [r4, r3]
  45bc30:	e5993000 	ldr	r3, [r9]
  45bc34:	e593b700 	ldr	fp, [r3, #1792]
  45bc38:	e1a0200b 	mov	r2, fp
  45bc3c:	ebffc844 	bl	44dd54 <_ZN13WeaponManager20getWeaponIndexFromIDEiR11WeaponInfos>
  45bc40:	e3700001 	cmn	r0, #1	; 0x1
  45bc44:	e1a01000 	mov	r1, r0
  45bc48:	e58d00a0 	str	r0, [sp, #160]
  45bc4c:	0afffa7d 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc50:	e1a0200b 	mov	r2, fp
  45bc54:	e59d004c 	ldr	r0, [sp, #76]
  45bc58:	ebffc102 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  45bc5c:	e5dd30a4 	ldrb	r3, [sp, #164]
  45bc60:	e3530000 	cmp	r3, #0	; 0x0
  45bc64:	0afffa77 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc68:	e5903050 	ldr	r3, [r0, #80]
  45bc6c:	e3002146 	movw	r2, #326	; 0x146
  45bc70:	e1530002 	cmp	r3, r2
  45bc74:	0afffa73 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc78:	e3530f43 	cmp	r3, #268	; 0x10c
  45bc7c:	0afffa71 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc80:	e35300f8 	cmp	r3, #248	; 0xf8
  45bc84:	0afffa6f 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bc88:	e5990000 	ldr	r0, [r9]
  45bc8c:	e3a02001 	mov	r2, #1	; 0x1
  45bc90:	e59d10a0 	ldr	r1, [sp, #160]
  45bc94:	eb0161c9 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  45bc98:	e5dd30a5 	ldrb	r3, [sp, #165]
  45bc9c:	e3530000 	cmp	r3, #0	; 0x0
  45bca0:	159d80a0 	ldrne	r8, [sp, #160]
  45bca4:	eafffa67 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bca8:	e794300a 	ldr	r3, [r4, sl]
  45bcac:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45bcb0:	e241100c 	sub	r1, r1, #12	; 0xc
  45bcb4:	e1a00007 	mov	r0, r7
  45bcb8:	e2833008 	add	r3, r3, #8	; 0x8
  45bcbc:	e58d3094 	str	r3, [sp, #148]
  45bcc0:	ebffda4f 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bcc4:	e2505000 	subs	r5, r0, #0	; 0x0
  45bcc8:	0afffa5e 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bccc:	ebfcd645 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45bcd0:	eafffa5c 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bcd4:	e3042b49 	movw	r2, #19273	; 0x4b49
  45bcd8:	e3452053 	movt	r2, #20563	; 0x5053
  45bcdc:	e1530002 	cmp	r3, r2
  45bce0:	0a000018 	beq	45bd48 <_ZN8SaveGame12LoadAndApplyEPKc+0x1d9c>
  45bce4:	e3042152 	movw	r2, #16722	; 0x4152
  45bce8:	e3452243 	movt	r2, #21059	; 0x5243
  45bcec:	e1530002 	cmp	r3, r2
  45bcf0:	1afffb9c 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45bcf4:	e794300a 	ldr	r3, [r4, sl]
  45bcf8:	e28d10a0 	add	r1, sp, #160	; 0xa0
  45bcfc:	e241100c 	sub	r1, r1, #12	; 0xc
  45bd00:	e1a00007 	mov	r0, r7
  45bd04:	e2833008 	add	r3, r3, #8	; 0x8
  45bd08:	e58d3094 	str	r3, [sp, #148]
  45bd0c:	ebffda3c 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bd10:	e2505000 	subs	r5, r0, #0	; 0x0
  45bd14:	0afffa4b 	beq	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bd18:	e51f2d04 	ldr	r2, [pc, #-3332]	; 45b01c <_ZN8SaveGame12LoadAndApplyEPKc+0x1070>
  45bd1c:	e3073aec 	movw	r3, #31468	; 0x7aec
  45bd20:	e3403001 	movt	r3, #1	; 0x1
  45bd24:	e59d10a0 	ldr	r1, [sp, #160]
  45bd28:	e7942002 	ldr	r2, [r4, r2]
  45bd2c:	e5922000 	ldr	r2, [r2]
  45bd30:	e7920003 	ldr	r0, [r2, r3]
  45bd34:	ebfe3218 	bl	3e859c <_ZN15ShopItemManager16getCarRentalItemEi>
  45bd38:	e3500000 	cmp	r0, #0	; 0x0
  45bd3c:	13a03001 	movne	r3, #1	; 0x1
  45bd40:	15c03010 	strbne	r3, [r0, #16]
  45bd44:	eafffa3f 	b	45a648 <_ZN8SaveGame12LoadAndApplyEPKc+0x69c>
  45bd48:	e51f3d30 	ldr	r3, [pc, #-3376]	; 45b020 <_ZN8SaveGame12LoadAndApplyEPKc+0x1074>
  45bd4c:	e28d1eaf 	add	r1, sp, #2800	; 0xaf0
  45bd50:	e1a00007 	mov	r0, r7
  45bd54:	e7943003 	ldr	r3, [r4, r3]
  45bd58:	e2833008 	add	r3, r3, #8	; 0x8
  45bd5c:	e5213a80 	str	r3, [r1, #-2688]!
  45bd60:	ebffda27 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bd64:	e2505000 	subs	r5, r0, #0	; 0x0
  45bd68:	0afffa82 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45bd6c:	ebfcd61d 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45bd70:	e3500000 	cmp	r0, #0	; 0x0
  45bd74:	0afffa7f 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45bd78:	e28d30d0 	add	r3, sp, #208	; 0xd0
  45bd7c:	e28d0e11 	add	r0, sp, #272	; 0x110
  45bd80:	e2432004 	sub	r2, r3, #4	; 0x4
  45bd84:	e58d2064 	str	r2, [sp, #100]
  45bd88:	e51f2d6c 	ldr	r2, [pc, #-3436]	; 45b024 <_ZN8SaveGame12LoadAndApplyEPKc+0x1078>
  45bd8c:	e243c008 	sub	ip, r3, #8	; 0x8
  45bd90:	e58d0048 	str	r0, [sp, #72]
  45bd94:	e28d10f0 	add	r1, sp, #240	; 0xf0
  45bd98:	e58dc068 	str	ip, [sp, #104]
  45bd9c:	e794b002 	ldr	fp, [r4, r2]
  45bda0:	e58d1044 	str	r1, [sp, #68]
  45bda4:	e59b9000 	ldr	r9, [fp]
  45bda8:	e58d300c 	str	r3, [sp, #12]
  45bdac:	e2899eb1 	add	r9, r9, #2832	; 0xb10
  45bdb0:	e1a00009 	mov	r0, r9
  45bdb4:	eb01b5f8 	bl	4c959c <_ZN6Skills11ResetSkillsEv>
  45bdb8:	e59de07c 	ldr	lr, [sp, #124]
  45bdbc:	e28dc0e0 	add	ip, sp, #224	; 0xe0
  45bdc0:	e59d1054 	ldr	r1, [sp, #84]
  45bdc4:	e24cc00c 	sub	ip, ip, #12	; 0xc
  45bdc8:	e58dc010 	str	ip, [sp, #16]
  45bdcc:	e58de06c 	str	lr, [sp, #108]
  45bdd0:	e1a0000c 	mov	r0, ip
  45bdd4:	e59de048 	ldr	lr, [sp, #72]
  45bdd8:	e24e2004 	sub	r2, lr, #4	; 0x4
  45bddc:	ebfe6499 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45bde0:	e59dc010 	ldr	ip, [sp, #16]
  45bde4:	e1a00009 	mov	r0, r9
  45bde8:	e59d106c 	ldr	r1, [sp, #108]
  45bdec:	e1a0200c 	mov	r2, ip
  45bdf0:	eb01b821 	bl	4c9e7c <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45bdf4:	e59d00d4 	ldr	r0, [sp, #212]
  45bdf8:	e59d1044 	ldr	r1, [sp, #68]
  45bdfc:	e240000c 	sub	r0, r0, #12	; 0xc
  45be00:	ebfea496 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45be04:	e59de048 	ldr	lr, [sp, #72]
  45be08:	e59dc080 	ldr	ip, [sp, #128]
  45be0c:	e59d300c 	ldr	r3, [sp, #12]
  45be10:	e24e2008 	sub	r2, lr, #8	; 0x8
  45be14:	e59d1058 	ldr	r1, [sp, #88]
  45be18:	e1a00003 	mov	r0, r3
  45be1c:	e58dc010 	str	ip, [sp, #16]
  45be20:	ebfe6488 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45be24:	e59dc010 	ldr	ip, [sp, #16]
  45be28:	e59d300c 	ldr	r3, [sp, #12]
  45be2c:	e1a00009 	mov	r0, r9
  45be30:	e1a0100c 	mov	r1, ip
  45be34:	e1a02003 	mov	r2, r3
  45be38:	eb01b80f 	bl	4c9e7c <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45be3c:	e59d0044 	ldr	r0, [sp, #68]
  45be40:	e2401004 	sub	r1, r0, #4	; 0x4
  45be44:	e59d00d0 	ldr	r0, [sp, #208]
  45be48:	e240000c 	sub	r0, r0, #12	; 0xc
  45be4c:	ebfea483 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45be50:	e59d1048 	ldr	r1, [sp, #72]
  45be54:	e59d3088 	ldr	r3, [sp, #136]
  45be58:	e241200c 	sub	r2, r1, #12	; 0xc
  45be5c:	e59d0064 	ldr	r0, [sp, #100]
  45be60:	e59d105c 	ldr	r1, [sp, #92]
  45be64:	e58d300c 	str	r3, [sp, #12]
  45be68:	ebfe6476 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45be6c:	e59d300c 	ldr	r3, [sp, #12]
  45be70:	e1a00009 	mov	r0, r9
  45be74:	e59d2064 	ldr	r2, [sp, #100]
  45be78:	e1a01003 	mov	r1, r3
  45be7c:	eb01b7fe 	bl	4c9e7c <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45be80:	e59d2044 	ldr	r2, [sp, #68]
  45be84:	e59d00cc 	ldr	r0, [sp, #204]
  45be88:	e2421008 	sub	r1, r2, #8	; 0x8
  45be8c:	e240000c 	sub	r0, r0, #12	; 0xc
  45be90:	ebfea472 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45be94:	e59d3084 	ldr	r3, [sp, #132]
  45be98:	e59d1060 	ldr	r1, [sp, #96]
  45be9c:	e28d2c01 	add	r2, sp, #256	; 0x100
  45bea0:	e59d0068 	ldr	r0, [sp, #104]
  45bea4:	e58d300c 	str	r3, [sp, #12]
  45bea8:	ebfe6466 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  45beac:	e59d300c 	ldr	r3, [sp, #12]
  45beb0:	e1a00009 	mov	r0, r9
  45beb4:	e59d2068 	ldr	r2, [sp, #104]
  45beb8:	e1a01003 	mov	r1, r3
  45bebc:	eb01b7ee 	bl	4c9e7c <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45bec0:	e59d3044 	ldr	r3, [sp, #68]
  45bec4:	e59d00c8 	ldr	r0, [sp, #200]
  45bec8:	e243100c 	sub	r1, r3, #12	; 0xc
  45becc:	e240000c 	sub	r0, r0, #12	; 0xc
  45bed0:	ebfea462 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45bed4:	e1a00009 	mov	r0, r9
  45bed8:	e59d108c 	ldr	r1, [sp, #140]
  45bedc:	eb01b818 	bl	4c9f44 <_ZN6Skills13AddSkillPointEi>
  45bee0:	e59d1090 	ldr	r1, [sp, #144]
  45bee4:	e59b0000 	ldr	r0, [fp]
  45bee8:	eb016ec2 	bl	4b79f8 <_ZN6Player14LoadReputationEi>
  45beec:	e59b0000 	ldr	r0, [fp]
  45bef0:	eb016f56 	bl	4b7c50 <_ZN6Player15updateFollowersEv>
  45bef4:	e59b9000 	ldr	r9, [fp]
  45bef8:	e1a00009 	mov	r0, r9
  45befc:	e5993000 	ldr	r3, [r9]
  45bf00:	e1a0e00f 	mov	lr, pc
  45bf04:	e593f090 	ldr	pc, [r3, #144]
  45bf08:	e1a01000 	mov	r1, r0
  45bf0c:	e1a00009 	mov	r0, r9
  45bf10:	eb04e034 	bl	593fe8 <_ZN9Character9setHealthEi>
  45bf14:	eafffa17 	b	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45bf18:	e1a00003 	mov	r0, r3
  45bf1c:	e3a01001 	mov	r1, #1	; 0x1
  45bf20:	eb06076e 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45bf24:	e1a0b000 	mov	fp, r0
  45bf28:	eafffd5d 	b	45b4a4 <_ZN8SaveGame12LoadAndApplyEPKc+0x14f8>
  45bf2c:	e3730003 	cmn	r3, #3	; 0x3
  45bf30:	0a000015 	beq	45bf8c <_ZN8SaveGame12LoadAndApplyEPKc+0x1fe0>
  45bf34:	e3730002 	cmn	r3, #2	; 0x2
  45bf38:	1afffb0a 	bne	45ab68 <_ZN8SaveGame12LoadAndApplyEPKc+0xbbc>
  45bf3c:	e51f3f1c 	ldr	r3, [pc, #-3868]	; 45b028 <_ZN8SaveGame12LoadAndApplyEPKc+0x107c>
  45bf40:	e28d1eaf 	add	r1, sp, #2800	; 0xaf0
  45bf44:	e1a00007 	mov	r0, r7
  45bf48:	e7943003 	ldr	r3, [r4, r3]
  45bf4c:	e2833008 	add	r3, r3, #8	; 0x8
  45bf50:	e5213a80 	str	r3, [r1, #-2688]!
  45bf54:	ebffd9aa 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bf58:	e2505000 	subs	r5, r0, #0	; 0x0
  45bf5c:	0afffa05 	beq	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45bf60:	e59dcab0 	ldr	ip, [sp, #2736]
  45bf64:	e3a03000 	mov	r3, #0	; 0x0
  45bf68:	e59d0aa4 	ldr	r0, [sp, #2724]
  45bf6c:	e3a0e001 	mov	lr, #1	; 0x1
  45bf70:	e59d1aa8 	ldr	r1, [sp, #2728]
  45bf74:	e080000c 	add	r0, r0, ip
  45bf78:	e59d2080 	ldr	r2, [sp, #128]
  45bf7c:	e06c1001 	rsb	r1, ip, r1
  45bf80:	e58de014 	str	lr, [sp, #20]
  45bf84:	eb0358a1 	bl	532210 <_Z7DecryptPciiPh>
  45bf88:	eafff9fa 	b	45a778 <_ZN8SaveGame12LoadAndApplyEPKc+0x7cc>
  45bf8c:	e51f3f68 	ldr	r3, [pc, #-3944]	; 45b02c <_ZN8SaveGame12LoadAndApplyEPKc+0x1080>
  45bf90:	e28d9eaf 	add	r9, sp, #2800	; 0xaf0
  45bf94:	e1a00007 	mov	r0, r7
  45bf98:	e7943003 	ldr	r3, [r4, r3]
  45bf9c:	e2833008 	add	r3, r3, #8	; 0x8
  45bfa0:	e5293038 	str	r3, [r9, #-56]!
  45bfa4:	e1a01009 	mov	r1, r9
  45bfa8:	ebffd995 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45bfac:	e2505000 	subs	r5, r0, #0	; 0x0
  45bfb0:	0a000011 	beq	45bffc <_ZN8SaveGame12LoadAndApplyEPKc+0x2050>
  45bfb4:	e59dcab0 	ldr	ip, [sp, #2736]
  45bfb8:	e59d3aa8 	ldr	r3, [sp, #2728]
  45bfbc:	e59d0aa4 	ldr	r0, [sp, #2724]
  45bfc0:	e053100c 	subs	r1, r3, ip
  45bfc4:	e59d2ac8 	ldr	r2, [sp, #2760]
  45bfc8:	12811007 	addne	r1, r1, #7	; 0x7
  45bfcc:	e080000c 	add	r0, r0, ip
  45bfd0:	13c11007 	bicne	r1, r1, #7	; 0x7
  45bfd4:	e2893020 	add	r3, r9, #32	; 0x20
  45bfd8:	e3a0c001 	mov	ip, #1	; 0x1
  45bfdc:	e58dc014 	str	ip, [sp, #20]
  45bfe0:	eb03588a 	bl	532210 <_Z7DecryptPciiPh>
  45bfe4:	e28d3ead 	add	r3, sp, #2768	; 0xad0
  45bfe8:	e2833008 	add	r3, r3, #8	; 0x8
  45bfec:	e51fcfc4 	ldr	ip, [pc, #-4036]	; 45b030 <_ZN8SaveGame12LoadAndApplyEPKc+0x1084>
  45bff0:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  45bff4:	e794c00c 	ldr	ip, [r4, ip]
  45bff8:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  45bffc:	e7943006 	ldr	r3, [r4, r6]
  45c000:	e2833008 	add	r3, r3, #8	; 0x8
  45c004:	e58d3ab8 	str	r3, [sp, #2744]
  45c008:	eafff991 	b	45a654 <_ZN8SaveGame12LoadAndApplyEPKc+0x6a8>
  45c00c:	ebfc5286 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
