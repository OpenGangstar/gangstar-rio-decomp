/* _ZNK4Cash8drawCashEiRii
 * Cash::drawCash(int, int&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24618
 * Address: 0x00429058  Size: 0x2c4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24618
 * Status: analysis listing
 */

00429058 <_ZNK4Cash8drawCashEiRii>:
  429058:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  42905c:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  429060:	e307cae8 	movw	ip, #31464	; 0x7ae8
  429064:	e1a0a000 	mov	sl, r0
  429068:	e58d3010 	str	r3, [sp, #16]
  42906c:	e340c001 	movt	ip, #1	; 0x1
  429070:	e59f32a0 	ldr	r3, [pc, #672]	; 429318 <_ZNK4Cash8drawCashEiRii+0x2c0>
  429074:	e1a08002 	mov	r8, r2
  429078:	e3a02000 	mov	r2, #0	; 0x0
  42907c:	e79f3003 	ldr	r3, [pc, r3]
  429080:	e5930000 	ldr	r0, [r3]
  429084:	e3a03001 	mov	r3, #1	; 0x1
  429088:	e790000c 	ldr	r0, [r0, ip]
  42908c:	eb03eddc 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  429090:	e1a05000 	mov	r5, r0
  429094:	ebfd1d32 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  429098:	e2506000 	subs	r6, r0, #0	; 0x0
  42909c:	d3a0b000 	movle	fp, #0	; 0x0
  4290a0:	d1a0700b 	movle	r7, fp
  4290a4:	da000064 	ble	42923c <_ZNK4Cash8drawCashEiRii+0x1e4>
  4290a8:	e3a04000 	mov	r4, #0	; 0x0
  4290ac:	e3e09000 	mvn	r9, #0	; 0x0
  4290b0:	e1a0b004 	mov	fp, r4
  4290b4:	e1a07004 	mov	r7, r4
  4290b8:	e58d8014 	str	r8, [sp, #20]
  4290bc:	ea000007 	b	4290e0 <_ZNK4Cash8drawCashEiRii+0x88>
  4290c0:	e59a2030 	ldr	r2, [sl, #48]
  4290c4:	e2877001 	add	r7, r7, #1	; 0x1
  4290c8:	e2422030 	sub	r2, r2, #48	; 0x30
  4290cc:	e6a23073 	sxtab	r3, r2, r3
  4290d0:	e5013080 	str	r3, [r1, #-128]
  4290d4:	e2844001 	add	r4, r4, #1	; 0x1
  4290d8:	e1560004 	cmp	r6, r4
  4290dc:	0a000055 	beq	429238 <_ZNK4Cash8drawCashEiRii+0x1e0>
  4290e0:	e28d3098 	add	r3, sp, #152	; 0x98
  4290e4:	e1a02107 	lsl	r2, r7, #2
  4290e8:	e0831002 	add	r1, r3, r2
  4290ec:	e5019080 	str	r9, [r1, #-128]
  4290f0:	e7d53004 	ldrb	r3, [r5, r4]
  4290f4:	e243c030 	sub	ip, r3, #48	; 0x30
  4290f8:	e6af0073 	sxtb	r0, r3
  4290fc:	e6efc07c 	uxtb	ip, ip
  429100:	e2400020 	sub	r0, r0, #32	; 0x20
  429104:	e35c0009 	cmp	ip, #9	; 0x9
  429108:	9affffec 	bls	4290c0 <_ZNK4Cash8drawCashEiRii+0x68>
  42910c:	e3500032 	cmp	r0, #50	; 0x32
  429110:	908ff100 	addls	pc, pc, r0, lsl #2
  429114:	eaffffee 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429118:	ea00007b 	b	42930c <_ZNK4Cash8drawCashEiRii+0x2b4>
  42911c:	eaffffec 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429120:	eaffffeb 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429124:	eaffffea 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429128:	ea000073 	b	4292fc <_ZNK4Cash8drawCashEiRii+0x2a4>
  42912c:	eaffffe8 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429130:	eaffffe7 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429134:	eaffffe6 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429138:	eaffffe5 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  42913c:	eaffffe4 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429140:	eaffffe3 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429144:	eaffffe2 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429148:	ea000067 	b	4292ec <_ZNK4Cash8drawCashEiRii+0x294>
  42914c:	eaffffe0 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429150:	ea000061 	b	4292dc <_ZNK4Cash8drawCashEiRii+0x284>
  429154:	eaffffde 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429158:	eaffffdd 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  42915c:	eaffffdc 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429160:	eaffffdb 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429164:	eaffffda 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429168:	eaffffd9 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  42916c:	eaffffd8 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429170:	eaffffd7 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429174:	eaffffd6 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429178:	eaffffd5 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  42917c:	eaffffd4 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429180:	eaffffd3 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429184:	eaffffd2 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429188:	eaffffd1 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  42918c:	eaffffd0 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429190:	eaffffcf 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429194:	eaffffce 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429198:	eaffffcd 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  42919c:	eaffffcc 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291a0:	eaffffcb 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291a4:	eaffffca 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291a8:	eaffffc9 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291ac:	eaffffc8 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291b0:	eaffffc7 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291b4:	eaffffc6 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291b8:	eaffffc5 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291bc:	eaffffc4 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291c0:	eaffffc3 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291c4:	eaffffc2 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291c8:	eaffffc1 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291cc:	eaffffc0 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291d0:	eaffffbf 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291d4:	eaffffbe 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291d8:	eaffffbd 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291dc:	eaffffbc 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  4291e0:	eaffffff 	b	4291e4 <_ZNK4Cash8drawCashEiRii+0x18c>
  4291e4:	e28d3098 	add	r3, sp, #152	; 0x98
  4291e8:	e59a807c 	ldr	r8, [sl, #124]
  4291ec:	e0832002 	add	r2, r3, r2
  4291f0:	e59a302c 	ldr	r3, [sl, #44]
  4291f4:	e1a01008 	mov	r1, r8
  4291f8:	e5028080 	str	r8, [r2, #-128]
  4291fc:	e2844001 	add	r4, r4, #1	; 0x1
  429200:	e1a00003 	mov	r0, r3
  429204:	e2877001 	add	r7, r7, #1	; 0x1
  429208:	e58d300c 	str	r3, [sp, #12]
  42920c:	eb0708ac 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  429210:	e59d300c 	ldr	r3, [sp, #12]
  429214:	e1a01008 	mov	r1, r8
  429218:	e5908004 	ldr	r8, [r0, #4]
  42921c:	e1a00003 	mov	r0, r3
  429220:	eb0708a7 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  429224:	e1560004 	cmp	r6, r4
  429228:	e5903000 	ldr	r3, [r0]
  42922c:	e0638008 	rsb	r8, r3, r8
  429230:	e08bb008 	add	fp, fp, r8
  429234:	1affffa9 	bne	4290e0 <_ZNK4Cash8drawCashEiRii+0x88>
  429238:	e59d8014 	ldr	r8, [sp, #20]
  42923c:	e5da3088 	ldrb	r3, [sl, #136]
  429240:	e3530000 	cmp	r3, #0	; 0x0
  429244:	05983000 	ldreq	r3, [r8]
  429248:	006bb003 	rsbeq	fp, fp, r3
  42924c:	0588b000 	streq	fp, [r8]
  429250:	e3570000 	cmp	r7, #0	; 0x0
  429254:	0a00001e 	beq	4292d4 <_ZNK4Cash8drawCashEiRii+0x27c>
  429258:	e5980000 	ldr	r0, [r8]
  42925c:	e3a05000 	mov	r5, #0	; 0x0
  429260:	e28d6014 	add	r6, sp, #20	; 0x14
  429264:	e5b64004 	ldr	r4, [r6, #4]!
  429268:	e1a02000 	mov	r2, r0
  42926c:	e59d3010 	ldr	r3, [sp, #16]
  429270:	e3740001 	cmn	r4, #1	; 0x1
  429274:	e1a01004 	mov	r1, r4
  429278:	02800008 	addeq	r0, r0, #8	; 0x8
  42927c:	05880000 	streq	r0, [r8]
  429280:	0a000010 	beq	4292c8 <_ZNK4Cash8drawCashEiRii+0x270>
  429284:	e59a002c 	ldr	r0, [sl, #44]
  429288:	e3a0c000 	mov	ip, #0	; 0x0
  42928c:	e58dc000 	str	ip, [sp]
  429290:	eb0709db 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  429294:	e59a902c 	ldr	r9, [sl, #44]
  429298:	e1a01004 	mov	r1, r4
  42929c:	e598b000 	ldr	fp, [r8]
  4292a0:	e1a00009 	mov	r0, r9
  4292a4:	eb070886 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  4292a8:	e1a01004 	mov	r1, r4
  4292ac:	e5904004 	ldr	r4, [r0, #4]
  4292b0:	e1a00009 	mov	r0, r9
  4292b4:	eb070882 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  4292b8:	e5900000 	ldr	r0, [r0]
  4292bc:	e0600004 	rsb	r0, r0, r4
  4292c0:	e080000b 	add	r0, r0, fp
  4292c4:	e5880000 	str	r0, [r8]
  4292c8:	e2855001 	add	r5, r5, #1	; 0x1
  4292cc:	e1550007 	cmp	r5, r7
  4292d0:	1affffe3 	bne	429264 <_ZNK4Cash8drawCashEiRii+0x20c>
  4292d4:	e28dd09c 	add	sp, sp, #156	; 0x9c
  4292d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4292dc:	e28dc098 	add	ip, sp, #152	; 0x98
  4292e0:	e59a8074 	ldr	r8, [sl, #116]
  4292e4:	e08c2002 	add	r2, ip, r2
  4292e8:	eaffffc0 	b	4291f0 <_ZNK4Cash8drawCashEiRii+0x198>
  4292ec:	e28d3098 	add	r3, sp, #152	; 0x98
  4292f0:	e59a8070 	ldr	r8, [sl, #112]
  4292f4:	e0832002 	add	r2, r3, r2
  4292f8:	eaffffbc 	b	4291f0 <_ZNK4Cash8drawCashEiRii+0x198>
  4292fc:	e28dc098 	add	ip, sp, #152	; 0x98
  429300:	e59a806c 	ldr	r8, [sl, #108]
  429304:	e08c2002 	add	r2, ip, r2
  429308:	eaffffb8 	b	4291f0 <_ZNK4Cash8drawCashEiRii+0x198>
  42930c:	e2877001 	add	r7, r7, #1	; 0x1
  429310:	e28bb008 	add	fp, fp, #8	; 0x8
  429314:	eaffff6e 	b	4290d4 <_ZNK4Cash8drawCashEiRii+0x7c>
  429318:	00a60c08 	.word	0x00a60c08
