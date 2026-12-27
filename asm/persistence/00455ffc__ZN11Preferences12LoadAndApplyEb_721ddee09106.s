/* _ZN11Preferences12LoadAndApplyEb
 * Preferences::LoadAndApply(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 511
 * Address: 0x00455ffc  Size: 0xcf0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 511
 * Status: analysis listing
 */

00455ffc <_ZN11Preferences12LoadAndApplyEb>:
  455ffc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  456000:	e59f4bb0 	ldr	r4, [pc, #2992]	; 456bb8 <_ZN11Preferences12LoadAndApplyEb+0xbbc>
  456004:	e59f8bb0 	ldr	r8, [pc, #2992]	; 456bbc <_ZN11Preferences12LoadAndApplyEb+0xbc0>
  456008:	e24ddc06 	sub	sp, sp, #1536	; 0x600
  45600c:	e08f4004 	add	r4, pc, r4
  456010:	e24dd004 	sub	sp, sp, #4	; 0x4
  456014:	e251a000 	subs	sl, r1, #0	; 0x0
  456018:	e1a07000 	mov	r7, r0
  45601c:	e7943008 	ldr	r3, [r4, r8]
  456020:	e5933000 	ldr	r3, [r3]
  456024:	e58d35fc 	str	r3, [sp, #1532]
  456028:	0a000002 	beq	456038 <_ZN11Preferences12LoadAndApplyEb+0x3c>
  45602c:	eb00032f 	bl	456cf0 <_ZN11Preferences20LoadBasicPreferencesEv>
  456030:	e2505000 	subs	r5, r0, #0	; 0x0
  456034:	0a00000f 	beq	456078 <_ZN11Preferences12LoadAndApplyEb+0x7c>
  456038:	eb0004a2 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  45603c:	e28d6080 	add	r6, sp, #128	; 0x80
  456040:	e3a02081 	mov	r2, #129	; 0x81
  456044:	e1a01000 	mov	r1, r0
  456048:	e1a00006 	mov	r0, r6
  45604c:	eb037ebb 	bl	535b40 <_ZN10FileStreamC1EPKci>
  456050:	e1a00006 	mov	r0, r6
  456054:	eb037f92 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  456058:	e2505000 	subs	r5, r0, #0	; 0x0
  45605c:	1a00000e 	bne	45609c <_ZN11Preferences12LoadAndApplyEb+0xa0>
  456060:	e59f3b58 	ldr	r3, [pc, #2904]	; 456bc0 <_ZN11Preferences12LoadAndApplyEb+0xbc4>
  456064:	e3a02001 	mov	r2, #1	; 0x1
  456068:	e7943003 	ldr	r3, [r4, r3]
  45606c:	e5832000 	str	r2, [r3]
  456070:	e1a00006 	mov	r0, r6
  456074:	eb037edb 	bl	535be8 <_ZN10FileStreamD1Ev>
  456078:	e7943008 	ldr	r3, [r4, r8]
  45607c:	e1a00005 	mov	r0, r5
  456080:	e59d25fc 	ldr	r2, [sp, #1532]
  456084:	e5933000 	ldr	r3, [r3]
  456088:	e1520003 	cmp	r2, r3
  45608c:	1a0002c8 	bne	456bb4 <_ZN11Preferences12LoadAndApplyEb+0xbb8>
  456090:	e28ddf81 	add	sp, sp, #516	; 0x204
  456094:	e28ddb01 	add	sp, sp, #1024	; 0x400
  456098:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45609c:	e28d5070 	add	r5, sp, #112	; 0x70
  4560a0:	e3a02000 	mov	r2, #0	; 0x0
  4560a4:	e245500c 	sub	r5, r5, #12	; 0xc
  4560a8:	e1a01006 	mov	r1, r6
  4560ac:	e1a00005 	mov	r0, r5
  4560b0:	eb037c6d 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  4560b4:	e1a00007 	mov	r0, r7
  4560b8:	e1a01005 	mov	r1, r5
  4560bc:	ebfff0ff 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  4560c0:	e59f0afc 	ldr	r0, [pc, #2812]	; 456bc4 <_ZN11Preferences12LoadAndApplyEb+0xbc8>
  4560c4:	e1a0100a 	mov	r1, sl
  4560c8:	e08f0000 	add	r0, pc, r0
  4560cc:	eb12bb8d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4560d0:	ebfcd288 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4560d4:	e59f0aec 	ldr	r0, [pc, #2796]	; 456bc8 <_ZN11Preferences12LoadAndApplyEb+0xbcc>
  4560d8:	e08f0000 	add	r0, pc, r0
  4560dc:	eb12bb89 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4560e0:	e1a00006 	mov	r0, r6
  4560e4:	eb037fb9 	bl	535fd0 <_ZN10FileStream4SizeEv>
  4560e8:	e3500000 	cmp	r0, #0	; 0x0
  4560ec:	da000046 	ble	45620c <_ZN11Preferences12LoadAndApplyEb+0x210>
  4560f0:	e59faad4 	ldr	sl, [pc, #2772]	; 456bcc <_ZN11Preferences12LoadAndApplyEb+0xbd0>
  4560f4:	e28d3050 	add	r3, sp, #80	; 0x50
  4560f8:	e59f9ad0 	ldr	r9, [pc, #2768]	; 456bd0 <_ZN11Preferences12LoadAndApplyEb+0xbd4>
  4560fc:	e243300c 	sub	r3, r3, #12	; 0xc
  456100:	e1a00003 	mov	r0, r3
  456104:	e58d3010 	str	r3, [sp, #16]
  456108:	e794200a 	ldr	r2, [r4, sl]
  45610c:	e28db080 	add	fp, sp, #128	; 0x80
  456110:	e7943009 	ldr	r3, [r4, r9]
  456114:	e24bb00c 	sub	fp, fp, #12	; 0xc
  456118:	e2822008 	add	r2, r2, #8	; 0x8
  45611c:	e58d2074 	str	r2, [sp, #116]
  456120:	e2833008 	add	r3, r3, #8	; 0x8
  456124:	e58d3054 	str	r3, [sp, #84]
  456128:	ebfff01e 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45612c:	e59f3aa0 	ldr	r3, [pc, #2720]	; 456bd4 <_ZN11Preferences12LoadAndApplyEb+0xbd8>
  456130:	e59f2aa0 	ldr	r2, [pc, #2720]	; 456bd8 <_ZN11Preferences12LoadAndApplyEb+0xbdc>
  456134:	e08f3003 	add	r3, pc, r3
  456138:	e58d301c 	str	r3, [sp, #28]
  45613c:	e59f3a98 	ldr	r3, [pc, #2712]	; 456bdc <_ZN11Preferences12LoadAndApplyEb+0xbe0>
  456140:	e58d2014 	str	r2, [sp, #20]
  456144:	e08f3003 	add	r3, pc, r3
  456148:	e58d3020 	str	r3, [sp, #32]
  45614c:	e59f3a8c 	ldr	r3, [pc, #2700]	; 456be0 <_ZN11Preferences12LoadAndApplyEb+0xbe4>
  456150:	e08f3003 	add	r3, pc, r3
  456154:	e58d3028 	str	r3, [sp, #40]
  456158:	e59f3a84 	ldr	r3, [pc, #2692]	; 456be4 <_ZN11Preferences12LoadAndApplyEb+0xbe8>
  45615c:	e08f3003 	add	r3, pc, r3
  456160:	e58d3018 	str	r3, [sp, #24]
  456164:	e59f3a7c 	ldr	r3, [pc, #2684]	; 456be8 <_ZN11Preferences12LoadAndApplyEb+0xbec>
  456168:	e58d3024 	str	r3, [sp, #36]
  45616c:	e1a00007 	mov	r0, r7
  456170:	e1a0100b 	mov	r1, fp
  456174:	ebfff0f7 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  456178:	e3500000 	cmp	r0, #0	; 0x0
  45617c:	0a000030 	beq	456244 <_ZN11Preferences12LoadAndApplyEb+0x248>
  456180:	e59d3078 	ldr	r3, [sp, #120]
  456184:	e3530009 	cmp	r3, #9	; 0x9
  456188:	0a000048 	beq	4562b0 <_ZN11Preferences12LoadAndApplyEb+0x2b4>
  45618c:	da000060 	ble	456314 <_ZN11Preferences12LoadAndApplyEb+0x318>
  456190:	e3530011 	cmp	r3, #17	; 0x11
  456194:	ca0000dc 	bgt	45650c <_ZN11Preferences12LoadAndApplyEb+0x510>
  456198:	e353000f 	cmp	r3, #15	; 0xf
  45619c:	aa0000c7 	bge	4564c0 <_ZN11Preferences12LoadAndApplyEb+0x4c4>
  4561a0:	e353000c 	cmp	r3, #12	; 0xc
  4561a4:	0a0000a5 	beq	456440 <_ZN11Preferences12LoadAndApplyEb+0x444>
  4561a8:	ca000222 	bgt	456a38 <_ZN11Preferences12LoadAndApplyEb+0xa3c>
  4561ac:	e353000a 	cmp	r3, #10	; 0xa
  4561b0:	0a0000b6 	beq	456490 <_ZN11Preferences12LoadAndApplyEb+0x494>
  4561b4:	e353000b 	cmp	r3, #11	; 0xb
  4561b8:	1a00005f 	bne	45633c <_ZN11Preferences12LoadAndApplyEb+0x340>
  4561bc:	e59f0a28 	ldr	r0, [pc, #2600]	; 456bec <_ZN11Preferences12LoadAndApplyEb+0xbf0>
  4561c0:	e08f0000 	add	r0, pc, r0
  4561c4:	eb12bb4f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4561c8:	e59f3a20 	ldr	r3, [pc, #2592]	; 456bf0 <_ZN11Preferences12LoadAndApplyEb+0xbf4>
  4561cc:	e28d1040 	add	r1, sp, #64	; 0x40
  4561d0:	e1a00007 	mov	r0, r7
  4561d4:	e241100c 	sub	r1, r1, #12	; 0xc
  4561d8:	e7943003 	ldr	r3, [r4, r3]
  4561dc:	e2833008 	add	r3, r3, #8	; 0x8
  4561e0:	e58d3034 	str	r3, [sp, #52]
  4561e4:	ebfff106 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4561e8:	e2505000 	subs	r5, r0, #0	; 0x0
  4561ec:	1a00012a 	bne	45669c <_ZN11Preferences12LoadAndApplyEb+0x6a0>
  4561f0:	e59f09fc 	ldr	r0, [pc, #2556]	; 456bf4 <_ZN11Preferences12LoadAndApplyEb+0xbf8>
  4561f4:	e08f0000 	add	r0, pc, r0
  4561f8:	eb12bb42 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4561fc:	e794300a 	ldr	r3, [r4, sl]
  456200:	e2833008 	add	r3, r3, #8	; 0x8
  456204:	e58d3034 	str	r3, [sp, #52]
  456208:	ea00003b 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  45620c:	e1a00007 	mov	r0, r7
  456210:	e3a01000 	mov	r1, #0	; 0x0
  456214:	ebfff0a9 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  456218:	e1a00006 	mov	r0, r6
  45621c:	eb037edd 	bl	535d98 <_ZN10FileStream5CloseEv>
  456220:	e59f09d0 	ldr	r0, [pc, #2512]	; 456bf8 <_ZN11Preferences12LoadAndApplyEb+0xbfc>
  456224:	e3a05000 	mov	r5, #0	; 0x0
  456228:	e08f0000 	add	r0, pc, r0
  45622c:	eb12bb35 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456230:	e59f39c4 	ldr	r3, [pc, #2500]	; 456bfc <_ZN11Preferences12LoadAndApplyEb+0xc00>
  456234:	e7943003 	ldr	r3, [r4, r3]
  456238:	e2833008 	add	r3, r3, #8	; 0x8
  45623c:	e58d3064 	str	r3, [sp, #100]
  456240:	eaffff8a 	b	456070 <_ZN11Preferences12LoadAndApplyEb+0x74>
  456244:	e3a05001 	mov	r5, #1	; 0x1
  456248:	e59d3014 	ldr	r3, [sp, #20]
  45624c:	e7949003 	ldr	r9, [r4, r3]
  456250:	ea000001 	b	45625c <_ZN11Preferences12LoadAndApplyEb+0x260>
  456254:	e1a00009 	mov	r0, r9
  456258:	eb002748 	bl	45ff80 <_ZN18AchievementManager23popCompletedAchievementEv>
  45625c:	e1a00009 	mov	r0, r9
  456260:	eb002734 	bl	45ff38 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>
  456264:	e3500000 	cmp	r0, #0	; 0x0
  456268:	1afffff9 	bne	456254 <_ZN11Preferences12LoadAndApplyEb+0x258>
  45626c:	e1a0b000 	mov	fp, r0
  456270:	e59d0010 	ldr	r0, [sp, #16]
  456274:	ebffeff5 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  456278:	e794300a 	ldr	r3, [r4, sl]
  45627c:	e1a0100b 	mov	r1, fp
  456280:	e1a00007 	mov	r0, r7
  456284:	e2833008 	add	r3, r3, #8	; 0x8
  456288:	e58d3074 	str	r3, [sp, #116]
  45628c:	e58d3054 	str	r3, [sp, #84]
  456290:	ebfff08a 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  456294:	e1a00006 	mov	r0, r6
  456298:	eb037ebe 	bl	535d98 <_ZN10FileStream5CloseEv>
  45629c:	e3550000 	cmp	r5, #0	; 0x0
  4562a0:	0a000018 	beq	456308 <_ZN11Preferences12LoadAndApplyEb+0x30c>
  4562a4:	e59f0954 	ldr	r0, [pc, #2388]	; 456c00 <_ZN11Preferences12LoadAndApplyEb+0xc04>
  4562a8:	e08f0000 	add	r0, pc, r0
  4562ac:	eaffffde 	b	45622c <_ZN11Preferences12LoadAndApplyEb+0x230>
  4562b0:	e59f094c 	ldr	r0, [pc, #2380]	; 456c04 <_ZN11Preferences12LoadAndApplyEb+0xc08>
  4562b4:	e08f0000 	add	r0, pc, r0
  4562b8:	eb12bb12 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4562bc:	e59f392c 	ldr	r3, [pc, #2348]	; 456bf0 <_ZN11Preferences12LoadAndApplyEb+0xbf4>
  4562c0:	e28d1040 	add	r1, sp, #64	; 0x40
  4562c4:	e1a00007 	mov	r0, r7
  4562c8:	e241100c 	sub	r1, r1, #12	; 0xc
  4562cc:	e7943003 	ldr	r3, [r4, r3]
  4562d0:	e2833008 	add	r3, r3, #8	; 0x8
  4562d4:	e58d3034 	str	r3, [sp, #52]
  4562d8:	ebfff0c9 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4562dc:	e2505000 	subs	r5, r0, #0	; 0x0
  4562e0:	1a0000d7 	bne	456644 <_ZN11Preferences12LoadAndApplyEb+0x648>
  4562e4:	e59f091c 	ldr	r0, [pc, #2332]	; 456c08 <_ZN11Preferences12LoadAndApplyEb+0xc0c>
  4562e8:	e08f0000 	add	r0, pc, r0
  4562ec:	eb12bb05 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4562f0:	e794300a 	ldr	r3, [r4, sl]
  4562f4:	e2833008 	add	r3, r3, #8	; 0x8
  4562f8:	e58d3034 	str	r3, [sp, #52]
  4562fc:	e3550000 	cmp	r5, #0	; 0x0
  456300:	0affffd0 	beq	456248 <_ZN11Preferences12LoadAndApplyEb+0x24c>
  456304:	eaffff98 	b	45616c <_ZN11Preferences12LoadAndApplyEb+0x170>
  456308:	e59f08fc 	ldr	r0, [pc, #2300]	; 456c0c <_ZN11Preferences12LoadAndApplyEb+0xc10>
  45630c:	e08f0000 	add	r0, pc, r0
  456310:	eaffffc5 	b	45622c <_ZN11Preferences12LoadAndApplyEb+0x230>
  456314:	e3530003 	cmp	r3, #3	; 0x3
  456318:	0a00002e 	beq	4563d8 <_ZN11Preferences12LoadAndApplyEb+0x3dc>
  45631c:	ca000109 	bgt	456748 <_ZN11Preferences12LoadAndApplyEb+0x74c>
  456320:	e3530000 	cmp	r3, #0	; 0x0
  456324:	0a000038 	beq	45640c <_ZN11Preferences12LoadAndApplyEb+0x410>
  456328:	da0001fe 	ble	456b28 <_ZN11Preferences12LoadAndApplyEb+0xb2c>
  45632c:	e3530001 	cmp	r3, #1	; 0x1
  456330:	0a00001b 	beq	4563a4 <_ZN11Preferences12LoadAndApplyEb+0x3a8>
  456334:	e3530002 	cmp	r3, #2	; 0x2
  456338:	0a00000c 	beq	456370 <_ZN11Preferences12LoadAndApplyEb+0x374>
  45633c:	e59f08cc 	ldr	r0, [pc, #2252]	; 456c10 <_ZN11Preferences12LoadAndApplyEb+0xc14>
  456340:	e08f0000 	add	r0, pc, r0
  456344:	eb12baef 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456348:	e28d1060 	add	r1, sp, #96	; 0x60
  45634c:	e241100c 	sub	r1, r1, #12	; 0xc
  456350:	e1a00007 	mov	r0, r7
  456354:	ebfff0aa 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456358:	e2505000 	subs	r5, r0, #0	; 0x0
  45635c:	1a0000a6 	bne	4565fc <_ZN11Preferences12LoadAndApplyEb+0x600>
  456360:	e59f08ac 	ldr	r0, [pc, #2220]	; 456c14 <_ZN11Preferences12LoadAndApplyEb+0xc18>
  456364:	e08f0000 	add	r0, pc, r0
  456368:	eb12bae6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45636c:	eaffffe2 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456370:	e59f08a0 	ldr	r0, [pc, #2208]	; 456c18 <_ZN11Preferences12LoadAndApplyEb+0xc1c>
  456374:	e08f0000 	add	r0, pc, r0
  456378:	eb12bae2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45637c:	e28d1060 	add	r1, sp, #96	; 0x60
  456380:	e241100c 	sub	r1, r1, #12	; 0xc
  456384:	e1a00007 	mov	r0, r7
  456388:	ebfff09d 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45638c:	e2505000 	subs	r5, r0, #0	; 0x0
  456390:	1a00009e 	bne	456610 <_ZN11Preferences12LoadAndApplyEb+0x614>
  456394:	e59f0880 	ldr	r0, [pc, #2176]	; 456c1c <_ZN11Preferences12LoadAndApplyEb+0xc20>
  456398:	e08f0000 	add	r0, pc, r0
  45639c:	eb12bad9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4563a0:	eaffffd5 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  4563a4:	e59f0874 	ldr	r0, [pc, #2164]	; 456c20 <_ZN11Preferences12LoadAndApplyEb+0xc24>
  4563a8:	e08f0000 	add	r0, pc, r0
  4563ac:	eb12bad5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4563b0:	e28d1060 	add	r1, sp, #96	; 0x60
  4563b4:	e241100c 	sub	r1, r1, #12	; 0xc
  4563b8:	e1a00007 	mov	r0, r7
  4563bc:	ebfff090 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4563c0:	e2505000 	subs	r5, r0, #0	; 0x0
  4563c4:	1a0000aa 	bne	456674 <_ZN11Preferences12LoadAndApplyEb+0x678>
  4563c8:	e59f0854 	ldr	r0, [pc, #2132]	; 456c24 <_ZN11Preferences12LoadAndApplyEb+0xc28>
  4563cc:	e08f0000 	add	r0, pc, r0
  4563d0:	eb12bacc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4563d4:	eaffffc8 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  4563d8:	e59f0848 	ldr	r0, [pc, #2120]	; 456c28 <_ZN11Preferences12LoadAndApplyEb+0xc2c>
  4563dc:	e08f0000 	add	r0, pc, r0
  4563e0:	eb12bac8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4563e4:	e28d1060 	add	r1, sp, #96	; 0x60
  4563e8:	e241100c 	sub	r1, r1, #12	; 0xc
  4563ec:	e1a00007 	mov	r0, r7
  4563f0:	ebfff083 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4563f4:	e2505000 	subs	r5, r0, #0	; 0x0
  4563f8:	1a0000a2 	bne	456688 <_ZN11Preferences12LoadAndApplyEb+0x68c>
  4563fc:	e59f0828 	ldr	r0, [pc, #2088]	; 456c2c <_ZN11Preferences12LoadAndApplyEb+0xc30>
  456400:	e08f0000 	add	r0, pc, r0
  456404:	eb12babf 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456408:	eaffffbb 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  45640c:	e59f081c 	ldr	r0, [pc, #2076]	; 456c30 <_ZN11Preferences12LoadAndApplyEb+0xc34>
  456410:	e08f0000 	add	r0, pc, r0
  456414:	eb12babb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456418:	e28d1060 	add	r1, sp, #96	; 0x60
  45641c:	e241100c 	sub	r1, r1, #12	; 0xc
  456420:	e1a00007 	mov	r0, r7
  456424:	ebfff076 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456428:	e2505000 	subs	r5, r0, #0	; 0x0
  45642c:	1a0000af 	bne	4566f0 <_ZN11Preferences12LoadAndApplyEb+0x6f4>
  456430:	e59f07fc 	ldr	r0, [pc, #2044]	; 456c34 <_ZN11Preferences12LoadAndApplyEb+0xc38>
  456434:	e08f0000 	add	r0, pc, r0
  456438:	eb12bab2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45643c:	eaffffae 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456440:	e59f07f0 	ldr	r0, [pc, #2032]	; 456c38 <_ZN11Preferences12LoadAndApplyEb+0xc3c>
  456444:	e08f0000 	add	r0, pc, r0
  456448:	eb12baae 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45644c:	e59f379c 	ldr	r3, [pc, #1948]	; 456bf0 <_ZN11Preferences12LoadAndApplyEb+0xbf4>
  456450:	e28d1040 	add	r1, sp, #64	; 0x40
  456454:	e1a00007 	mov	r0, r7
  456458:	e241100c 	sub	r1, r1, #12	; 0xc
  45645c:	e7943003 	ldr	r3, [r4, r3]
  456460:	e2833008 	add	r3, r3, #8	; 0x8
  456464:	e58d3034 	str	r3, [sp, #52]
  456468:	ebfff065 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45646c:	e2505000 	subs	r5, r0, #0	; 0x0
  456470:	1a000091 	bne	4566bc <_ZN11Preferences12LoadAndApplyEb+0x6c0>
  456474:	e59f07c0 	ldr	r0, [pc, #1984]	; 456c3c <_ZN11Preferences12LoadAndApplyEb+0xc40>
  456478:	e08f0000 	add	r0, pc, r0
  45647c:	eb12baa1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456480:	e794300a 	ldr	r3, [r4, sl]
  456484:	e2833008 	add	r3, r3, #8	; 0x8
  456488:	e58d3034 	str	r3, [sp, #52]
  45648c:	eaffff9a 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456490:	e59f07a8 	ldr	r0, [pc, #1960]	; 456c40 <_ZN11Preferences12LoadAndApplyEb+0xc44>
  456494:	e08f0000 	add	r0, pc, r0
  456498:	eb12ba9a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45649c:	e1a00007 	mov	r0, r7
  4564a0:	e59d1010 	ldr	r1, [sp, #16]
  4564a4:	ebfff056 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4564a8:	e2505000 	subs	r5, r0, #0	; 0x0
  4564ac:	1a000094 	bne	456704 <_ZN11Preferences12LoadAndApplyEb+0x708>
  4564b0:	e59f078c 	ldr	r0, [pc, #1932]	; 456c44 <_ZN11Preferences12LoadAndApplyEb+0xc48>
  4564b4:	e08f0000 	add	r0, pc, r0
  4564b8:	eb12ba92 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4564bc:	eaffff8e 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  4564c0:	e59f0780 	ldr	r0, [pc, #1920]	; 456c48 <_ZN11Preferences12LoadAndApplyEb+0xc4c>
  4564c4:	e08f0000 	add	r0, pc, r0
  4564c8:	eb12ba8e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4564cc:	e7943009 	ldr	r3, [r4, r9]
  4564d0:	e28d1040 	add	r1, sp, #64	; 0x40
  4564d4:	e1a00007 	mov	r0, r7
  4564d8:	e241100c 	sub	r1, r1, #12	; 0xc
  4564dc:	e2833008 	add	r3, r3, #8	; 0x8
  4564e0:	e58d3034 	str	r3, [sp, #52]
  4564e4:	ebfff046 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4564e8:	e2505000 	subs	r5, r0, #0	; 0x0
  4564ec:	1a000090 	bne	456734 <_ZN11Preferences12LoadAndApplyEb+0x738>
  4564f0:	e59f0754 	ldr	r0, [pc, #1876]	; 456c4c <_ZN11Preferences12LoadAndApplyEb+0xc50>
  4564f4:	e08f0000 	add	r0, pc, r0
  4564f8:	eb12ba82 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4564fc:	e794300a 	ldr	r3, [r4, sl]
  456500:	e2833008 	add	r3, r3, #8	; 0x8
  456504:	e58d3034 	str	r3, [sp, #52]
  456508:	eaffff7b 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  45650c:	e3530013 	cmp	r3, #19	; 0x13
  456510:	0a00000a 	beq	456540 <_ZN11Preferences12LoadAndApplyEb+0x544>
  456514:	ba000027 	blt	4565b8 <_ZN11Preferences12LoadAndApplyEb+0x5bc>
  456518:	e3530014 	cmp	r3, #20	; 0x14
  45651c:	0a000018 	beq	456584 <_ZN11Preferences12LoadAndApplyEb+0x588>
  456520:	e3002bad 	movw	r2, #2989	; 0xbad
  456524:	e1530002 	cmp	r3, r2
  456528:	1affff83 	bne	45633c <_ZN11Preferences12LoadAndApplyEb+0x340>
  45652c:	e59f071c 	ldr	r0, [pc, #1820]	; 456c50 <_ZN11Preferences12LoadAndApplyEb+0xc54>
  456530:	e3a05001 	mov	r5, #1	; 0x1
  456534:	e08f0000 	add	r0, pc, r0
  456538:	eb12ba72 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45653c:	eaffff41 	b	456248 <_ZN11Preferences12LoadAndApplyEb+0x24c>
  456540:	e59f36a8 	ldr	r3, [pc, #1704]	; 456bf0 <_ZN11Preferences12LoadAndApplyEb+0xbf4>
  456544:	e28d1040 	add	r1, sp, #64	; 0x40
  456548:	e241100c 	sub	r1, r1, #12	; 0xc
  45654c:	e1a00007 	mov	r0, r7
  456550:	e7943003 	ldr	r3, [r4, r3]
  456554:	e2833008 	add	r3, r3, #8	; 0x8
  456558:	e58d3034 	str	r3, [sp, #52]
  45655c:	ebfff028 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456560:	e2505000 	subs	r5, r0, #0	; 0x0
  456564:	159f36e8 	ldrne	r3, [pc, #1768]	; 456c54 <_ZN11Preferences12LoadAndApplyEb+0xc58>
  456568:	15dd2040 	ldrbne	r2, [sp, #64]
  45656c:	17943003 	ldrne	r3, [r4, r3]
  456570:	15c32000 	strbne	r2, [r3]
  456574:	e794300a 	ldr	r3, [r4, sl]
  456578:	e2833008 	add	r3, r3, #8	; 0x8
  45657c:	e58d3034 	str	r3, [sp, #52]
  456580:	eaffff5d 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456584:	e7943009 	ldr	r3, [r4, r9]
  456588:	e28d1040 	add	r1, sp, #64	; 0x40
  45658c:	e241100c 	sub	r1, r1, #12	; 0xc
  456590:	e1a00007 	mov	r0, r7
  456594:	e2833008 	add	r3, r3, #8	; 0x8
  456598:	e58d3034 	str	r3, [sp, #52]
  45659c:	ebfff018 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4565a0:	e2505000 	subs	r5, r0, #0	; 0x0
  4565a4:	159d2024 	ldrne	r2, [sp, #36]
  4565a8:	17943002 	ldrne	r3, [r4, r2]
  4565ac:	159d2040 	ldrne	r2, [sp, #64]
  4565b0:	15832000 	strne	r2, [r3]
  4565b4:	eaffffee 	b	456574 <_ZN11Preferences12LoadAndApplyEb+0x578>
  4565b8:	e59d001c 	ldr	r0, [sp, #28]
  4565bc:	eb12ba51 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4565c0:	e7943009 	ldr	r3, [r4, r9]
  4565c4:	e28d1040 	add	r1, sp, #64	; 0x40
  4565c8:	e1a00007 	mov	r0, r7
  4565cc:	e241100c 	sub	r1, r1, #12	; 0xc
  4565d0:	e2833008 	add	r3, r3, #8	; 0x8
  4565d4:	e58d3034 	str	r3, [sp, #52]
  4565d8:	ebfff009 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4565dc:	e2505000 	subs	r5, r0, #0	; 0x0
  4565e0:	1a00000f 	bne	456624 <_ZN11Preferences12LoadAndApplyEb+0x628>
  4565e4:	e59d0020 	ldr	r0, [sp, #32]
  4565e8:	eb12ba46 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4565ec:	e794300a 	ldr	r3, [r4, sl]
  4565f0:	e2833008 	add	r3, r3, #8	; 0x8
  4565f4:	e58d3034 	str	r3, [sp, #52]
  4565f8:	eaffff3f 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  4565fc:	e59f0654 	ldr	r0, [pc, #1620]	; 456c58 <_ZN11Preferences12LoadAndApplyEb+0xc5c>
  456600:	e59d1060 	ldr	r1, [sp, #96]
  456604:	e08f0000 	add	r0, pc, r0
  456608:	eb12ba3e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45660c:	eaffff53 	b	456360 <_ZN11Preferences12LoadAndApplyEb+0x364>
  456610:	e59f0644 	ldr	r0, [pc, #1604]	; 456c5c <_ZN11Preferences12LoadAndApplyEb+0xc60>
  456614:	e59d1060 	ldr	r1, [sp, #96]
  456618:	e08f0000 	add	r0, pc, r0
  45661c:	eb12ba39 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456620:	eaffff5b 	b	456394 <_ZN11Preferences12LoadAndApplyEb+0x398>
  456624:	e59f2594 	ldr	r2, [pc, #1428]	; 456bc0 <_ZN11Preferences12LoadAndApplyEb+0xbc4>
  456628:	e59d3040 	ldr	r3, [sp, #64]
  45662c:	e59d0028 	ldr	r0, [sp, #40]
  456630:	e7942002 	ldr	r2, [r4, r2]
  456634:	e1a01003 	mov	r1, r3
  456638:	e5823000 	str	r3, [r2]
  45663c:	eb12ba31 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456640:	eaffffe7 	b	4565e4 <_ZN11Preferences12LoadAndApplyEb+0x5e8>
  456644:	eb002a14 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  456648:	e5dd3040 	ldrb	r3, [sp, #64]
  45664c:	e3530000 	cmp	r3, #0	; 0x0
  456650:	e5903000 	ldr	r3, [r0]
  456654:	13833001 	orrne	r3, r3, #1	; 0x1
  456658:	03c33001 	biceq	r3, r3, #1	; 0x1
  45665c:	e5803000 	str	r3, [r0]
  456660:	e59f05f8 	ldr	r0, [pc, #1528]	; 456c60 <_ZN11Preferences12LoadAndApplyEb+0xc64>
  456664:	e5dd1040 	ldrb	r1, [sp, #64]
  456668:	e08f0000 	add	r0, pc, r0
  45666c:	eb12ba25 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456670:	eaffff1b 	b	4562e4 <_ZN11Preferences12LoadAndApplyEb+0x2e8>
  456674:	e59f05e8 	ldr	r0, [pc, #1512]	; 456c64 <_ZN11Preferences12LoadAndApplyEb+0xc68>
  456678:	e59d1060 	ldr	r1, [sp, #96]
  45667c:	e08f0000 	add	r0, pc, r0
  456680:	eb12ba20 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456684:	eaffff4f 	b	4563c8 <_ZN11Preferences12LoadAndApplyEb+0x3cc>
  456688:	e59f05d8 	ldr	r0, [pc, #1496]	; 456c68 <_ZN11Preferences12LoadAndApplyEb+0xc6c>
  45668c:	e59d1060 	ldr	r1, [sp, #96]
  456690:	e08f0000 	add	r0, pc, r0
  456694:	eb12ba1b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456698:	eaffff57 	b	4563fc <_ZN11Preferences12LoadAndApplyEb+0x400>
  45669c:	ebfce8da 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4566a0:	e5dd3040 	ldrb	r3, [sp, #64]
  4566a4:	e5c030ca 	strb	r3, [r0, #202]
  4566a8:	e59f05bc 	ldr	r0, [pc, #1468]	; 456c6c <_ZN11Preferences12LoadAndApplyEb+0xc70>
  4566ac:	e5dd1040 	ldrb	r1, [sp, #64]
  4566b0:	e08f0000 	add	r0, pc, r0
  4566b4:	eb12ba13 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4566b8:	eafffecc 	b	4561f0 <_ZN11Preferences12LoadAndApplyEb+0x1f4>
  4566bc:	ebfce8d2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4566c0:	e5dd3040 	ldrb	r3, [sp, #64]
  4566c4:	e3530000 	cmp	r3, #0	; 0x0
  4566c8:	e5c030cb 	strb	r3, [r0, #203]
  4566cc:	0a000096 	beq	45692c <_ZN11Preferences12LoadAndApplyEb+0x930>
  4566d0:	ebff6afb 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  4566d4:	e3a01001 	mov	r1, #1	; 0x1
  4566d8:	ebff6b88 	bl	431500 <_ZN10GPSManager14showMissionGPSEb>
  4566dc:	e59f058c 	ldr	r0, [pc, #1420]	; 456c70 <_ZN11Preferences12LoadAndApplyEb+0xc74>
  4566e0:	e5dd1040 	ldrb	r1, [sp, #64]
  4566e4:	e08f0000 	add	r0, pc, r0
  4566e8:	eb12ba06 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4566ec:	eaffff60 	b	456474 <_ZN11Preferences12LoadAndApplyEb+0x478>
  4566f0:	e59f057c 	ldr	r0, [pc, #1404]	; 456c74 <_ZN11Preferences12LoadAndApplyEb+0xc78>
  4566f4:	e59d1060 	ldr	r1, [sp, #96]
  4566f8:	e08f0000 	add	r0, pc, r0
  4566fc:	eb12ba01 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456700:	eaffff4a 	b	456430 <_ZN11Preferences12LoadAndApplyEb+0x434>
  456704:	ebfce989 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  456708:	e59d1050 	ldr	r1, [sp, #80]
  45670c:	eb03ac96 	bl	54196c <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc>
  456710:	e58d000c 	str	r0, [sp, #12]
  456714:	ebfce985 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  456718:	e59d100c 	ldr	r1, [sp, #12]
  45671c:	eb03ad2e 	bl	541bdc <_ZN12SoundManager11setPlaylistEi>
  456720:	e59f0550 	ldr	r0, [pc, #1360]	; 456c78 <_ZN11Preferences12LoadAndApplyEb+0xc7c>
  456724:	e59d1050 	ldr	r1, [sp, #80]
  456728:	e08f0000 	add	r0, pc, r0
  45672c:	eb12b9f5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456730:	eaffff5e 	b	4564b0 <_ZN11Preferences12LoadAndApplyEb+0x4b4>
  456734:	e59f0540 	ldr	r0, [pc, #1344]	; 456c7c <_ZN11Preferences12LoadAndApplyEb+0xc80>
  456738:	e59d1040 	ldr	r1, [sp, #64]
  45673c:	e08f0000 	add	r0, pc, r0
  456740:	eb12b9f0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456744:	eaffff69 	b	4564f0 <_ZN11Preferences12LoadAndApplyEb+0x4f4>
  456748:	e3530006 	cmp	r3, #6	; 0x6
  45674c:	0a000011 	beq	456798 <_ZN11Preferences12LoadAndApplyEb+0x79c>
  456750:	ca000079 	bgt	45693c <_ZN11Preferences12LoadAndApplyEb+0x940>
  456754:	e3530004 	cmp	r3, #4	; 0x4
  456758:	0a000021 	beq	4567e4 <_ZN11Preferences12LoadAndApplyEb+0x7e8>
  45675c:	e3530005 	cmp	r3, #5	; 0x5
  456760:	1afffef5 	bne	45633c <_ZN11Preferences12LoadAndApplyEb+0x340>
  456764:	e59f0514 	ldr	r0, [pc, #1300]	; 456c80 <_ZN11Preferences12LoadAndApplyEb+0xc84>
  456768:	e08f0000 	add	r0, pc, r0
  45676c:	eb12b9e5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456770:	e28d1060 	add	r1, sp, #96	; 0x60
  456774:	e241100c 	sub	r1, r1, #12	; 0xc
  456778:	e1a00007 	mov	r0, r7
  45677c:	ebffefa0 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456780:	e2505000 	subs	r5, r0, #0	; 0x0
  456784:	1a000023 	bne	456818 <_ZN11Preferences12LoadAndApplyEb+0x81c>
  456788:	e59f04f4 	ldr	r0, [pc, #1268]	; 456c84 <_ZN11Preferences12LoadAndApplyEb+0xc88>
  45678c:	e08f0000 	add	r0, pc, r0
  456790:	eb12b9dc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456794:	eafffed8 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456798:	e59f04e8 	ldr	r0, [pc, #1256]	; 456c88 <_ZN11Preferences12LoadAndApplyEb+0xc8c>
  45679c:	e08f0000 	add	r0, pc, r0
  4567a0:	eb12b9d8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4567a4:	e7943009 	ldr	r3, [r4, r9]
  4567a8:	e28d1040 	add	r1, sp, #64	; 0x40
  4567ac:	e1a00007 	mov	r0, r7
  4567b0:	e241100c 	sub	r1, r1, #12	; 0xc
  4567b4:	e2833008 	add	r3, r3, #8	; 0x8
  4567b8:	e58d3034 	str	r3, [sp, #52]
  4567bc:	ebffef90 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4567c0:	e2505000 	subs	r5, r0, #0	; 0x0
  4567c4:	1a00001d 	bne	456840 <_ZN11Preferences12LoadAndApplyEb+0x844>
  4567c8:	e59f04bc 	ldr	r0, [pc, #1212]	; 456c8c <_ZN11Preferences12LoadAndApplyEb+0xc90>
  4567cc:	e08f0000 	add	r0, pc, r0
  4567d0:	eb12b9cc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4567d4:	e794300a 	ldr	r3, [r4, sl]
  4567d8:	e2833008 	add	r3, r3, #8	; 0x8
  4567dc:	e58d3034 	str	r3, [sp, #52]
  4567e0:	eafffec5 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  4567e4:	e59f04a4 	ldr	r0, [pc, #1188]	; 456c90 <_ZN11Preferences12LoadAndApplyEb+0xc94>
  4567e8:	e08f0000 	add	r0, pc, r0
  4567ec:	eb12b9c5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4567f0:	e28d1060 	add	r1, sp, #96	; 0x60
  4567f4:	e241100c 	sub	r1, r1, #12	; 0xc
  4567f8:	e1a00007 	mov	r0, r7
  4567fc:	ebffef80 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456800:	e2505000 	subs	r5, r0, #0	; 0x0
  456804:	1a000008 	bne	45682c <_ZN11Preferences12LoadAndApplyEb+0x830>
  456808:	e59f0484 	ldr	r0, [pc, #1156]	; 456c94 <_ZN11Preferences12LoadAndApplyEb+0xc98>
  45680c:	e08f0000 	add	r0, pc, r0
  456810:	eb12b9bc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456814:	eafffeb8 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456818:	e59f0478 	ldr	r0, [pc, #1144]	; 456c98 <_ZN11Preferences12LoadAndApplyEb+0xc9c>
  45681c:	e59d1060 	ldr	r1, [sp, #96]
  456820:	e08f0000 	add	r0, pc, r0
  456824:	eb12b9b7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456828:	eaffffd6 	b	456788 <_ZN11Preferences12LoadAndApplyEb+0x78c>
  45682c:	e59f0468 	ldr	r0, [pc, #1128]	; 456c9c <_ZN11Preferences12LoadAndApplyEb+0xca0>
  456830:	e59d1060 	ldr	r1, [sp, #96]
  456834:	e08f0000 	add	r0, pc, r0
  456838:	eb12b9b2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45683c:	eafffff1 	b	456808 <_ZN11Preferences12LoadAndApplyEb+0x80c>
  456840:	ebfce871 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  456844:	e59d2040 	ldr	r2, [sp, #64]
  456848:	e580205c 	str	r2, [r0, #92]
  45684c:	e3520005 	cmp	r2, #5	; 0x5
  456850:	908ff102 	addls	pc, pc, r2, lsl #2
  456854:	ea000031 	b	456920 <_ZN11Preferences12LoadAndApplyEb+0x924>
  456858:	ea00002b 	b	45690c <_ZN11Preferences12LoadAndApplyEb+0x910>
  45685c:	ea000025 	b	4568f8 <_ZN11Preferences12LoadAndApplyEb+0x8fc>
  456860:	ea00001f 	b	4568e4 <_ZN11Preferences12LoadAndApplyEb+0x8e8>
  456864:	ea000019 	b	4568d0 <_ZN11Preferences12LoadAndApplyEb+0x8d4>
  456868:	ea00000e 	b	4568a8 <_ZN11Preferences12LoadAndApplyEb+0x8ac>
  45686c:	eaffffff 	b	456870 <_ZN11Preferences12LoadAndApplyEb+0x874>
  456870:	e58d000c 	str	r0, [sp, #12]
  456874:	ebfcd09f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  456878:	e59d300c 	ldr	r3, [sp, #12]
  45687c:	e5931034 	ldr	r1, [r3, #52]
  456880:	ebff22a2 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  456884:	ebfcd09b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  456888:	e59d300c 	ldr	r3, [sp, #12]
  45688c:	e5931054 	ldr	r1, [r3, #84]
  456890:	ebff2331 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  456894:	e59f0404 	ldr	r0, [pc, #1028]	; 456ca0 <_ZN11Preferences12LoadAndApplyEb+0xca4>
  456898:	e59d1040 	ldr	r1, [sp, #64]
  45689c:	e08f0000 	add	r0, pc, r0
  4568a0:	eb12b998 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4568a4:	eaffffc7 	b	4567c8 <_ZN11Preferences12LoadAndApplyEb+0x7cc>
  4568a8:	e58d000c 	str	r0, [sp, #12]
  4568ac:	ebfcd091 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4568b0:	e59d300c 	ldr	r3, [sp, #12]
  4568b4:	e5931034 	ldr	r1, [r3, #52]
  4568b8:	ebff2294 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  4568bc:	ebfcd08d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4568c0:	e59d300c 	ldr	r3, [sp, #12]
  4568c4:	e593104c 	ldr	r1, [r3, #76]
  4568c8:	ebff2323 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  4568cc:	eafffff0 	b	456894 <_ZN11Preferences12LoadAndApplyEb+0x898>
  4568d0:	e58d000c 	str	r0, [sp, #12]
  4568d4:	ebfcd087 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4568d8:	e59d300c 	ldr	r3, [sp, #12]
  4568dc:	e5931044 	ldr	r1, [r3, #68]
  4568e0:	eafffff4 	b	4568b8 <_ZN11Preferences12LoadAndApplyEb+0x8bc>
  4568e4:	e58d000c 	str	r0, [sp, #12]
  4568e8:	ebfcd082 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4568ec:	e59d300c 	ldr	r3, [sp, #12]
  4568f0:	e5931044 	ldr	r1, [r3, #68]
  4568f4:	eaffffe1 	b	456880 <_ZN11Preferences12LoadAndApplyEb+0x884>
  4568f8:	e58d000c 	str	r0, [sp, #12]
  4568fc:	ebfcd07d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  456900:	e59d300c 	ldr	r3, [sp, #12]
  456904:	e593103c 	ldr	r1, [r3, #60]
  456908:	eaffffea 	b	4568b8 <_ZN11Preferences12LoadAndApplyEb+0x8bc>
  45690c:	e58d000c 	str	r0, [sp, #12]
  456910:	ebfcd078 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  456914:	e59d300c 	ldr	r3, [sp, #12]
  456918:	e593103c 	ldr	r1, [r3, #60]
  45691c:	eaffffd7 	b	456880 <_ZN11Preferences12LoadAndApplyEb+0x884>
  456920:	e3e02000 	mvn	r2, #0	; 0x0
  456924:	e580205c 	str	r2, [r0, #92]
  456928:	eaffffd9 	b	456894 <_ZN11Preferences12LoadAndApplyEb+0x898>
  45692c:	ebff6a64 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  456930:	e3a01001 	mov	r1, #1	; 0x1
  456934:	ebff6aef 	bl	4314f8 <_ZN10GPSManager14hideMissionGPSEb>
  456938:	eaffff67 	b	4566dc <_ZN11Preferences12LoadAndApplyEb+0x6e0>
  45693c:	e3530007 	cmp	r3, #7	; 0x7
  456940:	0a000014 	beq	456998 <_ZN11Preferences12LoadAndApplyEb+0x99c>
  456944:	e3530008 	cmp	r3, #8	; 0x8
  456948:	1afffe7b 	bne	45633c <_ZN11Preferences12LoadAndApplyEb+0x340>
  45694c:	e59f0350 	ldr	r0, [pc, #848]	; 456ca4 <_ZN11Preferences12LoadAndApplyEb+0xca8>
  456950:	e08f0000 	add	r0, pc, r0
  456954:	eb12b96b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456958:	e7943009 	ldr	r3, [r4, r9]
  45695c:	e28d1040 	add	r1, sp, #64	; 0x40
  456960:	e1a00007 	mov	r0, r7
  456964:	e241100c 	sub	r1, r1, #12	; 0xc
  456968:	e2833008 	add	r3, r3, #8	; 0x8
  45696c:	e58d3034 	str	r3, [sp, #52]
  456970:	ebffef23 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456974:	e2505000 	subs	r5, r0, #0	; 0x0
  456978:	1a00001a 	bne	4569e8 <_ZN11Preferences12LoadAndApplyEb+0x9ec>
  45697c:	e59f0324 	ldr	r0, [pc, #804]	; 456ca8 <_ZN11Preferences12LoadAndApplyEb+0xcac>
  456980:	e08f0000 	add	r0, pc, r0
  456984:	eb12b95f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456988:	e794300a 	ldr	r3, [r4, sl]
  45698c:	e2833008 	add	r3, r3, #8	; 0x8
  456990:	e58d3034 	str	r3, [sp, #52]
  456994:	eafffe58 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456998:	e59f030c 	ldr	r0, [pc, #780]	; 456cac <_ZN11Preferences12LoadAndApplyEb+0xcb0>
  45699c:	e08f0000 	add	r0, pc, r0
  4569a0:	eb12b958 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4569a4:	e59f3304 	ldr	r3, [pc, #772]	; 456cb0 <_ZN11Preferences12LoadAndApplyEb+0xcb4>
  4569a8:	e28d1040 	add	r1, sp, #64	; 0x40
  4569ac:	e1a00007 	mov	r0, r7
  4569b0:	e241100c 	sub	r1, r1, #12	; 0xc
  4569b4:	e7943003 	ldr	r3, [r4, r3]
  4569b8:	e2833008 	add	r3, r3, #8	; 0x8
  4569bc:	e58d3034 	str	r3, [sp, #52]
  4569c0:	ebffef0f 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4569c4:	e2505000 	subs	r5, r0, #0	; 0x0
  4569c8:	1a000010 	bne	456a10 <_ZN11Preferences12LoadAndApplyEb+0xa14>
  4569cc:	e59f02e0 	ldr	r0, [pc, #736]	; 456cb4 <_ZN11Preferences12LoadAndApplyEb+0xcb8>
  4569d0:	e08f0000 	add	r0, pc, r0
  4569d4:	eb12b94b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4569d8:	e794300a 	ldr	r3, [r4, sl]
  4569dc:	e2833008 	add	r3, r3, #8	; 0x8
  4569e0:	e58d3034 	str	r3, [sp, #52]
  4569e4:	eafffe44 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  4569e8:	e59d2014 	ldr	r2, [sp, #20]
  4569ec:	e59d1040 	ldr	r1, [sp, #64]
  4569f0:	e7940002 	ldr	r0, [r4, r2]
  4569f4:	e3a02000 	mov	r2, #0	; 0x0
  4569f8:	eb00249a 	bl	45fc68 <_ZN18AchievementManager19completeAchievementEib>
  4569fc:	e59f02b4 	ldr	r0, [pc, #692]	; 456cb8 <_ZN11Preferences12LoadAndApplyEb+0xcbc>
  456a00:	e59d1040 	ldr	r1, [sp, #64]
  456a04:	e08f0000 	add	r0, pc, r0
  456a08:	eb12b93e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456a0c:	eaffffda 	b	45697c <_ZN11Preferences12LoadAndApplyEb+0x980>
  456a10:	ebfce7fd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  456a14:	eddd7a10 	flds	s15, [sp, #64]
  456a18:	edc07a18 	fsts	s15, [r0, #96]
  456a1c:	e59f0298 	ldr	r0, [pc, #664]	; 456cbc <_ZN11Preferences12LoadAndApplyEb+0xcc0>
  456a20:	eddd7a10 	flds	s15, [sp, #64]
  456a24:	eeb76ae7 	fcvtds	d6, s15
  456a28:	e08f0000 	add	r0, pc, r0
  456a2c:	ec532b16 	vmov	r2, r3, d6
  456a30:	eb12b934 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456a34:	eaffffe4 	b	4569cc <_ZN11Preferences12LoadAndApplyEb+0x9d0>
  456a38:	e353000d 	cmp	r3, #13	; 0xd
  456a3c:	0a000013 	beq	456a90 <_ZN11Preferences12LoadAndApplyEb+0xa94>
  456a40:	e353000e 	cmp	r3, #14	; 0xe
  456a44:	1afffe3c 	bne	45633c <_ZN11Preferences12LoadAndApplyEb+0x340>
  456a48:	e59d0018 	ldr	r0, [sp, #24]
  456a4c:	eb12b92d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456a50:	e7943009 	ldr	r3, [r4, r9]
  456a54:	e28d1040 	add	r1, sp, #64	; 0x40
  456a58:	e1a00007 	mov	r0, r7
  456a5c:	e241100c 	sub	r1, r1, #12	; 0xc
  456a60:	e2833008 	add	r3, r3, #8	; 0x8
  456a64:	e58d3034 	str	r3, [sp, #52]
  456a68:	ebffeee5 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456a6c:	e2505000 	subs	r5, r0, #0	; 0x0
  456a70:	1a00001f 	bne	456af4 <_ZN11Preferences12LoadAndApplyEb+0xaf8>
  456a74:	e59f0244 	ldr	r0, [pc, #580]	; 456cc0 <_ZN11Preferences12LoadAndApplyEb+0xcc4>
  456a78:	e08f0000 	add	r0, pc, r0
  456a7c:	eb12b921 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456a80:	e794300a 	ldr	r3, [r4, sl]
  456a84:	e2833008 	add	r3, r3, #8	; 0x8
  456a88:	e58d3034 	str	r3, [sp, #52]
  456a8c:	eafffe1a 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456a90:	e59f322c 	ldr	r3, [pc, #556]	; 456cc4 <_ZN11Preferences12LoadAndApplyEb+0xcc8>
  456a94:	e7943003 	ldr	r3, [r4, r3]
  456a98:	e5933000 	ldr	r3, [r3]
  456a9c:	e3530000 	cmp	r3, #0	; 0x0
  456aa0:	0affffe8 	beq	456a48 <_ZN11Preferences12LoadAndApplyEb+0xa4c>
  456aa4:	e59f021c 	ldr	r0, [pc, #540]	; 456cc8 <_ZN11Preferences12LoadAndApplyEb+0xccc>
  456aa8:	e08f0000 	add	r0, pc, r0
  456aac:	eb12b915 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456ab0:	e59f3138 	ldr	r3, [pc, #312]	; 456bf0 <_ZN11Preferences12LoadAndApplyEb+0xbf4>
  456ab4:	e28d1040 	add	r1, sp, #64	; 0x40
  456ab8:	e1a00007 	mov	r0, r7
  456abc:	e241100c 	sub	r1, r1, #12	; 0xc
  456ac0:	e7943003 	ldr	r3, [r4, r3]
  456ac4:	e2833008 	add	r3, r3, #8	; 0x8
  456ac8:	e58d3034 	str	r3, [sp, #52]
  456acc:	ebffeecc 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456ad0:	e2505000 	subs	r5, r0, #0	; 0x0
  456ad4:	1a00000b 	bne	456b08 <_ZN11Preferences12LoadAndApplyEb+0xb0c>
  456ad8:	e59f01ec 	ldr	r0, [pc, #492]	; 456ccc <_ZN11Preferences12LoadAndApplyEb+0xcd0>
  456adc:	e08f0000 	add	r0, pc, r0
  456ae0:	eb12b908 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456ae4:	e794300a 	ldr	r3, [r4, sl]
  456ae8:	e2833008 	add	r3, r3, #8	; 0x8
  456aec:	e58d3034 	str	r3, [sp, #52]
  456af0:	eafffe01 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456af4:	e59f01d4 	ldr	r0, [pc, #468]	; 456cd0 <_ZN11Preferences12LoadAndApplyEb+0xcd4>
  456af8:	e59d1040 	ldr	r1, [sp, #64]
  456afc:	e08f0000 	add	r0, pc, r0
  456b00:	eb12b900 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456b04:	eaffffda 	b	456a74 <_ZN11Preferences12LoadAndApplyEb+0xa78>
  456b08:	ebfce7bf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  456b0c:	e5dd3040 	ldrb	r3, [sp, #64]
  456b10:	e5c030cc 	strb	r3, [r0, #204]
  456b14:	e59f01b8 	ldr	r0, [pc, #440]	; 456cd4 <_ZN11Preferences12LoadAndApplyEb+0xcd8>
  456b18:	e5dd1040 	ldrb	r1, [sp, #64]
  456b1c:	e08f0000 	add	r0, pc, r0
  456b20:	eb12b8f8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456b24:	eaffffeb 	b	456ad8 <_ZN11Preferences12LoadAndApplyEb+0xadc>
  456b28:	e3730001 	cmn	r3, #1	; 0x1
  456b2c:	1afffe02 	bne	45633c <_ZN11Preferences12LoadAndApplyEb+0x340>
  456b30:	e59f01a0 	ldr	r0, [pc, #416]	; 456cd8 <_ZN11Preferences12LoadAndApplyEb+0xcdc>
  456b34:	e08f0000 	add	r0, pc, r0
  456b38:	eb12b8f2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456b3c:	e28d1060 	add	r1, sp, #96	; 0x60
  456b40:	e241100c 	sub	r1, r1, #12	; 0xc
  456b44:	e1a00007 	mov	r0, r7
  456b48:	ebffeead 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456b4c:	e2505000 	subs	r5, r0, #0	; 0x0
  456b50:	1a000003 	bne	456b64 <_ZN11Preferences12LoadAndApplyEb+0xb68>
  456b54:	e59f0180 	ldr	r0, [pc, #384]	; 456cdc <_ZN11Preferences12LoadAndApplyEb+0xce0>
  456b58:	e08f0000 	add	r0, pc, r0
  456b5c:	eb12b8e9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456b60:	eafffde5 	b	4562fc <_ZN11Preferences12LoadAndApplyEb+0x300>
  456b64:	e59f3174 	ldr	r3, [pc, #372]	; 456ce0 <_ZN11Preferences12LoadAndApplyEb+0xce4>
  456b68:	e59de060 	ldr	lr, [sp, #96]
  456b6c:	e59f1170 	ldr	r1, [pc, #368]	; 456ce4 <_ZN11Preferences12LoadAndApplyEb+0xce8>
  456b70:	e7943003 	ldr	r3, [r4, r3]
  456b74:	e7e7c45e 	ubfx	ip, lr, #8, #8
  456b78:	e1a02c2e 	lsr	r2, lr, #24
  456b7c:	e08f1001 	add	r1, pc, r1
  456b80:	e58dc000 	str	ip, [sp]
  456b84:	e6efc07e 	uxtb	ip, lr
  456b88:	e58d302c 	str	r3, [sp, #44]
  456b8c:	e7e7385e 	ubfx	r3, lr, #16, #8
  456b90:	e59d002c 	ldr	r0, [sp, #44]
  456b94:	e58dc004 	str	ip, [sp, #4]
  456b98:	ebfc699b 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  456b9c:	e59f0144 	ldr	r0, [pc, #324]	; 456ce8 <_ZN11Preferences12LoadAndApplyEb+0xcec>
  456ba0:	e59d202c 	ldr	r2, [sp, #44]
  456ba4:	e59d1060 	ldr	r1, [sp, #96]
  456ba8:	e08f0000 	add	r0, pc, r0
  456bac:	eb12b8d5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456bb0:	eaffffe7 	b	456b54 <_ZN11Preferences12LoadAndApplyEb+0xb58>
  456bb4:	ebfc679c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  456bb8:	00a2f498 	.word	0x00a2f498
  456bbc:	00004038 	.word	0x00004038
  456bc0:	00002fb4 	.word	0x00002fb4
  456bc4:	008e15c8 	.word	0x008e15c8
  456bc8:	008e15d8 	.word	0x008e15d8
  456bcc:	00003e40 	.word	0x00003e40
  456bd0:	000009d8 	.word	0x000009d8
  456bd4:	008e1664 	.word	0x008e1664
  456bd8:	00001670 	.word	0x00001670
  456bdc:	008ef5c0 	.word	0x008ef5c0
  456be0:	008f9cc0 	.word	0x008f9cc0
  456be4:	008e1608 	.word	0x008e1608
  456be8:	00000a78 	.word	0x00000a78
  456bec:	008e156c 	.word	0x008e156c
  456bf0:	0000216c 	.word	0x0000216c
  456bf4:	008ef510 	.word	0x008ef510
  456bf8:	008e163c 	.word	0x008e163c
  456bfc:	00003058 	.word	0x00003058
  456c00:	008e15c4 	.word	0x008e15c4
  456c04:	008e1444 	.word	0x008e1444
  456c08:	008ef41c 	.word	0x008ef41c
  456c0c:	008e1558 	.word	0x008e1558
  456c10:	008e1518 	.word	0x008e1518
  456c14:	008ef3a0 	.word	0x008ef3a0
  456c18:	008e1498 	.word	0x008e1498
  456c1c:	008ef36c 	.word	0x008ef36c
  456c20:	008e1454 	.word	0x008e1454
  456c24:	008ef338 	.word	0x008ef338
  456c28:	008e1440 	.word	0x008e1440
  456c2c:	008ef304 	.word	0x008ef304
  456c30:	008e13dc 	.word	0x008e13dc
  456c34:	008ef2d0 	.word	0x008ef2d0
  456c38:	008e12fc 	.word	0x008e12fc
  456c3c:	008ef28c 	.word	0x008ef28c
  456c40:	008e1278 	.word	0x008e1278
  456c44:	008ef250 	.word	0x008ef250
  456c48:	008e12b0 	.word	0x008e12b0
  456c4c:	008ef210 	.word	0x008ef210
  456c50:	008e127c 	.word	0x008e127c
  456c54:	00001214 	.word	0x00001214
  456c58:	008f980c 	.word	0x008f980c
  456c5c:	008f97f8 	.word	0x008f97f8
  456c60:	008f97a8 	.word	0x008f97a8
  456c64:	008f9794 	.word	0x008f9794
  456c68:	008f9780 	.word	0x008f9780
  456c6c:	008f9760 	.word	0x008f9760
  456c70:	008f972c 	.word	0x008f972c
  456c74:	008f9718 	.word	0x008f9718
  456c78:	0093f554 	.word	0x0093f554
  456c7c:	008f96d4 	.word	0x008f96d4
  456c80:	008e10d4 	.word	0x008e10d4
  456c84:	008eef78 	.word	0x008eef78
  456c88:	008e0f30 	.word	0x008e0f30
  456c8c:	008eef38 	.word	0x008eef38
  456c90:	008e1044 	.word	0x008e1044
  456c94:	008eeef8 	.word	0x008eeef8
  456c98:	008f95f0 	.word	0x008f95f0
  456c9c:	008f95dc 	.word	0x008f95dc
  456ca0:	008f9574 	.word	0x008f9574
  456ca4:	008e0dcc 	.word	0x008e0dcc
  456ca8:	008eed84 	.word	0x008eed84
  456cac:	008e0d44 	.word	0x008e0d44
  456cb0:	000027c8 	.word	0x000027c8
  456cb4:	008eed34 	.word	0x008eed34
  456cb8:	008f940c 	.word	0x008f940c
  456cbc:	008d36cc 	.word	0x008d36cc
  456cc0:	008eec8c 	.word	0x008eec8c
  456cc4:	00001e28 	.word	0x00001e28
  456cc8:	008e0ca4 	.word	0x008e0ca4
  456ccc:	008eec28 	.word	0x008eec28
  456cd0:	008f9314 	.word	0x008f9314
  456cd4:	008f92f4 	.word	0x008f92f4
  456cd8:	008e0c94 	.word	0x008e0c94
  456cdc:	008eebac 	.word	0x008eebac
  456ce0:	00003f68 	.word	0x00003f68
  456ce4:	008e0c5c 	.word	0x008e0c5c
  456ce8:	008e0c3c 	.word	0x008e0c3c
