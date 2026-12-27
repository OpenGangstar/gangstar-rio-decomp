/* _ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE
 * MyHostInterface::getFont(gameswf::FontDescriptor const&, gameswf::FontInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35824
 * Address: 0x005b8fc4  Size: 0x29c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyHostInterface
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35824
 * Status: analysis listing
 */

005b8fc4 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE>:
  5b8fc4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b8fc8:	e59f4254 	ldr	r4, [pc, #596]	; 5b9224 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x260>
  5b8fcc:	e59f9254 	ldr	r9, [pc, #596]	; 5b9228 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x264>
  5b8fd0:	e24ddf85 	sub	sp, sp, #532	; 0x214
  5b8fd4:	e08f4004 	add	r4, pc, r4
  5b8fd8:	e1a05002 	mov	r5, r2
  5b8fdc:	e1d120d0 	ldrsb	r2, [r1]
  5b8fe0:	e28d7f43 	add	r7, sp, #268	; 0x10c
  5b8fe4:	e7943009 	ldr	r3, [r4, r9]
  5b8fe8:	e1a00007 	mov	r0, r7
  5b8fec:	e3720001 	cmn	r2, #1	; 0x1
  5b8ff0:	e28d600c 	add	r6, sp, #12	; 0xc
  5b8ff4:	12811001 	addne	r1, r1, #1	; 0x1
  5b8ff8:	e5933000 	ldr	r3, [r3]
  5b8ffc:	e58d320c 	str	r3, [sp, #524]
  5b9000:	e59f3224 	ldr	r3, [pc, #548]	; 5b922c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x268>
  5b9004:	0591100c 	ldreq	r1, [r1, #12]
  5b9008:	e58d3004 	str	r3, [sp, #4]
  5b900c:	ebf6df0d 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5b9010:	e59f3218 	ldr	r3, [pc, #536]	; 5b9230 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x26c>
  5b9014:	e7943003 	ldr	r3, [r4, r3]
  5b9018:	e5933000 	ldr	r3, [r3]
  5b901c:	e1a00003 	mov	r0, r3
  5b9020:	e5933000 	ldr	r3, [r3]
  5b9024:	e1a0e00f 	mov	lr, pc
  5b9028:	e593f00c 	ldr	pc, [r3, #12]
  5b902c:	e1a08000 	mov	r8, r0
  5b9030:	e1a00007 	mov	r0, r7
  5b9034:	ebffffd4 	bl	5b8f8c <_Z10StrToLowerPc>
  5b9038:	e59f11f4 	ldr	r1, [pc, #500]	; 5b9234 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x270>
  5b903c:	e1a02008 	mov	r2, r8
  5b9040:	e08f1001 	add	r1, pc, r1
  5b9044:	e1a03000 	mov	r3, r0
  5b9048:	e1a00006 	mov	r0, r6
  5b904c:	ebf6e06e 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5b9050:	e59d3004 	ldr	r3, [sp, #4]
  5b9054:	e7942003 	ldr	r2, [r4, r3]
  5b9058:	e3a03001 	mov	r3, #1	; 0x1
  5b905c:	e5c53014 	strb	r3, [r5, #20]
  5b9060:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5b9064:	e3403001 	movt	r3, #1	; 0x1
  5b9068:	e5922000 	ldr	r2, [r2]
  5b906c:	e792b003 	ldr	fp, [r2, r3]
  5b9070:	e1a0000b 	mov	r0, fp
  5b9074:	ebfda4e0 	bl	5223fc <_ZNK13StringManager11getFontNameEv>
  5b9078:	e1a0a000 	mov	sl, r0
  5b907c:	e59b001c 	ldr	r0, [fp, #28]
  5b9080:	ebfda4fa 	bl	522470 <_ZN13StringManager7isAsianEi>
  5b9084:	e3500000 	cmp	r0, #0	; 0x0
  5b9088:	0a00003d 	beq	5b9184 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x1c0>
  5b908c:	e59f11a4 	ldr	r1, [pc, #420]	; 5b9238 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x274>
  5b9090:	e1a00007 	mov	r0, r7
  5b9094:	e08f1001 	add	r1, pc, r1
  5b9098:	ebf6de66 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5b909c:	e3500000 	cmp	r0, #0	; 0x0
  5b90a0:	0a000005 	beq	5b90bc <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0xf8>
  5b90a4:	e59f1190 	ldr	r1, [pc, #400]	; 5b923c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x278>
  5b90a8:	e1a00007 	mov	r0, r7
  5b90ac:	e08f1001 	add	r1, pc, r1
  5b90b0:	ebf6de60 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5b90b4:	e3500000 	cmp	r0, #0	; 0x0
  5b90b8:	1a000010 	bne	5b9100 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x13c>
  5b90bc:	e59d3004 	ldr	r3, [sp, #4]
  5b90c0:	e7942003 	ldr	r2, [r4, r3]
  5b90c4:	e3073afc 	movw	r3, #31484	; 0x7afc
  5b90c8:	e3403001 	movt	r3, #1	; 0x1
  5b90cc:	e5922000 	ldr	r2, [r2]
  5b90d0:	e7920003 	ldr	r0, [r2, r3]
  5b90d4:	e3500000 	cmp	r0, #0	; 0x0
  5b90d8:	059b701c 	ldreq	r7, [fp, #28]
  5b90dc:	0a000001 	beq	5b90e8 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x124>
  5b90e0:	ebfe336d 	bl	545e9c <_ZN14InGameAppStore32ReturnAppStoreLanguageIfPossibleEv>
  5b90e4:	e1a07000 	mov	r7, r0
  5b90e8:	e1a00007 	mov	r0, r7
  5b90ec:	ebfda4ec 	bl	5224a4 <_ZN13StringManager10isJapaneseEi>
  5b90f0:	e3500000 	cmp	r0, #0	; 0x0
  5b90f4:	0a00002f 	beq	5b91b8 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x1f4>
  5b90f8:	e59fa140 	ldr	sl, [pc, #320]	; 5b9240 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x27c>
  5b90fc:	e08fa00a 	add	sl, pc, sl
  5b9100:	e59f113c 	ldr	r1, [pc, #316]	; 5b9244 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x280>
  5b9104:	e1a0300a 	mov	r3, sl
  5b9108:	e1a02008 	mov	r2, r8
  5b910c:	e1a00006 	mov	r0, r6
  5b9110:	e08f1001 	add	r1, pc, r1
  5b9114:	ebf6e03c 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5b9118:	e1a00006 	mov	r0, r6
  5b911c:	ebf6dd10 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5b9120:	e1a01000 	mov	r1, r0
  5b9124:	e1a00005 	mov	r0, r5
  5b9128:	eb0f373e 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5b912c:	e1d510d0 	ldrsb	r1, [r5]
  5b9130:	e1a02006 	mov	r2, r6
  5b9134:	e3710001 	cmn	r1, #1	; 0x1
  5b9138:	12411001 	subne	r1, r1, #1	; 0x1
  5b913c:	12850001 	addne	r0, r5, #1	; 0x1
  5b9140:	05951004 	ldreq	r1, [r5, #4]
  5b9144:	0595000c 	ldreq	r0, [r5, #12]
  5b9148:	02411001 	subeq	r1, r1, #1	; 0x1
  5b914c:	e2811001 	add	r1, r1, #1	; 0x1
  5b9150:	eb0f4496 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5b9154:	e7941009 	ldr	r1, [r4, r9]
  5b9158:	e5953010 	ldr	r3, [r5, #16]
  5b915c:	e3e0c000 	mvn	ip, #0	; 0x0
  5b9160:	e59d220c 	ldr	r2, [sp, #524]
  5b9164:	e3a00001 	mov	r0, #1	; 0x1
  5b9168:	e7d7301c 	bfi	r3, ip, #0, #24
  5b916c:	e5853010 	str	r3, [r5, #16]
  5b9170:	e5913000 	ldr	r3, [r1]
  5b9174:	e1520003 	cmp	r2, r3
  5b9178:	1a000028 	bne	5b9220 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x25c>
  5b917c:	e28ddf85 	add	sp, sp, #532	; 0x214
  5b9180:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b9184:	e59b001c 	ldr	r0, [fp, #28]
  5b9188:	ebfda4bd 	bl	522484 <_ZN13StringManager9isRussianEi>
  5b918c:	e3500000 	cmp	r0, #0	; 0x0
  5b9190:	1affffbd 	bne	5b908c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0xc8>
  5b9194:	e59f10ac 	ldr	r1, [pc, #172]	; 5b9248 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x284>
  5b9198:	e1a00007 	mov	r0, r7
  5b919c:	e08f1001 	add	r1, pc, r1
  5b91a0:	ebf6de24 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5b91a4:	e3500000 	cmp	r0, #0	; 0x0
  5b91a8:	1a00000f 	bne	5b91ec <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x228>
  5b91ac:	e59fa098 	ldr	sl, [pc, #152]	; 5b924c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x288>
  5b91b0:	e08fa00a 	add	sl, pc, sl
  5b91b4:	eaffffb4 	b	5b908c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0xc8>
  5b91b8:	e1a00007 	mov	r0, r7
  5b91bc:	ebfda4bc 	bl	5224b4 <_ZN13StringManager9isChineseEi>
  5b91c0:	e3500000 	cmp	r0, #0	; 0x0
  5b91c4:	159fa084 	ldrne	sl, [pc, #132]	; 5b9250 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x28c>
  5b91c8:	108fa00a 	addne	sl, pc, sl
  5b91cc:	1affffcb 	bne	5b9100 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x13c>
  5b91d0:	e1a00007 	mov	r0, r7
  5b91d4:	ebfda4ae 	bl	522494 <_ZN13StringManager8isKoreanEi>
  5b91d8:	e3500000 	cmp	r0, #0	; 0x0
  5b91dc:	0a000006 	beq	5b91fc <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x238>
  5b91e0:	e59fa06c 	ldr	sl, [pc, #108]	; 5b9254 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x290>
  5b91e4:	e08fa00a 	add	sl, pc, sl
  5b91e8:	eaffffc4 	b	5b9100 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x13c>
  5b91ec:	e1a0000b 	mov	r0, fp
  5b91f0:	ebfda481 	bl	5223fc <_ZNK13StringManager11getFontNameEv>
  5b91f4:	e1a0a000 	mov	sl, r0
  5b91f8:	eaffffa3 	b	5b908c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0xc8>
  5b91fc:	e1a00007 	mov	r0, r7
  5b9200:	ebfda49f 	bl	522484 <_ZN13StringManager9isRussianEi>
  5b9204:	e3500000 	cmp	r0, #0	; 0x0
  5b9208:	059fa048 	ldreq	sl, [pc, #72]	; 5b9258 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x294>
  5b920c:	008fa00a 	addeq	sl, pc, sl
  5b9210:	0affffba 	beq	5b9100 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x13c>
  5b9214:	e59fa040 	ldr	sl, [pc, #64]	; 5b925c <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x298>
  5b9218:	e08fa00a 	add	sl, pc, sl
  5b921c:	eaffffb7 	b	5b9100 <_ZN15MyHostInterface7getFontERKN7gameswf14FontDescriptorERNS0_9FontInfosE+0x13c>
  5b9220:	ebf6de01 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5b9224:	008cc4d0 	.word	0x008cc4d0
  5b9228:	00004038 	.word	0x00004038
  5b922c:	000047e0 	.word	0x000047e0
  5b9230:	00000dcc 	.word	0x00000dcc
  5b9234:	007987dc 	.word	0x007987dc
  5b9238:	007987bc 	.word	0x007987bc
  5b923c:	007987b0 	.word	0x007987b0
  5b9240:	0078c400 	.word	0x0078c400
  5b9244:	00802f00 	.word	0x00802f00
  5b9248:	0079868c 	.word	0x0079868c
  5b924c:	0079868c 	.word	0x0079868c
  5b9250:	0078c358 	.word	0x0078c358
  5b9254:	0078c32c 	.word	0x0078c32c
  5b9258:	0079865c 	.word	0x0079865c
  5b925c:	0078c32c 	.word	0x0078c32c
