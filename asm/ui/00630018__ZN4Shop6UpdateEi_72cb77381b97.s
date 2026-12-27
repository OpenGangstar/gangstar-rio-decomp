/* _ZN4Shop6UpdateEi
 * Shop::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14892
 * Address: 0x00630018  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14892
 * Status: analysis listing
 */

00630018 <_ZN4Shop6UpdateEi>:
  630018:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  63001c:	ed2d8b02 	vstmdb	sp!, {d8}
  630020:	e1a05000 	mov	r5, r0
  630024:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  630028:	e59f4244 	ldr	r4, [pc, #580]	; 630274 <_ZN4Shop6UpdateEi+0x25c>
  63002c:	ebf95a98 	bl	486a94 <_ZN10Checkpoint6UpdateEi>
  630030:	e5953008 	ldr	r3, [r5, #8]
  630034:	e08f4004 	add	r4, pc, r4
  630038:	e3130002 	tst	r3, #2	; 0x2
  63003c:	0a000040 	beq	630144 <_ZN4Shop6UpdateEi+0x12c>
  630040:	e5953050 	ldr	r3, [r5, #80]
  630044:	e3530096 	cmp	r3, #150	; 0x96
  630048:	0a000040 	beq	630150 <_ZN4Shop6UpdateEi+0x138>
  63004c:	e59f6224 	ldr	r6, [pc, #548]	; 630278 <_ZN4Shop6UpdateEi+0x260>
  630050:	e7947006 	ldr	r7, [r4, r6]
  630054:	e5973000 	ldr	r3, [r7]
  630058:	e5933b90 	ldr	r3, [r3, #2960]
  63005c:	e1550003 	cmp	r5, r3
  630060:	0a000037 	beq	630144 <_ZN4Shop6UpdateEi+0x12c>
  630064:	e3530000 	cmp	r3, #0	; 0x0
  630068:	e5952088 	ldr	r2, [r5, #136]
  63006c:	0a000075 	beq	630248 <_ZN4Shop6UpdateEi+0x230>
  630070:	e1a01003 	mov	r1, r3
  630074:	e28d0024 	add	r0, sp, #36	; 0x24
  630078:	e5933000 	ldr	r3, [r3]
  63007c:	e1a0e00f 	mov	lr, pc
  630080:	e593f06c 	ldr	pc, [r3, #108]
  630084:	e5973000 	ldr	r3, [r7]
  630088:	e28d0018 	add	r0, sp, #24	; 0x18
  63008c:	e1a01003 	mov	r1, r3
  630090:	e5933000 	ldr	r3, [r3]
  630094:	e1a0e00f 	mov	lr, pc
  630098:	e593f06c 	ldr	pc, [r3, #108]
  63009c:	ed9d7a0a 	flds	s14, [sp, #40]
  6300a0:	eddd7a07 	flds	s15, [sp, #28]
  6300a4:	ee777a67 	fsubs	s15, s14, s15
  6300a8:	ed9d7a09 	flds	s14, [sp, #36]
  6300ac:	ee278aa7 	fmuls	s16, s15, s15
  6300b0:	eddd7a06 	flds	s15, [sp, #24]
  6300b4:	ee777a67 	fsubs	s15, s14, s15
  6300b8:	ed9d7a0b 	flds	s14, [sp, #44]
  6300bc:	ee078aa7 	fmacs	s16, s15, s15
  6300c0:	eddd7a08 	flds	s15, [sp, #32]
  6300c4:	ee777a67 	fsubs	s15, s14, s15
  6300c8:	ee078aa7 	fmacs	s16, s15, s15
  6300cc:	e28d000c 	add	r0, sp, #12	; 0xc
  6300d0:	e1a01005 	mov	r1, r5
  6300d4:	e5953000 	ldr	r3, [r5]
  6300d8:	e1a0e00f 	mov	lr, pc
  6300dc:	e593f06c 	ldr	pc, [r3, #108]
  6300e0:	e7944006 	ldr	r4, [r4, r6]
  6300e4:	e1a0000d 	mov	r0, sp
  6300e8:	e5943000 	ldr	r3, [r4]
  6300ec:	e1a01003 	mov	r1, r3
  6300f0:	e5933000 	ldr	r3, [r3]
  6300f4:	e1a0e00f 	mov	lr, pc
  6300f8:	e593f06c 	ldr	pc, [r3, #108]
  6300fc:	ed9d7a04 	flds	s14, [sp, #16]
  630100:	eddd7a01 	flds	s15, [sp, #4]
  630104:	ee777a67 	fsubs	s15, s14, s15
  630108:	eddd6a03 	flds	s13, [sp, #12]
  63010c:	ed9d7a00 	flds	s14, [sp]
  630110:	ee677aa7 	fmuls	s15, s15, s15
  630114:	ee367ac7 	fsubs	s14, s13, s14
  630118:	eddd6a05 	flds	s13, [sp, #20]
  63011c:	ee477a07 	fmacs	s15, s14, s14
  630120:	ed9d7a02 	flds	s14, [sp, #8]
  630124:	ee367ac7 	fsubs	s14, s13, s14
  630128:	ee477a07 	fmacs	s15, s14, s14
  63012c:	eeb48ae7 	fcmpes	s16, s15
  630130:	eef1fa10 	fmstat
  630134:	da000002 	ble	630144 <_ZN4Shop6UpdateEi+0x12c>
  630138:	e5940000 	ldr	r0, [r4]
  63013c:	e1a01005 	mov	r1, r5
  630140:	ebfa13c0 	bl	4b5048 <_ZN6Player14setClosestShopEP4Shop>
  630144:	e28dd04c 	add	sp, sp, #76	; 0x4c
  630148:	ecbd8b02 	vldmia	sp!, {d8}
  63014c:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  630150:	e59f3120 	ldr	r3, [pc, #288]	; 630278 <_ZN4Shop6UpdateEi+0x260>
  630154:	e30028b8 	movw	r2, #2232	; 0x8b8
  630158:	e3a06c01 	mov	r6, #256	; 0x100
  63015c:	e3a07000 	mov	r7, #0	; 0x0
  630160:	e7943003 	ldr	r3, [r4, r3]
  630164:	e5933000 	ldr	r3, [r3]
  630168:	e18380d2 	ldrd	r8, [r3, r2]
  63016c:	e0080006 	and	r0, r8, r6
  630170:	e0091007 	and	r1, r9, r7
  630174:	e3500c01 	cmp	r0, #256	; 0x100
  630178:	1afffff1 	bne	630144 <_ZN4Shop6UpdateEi+0x12c>
  63017c:	e3510000 	cmp	r1, #0	; 0x0
  630180:	1affffef 	bne	630144 <_ZN4Shop6UpdateEi+0x12c>
  630184:	e3a00502 	mov	r0, #8388608	; 0x800000
  630188:	e3a01000 	mov	r1, #0	; 0x0
  63018c:	e0086000 	and	r6, r8, r0
  630190:	e0097001 	and	r7, r9, r1
  630194:	e3560502 	cmp	r6, #8388608	; 0x800000
  630198:	1affffe9 	bne	630144 <_ZN4Shop6UpdateEi+0x12c>
  63019c:	e3570000 	cmp	r7, #0	; 0x0
  6301a0:	1affffe7 	bne	630144 <_ZN4Shop6UpdateEi+0x12c>
  6301a4:	e1a00003 	mov	r0, r3
  6301a8:	e5933000 	ldr	r3, [r3]
  6301ac:	e1a0e00f 	mov	lr, pc
  6301b0:	e593f140 	ldr	pc, [r3, #320]
  6301b4:	e2503000 	subs	r3, r0, #0	; 0x0
  6301b8:	0affffe1 	beq	630144 <_ZN4Shop6UpdateEi+0x12c>
  6301bc:	e1a01003 	mov	r1, r3
  6301c0:	e28d003c 	add	r0, sp, #60	; 0x3c
  6301c4:	e5933000 	ldr	r3, [r3]
  6301c8:	e1a0e00f 	mov	lr, pc
  6301cc:	e593f06c 	ldr	pc, [r3, #108]
  6301d0:	e5953000 	ldr	r3, [r5]
  6301d4:	e28d0030 	add	r0, sp, #48	; 0x30
  6301d8:	e1a01005 	mov	r1, r5
  6301dc:	e1a0e00f 	mov	lr, pc
  6301e0:	e593f06c 	ldr	pc, [r3, #108]
  6301e4:	ed9d7a10 	flds	s14, [sp, #64]
  6301e8:	eddd7a0d 	flds	s15, [sp, #52]
  6301ec:	ee777a67 	fsubs	s15, s14, s15
  6301f0:	eddd6a0f 	flds	s13, [sp, #60]
  6301f4:	ed9d7a0c 	flds	s14, [sp, #48]
  6301f8:	e5953088 	ldr	r3, [r5, #136]
  6301fc:	e0030393 	mul	r3, r3, r3
  630200:	ee677aa7 	fmuls	s15, s15, s15
  630204:	ee367ac7 	fsubs	s14, s13, s14
  630208:	eddd6a11 	flds	s13, [sp, #68]
  63020c:	ee477a07 	fmacs	s15, s14, s14
  630210:	ed9d7a0e 	flds	s14, [sp, #56]
  630214:	ee367ac7 	fsubs	s14, s13, s14
  630218:	ee477a07 	fmacs	s15, s14, s14
  63021c:	eefd7ae7 	ftosizs	s15, s15
  630220:	ee172a90 	fmrs	r2, s15
  630224:	e1520003 	cmp	r2, r3
  630228:	aa00000a 	bge	630258 <_ZN4Shop6UpdateEi+0x240>
  63022c:	e5d530a0 	ldrb	r3, [r5, #160]
  630230:	e3530000 	cmp	r3, #0	; 0x0
  630234:	1affffc2 	bne	630144 <_ZN4Shop6UpdateEi+0x12c>
  630238:	e1a00005 	mov	r0, r5
  63023c:	e3a01001 	mov	r1, #1	; 0x1
  630240:	ebfffea7 	bl	62fce4 <_ZN4Shop7triggerEb>
  630244:	eaffffbe 	b	630144 <_ZN4Shop6UpdateEi+0x12c>
  630248:	e0020292 	mul	r2, r2, r2
  63024c:	ee082a10 	fmsr	s16, r2
  630250:	eeb88ac8 	fsitos	s16, s16
  630254:	eaffff9c 	b	6300cc <_ZN4Shop6UpdateEi+0xb4>
  630258:	e5d530a0 	ldrb	r3, [r5, #160]
  63025c:	e3530000 	cmp	r3, #0	; 0x0
  630260:	0affffb7 	beq	630144 <_ZN4Shop6UpdateEi+0x12c>
  630264:	e1a00005 	mov	r0, r5
  630268:	e1a01007 	mov	r1, r7
  63026c:	ebfffe9c 	bl	62fce4 <_ZN4Shop7triggerEb>
  630270:	eaffffb3 	b	630144 <_ZN4Shop6UpdateEi+0x12c>
  630274:	00855470 	.word	0x00855470
  630278:	00003748 	.word	0x00003748
