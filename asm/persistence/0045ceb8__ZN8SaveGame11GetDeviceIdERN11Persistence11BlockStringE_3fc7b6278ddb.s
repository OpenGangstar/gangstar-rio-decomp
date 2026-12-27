/* _ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE
 * SaveGame::GetDeviceId(Persistence::BlockString&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12289
 * Address: 0x0045ceb8  Size: 0x270
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12289
 * Status: analysis listing
 */

0045ceb8 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE>:
  45ceb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45cebc:	e59f4248 	ldr	r4, [pc, #584]	; 45d10c <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x254>
  45cec0:	e59f2248 	ldr	r2, [pc, #584]	; 45d110 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x258>
  45cec4:	e24dde5d 	sub	sp, sp, #1488	; 0x5d0
  45cec8:	e08f4004 	add	r4, pc, r4
  45cecc:	e24dd004 	sub	sp, sp, #4	; 0x4
  45ced0:	e1a08001 	mov	r8, r1
  45ced4:	e1a05000 	mov	r5, r0
  45ced8:	e7943002 	ldr	r3, [r4, r2]
  45cedc:	e28d7050 	add	r7, sp, #80	; 0x50
  45cee0:	e58d2008 	str	r2, [sp, #8]
  45cee4:	e5933000 	ldr	r3, [r3]
  45cee8:	e58d35cc 	str	r3, [sp, #1484]
  45ceec:	ebfffd36 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  45cef0:	e3a02081 	mov	r2, #129	; 0x81
  45cef4:	e1a01000 	mov	r1, r0
  45cef8:	e1a00007 	mov	r0, r7
  45cefc:	eb03630f 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45cf00:	e1a00007 	mov	r0, r7
  45cf04:	eb0363e6 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  45cf08:	e2509000 	subs	r9, r0, #0	; 0x0
  45cf0c:	1a00000b 	bne	45cf40 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x88>
  45cf10:	e1a00007 	mov	r0, r7
  45cf14:	eb036333 	bl	535be8 <_ZN10FileStreamD1Ev>
  45cf18:	e59d2008 	ldr	r2, [sp, #8]
  45cf1c:	e1a00009 	mov	r0, r9
  45cf20:	e7943002 	ldr	r3, [r4, r2]
  45cf24:	e59d25cc 	ldr	r2, [sp, #1484]
  45cf28:	e5933000 	ldr	r3, [r3]
  45cf2c:	e1520003 	cmp	r2, r3
  45cf30:	1a000074 	bne	45d108 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x250>
  45cf34:	e28ddf75 	add	sp, sp, #468	; 0x1d4
  45cf38:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45cf3c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45cf40:	e28da040 	add	sl, sp, #64	; 0x40
  45cf44:	e3a02000 	mov	r2, #0	; 0x0
  45cf48:	e24aa00c 	sub	sl, sl, #12	; 0xc
  45cf4c:	e1a01007 	mov	r1, r7
  45cf50:	e1a0000a 	mov	r0, sl
  45cf54:	e59f61b8 	ldr	r6, [pc, #440]	; 45d114 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x25c>
  45cf58:	eb0360c3 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45cf5c:	e1a0100a 	mov	r1, sl
  45cf60:	e1a00005 	mov	r0, r5
  45cf64:	e28d3e5d 	add	r3, sp, #1488	; 0x5d0
  45cf68:	e58d3004 	str	r3, [sp, #4]
  45cf6c:	ebffd553 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45cf70:	e59d2004 	ldr	r2, [sp, #4]
  45cf74:	e28da030 	add	sl, sp, #48	; 0x30
  45cf78:	e7943006 	ldr	r3, [r4, r6]
  45cf7c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  45cf80:	e59fb190 	ldr	fp, [pc, #400]	; 45d118 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x260>
  45cf84:	e3a09000 	mov	r9, #0	; 0x0
  45cf88:	e2833008 	add	r3, r3, #8	; 0x8
  45cf8c:	e522358c 	str	r3, [r2, #-1420]!
  45cf90:	e3043458 	movw	r3, #17496	; 0x4458
  45cf94:	e58d2004 	str	r2, [sp, #4]
  45cf98:	e3042f47 	movw	r2, #20295	; 0x4f47
  45cf9c:	e344354e 	movt	r3, #17742	; 0x454e
  45cfa0:	e3442641 	movt	r2, #17985	; 0x4641
  45cfa4:	e58d3010 	str	r3, [sp, #16]
  45cfa8:	e58d2014 	str	r2, [sp, #20]
  45cfac:	e304374f 	movw	r3, #18255	; 0x474f
  45cfb0:	e3052620 	movw	r2, #22048	; 0x5620
  45cfb4:	e3453045 	movt	r3, #20549	; 0x5045
  45cfb8:	e3442446 	movt	r2, #17478	; 0x4446
  45cfbc:	e58d301c 	str	r3, [sp, #28]
  45cfc0:	e58d2018 	str	r2, [sp, #24]
  45cfc4:	e288300c 	add	r3, r8, #12	; 0xc
  45cfc8:	e58d300c 	str	r3, [sp, #12]
  45cfcc:	e1a00005 	mov	r0, r5
  45cfd0:	e59d1004 	ldr	r1, [sp, #4]
  45cfd4:	ebffd55f 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  45cfd8:	e3500000 	cmp	r0, #0	; 0x0
  45cfdc:	0a000015 	beq	45d038 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x180>
  45cfe0:	e3590000 	cmp	r9, #0	; 0x0
  45cfe4:	1a000013 	bne	45d038 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x180>
  45cfe8:	e59d3048 	ldr	r3, [sp, #72]
  45cfec:	e59d2010 	ldr	r2, [sp, #16]
  45cff0:	e1530002 	cmp	r3, r2
  45cff4:	0a00000f 	beq	45d038 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x180>
  45cff8:	ca000027 	bgt	45d09c <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x1e4>
  45cffc:	e59d2018 	ldr	r2, [sp, #24]
  45d000:	e1530002 	cmp	r3, r2
  45d004:	0a000018 	beq	45d06c <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x1b4>
  45d008:	e794300b 	ldr	r3, [r4, fp]
  45d00c:	e1a00005 	mov	r0, r5
  45d010:	e1a0100a 	mov	r1, sl
  45d014:	e2833008 	add	r3, r3, #8	; 0x8
  45d018:	e58d3024 	str	r3, [sp, #36]
  45d01c:	ebffd578 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d020:	e7942006 	ldr	r2, [r4, r6]
  45d024:	e2822008 	add	r2, r2, #8	; 0x8
  45d028:	e58d2024 	str	r2, [sp, #36]
  45d02c:	e1a03000 	mov	r3, r0
  45d030:	e3530000 	cmp	r3, #0	; 0x0
  45d034:	1affffe4 	bne	45cfcc <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x114>
  45d038:	e1a00005 	mov	r0, r5
  45d03c:	e3a01000 	mov	r1, #0	; 0x0
  45d040:	ebffd51e 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45d044:	e1a00007 	mov	r0, r7
  45d048:	eb036352 	bl	535d98 <_ZN10FileStream5CloseEv>
  45d04c:	e59f30c8 	ldr	r3, [pc, #200]	; 45d11c <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x264>
  45d050:	e7942006 	ldr	r2, [r4, r6]
  45d054:	e7943003 	ldr	r3, [r4, r3]
  45d058:	e2822008 	add	r2, r2, #8	; 0x8
  45d05c:	e58d2044 	str	r2, [sp, #68]
  45d060:	e2833008 	add	r3, r3, #8	; 0x8
  45d064:	e58d3034 	str	r3, [sp, #52]
  45d068:	eaffffa8 	b	45cf10 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x58>
  45d06c:	e1a00005 	mov	r0, r5
  45d070:	e1a01008 	mov	r1, r8
  45d074:	ebffd562 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d078:	e2503000 	subs	r3, r0, #0	; 0x0
  45d07c:	0a000001 	beq	45d088 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x1d0>
  45d080:	e3a09001 	mov	r9, #1	; 0x1
  45d084:	eaffffe9 	b	45d030 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x178>
  45d088:	e59f1090 	ldr	r1, [pc, #144]	; 45d120 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x268>
  45d08c:	e59d000c 	ldr	r0, [sp, #12]
  45d090:	e08f1001 	add	r1, pc, r1
  45d094:	ebfe63f7 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  45d098:	eaffffe6 	b	45d038 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x180>
  45d09c:	e59d2014 	ldr	r2, [sp, #20]
  45d0a0:	e1530002 	cmp	r3, r2
  45d0a4:	0a00000d 	beq	45d0e0 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x228>
  45d0a8:	e59d201c 	ldr	r2, [sp, #28]
  45d0ac:	e1530002 	cmp	r3, r2
  45d0b0:	1affffd4 	bne	45d008 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x150>
  45d0b4:	e1a0000a 	mov	r0, sl
  45d0b8:	ebffd43a 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45d0bc:	e1a0100a 	mov	r1, sl
  45d0c0:	e1a00005 	mov	r0, r5
  45d0c4:	ebffd54e 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d0c8:	e1a03000 	mov	r3, r0
  45d0cc:	e1a0000a 	mov	r0, sl
  45d0d0:	e58d3000 	str	r3, [sp]
  45d0d4:	ebffd45d 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45d0d8:	e59d3000 	ldr	r3, [sp]
  45d0dc:	eaffffd3 	b	45d030 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x178>
  45d0e0:	e1a00005 	mov	r0, r5
  45d0e4:	e1a01008 	mov	r1, r8
  45d0e8:	ebffd545 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d0ec:	e2503000 	subs	r3, r0, #0	; 0x0
  45d0f0:	1affffe2 	bne	45d080 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x1c8>
  45d0f4:	e59f1028 	ldr	r1, [pc, #40]	; 45d124 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x26c>
  45d0f8:	e59d000c 	ldr	r0, [sp, #12]
  45d0fc:	e08f1001 	add	r1, pc, r1
  45d100:	ebfe63dc 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  45d104:	eaffffcb 	b	45d038 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE+0x180>
  45d108:	ebfc4e47 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45d10c:	00a285dc 	.word	0x00a285dc
  45d110:	00004038 	.word	0x00004038
  45d114:	00003e40 	.word	0x00003e40
  45d118:	000009d8 	.word	0x000009d8
  45d11c:	00003058 	.word	0x00003058
  45d120:	00917454 	.word	0x00917454
  45d124:	009173e8 	.word	0x009173e8
