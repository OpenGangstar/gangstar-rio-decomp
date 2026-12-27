/* _ZN12CharacterTabC1EP9CharacterPKcS3_
 * CharacterTab::CharacterTab(Character*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7429
 * Address: 0x00588f10  Size: 0x4780
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7429
 * Status: analysis listing
 */

00588f10 <_ZN12CharacterTabC1EP9CharacterPKcS3_>:
  588f10:	e59fc4fc 	ldr	ip, [pc, #1276]	; 589414 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x504>
  588f14:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  588f18:	ed2d8b02 	vstmdb	sp!, {d8}
  588f1c:	e59fe4f4 	ldr	lr, [pc, #1268]	; 589418 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x508>
  588f20:	e24ddf71 	sub	sp, sp, #452	; 0x1c4
  588f24:	e1a06003 	mov	r6, r3
  588f28:	e59f34ec 	ldr	r3, [pc, #1260]	; 58941c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x50c>
  588f2c:	e1a08002 	mov	r8, r2
  588f30:	e58dc03c 	str	ip, [sp, #60]
  588f34:	e307cabc 	movw	ip, #31420	; 0x7abc
  588f38:	e58de050 	str	lr, [sp, #80]
  588f3c:	e340c001 	movt	ip, #1	; 0x1
  588f40:	e59de03c 	ldr	lr, [sp, #60]
  588f44:	e1a05000 	mov	r5, r0
  588f48:	e58d1044 	str	r1, [sp, #68]
  588f4c:	e59d1050 	ldr	r1, [sp, #80]
  588f50:	e08fe00e 	add	lr, pc, lr
  588f54:	e58de03c 	str	lr, [sp, #60]
  588f58:	e79e3003 	ldr	r3, [lr, r3]
  588f5c:	e79e2001 	ldr	r2, [lr, r1]
  588f60:	e5933000 	ldr	r3, [r3]
  588f64:	e5922000 	ldr	r2, [r2]
  588f68:	e58d21bc 	str	r2, [sp, #444]
  588f6c:	e793400c 	ldr	r4, [r3, ip]
  588f70:	eb0e168f 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  588f74:	e59d0044 	ldr	r0, [sp, #68]
  588f78:	e3a03000 	mov	r3, #0	; 0x0
  588f7c:	e59f149c 	ldr	r1, [pc, #1180]	; 589420 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x510>
  588f80:	e5854054 	str	r4, [r5, #84]
  588f84:	e59dc03c 	ldr	ip, [sp, #60]
  588f88:	e59f2494 	ldr	r2, [pc, #1172]	; 589424 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x514>
  588f8c:	e5853060 	str	r3, [r5, #96]
  588f90:	e79c1001 	ldr	r1, [ip, r1]
  588f94:	e79c2002 	ldr	r2, [ip, r2]
  588f98:	e2811008 	add	r1, r1, #8	; 0x8
  588f9c:	e5853058 	str	r3, [r5, #88]
  588fa0:	e282200c 	add	r2, r2, #12	; 0xc
  588fa4:	e5851000 	str	r1, [r5]
  588fa8:	e58521dc 	str	r2, [r5, #476]
  588fac:	e585305c 	str	r3, [r5, #92]
  588fb0:	e59de044 	ldr	lr, [sp, #68]
  588fb4:	e58521d8 	str	r2, [r5, #472]
  588fb8:	e585e064 	str	lr, [r5, #100]
  588fbc:	ebff8750 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  588fc0:	e3500000 	cmp	r0, #0	; 0x0
  588fc4:	0a000f3e 	beq	58ccc4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3db4>
  588fc8:	e59f1458 	ldr	r1, [pc, #1112]	; 589428 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x518>
  588fcc:	e28d4f5b 	add	r4, sp, #364	; 0x16c
  588fd0:	e1a02008 	mov	r2, r8
  588fd4:	e1a03006 	mov	r3, r6
  588fd8:	e08f1001 	add	r1, pc, r1
  588fdc:	e1a00004 	mov	r0, r4
  588fe0:	ebf7a089 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  588fe4:	e1a01004 	mov	r1, r4
  588fe8:	e2850040 	add	r0, r5, #64	; 0x40
  588fec:	eb1b9ba0 	bl	c6fe74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37d38>
  588ff0:	e2857e11 	add	r7, r5, #272	; 0x110
  588ff4:	e2852068 	add	r2, r5, #104	; 0x68
  588ff8:	e3a03000 	mov	r3, #0	; 0x0
  588ffc:	e4823004 	str	r3, [r2], #4
  589000:	e1520007 	cmp	r2, r7
  589004:	1afffffc 	bne	588ffc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xec>
  589008:	eef77a00 	fconsts	s15, #112
  58900c:	e2851f76 	add	r1, r5, #472	; 0x1d8
  589010:	e58d1034 	str	r1, [sp, #52]
  589014:	ed9f7afd 	flds	s14, [pc, #1012]
  589018:	e59f140c 	ldr	r1, [pc, #1036]	; 58942c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x51c>
  58901c:	ed857a4a 	fsts	s14, [r5, #296]
  589020:	ed857a48 	fsts	s14, [r5, #288]
  589024:	ed857a49 	fsts	s14, [r5, #292]
  589028:	e58531b4 	str	r3, [r5, #436]
  58902c:	e3a02002 	mov	r2, #2	; 0x2
  589030:	e5c53110 	strb	r3, [r5, #272]
  589034:	e08f1001 	add	r1, pc, r1
  589038:	e5c53111 	strb	r3, [r5, #273]
  58903c:	e5c53112 	strb	r3, [r5, #274]
  589040:	e585316c 	str	r3, [r5, #364]
  589044:	e5853170 	str	r3, [r5, #368]
  589048:	edc57a47 	fsts	s15, [r5, #284]
  58904c:	edc57a51 	fsts	s15, [r5, #324]
  589050:	edc57a4f 	fsts	s15, [r5, #316]
  589054:	e5853180 	str	r3, [r5, #384]
  589058:	e5853188 	str	r3, [r5, #392]
  58905c:	e5853190 	str	r3, [r5, #400]
  589060:	e5853194 	str	r3, [r5, #404]
  589064:	e5852168 	str	r2, [r5, #360]
  589068:	e3a0207d 	mov	r2, #125	; 0x7d
  58906c:	e58521cc 	str	r2, [r5, #460]
  589070:	e3a02064 	mov	r2, #100	; 0x64
  589074:	e5852184 	str	r2, [r5, #388]
  589078:	e3a02001 	mov	r2, #1	; 0x1
  58907c:	e585218c 	str	r2, [r5, #396]
  589080:	e59d0034 	ldr	r0, [sp, #52]
  589084:	e5853198 	str	r3, [r5, #408]
  589088:	e585319c 	str	r3, [r5, #412]
  58908c:	e58531a0 	str	r3, [r5, #416]
  589090:	e58531a4 	str	r3, [r5, #420]
  589094:	e58531a8 	str	r3, [r5, #424]
  589098:	e58531ac 	str	r3, [r5, #428]
  58909c:	e58531b0 	str	r3, [r5, #432]
  5890a0:	e58531b8 	str	r3, [r5, #440]
  5890a4:	eb1b9b72 	bl	c6fe74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37d38>
  5890a8:	e59f1380 	ldr	r1, [pc, #896]	; 589430 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x520>
  5890ac:	e1a00005 	mov	r0, r5
  5890b0:	e59f437c 	ldr	r4, [pc, #892]	; 589434 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x524>
  5890b4:	e08f1001 	add	r1, pc, r1
  5890b8:	e59f8378 	ldr	r8, [pc, #888]	; 589438 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x528>
  5890bc:	ebff5c50 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  5890c0:	e59f1374 	ldr	r1, [pc, #884]	; 58943c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x52c>
  5890c4:	e59f6374 	ldr	r6, [pc, #884]	; 589440 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x530>
  5890c8:	e08f4004 	add	r4, pc, r4
  5890cc:	e08f1001 	add	r1, pc, r1
  5890d0:	e1a00005 	mov	r0, r5
  5890d4:	e59d2034 	ldr	r2, [sp, #52]
  5890d8:	e08f8008 	add	r8, pc, r8
  5890dc:	ebf809f9 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5890e0:	e08f6006 	add	r6, pc, r6
  5890e4:	e1a01004 	mov	r1, r4
  5890e8:	e1a00005 	mov	r0, r5
  5890ec:	e2852f61 	add	r2, r5, #388	; 0x184
  5890f0:	ebff5bf4 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5890f4:	e1a01004 	mov	r1, r4
  5890f8:	e1a00005 	mov	r0, r5
  5890fc:	e1a02008 	mov	r2, r8
  589100:	e1a03006 	mov	r3, r6
  589104:	ebf80a88 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589108:	e5950064 	ldr	r0, [r5, #100]
  58910c:	ebff86fc 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589110:	e3500000 	cmp	r0, #0	; 0x0
  589114:	028d4f6b 	addeq	r4, sp, #428	; 0x1ac
  589118:	1a000f15 	bne	58cd74 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3e64>
  58911c:	e59f8320 	ldr	r8, [pc, #800]	; 589444 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x534>
  589120:	e1a00005 	mov	r0, r5
  589124:	e59d3044 	ldr	r3, [sp, #68]
  589128:	e2852f4f 	add	r2, r5, #316	; 0x13c
  58912c:	e08f8008 	add	r8, pc, r8
  589130:	e59f6310 	ldr	r6, [pc, #784]	; 589448 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x538>
  589134:	e1a01008 	mov	r1, r8
  589138:	e2833e73 	add	r3, r3, #1840	; 0x730
  58913c:	e58d3028 	str	r3, [sp, #40]
  589140:	ebf809ad 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589144:	e59f2300 	ldr	r2, [pc, #768]	; 58944c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x53c>
  589148:	e1a01008 	mov	r1, r8
  58914c:	e59f32fc 	ldr	r3, [pc, #764]	; 589450 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x540>
  589150:	e1a00005 	mov	r0, r5
  589154:	e59dc044 	ldr	ip, [sp, #68]
  589158:	e08f2002 	add	r2, pc, r2
  58915c:	e08f3003 	add	r3, pc, r3
  589160:	e08f6006 	add	r6, pc, r6
  589164:	e28ccd1d 	add	ip, ip, #1856	; 0x740
  589168:	e58dc038 	str	ip, [sp, #56]
  58916c:	ebf80a6e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589170:	e59f12dc 	ldr	r1, [pc, #732]	; 589454 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x544>
  589174:	e1a00005 	mov	r0, r5
  589178:	e08f1001 	add	r1, pc, r1
  58917c:	ebff5c20 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  589180:	e1a02005 	mov	r2, r5
  589184:	eddf7aa1 	flds	s15, [pc, #644]
  589188:	e1a00005 	mov	r0, r5
  58918c:	ee17ea90 	fmrs	lr, s15
  589190:	e1a01006 	mov	r1, r6
  589194:	e5a2e148 	str	lr, [r2, #328]!
  589198:	ebf80997 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58919c:	e59f22b4 	ldr	r2, [pc, #692]	; 589458 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x548>
  5891a0:	e59f32b4 	ldr	r3, [pc, #692]	; 58945c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x54c>
  5891a4:	e1a01006 	mov	r1, r6
  5891a8:	e08f2002 	add	r2, pc, r2
  5891ac:	e1a00005 	mov	r0, r5
  5891b0:	e08f3003 	add	r3, pc, r3
  5891b4:	ebf80a5c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5891b8:	e59f12a0 	ldr	r1, [pc, #672]	; 589460 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x550>
  5891bc:	e1a00005 	mov	r0, r5
  5891c0:	e59d2034 	ldr	r2, [sp, #52]
  5891c4:	e08f1001 	add	r1, pc, r1
  5891c8:	ebf809be 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5891cc:	e595303c 	ldr	r3, [r5, #60]
  5891d0:	e59d1044 	ldr	r1, [sp, #68]
  5891d4:	e1a00005 	mov	r0, r5
  5891d8:	e593301c 	ldr	r3, [r3, #28]
  5891dc:	e2812e9b 	add	r2, r1, #2480	; 0x9b0
  5891e0:	e59f127c 	ldr	r1, [pc, #636]	; 589464 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x554>
  5891e4:	e2822001 	add	r2, r2, #1	; 0x1
  5891e8:	e08f1001 	add	r1, pc, r1
  5891ec:	e585303c 	str	r3, [r5, #60]
  5891f0:	ebf809e7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5891f4:	e59d3044 	ldr	r3, [sp, #68]
  5891f8:	e59f1268 	ldr	r1, [pc, #616]	; 589468 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x558>
  5891fc:	e1a00005 	mov	r0, r5
  589200:	e2832e6b 	add	r2, r3, #1712	; 0x6b0
  589204:	e08f1001 	add	r1, pc, r1
  589208:	ebf809e1 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58920c:	e59f1258 	ldr	r1, [pc, #600]	; 58946c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x55c>
  589210:	e1a00005 	mov	r0, r5
  589214:	e59d2028 	ldr	r2, [sp, #40]
  589218:	e08f1001 	add	r1, pc, r1
  58921c:	ebf809dc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589220:	e59dc028 	ldr	ip, [sp, #40]
  589224:	e59f1244 	ldr	r1, [pc, #580]	; 589470 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x560>
  589228:	e1a00005 	mov	r0, r5
  58922c:	e28c2007 	add	r2, ip, #7	; 0x7
  589230:	e08f1001 	add	r1, pc, r1
  589234:	ebf809d6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589238:	e59de028 	ldr	lr, [sp, #40]
  58923c:	e59f1230 	ldr	r1, [pc, #560]	; 589474 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x564>
  589240:	e1a00005 	mov	r0, r5
  589244:	e28e2001 	add	r2, lr, #1	; 0x1
  589248:	e08f1001 	add	r1, pc, r1
  58924c:	ebf809d0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589250:	e59dc03c 	ldr	ip, [sp, #60]
  589254:	e59f321c 	ldr	r3, [pc, #540]	; 589478 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x568>
  589258:	e1a00005 	mov	r0, r5
  58925c:	e59f1218 	ldr	r1, [pc, #536]	; 58947c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x56c>
  589260:	e79c2003 	ldr	r2, [ip, r3]
  589264:	e08f1001 	add	r1, pc, r1
  589268:	ebf809c9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58926c:	e59de038 	ldr	lr, [sp, #56]
  589270:	e59f1208 	ldr	r1, [pc, #520]	; 589480 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x570>
  589274:	e1a00005 	mov	r0, r5
  589278:	e28e2002 	add	r2, lr, #2	; 0x2
  58927c:	e08f1001 	add	r1, pc, r1
  589280:	ebf809c3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589284:	e59d1028 	ldr	r1, [sp, #40]
  589288:	e1a00005 	mov	r0, r5
  58928c:	e2812008 	add	r2, r1, #8	; 0x8
  589290:	e59f11ec 	ldr	r1, [pc, #492]	; 589484 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x574>
  589294:	e08f1001 	add	r1, pc, r1
  589298:	ebf809bd 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58929c:	e59d3028 	ldr	r3, [sp, #40]
  5892a0:	e59f11e0 	ldr	r1, [pc, #480]	; 589488 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x578>
  5892a4:	e1a00005 	mov	r0, r5
  5892a8:	e2832009 	add	r2, r3, #9	; 0x9
  5892ac:	e08f1001 	add	r1, pc, r1
  5892b0:	ebf809b7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5892b4:	e59f11d0 	ldr	r1, [pc, #464]	; 58948c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x57c>
  5892b8:	e1a00005 	mov	r0, r5
  5892bc:	e59d2038 	ldr	r2, [sp, #56]
  5892c0:	e08f1001 	add	r1, pc, r1
  5892c4:	ebf809b2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5892c8:	e5950064 	ldr	r0, [r5, #100]
  5892cc:	ebff868c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5892d0:	e3500000 	cmp	r0, #0	; 0x0
  5892d4:	0a000e6a 	beq	58cc84 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3d74>
  5892d8:	e59f31b0 	ldr	r3, [pc, #432]	; 589490 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x580>
  5892dc:	e1a00005 	mov	r0, r5
  5892e0:	e59dc03c 	ldr	ip, [sp, #60]
  5892e4:	e59f11a8 	ldr	r1, [pc, #424]	; 589494 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x584>
  5892e8:	e79c2003 	ldr	r2, [ip, r3]
  5892ec:	e08f1001 	add	r1, pc, r1
  5892f0:	ebf809a7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5892f4:	e59f119c 	ldr	r1, [pc, #412]	; 589498 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x588>
  5892f8:	e1a00005 	mov	r0, r5
  5892fc:	e59d2034 	ldr	r2, [sp, #52]
  589300:	e08f1001 	add	r1, pc, r1
  589304:	ebf8096f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589308:	e5950064 	ldr	r0, [r5, #100]
  58930c:	ebff867c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589310:	e3500000 	cmp	r0, #0	; 0x0
  589314:	0a000f0d 	beq	58cf50 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4040>
  589318:	e5953064 	ldr	r3, [r5, #100]
  58931c:	e1a02005 	mov	r2, r5
  589320:	e59f1174 	ldr	r1, [pc, #372]	; 58949c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x58c>
  589324:	e1a00005 	mov	r0, r5
  589328:	e5933008 	ldr	r3, [r3, #8]
  58932c:	e08f1001 	add	r1, pc, r1
  589330:	e7e033d3 	ubfx	r3, r3, #7, #1
  589334:	e5e23118 	strb	r3, [r2, #280]!
  589338:	ebf80995 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58933c:	e5950064 	ldr	r0, [r5, #100]
  589340:	ebff866f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589344:	e3500000 	cmp	r0, #0	; 0x0
  589348:	0a000e43 	beq	58cc5c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3d4c>
  58934c:	e59f114c 	ldr	r1, [pc, #332]	; 5894a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x590>
  589350:	e1a00005 	mov	r0, r5
  589354:	e59d2034 	ldr	r2, [sp, #52]
  589358:	e08f1001 	add	r1, pc, r1
  58935c:	ebf80959 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589360:	e595303c 	ldr	r3, [r5, #60]
  589364:	e1a00005 	mov	r0, r5
  589368:	e59f1134 	ldr	r1, [pc, #308]	; 5894a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x594>
  58936c:	e593301c 	ldr	r3, [r3, #28]
  589370:	e08f1001 	add	r1, pc, r1
  589374:	e585303c 	str	r3, [r5, #60]
  589378:	ebff5ba1 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58937c:	e5950064 	ldr	r0, [r5, #100]
  589380:	ebff865f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589384:	e3500000 	cmp	r0, #0	; 0x0
  589388:	028de05c 	addeq	lr, sp, #92	; 0x5c
  58938c:	058de020 	streq	lr, [sp, #32]
  589390:	1a000ea1 	bne	58ce1c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3f0c>
  589394:	e59f110c 	ldr	r1, [pc, #268]	; 5894a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x598>
  589398:	e1a00005 	mov	r0, r5
  58939c:	e2853f45 	add	r3, r5, #276	; 0x114
  5893a0:	e58d3040 	str	r3, [sp, #64]
  5893a4:	e08f1001 	add	r1, pc, r1
  5893a8:	e59f60fc 	ldr	r6, [pc, #252]	; 5894ac <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x59c>
  5893ac:	ebff5b94 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  5893b0:	e59f10f8 	ldr	r1, [pc, #248]	; 5894b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5a0>
  5893b4:	e1a00005 	mov	r0, r5
  5893b8:	e59d2034 	ldr	r2, [sp, #52]
  5893bc:	e08f1001 	add	r1, pc, r1
  5893c0:	e08f6006 	add	r6, pc, r6
  5893c4:	ebf8093f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5893c8:	e59f10e4 	ldr	r1, [pc, #228]	; 5894b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5a4>
  5893cc:	e1a00005 	mov	r0, r5
  5893d0:	e59d2034 	ldr	r2, [sp, #52]
  5893d4:	e08f1001 	add	r1, pc, r1
  5893d8:	e59f80d8 	ldr	r8, [pc, #216]	; 5894b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5a8>
  5893dc:	ebf80939 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5893e0:	e59f10d4 	ldr	r1, [pc, #212]	; 5894bc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5ac>
  5893e4:	e1a00005 	mov	r0, r5
  5893e8:	e59d2034 	ldr	r2, [sp, #52]
  5893ec:	e08f1001 	add	r1, pc, r1
  5893f0:	e08f8008 	add	r8, pc, r8
  5893f4:	ebf80933 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5893f8:	e59f10c0 	ldr	r1, [pc, #192]	; 5894c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5b0>
  5893fc:	e1a00005 	mov	r0, r5
  589400:	e59d2034 	ldr	r2, [sp, #52]
  589404:	e08f1001 	add	r1, pc, r1
  589408:	ebf8092e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58940c:	ea00009f 	b	589690 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x780>
  589410:	00000000 	.word	0x00000000
  589414:	008fc554 	.word	0x008fc554
  589418:	00004038 	.word	0x00004038
  58941c:	000047e0 	.word	0x000047e0
  589420:	00002538 	.word	0x00002538
  589424:	00004b4c 	.word	0x00004b4c
  589428:	007c5948 	.word	0x007c5948
  58942c:	007a5804 	.word	0x007a5804
  589430:	007a2f9c 	.word	0x007a2f9c
  589434:	007c5864 	.word	0x007c5864
  589438:	007c5864 	.word	0x007c5864
  58943c:	007a35a8 	.word	0x007a35a8
  589440:	007eb404 	.word	0x007eb404
  589444:	007c5850 	.word	0x007c5850
  589448:	007c583c 	.word	0x007c583c
  58944c:	007c5834 	.word	0x007c5834
  589450:	007eb388 	.word	0x007eb388
  589454:	007c581c 	.word	0x007c581c
  589458:	007c5800 	.word	0x007c5800
  58945c:	007c5800 	.word	0x007c5800
  589460:	007c5814 	.word	0x007c5814
  589464:	007c57f8 	.word	0x007c57f8
  589468:	007c57ec 	.word	0x007c57ec
  58946c:	007cbcd8 	.word	0x007cbcd8
  589470:	007c57d0 	.word	0x007c57d0
  589474:	007c57c4 	.word	0x007c57c4
  589478:	00004540 	.word	0x00004540
  58947c:	007c57b8 	.word	0x007c57b8
  589480:	007c57b4 	.word	0x007c57b4
  589484:	007c57a8 	.word	0x007c57a8
  589488:	007c579c 	.word	0x007c579c
  58948c:	007c5798 	.word	0x007c5798
  589490:	000016ac 	.word	0x000016ac
  589494:	007c5780 	.word	0x007c5780
  589498:	007c57c0 	.word	0x007c57c0
  58949c:	007a2468 	.word	0x007a2468
  5894a0:	007c578c 	.word	0x007c578c
  5894a4:	007a3390 	.word	0x007a3390
  5894a8:	007c576c 	.word	0x007c576c
  5894ac:	007c5928 	.word	0x007c5928
  5894b0:	007c575c 	.word	0x007c575c
  5894b4:	007c5758 	.word	0x007c5758
  5894b8:	007eb0f4 	.word	0x007eb0f4
  5894bc:	007c5758 	.word	0x007c5758
  5894c0:	007c5754 	.word	0x007c5754
  5894c4:	007c54d4 	.word	0x007c54d4
  5894c8:	007c54dc 	.word	0x007c54dc
  5894cc:	007c54e8 	.word	0x007c54e8
  5894d0:	007c54e8 	.word	0x007c54e8
  5894d4:	00816e80 	.word	0x00816e80
  5894d8:	00828e54 	.word	0x00828e54
  5894dc:	007a21f8 	.word	0x007a21f8
  5894e0:	007c54a4 	.word	0x007c54a4
  5894e4:	007c54a0 	.word	0x007c54a0
  5894e8:	007c549c 	.word	0x007c549c
  5894ec:	007c5490 	.word	0x007c5490
  5894f0:	007c548c 	.word	0x007c548c
  5894f4:	007c548c 	.word	0x007c548c
  5894f8:	007c548c 	.word	0x007c548c
  5894fc:	007c5480 	.word	0x007c5480
  589500:	007c5478 	.word	0x007c5478
  589504:	007c5470 	.word	0x007c5470
  589508:	007c547c 	.word	0x007c547c
  58950c:	007c5480 	.word	0x007c5480
  589510:	007c547c 	.word	0x007c547c
  589514:	007c5474 	.word	0x007c5474
  589518:	007c5468 	.word	0x007c5468
  58951c:	00000b28 	.word	0x00000b28
  589520:	007c5454 	.word	0x007c5454
  589524:	007c5430 	.word	0x007c5430
  589528:	00003748 	.word	0x00003748
  58952c:	007fe6fc 	.word	0x007fe6fc
  589530:	007c5490 	.word	0x007c5490
  589534:	007c5484 	.word	0x007c5484
  589538:	007c5478 	.word	0x007c5478
  58953c:	007c5468 	.word	0x007c5468
  589540:	007c544c 	.word	0x007c544c
  589544:	007c5430 	.word	0x007c5430
  589548:	007c5418 	.word	0x007c5418
  58954c:	007eab08 	.word	0x007eab08
  589550:	007c53f0 	.word	0x007c53f0
  589554:	007c4f54 	.word	0x007c4f54
  589558:	007c53f8 	.word	0x007c53f8
  58955c:	007c5414 	.word	0x007c5414
  589560:	007c5408 	.word	0x007c5408
  589564:	007c5410 	.word	0x007c5410
  589568:	007eaa64 	.word	0x007eaa64
  58956c:	007c53f4 	.word	0x007c53f4
  589570:	000020f0 	.word	0x000020f0
  589574:	007c53dc 	.word	0x007c53dc
  589578:	007c53c0 	.word	0x007c53c0
  58957c:	007c5398 	.word	0x007c5398
  589580:	00001e00 	.word	0x00001e00
  589584:	00001838 	.word	0x00001838
  589588:	00003600 	.word	0x00003600
  58958c:	007c5360 	.word	0x007c5360
  589590:	007c51f0 	.word	0x007c51f0
  589594:	000021d8 	.word	0x000021d8
  589598:	0081de14 	.word	0x0081de14
  58959c:	007c7cfc 	.word	0x007c7cfc
  5895a0:	007c5070 	.word	0x007c5070
  5895a4:	007ea7a8 	.word	0x007ea7a8
  5895a8:	007c5168 	.word	0x007c5168
  5895ac:	007c5164 	.word	0x007c5164
  5895b0:	007ea724 	.word	0x007ea724
  5895b4:	007c5150 	.word	0x007c5150
  5895b8:	007c5154 	.word	0x007c5154
  5895bc:	007c513c 	.word	0x007c513c
  5895c0:	007bc004 	.word	0x007bc004
  5895c4:	007c514c 	.word	0x007c514c
  5895c8:	007c514c 	.word	0x007c514c
  5895cc:	007c5130 	.word	0x007c5130
  5895d0:	007c50e4 	.word	0x007c50e4
  5895d4:	007c50f0 	.word	0x007c50f0
  5895d8:	007c50cc 	.word	0x007c50cc
  5895dc:	007c4fec 	.word	0x007c4fec
  5895e0:	007c50e8 	.word	0x007c50e8
  5895e4:	007c50d0 	.word	0x007c50d0
  5895e8:	007c5050 	.word	0x007c5050
  5895ec:	007c5070 	.word	0x007c5070
  5895f0:	007c50c8 	.word	0x007c50c8
  5895f4:	007c9d48 	.word	0x007c9d48
  5895f8:	007c5010 	.word	0x007c5010
  5895fc:	007c4ff8 	.word	0x007c4ff8
  589600:	007c4dc0 	.word	0x007c4dc0
  589604:	007c4f60 	.word	0x007c4f60
  589608:	007c9bb8 	.word	0x007c9bb8
  58960c:	007c4f3c 	.word	0x007c4f3c
  589610:	007c4f2c 	.word	0x007c4f2c
  589614:	007c4f1c 	.word	0x007c4f1c
  589618:	007c4f08 	.word	0x007c4f08
  58961c:	007c4ef4 	.word	0x007c4ef4
  589620:	007c4eec 	.word	0x007c4eec
  589624:	007c4f24 	.word	0x007c4f24
  589628:	007c4ee4 	.word	0x007c4ee4
  58962c:	007c4ed8 	.word	0x007c4ed8
  589630:	007ea300 	.word	0x007ea300
  589634:	007c5a14 	.word	0x007c5a14
  589638:	007c4ec4 	.word	0x007c4ec4
  58963c:	007c4f0c 	.word	0x007c4f0c
  589640:	007c4eb0 	.word	0x007c4eb0
  589644:	007c56b8 	.word	0x007c56b8
  589648:	007c9b24 	.word	0x007c9b24
  58964c:	007c4e7c 	.word	0x007c4e7c
  589650:	007c4e78 	.word	0x007c4e78
  589654:	007c4e70 	.word	0x007c4e70
  589658:	007a0eac 	.word	0x007a0eac
  58965c:	007c4e74 	.word	0x007c4e74
  589660:	007c4e94 	.word	0x007c4e94
  589664:	007c4e98 	.word	0x007c4e98
  589668:	007c3620 	.word	0x007c3620
  58966c:	00002454 	.word	0x00002454
  589670:	0081d6d0 	.word	0x0081d6d0
  589674:	0081d6c0 	.word	0x0081d6c0
  589678:	0081d6b4 	.word	0x0081d6b4
  58967c:	007c759c 	.word	0x007c759c
  589680:	007c5680 	.word	0x007c5680
  589684:	007c32b0 	.word	0x007c32b0
  589688:	007e9e78 	.word	0x007e9e78
  58968c:	007c553c 	.word	0x007c553c
  589690:	e51f11d4 	ldr	r1, [pc, #-468]	; 5894c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5b4>
  589694:	e1a00005 	mov	r0, r5
  589698:	e59d2034 	ldr	r2, [sp, #52]
  58969c:	e08f1001 	add	r1, pc, r1
  5896a0:	ebf80888 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5896a4:	e51f11e4 	ldr	r1, [pc, #-484]	; 5894c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5b8>
  5896a8:	e1a00005 	mov	r0, r5
  5896ac:	e59d2034 	ldr	r2, [sp, #52]
  5896b0:	e08f1001 	add	r1, pc, r1
  5896b4:	ebf80883 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5896b8:	e51f11f4 	ldr	r1, [pc, #-500]	; 5894cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5bc>
  5896bc:	e1a00005 	mov	r0, r5
  5896c0:	e59d2034 	ldr	r2, [sp, #52]
  5896c4:	e08f1001 	add	r1, pc, r1
  5896c8:	ebf8087e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5896cc:	e51f1204 	ldr	r1, [pc, #-516]	; 5894d0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5c0>
  5896d0:	e1a00005 	mov	r0, r5
  5896d4:	e59d2034 	ldr	r2, [sp, #52]
  5896d8:	e08f1001 	add	r1, pc, r1
  5896dc:	ebf80879 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5896e0:	e595303c 	ldr	r3, [r5, #60]
  5896e4:	e51f1218 	ldr	r1, [pc, #-536]	; 5894d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5c4>
  5896e8:	e1a00005 	mov	r0, r5
  5896ec:	e2852e12 	add	r2, r5, #288	; 0x120
  5896f0:	e593301c 	ldr	r3, [r3, #28]
  5896f4:	e08f1001 	add	r1, pc, r1
  5896f8:	e585303c 	str	r3, [r5, #60]
  5896fc:	ebf8083e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589700:	e51f1230 	ldr	r1, [pc, #-560]	; 5894d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5c8>
  589704:	e1a00005 	mov	r0, r5
  589708:	e2852f49 	add	r2, r5, #292	; 0x124
  58970c:	e08f1001 	add	r1, pc, r1
  589710:	ebf80839 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589714:	e51f1240 	ldr	r1, [pc, #-576]	; 5894dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5cc>
  589718:	e1a00005 	mov	r0, r5
  58971c:	e2852f4a 	add	r2, r5, #296	; 0x128
  589720:	e08f1001 	add	r1, pc, r1
  589724:	ebf80834 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589728:	e51f1250 	ldr	r1, [pc, #-592]	; 5894e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5d0>
  58972c:	e1a00005 	mov	r0, r5
  589730:	e59d2034 	ldr	r2, [sp, #52]
  589734:	e08f1001 	add	r1, pc, r1
  589738:	ebf80862 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58973c:	e51f1260 	ldr	r1, [pc, #-608]	; 5894e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5d4>
  589740:	e1a00005 	mov	r0, r5
  589744:	e59d2034 	ldr	r2, [sp, #52]
  589748:	e08f1001 	add	r1, pc, r1
  58974c:	ebf8085d 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589750:	e51f1270 	ldr	r1, [pc, #-624]	; 5894e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5d8>
  589754:	e1a00005 	mov	r0, r5
  589758:	e2852f77 	add	r2, r5, #476	; 0x1dc
  58975c:	e08f1001 	add	r1, pc, r1
  589760:	ebf80858 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589764:	e51f1280 	ldr	r1, [pc, #-640]	; 5894ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5dc>
  589768:	e1a00005 	mov	r0, r5
  58976c:	e59d2034 	ldr	r2, [sp, #52]
  589770:	e08f1001 	add	r1, pc, r1
  589774:	ebf80853 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589778:	e51f1290 	ldr	r1, [pc, #-656]	; 5894f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5e0>
  58977c:	e1a00005 	mov	r0, r5
  589780:	e59d2034 	ldr	r2, [sp, #52]
  589784:	e08f1001 	add	r1, pc, r1
  589788:	ebf8084e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58978c:	e51f12a0 	ldr	r1, [pc, #-672]	; 5894f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5e4>
  589790:	e1a00005 	mov	r0, r5
  589794:	e59d2034 	ldr	r2, [sp, #52]
  589798:	e08f1001 	add	r1, pc, r1
  58979c:	ebf80849 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5897a0:	e51f12b0 	ldr	r1, [pc, #-688]	; 5894f8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5e8>
  5897a4:	e1a00005 	mov	r0, r5
  5897a8:	e59d2034 	ldr	r2, [sp, #52]
  5897ac:	e08f1001 	add	r1, pc, r1
  5897b0:	ebf80844 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5897b4:	e51f12c0 	ldr	r1, [pc, #-704]	; 5894fc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5ec>
  5897b8:	e1a00005 	mov	r0, r5
  5897bc:	e59d2034 	ldr	r2, [sp, #52]
  5897c0:	e08f1001 	add	r1, pc, r1
  5897c4:	ebf8083f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5897c8:	e51f12d0 	ldr	r1, [pc, #-720]	; 589500 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5f0>
  5897cc:	e1a00005 	mov	r0, r5
  5897d0:	e59d2034 	ldr	r2, [sp, #52]
  5897d4:	e08f1001 	add	r1, pc, r1
  5897d8:	ebf8083a 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5897dc:	e51f12e0 	ldr	r1, [pc, #-736]	; 589504 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5f4>
  5897e0:	e1a00005 	mov	r0, r5
  5897e4:	e59d2034 	ldr	r2, [sp, #52]
  5897e8:	e08f1001 	add	r1, pc, r1
  5897ec:	ebf80835 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5897f0:	e51f12f0 	ldr	r1, [pc, #-752]	; 589508 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5f8>
  5897f4:	e1a00005 	mov	r0, r5
  5897f8:	e59d2034 	ldr	r2, [sp, #52]
  5897fc:	e08f1001 	add	r1, pc, r1
  589800:	ebf80830 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589804:	e59dc040 	ldr	ip, [sp, #64]
  589808:	e51f1304 	ldr	r1, [pc, #-772]	; 58950c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x5fc>
  58980c:	e1a00005 	mov	r0, r5
  589810:	e28c2002 	add	r2, ip, #2	; 0x2
  589814:	e08f1001 	add	r1, pc, r1
  589818:	ebf8085d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58981c:	e5952064 	ldr	r2, [r5, #100]
  589820:	e51f1318 	ldr	r1, [pc, #-792]	; 589510 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x600>
  589824:	e1a00005 	mov	r0, r5
  589828:	e2822d1d 	add	r2, r2, #1856	; 0x740
  58982c:	e08f1001 	add	r1, pc, r1
  589830:	e2822001 	add	r2, r2, #1	; 0x1
  589834:	ebf80856 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589838:	e5952064 	ldr	r2, [r5, #100]
  58983c:	e51f1330 	ldr	r1, [pc, #-816]	; 589514 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x604>
  589840:	e1a00005 	mov	r0, r5
  589844:	e2822e6d 	add	r2, r2, #1744	; 0x6d0
  589848:	e08f1001 	add	r1, pc, r1
  58984c:	e282200f 	add	r2, r2, #15	; 0xf
  589850:	ebf8084f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589854:	e51f1344 	ldr	r1, [pc, #-836]	; 589518 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x608>
  589858:	e1a00005 	mov	r0, r5
  58985c:	e59d2034 	ldr	r2, [sp, #52]
  589860:	e08f1001 	add	r1, pc, r1
  589864:	ebf80817 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589868:	e59de03c 	ldr	lr, [sp, #60]
  58986c:	e51f3358 	ldr	r3, [pc, #-856]	; 58951c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x60c>
  589870:	e1a00005 	mov	r0, r5
  589874:	e51f135c 	ldr	r1, [pc, #-860]	; 589520 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x610>
  589878:	e79e2003 	ldr	r2, [lr, r3]
  58987c:	e08f1001 	add	r1, pc, r1
  589880:	ebf80843 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589884:	e5953064 	ldr	r3, [r5, #100]
  589888:	e1a00003 	mov	r0, r3
  58988c:	e5933000 	ldr	r3, [r3]
  589890:	e1a0e00f 	mov	lr, pc
  589894:	e593f08c 	ldr	pc, [r3, #140]
  589898:	e1a02005 	mov	r2, r5
  58989c:	e1a01006 	mov	r1, r6
  5898a0:	edd07a22 	flds	s15, [r0, #136]
  5898a4:	e1a00005 	mov	r0, r5
  5898a8:	ee173a90 	fmrs	r3, s15
  5898ac:	e5a23140 	str	r3, [r2, #320]!
  5898b0:	ebf807d1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5898b4:	e51f2398 	ldr	r2, [pc, #-920]	; 589524 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x614>
  5898b8:	e1a01006 	mov	r1, r6
  5898bc:	e1a00005 	mov	r0, r5
  5898c0:	e08f2002 	add	r2, pc, r2
  5898c4:	e1a03008 	mov	r3, r8
  5898c8:	ebf80897 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5898cc:	e5950064 	ldr	r0, [r5, #100]
  5898d0:	ebff850b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5898d4:	e3500000 	cmp	r0, #0	; 0x0
  5898d8:	1a000e02 	bne	58d0e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x41d8>
  5898dc:	e51fc3bc 	ldr	ip, [pc, #-956]	; 589528 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x618>
  5898e0:	e58dc048 	str	ip, [sp, #72]
  5898e4:	e51f13c0 	ldr	r1, [pc, #-960]	; 58952c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x61c>
  5898e8:	e1a00005 	mov	r0, r5
  5898ec:	e08f1001 	add	r1, pc, r1
  5898f0:	ebff5a43 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  5898f4:	e51f13cc 	ldr	r1, [pc, #-972]	; 589530 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x620>
  5898f8:	e1a00005 	mov	r0, r5
  5898fc:	e59d2034 	ldr	r2, [sp, #52]
  589900:	e08f1001 	add	r1, pc, r1
  589904:	ebf807ef 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589908:	e51f13dc 	ldr	r1, [pc, #-988]	; 589534 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x624>
  58990c:	e1a00005 	mov	r0, r5
  589910:	e59d2034 	ldr	r2, [sp, #52]
  589914:	e08f1001 	add	r1, pc, r1
  589918:	ebf807ea 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58991c:	e51f13ec 	ldr	r1, [pc, #-1004]	; 589538 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x628>
  589920:	e59d2034 	ldr	r2, [sp, #52]
  589924:	e1a00005 	mov	r0, r5
  589928:	e08f1001 	add	r1, pc, r1
  58992c:	ebf807e5 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589930:	e595303c 	ldr	r3, [r5, #60]
  589934:	e51f1400 	ldr	r1, [pc, #-1024]	; 58953c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x62c>
  589938:	e1a00005 	mov	r0, r5
  58993c:	e593301c 	ldr	r3, [r3, #28]
  589940:	e08f1001 	add	r1, pc, r1
  589944:	e585303c 	str	r3, [r5, #60]
  589948:	e593301c 	ldr	r3, [r3, #28]
  58994c:	e585303c 	str	r3, [r5, #60]
  589950:	ebff5a2b 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  589954:	e59de028 	ldr	lr, [sp, #40]
  589958:	e51f1420 	ldr	r1, [pc, #-1056]	; 589540 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x630>
  58995c:	e1a00005 	mov	r0, r5
  589960:	e28e200a 	add	r2, lr, #10	; 0xa
  589964:	e08f1001 	add	r1, pc, r1
  589968:	ebf80809 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58996c:	e5950064 	ldr	r0, [r5, #100]
  589970:	ebff84e3 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589974:	e3500000 	cmp	r0, #0	; 0x0
  589978:	0a000dd3 	beq	58d0cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x41bc>
  58997c:	e5953064 	ldr	r3, [r5, #100]
  589980:	e5933700 	ldr	r3, [r3, #1792]
  589984:	e3530000 	cmp	r3, #0	; 0x0
  589988:	0a000004 	beq	5899a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xa90>
  58998c:	ebf81d24 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  589990:	e5953064 	ldr	r3, [r5, #100]
  589994:	e5931700 	ldr	r1, [r3, #1792]
  589998:	ebfb0787 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  58999c:	e5c50117 	strb	r0, [r5, #279]
  5899a0:	e59d3040 	ldr	r3, [sp, #64]
  5899a4:	e1a00005 	mov	r0, r5
  5899a8:	e51f646c 	ldr	r6, [pc, #-1132]	; 589544 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x634>
  5899ac:	e51f146c 	ldr	r1, [pc, #-1132]	; 589548 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x638>
  5899b0:	e2832003 	add	r2, r3, #3	; 0x3
  5899b4:	e08f6006 	add	r6, pc, r6
  5899b8:	e51f8474 	ldr	r8, [pc, #-1140]	; 58954c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x63c>
  5899bc:	e08f1001 	add	r1, pc, r1
  5899c0:	e51fa478 	ldr	sl, [pc, #-1144]	; 589550 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x640>
  5899c4:	ebf807f2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5899c8:	e1a01006 	mov	r1, r6
  5899cc:	e1a00005 	mov	r0, r5
  5899d0:	e2852f63 	add	r2, r5, #396	; 0x18c
  5899d4:	ebff59bb 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5899d8:	e51f248c 	ldr	r2, [pc, #-1164]	; 589554 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x644>
  5899dc:	e08f8008 	add	r8, pc, r8
  5899e0:	e1a01006 	mov	r1, r6
  5899e4:	e1a03008 	mov	r3, r8
  5899e8:	e08f2002 	add	r2, pc, r2
  5899ec:	e1a00005 	mov	r0, r5
  5899f0:	e51f64a0 	ldr	r6, [pc, #-1184]	; 589558 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x648>
  5899f4:	ebf8084c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5899f8:	e5952064 	ldr	r2, [r5, #100]
  5899fc:	e08f6006 	add	r6, pc, r6
  589a00:	e1a00005 	mov	r0, r5
  589a04:	e2822ea2 	add	r2, r2, #2592	; 0xa20
  589a08:	e1a01006 	mov	r1, r6
  589a0c:	e2822008 	add	r2, r2, #8	; 0x8
  589a10:	e08fa00a 	add	sl, pc, sl
  589a14:	ebf80778 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589a18:	e1a01006 	mov	r1, r6
  589a1c:	e1a00005 	mov	r0, r5
  589a20:	e1a0200a 	mov	r2, sl
  589a24:	e1a03008 	mov	r3, r8
  589a28:	ebf8083f 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589a2c:	e5950064 	ldr	r0, [r5, #100]
  589a30:	ebff84b3 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589a34:	e3500000 	cmp	r0, #0	; 0x0
  589a38:	0a000d89 	beq	58d064 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4154>
  589a3c:	e5950064 	ldr	r0, [r5, #100]
  589a40:	ebff84af 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589a44:	e3500000 	cmp	r0, #0	; 0x0
  589a48:	1a000d5c 	bne	58cfc0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x40b0>
  589a4c:	e51f14f8 	ldr	r1, [pc, #-1272]	; 58955c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x64c>
  589a50:	e1a00005 	mov	r0, r5
  589a54:	e51f94fc 	ldr	r9, [pc, #-1276]	; 589560 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x650>
  589a58:	e3a06000 	mov	r6, #0	; 0x0
  589a5c:	e08f1001 	add	r1, pc, r1
  589a60:	e51f8504 	ldr	r8, [pc, #-1284]	; 589564 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x654>
  589a64:	ebff59e6 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  589a68:	e59d1028 	ldr	r1, [sp, #40]
  589a6c:	e1a00005 	mov	r0, r5
  589a70:	e51fa510 	ldr	sl, [pc, #-1296]	; 589568 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x658>
  589a74:	e281200b 	add	r2, r1, #11	; 0xb
  589a78:	e51f1514 	ldr	r1, [pc, #-1300]	; 58956c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x65c>
  589a7c:	e08f9009 	add	r9, pc, r9
  589a80:	e08fa00a 	add	sl, pc, sl
  589a84:	e08f1001 	add	r1, pc, r1
  589a88:	e08f8008 	add	r8, pc, r8
  589a8c:	ebf807c0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589a90:	e5952064 	ldr	r2, [r5, #100]
  589a94:	e1a01009 	mov	r1, r9
  589a98:	e1a00005 	mov	r0, r5
  589a9c:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  589aa0:	e51fb538 	ldr	fp, [pc, #-1336]	; 589570 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x660>
  589aa4:	ebff5987 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  589aa8:	e1a01009 	mov	r1, r9
  589aac:	e1a0300a 	mov	r3, sl
  589ab0:	e1a00005 	mov	r0, r5
  589ab4:	e1a02008 	mov	r2, r8
  589ab8:	e51f954c 	ldr	r9, [pc, #-1356]	; 589574 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x664>
  589abc:	ebf8081a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589ac0:	e5952064 	ldr	r2, [r5, #100]
  589ac4:	e51f3554 	ldr	r3, [pc, #-1364]	; 589578 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x668>
  589ac8:	e08f9009 	add	r9, pc, r9
  589acc:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  589ad0:	e1a01009 	mov	r1, r9
  589ad4:	e1a00005 	mov	r0, r5
  589ad8:	e2822004 	add	r2, r2, #4	; 0x4
  589adc:	e58d3014 	str	r3, [sp, #20]
  589ae0:	ebff5978 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  589ae4:	e59dc014 	ldr	ip, [sp, #20]
  589ae8:	e1a0300a 	mov	r3, sl
  589aec:	e1a01009 	mov	r1, r9
  589af0:	e1a00005 	mov	r0, r5
  589af4:	e1a02008 	mov	r2, r8
  589af8:	e08fc00c 	add	ip, pc, ip
  589afc:	e58dc014 	str	ip, [sp, #20]
  589b00:	ebf80809 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589b04:	e5952064 	ldr	r2, [r5, #100]
  589b08:	e1a00005 	mov	r0, r5
  589b0c:	e59d1014 	ldr	r1, [sp, #20]
  589b10:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  589b14:	e51f95a0 	ldr	r9, [pc, #-1440]	; 58957c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x66c>
  589b18:	e2822008 	add	r2, r2, #8	; 0x8
  589b1c:	ebff5969 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  589b20:	e1a0300a 	mov	r3, sl
  589b24:	e1a00005 	mov	r0, r5
  589b28:	e59d1014 	ldr	r1, [sp, #20]
  589b2c:	e1a02008 	mov	r2, r8
  589b30:	e08f9009 	add	r9, pc, r9
  589b34:	ebf807fc 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589b38:	e5952064 	ldr	r2, [r5, #100]
  589b3c:	e51fe5c4 	ldr	lr, [pc, #-1476]	; 589580 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x670>
  589b40:	e1a01009 	mov	r1, r9
  589b44:	e51f35c8 	ldr	r3, [pc, #-1480]	; 589584 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x674>
  589b48:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  589b4c:	e1a00005 	mov	r0, r5
  589b50:	e282200c 	add	r2, r2, #12	; 0xc
  589b54:	e58de02c 	str	lr, [sp, #44]
  589b58:	e58d3030 	str	r3, [sp, #48]
  589b5c:	ebff5959 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  589b60:	e51fc5e0 	ldr	ip, [pc, #-1504]	; 589588 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x678>
  589b64:	e1a01009 	mov	r1, r9
  589b68:	e1a02008 	mov	r2, r8
  589b6c:	e1a0300a 	mov	r3, sl
  589b70:	e1a00005 	mov	r0, r5
  589b74:	e58dc018 	str	ip, [sp, #24]
  589b78:	ebf807eb 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589b7c:	e595303c 	ldr	r3, [r5, #60]
  589b80:	e1a00005 	mov	r0, r5
  589b84:	e59de020 	ldr	lr, [sp, #32]
  589b88:	e51f1604 	ldr	r1, [pc, #-1540]	; 58958c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x67c>
  589b8c:	e28ee008 	add	lr, lr, #8	; 0x8
  589b90:	e58de014 	str	lr, [sp, #20]
  589b94:	e593301c 	ldr	r3, [r3, #28]
  589b98:	e08f1001 	add	r1, pc, r1
  589b9c:	e585303c 	str	r3, [r5, #60]
  589ba0:	ebff5997 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  589ba4:	e1a02005 	mov	r2, r5
  589ba8:	e51f1620 	ldr	r1, [pc, #-1568]	; 589590 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x680>
  589bac:	e3e03000 	mvn	r3, #0	; 0x0
  589bb0:	e1a00005 	mov	r0, r5
  589bb4:	e5a23180 	str	r3, [r2, #384]!
  589bb8:	e08f1001 	add	r1, pc, r1
  589bbc:	ebff5941 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  589bc0:	e59d0020 	ldr	r0, [sp, #32]
  589bc4:	eb003cfd 	bl	598fc0 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd4c>
  589bc8:	e51f363c 	ldr	r3, [pc, #-1596]	; 589594 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x684>
  589bcc:	e59d103c 	ldr	r1, [sp, #60]
  589bd0:	e59d9048 	ldr	r9, [sp, #72]
  589bd4:	e58d404c 	str	r4, [sp, #76]
  589bd8:	e1a04001 	mov	r4, r1
  589bdc:	e791a003 	ldr	sl, [r1, r3]
  589be0:	e51f3650 	ldr	r3, [pc, #-1616]	; 589598 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x688>
  589be4:	e58d7048 	str	r7, [sp, #72]
  589be8:	e08f3003 	add	r3, pc, r3
  589bec:	e58d3024 	str	r3, [sp, #36]
  589bf0:	e51f365c 	ldr	r3, [pc, #-1628]	; 58959c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x68c>
  589bf4:	e08f3003 	add	r3, pc, r3
  589bf8:	e58d301c 	str	r3, [sp, #28]
  589bfc:	ea000028 	b	589ca4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xd94>
  589c00:	e7943009 	ldr	r3, [r4, r9]
  589c04:	e1a01006 	mov	r1, r6
  589c08:	e794000b 	ldr	r0, [r4, fp]
  589c0c:	e5933000 	ldr	r3, [r3]
  589c10:	e5932700 	ldr	r2, [r3, #1792]
  589c14:	ebfb0913 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  589c18:	e2508000 	subs	r8, r0, #0	; 0x0
  589c1c:	0a00001d 	beq	589c98 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xd88>
  589c20:	ebfb003d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  589c24:	e1a01000 	mov	r1, r0
  589c28:	e59d0014 	ldr	r0, [sp, #20]
  589c2c:	eb1b6fac 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  589c30:	e59d1024 	ldr	r1, [sp, #36]
  589c34:	e3a02001 	mov	r2, #1	; 0x1
  589c38:	e1a07000 	mov	r7, r0
  589c3c:	eb1b7265 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  589c40:	e59dc018 	ldr	ip, [sp, #24]
  589c44:	e5983050 	ldr	r3, [r8, #80]
  589c48:	e794200c 	ldr	r2, [r4, ip]
  589c4c:	e1a01303 	lsl	r1, r3, #6
  589c50:	e5922010 	ldr	r2, [r2, #16]
  589c54:	e0413183 	sub	r3, r1, r3, lsl #3
  589c58:	e7928003 	ldr	r8, [r2, r3]
  589c5c:	e3580000 	cmp	r8, #0	; 0x0
  589c60:	0a000022 	beq	589cf0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xde0>
  589c64:	e1a00008 	mov	r0, r8
  589c68:	ebf79a3d 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  589c6c:	e1a01008 	mov	r1, r8
  589c70:	e1a02000 	mov	r2, r0
  589c74:	e1a00007 	mov	r0, r7
  589c78:	eb1b7256 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  589c7c:	e1a00007 	mov	r0, r7
  589c80:	e59d101c 	ldr	r1, [sp, #28]
  589c84:	e3a02001 	mov	r2, #1	; 0x1
  589c88:	eb1b7252 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  589c8c:	e5953180 	ldr	r3, [r5, #384]
  589c90:	e3730001 	cmn	r3, #1	; 0x1
  589c94:	05856180 	streq	r6, [r5, #384]
  589c98:	e2866001 	add	r6, r6, #1	; 0x1
  589c9c:	e356002c 	cmp	r6, #44	; 0x2c
  589ca0:	0a00001a 	beq	589d10 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xe00>
  589ca4:	e59a3000 	ldr	r3, [sl]
  589ca8:	e3130001 	tst	r3, #1	; 0x1
  589cac:	1affffd3 	bne	589c00 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xcf0>
  589cb0:	e1a0000a 	mov	r0, sl
  589cb4:	ebf79c7f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  589cb8:	e3500000 	cmp	r0, #0	; 0x0
  589cbc:	0affffcf 	beq	589c00 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xcf0>
  589cc0:	e794700b 	ldr	r7, [r4, fp]
  589cc4:	e1a00007 	mov	r0, r7
  589cc8:	ebfb04cd 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  589ccc:	e1a0000a 	mov	r0, sl
  589cd0:	ebf79d26 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  589cd4:	e59d202c 	ldr	r2, [sp, #44]
  589cd8:	e59d3030 	ldr	r3, [sp, #48]
  589cdc:	e1a00007 	mov	r0, r7
  589ce0:	e7941002 	ldr	r1, [r4, r2]
  589ce4:	e7942003 	ldr	r2, [r4, r3]
  589ce8:	ebf79b4c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  589cec:	eaffffc3 	b	589c00 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xcf0>
  589cf0:	e5973000 	ldr	r3, [r7]
  589cf4:	e513300c 	ldr	r3, [r3, #-12]
  589cf8:	e0873003 	add	r3, r7, r3
  589cfc:	e1a00003 	mov	r0, r3
  589d00:	e5931014 	ldr	r1, [r3, #20]
  589d04:	e3811001 	orr	r1, r1, #1	; 0x1
  589d08:	eb1afaa1 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  589d0c:	eaffffda 	b	589c7c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xd6c>
  589d10:	e59de020 	ldr	lr, [sp, #32]
  589d14:	e28d0f49 	add	r0, sp, #292	; 0x124
  589d18:	e59d7048 	ldr	r7, [sp, #72]
  589d1c:	e28e100c 	add	r1, lr, #12	; 0xc
  589d20:	e59d404c 	ldr	r4, [sp, #76]
  589d24:	eb1b84fb 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  589d28:	e51f1790 	ldr	r1, [pc, #-1936]	; 5895a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x690>
  589d2c:	e51f3790 	ldr	r3, [pc, #-1936]	; 5895a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x694>
  589d30:	e1a00005 	mov	r0, r5
  589d34:	e59d2124 	ldr	r2, [sp, #292]
  589d38:	e08f1001 	add	r1, pc, r1
  589d3c:	e08f3003 	add	r3, pc, r3
  589d40:	ebf80779 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589d44:	e59d0124 	ldr	r0, [sp, #292]
  589d48:	e28d1f4e 	add	r1, sp, #312	; 0x138
  589d4c:	e240000c 	sub	r0, r0, #12	; 0xc
  589d50:	eb1b9088 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  589d54:	e5950064 	ldr	r0, [r5, #100]
  589d58:	ebff83e9 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589d5c:	e3500000 	cmp	r0, #0	; 0x0
  589d60:	1a000c90 	bne	58cfa8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4098>
  589d64:	e5950064 	ldr	r0, [r5, #100]
  589d68:	ebff83e5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589d6c:	e3500000 	cmp	r0, #0	; 0x0
  589d70:	0a000baa 	beq	58cc20 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3d10>
  589d74:	e51f17d4 	ldr	r1, [pc, #-2004]	; 5895a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x698>
  589d78:	e1a00005 	mov	r0, r5
  589d7c:	e59d2034 	ldr	r2, [sp, #52]
  589d80:	e08f1001 	add	r1, pc, r1
  589d84:	ebf806cf 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589d88:	e5950064 	ldr	r0, [r5, #100]
  589d8c:	ebff83dc 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  589d90:	e3500000 	cmp	r0, #0	; 0x0
  589d94:	1a000baa 	bne	58cc44 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3d34>
  589d98:	e51f87f4 	ldr	r8, [pc, #-2036]	; 5895ac <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x69c>
  589d9c:	e1a02005 	mov	r2, r5
  589da0:	e1a00005 	mov	r0, r5
  589da4:	e3a01000 	mov	r1, #0	; 0x0
  589da8:	e08f8008 	add	r8, pc, r8
  589dac:	e5a211d4 	str	r1, [r2, #468]!
  589db0:	e51f6808 	ldr	r6, [pc, #-2056]	; 5895b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6a0>
  589db4:	e1a01008 	mov	r1, r8
  589db8:	ebff58c2 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  589dbc:	e51f2810 	ldr	r2, [pc, #-2064]	; 5895b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6a4>
  589dc0:	e08f6006 	add	r6, pc, r6
  589dc4:	e1a01008 	mov	r1, r8
  589dc8:	e08f2002 	add	r2, pc, r2
  589dcc:	e1a03006 	mov	r3, r6
  589dd0:	e1a00005 	mov	r0, r5
  589dd4:	e51fa824 	ldr	sl, [pc, #-2084]	; 5895b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6a8>
  589dd8:	ebf80753 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589ddc:	e59d0020 	ldr	r0, [sp, #32]
  589de0:	eb1b7e9e 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  589de4:	e595303c 	ldr	r3, [r5, #60]
  589de8:	e51f2834 	ldr	r2, [pc, #-2100]	; 5895bc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6ac>
  589dec:	e1a00005 	mov	r0, r5
  589df0:	e51f1838 	ldr	r1, [pc, #-2104]	; 5895c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6b0>
  589df4:	e08fa00a 	add	sl, pc, sl
  589df8:	e593301c 	ldr	r3, [r3, #28]
  589dfc:	e08f1001 	add	r1, pc, r1
  589e00:	e51f8844 	ldr	r8, [pc, #-2116]	; 5895c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6b4>
  589e04:	e51f9844 	ldr	r9, [pc, #-2116]	; 5895c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6b8>
  589e08:	e585303c 	str	r3, [r5, #60]
  589e0c:	e08f8008 	add	r8, pc, r8
  589e10:	e593301c 	ldr	r3, [r3, #28]
  589e14:	e08f9009 	add	r9, pc, r9
  589e18:	e58d2014 	str	r2, [sp, #20]
  589e1c:	e51fb858 	ldr	fp, [pc, #-2136]	; 5895cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6bc>
  589e20:	e585303c 	str	r3, [r5, #60]
  589e24:	ebff58f6 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  589e28:	e59d3028 	ldr	r3, [sp, #40]
  589e2c:	e51f1864 	ldr	r1, [pc, #-2148]	; 5895d0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6c0>
  589e30:	e1a00005 	mov	r0, r5
  589e34:	e59dc014 	ldr	ip, [sp, #20]
  589e38:	e2832004 	add	r2, r3, #4	; 0x4
  589e3c:	e08f1001 	add	r1, pc, r1
  589e40:	e08fb00b 	add	fp, pc, fp
  589e44:	e08fc00c 	add	ip, pc, ip
  589e48:	e58dc014 	str	ip, [sp, #20]
  589e4c:	ebf806d0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589e50:	e59de028 	ldr	lr, [sp, #40]
  589e54:	e51f3888 	ldr	r3, [pc, #-2184]	; 5895d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6c4>
  589e58:	e1a00005 	mov	r0, r5
  589e5c:	e51f188c 	ldr	r1, [pc, #-2188]	; 5895d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6c8>
  589e60:	e28e2006 	add	r2, lr, #6	; 0x6
  589e64:	e08f1001 	add	r1, pc, r1
  589e68:	e58d3024 	str	r3, [sp, #36]
  589e6c:	ebf806c8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589e70:	e59dc038 	ldr	ip, [sp, #56]
  589e74:	e1a0100a 	mov	r1, sl
  589e78:	e1a00005 	mov	r0, r5
  589e7c:	e28c2004 	add	r2, ip, #4	; 0x4
  589e80:	ebf8065d 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589e84:	e1a0100a 	mov	r1, sl
  589e88:	e1a02008 	mov	r2, r8
  589e8c:	e1a03006 	mov	r3, r6
  589e90:	e1a00005 	mov	r0, r5
  589e94:	e51fa8c0 	ldr	sl, [pc, #-2240]	; 5895dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6cc>
  589e98:	ebf80723 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589e9c:	e59de038 	ldr	lr, [sp, #56]
  589ea0:	e1a01009 	mov	r1, r9
  589ea4:	e1a00005 	mov	r0, r5
  589ea8:	e28e2008 	add	r2, lr, #8	; 0x8
  589eac:	e08fa00a 	add	sl, pc, sl
  589eb0:	ebf80651 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589eb4:	e59dc024 	ldr	ip, [sp, #36]
  589eb8:	e1a01009 	mov	r1, r9
  589ebc:	e1a02008 	mov	r2, r8
  589ec0:	e1a03006 	mov	r3, r6
  589ec4:	e1a00005 	mov	r0, r5
  589ec8:	e08fc00c 	add	ip, pc, ip
  589ecc:	e58dc024 	str	ip, [sp, #36]
  589ed0:	ebf80715 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589ed4:	e59de038 	ldr	lr, [sp, #56]
  589ed8:	e1a0100b 	mov	r1, fp
  589edc:	e1a00005 	mov	r0, r5
  589ee0:	e28e200c 	add	r2, lr, #12	; 0xc
  589ee4:	e51f990c 	ldr	r9, [pc, #-2316]	; 5895e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6d0>
  589ee8:	ebf80643 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589eec:	e1a0100b 	mov	r1, fp
  589ef0:	e1a02008 	mov	r2, r8
  589ef4:	e1a00005 	mov	r0, r5
  589ef8:	e1a03006 	mov	r3, r6
  589efc:	e08f9009 	add	r9, pc, r9
  589f00:	ebf80709 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589f04:	e59d3044 	ldr	r3, [sp, #68]
  589f08:	e1a00005 	mov	r0, r5
  589f0c:	e59d1014 	ldr	r1, [sp, #20]
  589f10:	e2832e75 	add	r2, r3, #1872	; 0x750
  589f14:	e51fb938 	ldr	fp, [pc, #-2360]	; 5895e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6d4>
  589f18:	ebf80637 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589f1c:	e1a02008 	mov	r2, r8
  589f20:	e1a03006 	mov	r3, r6
  589f24:	e1a00005 	mov	r0, r5
  589f28:	e59d1014 	ldr	r1, [sp, #20]
  589f2c:	e08fb00b 	add	fp, pc, fp
  589f30:	ebf806fd 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589f34:	e51f1954 	ldr	r1, [pc, #-2388]	; 5895e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6d8>
  589f38:	e59d2034 	ldr	r2, [sp, #52]
  589f3c:	e1a00005 	mov	r0, r5
  589f40:	e08f1001 	add	r1, pc, r1
  589f44:	e51f8960 	ldr	r8, [pc, #-2400]	; 5895ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6dc>
  589f48:	ebf8065e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  589f4c:	e595303c 	ldr	r3, [r5, #60]
  589f50:	e51fc968 	ldr	ip, [pc, #-2408]	; 5895f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6e0>
  589f54:	e1a00005 	mov	r0, r5
  589f58:	e51f196c 	ldr	r1, [pc, #-2412]	; 5895f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6e4>
  589f5c:	e08f8008 	add	r8, pc, r8
  589f60:	e593301c 	ldr	r3, [r3, #28]
  589f64:	e08f1001 	add	r1, pc, r1
  589f68:	e58dc014 	str	ip, [sp, #20]
  589f6c:	e585303c 	str	r3, [r5, #60]
  589f70:	ebff58a3 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  589f74:	e5952064 	ldr	r2, [r5, #100]
  589f78:	e51f1988 	ldr	r1, [pc, #-2440]	; 5895f8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6e8>
  589f7c:	e1a00005 	mov	r0, r5
  589f80:	e59de014 	ldr	lr, [sp, #20]
  589f84:	e2822e73 	add	r2, r2, #1840	; 0x730
  589f88:	e08f1001 	add	r1, pc, r1
  589f8c:	e282200f 	add	r2, r2, #15	; 0xf
  589f90:	e08fe00e 	add	lr, pc, lr
  589f94:	e58de014 	str	lr, [sp, #20]
  589f98:	ebf8067d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589f9c:	e5952064 	ldr	r2, [r5, #100]
  589fa0:	e51f19ac 	ldr	r1, [pc, #-2476]	; 5895fc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6ec>
  589fa4:	e1a00005 	mov	r0, r5
  589fa8:	e2822d25 	add	r2, r2, #2368	; 0x940
  589fac:	e08f1001 	add	r1, pc, r1
  589fb0:	e2822008 	add	r2, r2, #8	; 0x8
  589fb4:	ebf80676 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  589fb8:	e5953064 	ldr	r3, [r5, #100]
  589fbc:	e1a02005 	mov	r2, r5
  589fc0:	e59d1024 	ldr	r1, [sp, #36]
  589fc4:	e2833e93 	add	r3, r3, #2352	; 0x930
  589fc8:	e1a00005 	mov	r0, r5
  589fcc:	e2833004 	add	r3, r3, #4	; 0x4
  589fd0:	edd37a00 	flds	s15, [r3]
  589fd4:	ee173a90 	fmrs	r3, s15
  589fd8:	e5a2312c 	str	r3, [r2, #300]!
  589fdc:	ebf80606 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  589fe0:	e59d1024 	ldr	r1, [sp, #36]
  589fe4:	e1a00005 	mov	r0, r5
  589fe8:	e1a0200a 	mov	r2, sl
  589fec:	e1a03006 	mov	r3, r6
  589ff0:	ebf806cd 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  589ff4:	e5953064 	ldr	r3, [r5, #100]
  589ff8:	e1a02005 	mov	r2, r5
  589ffc:	e1a00005 	mov	r0, r5
  58a000:	e2833e93 	add	r3, r3, #2352	; 0x930
  58a004:	e1a01008 	mov	r1, r8
  58a008:	e2833008 	add	r3, r3, #8	; 0x8
  58a00c:	edd37a00 	flds	s15, [r3]
  58a010:	ee17ca90 	fmrs	ip, s15
  58a014:	e5a2c134 	str	ip, [r2, #308]!
  58a018:	ebf805f7 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58a01c:	e1a00005 	mov	r0, r5
  58a020:	e1a01008 	mov	r1, r8
  58a024:	e1a0200a 	mov	r2, sl
  58a028:	e1a03006 	mov	r3, r6
  58a02c:	ebf806be 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a030:	e5953064 	ldr	r3, [r5, #100]
  58a034:	e1a02005 	mov	r2, r5
  58a038:	e1a00005 	mov	r0, r5
  58a03c:	e2833e93 	add	r3, r3, #2352	; 0x930
  58a040:	e1a01009 	mov	r1, r9
  58a044:	e283300c 	add	r3, r3, #12	; 0xc
  58a048:	edd37a00 	flds	s15, [r3]
  58a04c:	ee17ea90 	fmrs	lr, s15
  58a050:	e5a2e130 	str	lr, [r2, #304]!
  58a054:	ebf805e8 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58a058:	e1a00005 	mov	r0, r5
  58a05c:	e1a01009 	mov	r1, r9
  58a060:	e1a0200a 	mov	r2, sl
  58a064:	e1a03006 	mov	r3, r6
  58a068:	ebf806af 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a06c:	e5953064 	ldr	r3, [r5, #100]
  58a070:	e1a02005 	mov	r2, r5
  58a074:	e1a00005 	mov	r0, r5
  58a078:	e1a0100b 	mov	r1, fp
  58a07c:	e2833d25 	add	r3, r3, #2368	; 0x940
  58a080:	edd37a00 	flds	s15, [r3]
  58a084:	ee173a90 	fmrs	r3, s15
  58a088:	e5a23138 	str	r3, [r2, #312]!
  58a08c:	ebf805da 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58a090:	e51f2a98 	ldr	r2, [pc, #-2712]	; 589600 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6f0>
  58a094:	e1a03006 	mov	r3, r6
  58a098:	e1a0100b 	mov	r1, fp
  58a09c:	e08f2002 	add	r2, pc, r2
  58a0a0:	e1a00005 	mov	r0, r5
  58a0a4:	ebf806a0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a0a8:	e51f1aac 	ldr	r1, [pc, #-2732]	; 589604 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6f4>
  58a0ac:	e59d2034 	ldr	r2, [sp, #52]
  58a0b0:	e1a00005 	mov	r0, r5
  58a0b4:	e08f1001 	add	r1, pc, r1
  58a0b8:	ebf80602 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a0bc:	e595303c 	ldr	r3, [r5, #60]
  58a0c0:	e51f1ac0 	ldr	r1, [pc, #-2752]	; 589608 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6f8>
  58a0c4:	e1a00005 	mov	r0, r5
  58a0c8:	e593301c 	ldr	r3, [r3, #28]
  58a0cc:	e08f1001 	add	r1, pc, r1
  58a0d0:	e585303c 	str	r3, [r5, #60]
  58a0d4:	ebff584a 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58a0d8:	e5952064 	ldr	r2, [r5, #100]
  58a0dc:	e51f1ad8 	ldr	r1, [pc, #-2776]	; 58960c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x6fc>
  58a0e0:	e1a00005 	mov	r0, r5
  58a0e4:	e2822e73 	add	r2, r2, #1840	; 0x730
  58a0e8:	e08f1001 	add	r1, pc, r1
  58a0ec:	e282200d 	add	r2, r2, #13	; 0xd
  58a0f0:	ebf80627 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58a0f4:	e51f1aec 	ldr	r1, [pc, #-2796]	; 589610 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x700>
  58a0f8:	e3a0c000 	mov	ip, #0	; 0x0
  58a0fc:	e2872003 	add	r2, r7, #3	; 0x3
  58a100:	e5c5c113 	strb	ip, [r5, #275]
  58a104:	e08f1001 	add	r1, pc, r1
  58a108:	e1a00005 	mov	r0, r5
  58a10c:	ebf80620 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58a110:	e51f1b04 	ldr	r1, [pc, #-2820]	; 589614 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x704>
  58a114:	e3a0e000 	mov	lr, #0	; 0x0
  58a118:	e5c5e114 	strb	lr, [r5, #276]
  58a11c:	e1a00005 	mov	r0, r5
  58a120:	e08f1001 	add	r1, pc, r1
  58a124:	e59d2040 	ldr	r2, [sp, #64]
  58a128:	ebf80619 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58a12c:	e59d1040 	ldr	r1, [sp, #64]
  58a130:	e3a03000 	mov	r3, #0	; 0x0
  58a134:	e1a00005 	mov	r0, r5
  58a138:	e2812001 	add	r2, r1, #1	; 0x1
  58a13c:	e51f1b2c 	ldr	r1, [pc, #-2860]	; 589618 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x708>
  58a140:	e5c53115 	strb	r3, [r5, #277]
  58a144:	e08f1001 	add	r1, pc, r1
  58a148:	ebf80611 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58a14c:	e1a02005 	mov	r2, r5
  58a150:	e3a0c000 	mov	ip, #0	; 0x0
  58a154:	e59d1014 	ldr	r1, [sp, #20]
  58a158:	e1a00005 	mov	r0, r5
  58a15c:	e5a2c1d0 	str	ip, [r2, #464]!
  58a160:	ebff57d8 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58a164:	e51f3b50 	ldr	r3, [pc, #-2896]	; 58961c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x70c>
  58a168:	e59d1014 	ldr	r1, [sp, #20]
  58a16c:	e1a0200a 	mov	r2, sl
  58a170:	e08f3003 	add	r3, pc, r3
  58a174:	e1a00005 	mov	r0, r5
  58a178:	ebf8066b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a17c:	e5950064 	ldr	r0, [r5, #100]
  58a180:	ebff82df 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58a184:	e3500000 	cmp	r0, #0	; 0x0
  58a188:	1a000b7b 	bne	58cf7c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x406c>
  58a18c:	e51f1b74 	ldr	r1, [pc, #-2932]	; 589620 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x710>
  58a190:	e1a00005 	mov	r0, r5
  58a194:	e59d2034 	ldr	r2, [sp, #52]
  58a198:	e3a06001 	mov	r6, #1	; 0x1
  58a19c:	e08f1001 	add	r1, pc, r1
  58a1a0:	e51f7b84 	ldr	r7, [pc, #-2948]	; 589624 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x714>
  58a1a4:	ebf805c7 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a1a8:	e51f1b88 	ldr	r1, [pc, #-2952]	; 589628 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x718>
  58a1ac:	e1a00005 	mov	r0, r5
  58a1b0:	e59d2034 	ldr	r2, [sp, #52]
  58a1b4:	e08f1001 	add	r1, pc, r1
  58a1b8:	e08f7007 	add	r7, pc, r7
  58a1bc:	ebf805c1 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a1c0:	e51f1b9c 	ldr	r1, [pc, #-2972]	; 58962c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x71c>
  58a1c4:	e59d2034 	ldr	r2, [sp, #52]
  58a1c8:	e1a00005 	mov	r0, r5
  58a1cc:	e08f1001 	add	r1, pc, r1
  58a1d0:	e51faba8 	ldr	sl, [pc, #-2984]	; 589630 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x720>
  58a1d4:	ebf805bb 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a1d8:	e51febac 	ldr	lr, [pc, #-2988]	; 589634 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x724>
  58a1dc:	e51f1bac 	ldr	r1, [pc, #-2988]	; 589638 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x728>
  58a1e0:	e1a00005 	mov	r0, r5
  58a1e4:	e08fa00a 	add	sl, pc, sl
  58a1e8:	e51f8bb4 	ldr	r8, [pc, #-2996]	; 58963c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x72c>
  58a1ec:	e08f1001 	add	r1, pc, r1
  58a1f0:	e58de014 	str	lr, [sp, #20]
  58a1f4:	ebff5802 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58a1f8:	e5952064 	ldr	r2, [r5, #100]
  58a1fc:	e51f1bc4 	ldr	r1, [pc, #-3012]	; 589640 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x730>
  58a200:	e1a00005 	mov	r0, r5
  58a204:	e2822e73 	add	r2, r2, #1840	; 0x730
  58a208:	e08f8008 	add	r8, pc, r8
  58a20c:	e282200e 	add	r2, r2, #14	; 0xe
  58a210:	e08f1001 	add	r1, pc, r1
  58a214:	ebf805de 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58a218:	e595303c 	ldr	r3, [r5, #60]
  58a21c:	e51f1be0 	ldr	r1, [pc, #-3040]	; 589644 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x734>
  58a220:	e1a00005 	mov	r0, r5
  58a224:	e58d102c 	str	r1, [sp, #44]
  58a228:	e593301c 	ldr	r3, [r3, #28]
  58a22c:	e51f1bec 	ldr	r1, [pc, #-3052]	; 589648 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x738>
  58a230:	e585303c 	str	r3, [r5, #60]
  58a234:	e08f1001 	add	r1, pc, r1
  58a238:	e593301c 	ldr	r3, [r3, #28]
  58a23c:	e585303c 	str	r3, [r5, #60]
  58a240:	ebff57ef 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58a244:	e51f1c00 	ldr	r1, [pc, #-3072]	; 58964c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x73c>
  58a248:	e1a00005 	mov	r0, r5
  58a24c:	e59d2034 	ldr	r2, [sp, #52]
  58a250:	e08f1001 	add	r1, pc, r1
  58a254:	ebf8059b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a258:	e1a00005 	mov	r0, r5
  58a25c:	e1a01007 	mov	r1, r7
  58a260:	e2852f51 	add	r2, r5, #324	; 0x144
  58a264:	ebf80564 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58a268:	e51f2c20 	ldr	r2, [pc, #-3104]	; 589650 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x740>
  58a26c:	e1a0300a 	mov	r3, sl
  58a270:	e1a01007 	mov	r1, r7
  58a274:	e08f2002 	add	r2, pc, r2
  58a278:	e1a00005 	mov	r0, r5
  58a27c:	ebf8062a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a280:	e51f1c34 	ldr	r1, [pc, #-3124]	; 589654 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x744>
  58a284:	e1a00005 	mov	r0, r5
  58a288:	e59d2034 	ldr	r2, [sp, #52]
  58a28c:	e08f1001 	add	r1, pc, r1
  58a290:	ebf8058c 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a294:	e1a00005 	mov	r0, r5
  58a298:	e1a01008 	mov	r1, r8
  58a29c:	e2852f73 	add	r2, r5, #460	; 0x1cc
  58a2a0:	ebff5788 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58a2a4:	e51f2c54 	ldr	r2, [pc, #-3156]	; 589658 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x748>
  58a2a8:	e51f3c54 	ldr	r3, [pc, #-3156]	; 58965c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x74c>
  58a2ac:	e1a01008 	mov	r1, r8
  58a2b0:	e08f2002 	add	r2, pc, r2
  58a2b4:	e1a00005 	mov	r0, r5
  58a2b8:	e08f3003 	add	r3, pc, r3
  58a2bc:	ebf8061a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a2c0:	e51f1c68 	ldr	r1, [pc, #-3176]	; 589660 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x750>
  58a2c4:	e1a00005 	mov	r0, r5
  58a2c8:	e59d2034 	ldr	r2, [sp, #52]
  58a2cc:	e08f1001 	add	r1, pc, r1
  58a2d0:	ebf8057c 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58a2d4:	e5952064 	ldr	r2, [r5, #100]
  58a2d8:	e51f1c7c 	ldr	r1, [pc, #-3196]	; 589664 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x754>
  58a2dc:	e1a00005 	mov	r0, r5
  58a2e0:	e282206c 	add	r2, r2, #108	; 0x6c
  58a2e4:	e08f1001 	add	r1, pc, r1
  58a2e8:	ebf805a9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58a2ec:	e51f1c8c 	ldr	r1, [pc, #-3212]	; 589668 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x758>
  58a2f0:	e2852f5b 	add	r2, r5, #364	; 0x16c
  58a2f4:	e1a00005 	mov	r0, r5
  58a2f8:	e08f1001 	add	r1, pc, r1
  58a2fc:	ebff5771 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58a300:	e28d2f5a 	add	r2, sp, #360	; 0x168
  58a304:	e59d0020 	ldr	r0, [sp, #32]
  58a308:	e1a0100a 	mov	r1, sl
  58a30c:	ebf9ab4d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58a310:	e59d203c 	ldr	r2, [sp, #60]
  58a314:	e51f3cb0 	ldr	r3, [pc, #-3248]	; 58966c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x75c>
  58a318:	e58d5038 	str	r5, [sp, #56]
  58a31c:	e7923003 	ldr	r3, [r2, r3]
  58a320:	e58d3024 	str	r3, [sp, #36]
  58a324:	e51f3cbc 	ldr	r3, [pc, #-3260]	; 589670 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x760>
  58a328:	e59d2024 	ldr	r2, [sp, #36]
  58a32c:	e08f3003 	add	r3, pc, r3
  58a330:	e58d3018 	str	r3, [sp, #24]
  58a334:	e51f3cc8 	ldr	r3, [pc, #-3272]	; 589674 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x764>
  58a338:	e1a0b002 	mov	fp, r2
  58a33c:	e08f3003 	add	r3, pc, r3
  58a340:	e58d3028 	str	r3, [sp, #40]
  58a344:	e51f3cd4 	ldr	r3, [pc, #-3284]	; 589678 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x768>
  58a348:	e08f3003 	add	r3, pc, r3
  58a34c:	e58d3030 	str	r3, [sp, #48]
  58a350:	e51f3cdc 	ldr	r3, [pc, #-3292]	; 58967c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x76c>
  58a354:	e08f3003 	add	r3, pc, r3
  58a358:	e58d301c 	str	r3, [sp, #28]
  58a35c:	e59d3014 	ldr	r3, [sp, #20]
  58a360:	e1a02006 	mov	r2, r6
  58a364:	e1a00004 	mov	r0, r4
  58a368:	e08f1003 	add	r1, pc, r3
  58a36c:	ebf79ba6 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58a370:	e1a00004 	mov	r0, r4
  58a374:	ebf7987a 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58a378:	e2507000 	subs	r7, r0, #0	; 0x0
  58a37c:	0a000027 	beq	58a420 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1510>
  58a380:	e59d305c 	ldr	r3, [sp, #92]
  58a384:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  58a388:	e3430fff 	movt	r0, #16383	; 0x3fff
  58a38c:	e243100c 	sub	r1, r3, #12	; 0xc
  58a390:	e513200c 	ldr	r2, [r3, #-12]
  58a394:	e0620000 	rsb	r0, r2, r0
  58a398:	e1500007 	cmp	r0, r7
  58a39c:	3a000c2f 	bcc	58d460 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4550>
  58a3a0:	e5910004 	ldr	r0, [r1, #4]
  58a3a4:	e0875002 	add	r5, r7, r2
  58a3a8:	e1550000 	cmp	r5, r0
  58a3ac:	8a000003 	bhi	58a3c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x14b0>
  58a3b0:	e5911008 	ldr	r1, [r1, #8]
  58a3b4:	e3510000 	cmp	r1, #0	; 0x0
  58a3b8:	d1a01004 	movle	r1, r4
  58a3bc:	da00000b 	ble	58a3f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x14e0>
  58a3c0:	e1530004 	cmp	r3, r4
  58a3c4:	8a00078e 	bhi	58c204 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x32f4>
  58a3c8:	e0832002 	add	r2, r3, r2
  58a3cc:	e1540002 	cmp	r4, r2
  58a3d0:	8a00078b 	bhi	58c204 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x32f4>
  58a3d4:	e1a01005 	mov	r1, r5
  58a3d8:	e59d0020 	ldr	r0, [sp, #32]
  58a3dc:	e0638004 	rsb	r8, r3, r4
  58a3e0:	ebfa1724 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58a3e4:	e59d305c 	ldr	r3, [sp, #92]
  58a3e8:	e0831008 	add	r1, r3, r8
  58a3ec:	e513200c 	ldr	r2, [r3, #-12]
  58a3f0:	e3570001 	cmp	r7, #1	; 0x1
  58a3f4:	e0830002 	add	r0, r3, r2
  58a3f8:	0a000742 	beq	58c108 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x31f8>
  58a3fc:	e1a02007 	mov	r2, r7
  58a400:	ebf79aeb 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58a404:	e59d205c 	ldr	r2, [sp, #92]
  58a408:	e3a03000 	mov	r3, #0	; 0x0
  58a40c:	e242100c 	sub	r1, r2, #12	; 0xc
  58a410:	e0810005 	add	r0, r1, r5
  58a414:	e5813008 	str	r3, [r1, #8]
  58a418:	e502500c 	str	r5, [r2, #-12]
  58a41c:	e5c0300c 	strb	r3, [r0, #12]
  58a420:	e59d305c 	ldr	r3, [sp, #92]
  58a424:	e243100c 	sub	r1, r3, #12	; 0xc
  58a428:	e513200c 	ldr	r2, [r3, #-12]
  58a42c:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  58a430:	0a000c07 	beq	58d454 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4544>
  58a434:	e5910004 	ldr	r0, [r1, #4]
  58a438:	e2825001 	add	r5, r2, #1	; 0x1
  58a43c:	e1550000 	cmp	r5, r0
  58a440:	8a000003 	bhi	58a454 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1544>
  58a444:	e5911008 	ldr	r1, [r1, #8]
  58a448:	e3510000 	cmp	r1, #0	; 0x0
  58a44c:	d59d7030 	ldrle	r7, [sp, #48]
  58a450:	da00000d 	ble	58a48c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x157c>
  58a454:	e59dc018 	ldr	ip, [sp, #24]
  58a458:	e153000c 	cmp	r3, ip
  58a45c:	8a000747 	bhi	58c180 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3270>
  58a460:	e0832002 	add	r2, r3, r2
  58a464:	e152000c 	cmp	r2, ip
  58a468:	3a000744 	bcc	58c180 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3270>
  58a46c:	e59dc018 	ldr	ip, [sp, #24]
  58a470:	e1a01005 	mov	r1, r5
  58a474:	e59d0020 	ldr	r0, [sp, #32]
  58a478:	e063700c 	rsb	r7, r3, ip
  58a47c:	ebfa16fd 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58a480:	e59d305c 	ldr	r3, [sp, #92]
  58a484:	e0837007 	add	r7, r3, r7
  58a488:	e513200c 	ldr	r2, [r3, #-12]
  58a48c:	e5d70000 	ldrb	r0, [r7]
  58a490:	e3a01000 	mov	r1, #0	; 0x0
  58a494:	e7c30002 	strb	r0, [r3, r2]
  58a498:	e59d305c 	ldr	r3, [sp, #92]
  58a49c:	e243200c 	sub	r2, r3, #12	; 0xc
  58a4a0:	e0820005 	add	r0, r2, r5
  58a4a4:	e5821008 	str	r1, [r2, #8]
  58a4a8:	e503500c 	str	r5, [r3, #-12]
  58a4ac:	e5c0100c 	strb	r1, [r0, #12]
  58a4b0:	e5bba004 	ldr	sl, [fp, #4]!
  58a4b4:	e1a0000a 	mov	r0, sl
  58a4b8:	ebf79829 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58a4bc:	e2507000 	subs	r7, r0, #0	; 0x0
  58a4c0:	0a000027 	beq	58a564 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1654>
  58a4c4:	e59d505c 	ldr	r5, [sp, #92]
  58a4c8:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  58a4cc:	e3433fff 	movt	r3, #16383	; 0x3fff
  58a4d0:	e245900c 	sub	r9, r5, #12	; 0xc
  58a4d4:	e515200c 	ldr	r2, [r5, #-12]
  58a4d8:	e0623003 	rsb	r3, r2, r3
  58a4dc:	e1530007 	cmp	r3, r7
  58a4e0:	3a000c14 	bcc	58d538 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4628>
  58a4e4:	e5991004 	ldr	r1, [r9, #4]
  58a4e8:	e0878002 	add	r8, r7, r2
  58a4ec:	e1580001 	cmp	r8, r1
  58a4f0:	8a000002 	bhi	58a500 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x15f0>
  58a4f4:	e5993008 	ldr	r3, [r9, #8]
  58a4f8:	e3530000 	cmp	r3, #0	; 0x0
  58a4fc:	da00000b 	ble	58a530 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1620>
  58a500:	e15a0005 	cmp	sl, r5
  58a504:	3a000724 	bcc	58c19c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x328c>
  58a508:	e0853002 	add	r3, r5, r2
  58a50c:	e15a0003 	cmp	sl, r3
  58a510:	8a000721 	bhi	58c19c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x328c>
  58a514:	e59d0020 	ldr	r0, [sp, #32]
  58a518:	e1a01008 	mov	r1, r8
  58a51c:	e065a00a 	rsb	sl, r5, sl
  58a520:	ebfa16d4 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58a524:	e59d505c 	ldr	r5, [sp, #92]
  58a528:	e085a00a 	add	sl, r5, sl
  58a52c:	e515200c 	ldr	r2, [r5, #-12]
  58a530:	e3570001 	cmp	r7, #1	; 0x1
  58a534:	e0850002 	add	r0, r5, r2
  58a538:	0a0006f5 	beq	58c114 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3204>
  58a53c:	e1a0100a 	mov	r1, sl
  58a540:	e1a02007 	mov	r2, r7
  58a544:	ebf79a9a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58a548:	e59d205c 	ldr	r2, [sp, #92]
  58a54c:	e3a03000 	mov	r3, #0	; 0x0
  58a550:	e242100c 	sub	r1, r2, #12	; 0xc
  58a554:	e0810008 	add	r0, r1, r8
  58a558:	e5813008 	str	r3, [r1, #8]
  58a55c:	e502800c 	str	r8, [r2, #-12]
  58a560:	e5c0300c 	strb	r3, [r0, #12]
  58a564:	e59d505c 	ldr	r5, [sp, #92]
  58a568:	e245800c 	sub	r8, r5, #12	; 0xc
  58a56c:	e515000c 	ldr	r0, [r5, #-12]
  58a570:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58a574:	0a000bec 	beq	58d52c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x461c>
  58a578:	e5981004 	ldr	r1, [r8, #4]
  58a57c:	e2807001 	add	r7, r0, #1	; 0x1
  58a580:	e1570001 	cmp	r7, r1
  58a584:	8a000002 	bhi	58a594 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1684>
  58a588:	e5983008 	ldr	r3, [r8, #8]
  58a58c:	e3530000 	cmp	r3, #0	; 0x0
  58a590:	da00086a 	ble	58c740 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3830>
  58a594:	e59de01c 	ldr	lr, [sp, #28]
  58a598:	e155000e 	cmp	r5, lr
  58a59c:	8a00071f 	bhi	58c220 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3310>
  58a5a0:	e0853000 	add	r3, r5, r0
  58a5a4:	e153000e 	cmp	r3, lr
  58a5a8:	3a00071c 	bcc	58c220 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3310>
  58a5ac:	e59de01c 	ldr	lr, [sp, #28]
  58a5b0:	e1570001 	cmp	r7, r1
  58a5b4:	e065900e 	rsb	r9, r5, lr
  58a5b8:	0a000874 	beq	58c790 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3880>
  58a5bc:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58a5c0:	e1570000 	cmp	r7, r0
  58a5c4:	21a00007 	movcs	r0, r7
  58a5c8:	e1a02003 	mov	r2, r3
  58a5cc:	e58d300c 	str	r3, [sp, #12]
  58a5d0:	ebfa1625 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58a5d4:	e5982000 	ldr	r2, [r8]
  58a5d8:	e59d300c 	ldr	r3, [sp, #12]
  58a5dc:	e3520000 	cmp	r2, #0	; 0x0
  58a5e0:	e1a0a000 	mov	sl, r0
  58a5e4:	0280500c 	addeq	r5, r0, #12	; 0xc
  58a5e8:	1a00087a 	bne	58c7d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x38c8>
  58a5ec:	e58a2000 	str	r2, [sl]
  58a5f0:	e3a00000 	mov	r0, #0	; 0x0
  58a5f4:	e58a0008 	str	r0, [sl, #8]
  58a5f8:	e1a01003 	mov	r1, r3
  58a5fc:	e7c50002 	strb	r0, [r5, r2]
  58a600:	e59d005c 	ldr	r0, [sp, #92]
  58a604:	e240000c 	sub	r0, r0, #12	; 0xc
  58a608:	ebf9ea94 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58a60c:	e58d505c 	str	r5, [sp, #92]
  58a610:	e515300c 	ldr	r3, [r5, #-12]
  58a614:	e0853003 	add	r3, r5, r3
  58a618:	e0855009 	add	r5, r5, r9
  58a61c:	e5d51000 	ldrb	r1, [r5]
  58a620:	e2866001 	add	r6, r6, #1	; 0x1
  58a624:	e35600eb 	cmp	r6, #235	; 0xeb
  58a628:	e3a02000 	mov	r2, #0	; 0x0
  58a62c:	e5c31000 	strb	r1, [r3]
  58a630:	e59d305c 	ldr	r3, [sp, #92]
  58a634:	e243100c 	sub	r1, r3, #12	; 0xc
  58a638:	e0810007 	add	r0, r1, r7
  58a63c:	e5812008 	str	r2, [r1, #8]
  58a640:	e503700c 	str	r7, [r3, #-12]
  58a644:	e5c0200c 	strb	r2, [r0, #12]
  58a648:	1affff43 	bne	58a35c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x144c>
  58a64c:	e59d5038 	ldr	r5, [sp, #56]
  58a650:	e3a09001 	mov	r9, #1	; 0x1
  58a654:	e51fcfdc 	ldr	ip, [pc, #-4060]	; 589680 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x770>
  58a658:	e51f1fdc 	ldr	r1, [pc, #-4060]	; 589684 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x774>
  58a65c:	e1a00005 	mov	r0, r5
  58a660:	e51f3fe0 	ldr	r3, [pc, #-4064]	; 589688 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x778>
  58a664:	e59d205c 	ldr	r2, [sp, #92]
  58a668:	e08f1001 	add	r1, pc, r1
  58a66c:	e08f3003 	add	r3, pc, r3
  58a670:	e58dc014 	str	ip, [sp, #20]
  58a674:	e59d6024 	ldr	r6, [sp, #36]
  58a678:	ebf8052b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58a67c:	e51feff8 	ldr	lr, [pc, #-4088]	; 58968c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x77c>
  58a680:	e28d1f55 	add	r1, sp, #340	; 0x154
  58a684:	e59d005c 	ldr	r0, [sp, #92]
  58a688:	e1a0b006 	mov	fp, r6
  58a68c:	e240000c 	sub	r0, r0, #12	; 0xc
  58a690:	e58de030 	str	lr, [sp, #48]
  58a694:	ebf9ea71 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58a698:	e59f1ff8 	ldr	r1, [pc, #4088]	; 58b698 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2788>
  58a69c:	e1a00005 	mov	r0, r5
  58a6a0:	e2852e17 	add	r2, r5, #368	; 0x170
  58a6a4:	e08f1001 	add	r1, pc, r1
  58a6a8:	ebff5686 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58a6ac:	e59f1fe8 	ldr	r1, [pc, #4072]	; 58b69c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x278c>
  58a6b0:	e59d0020 	ldr	r0, [sp, #32]
  58a6b4:	e28d2f59 	add	r2, sp, #356	; 0x164
  58a6b8:	e08f1001 	add	r1, pc, r1
  58a6bc:	ebf9aa61 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58a6c0:	e59f3fd8 	ldr	r3, [pc, #4056]	; 58b6a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2790>
  58a6c4:	e58d5040 	str	r5, [sp, #64]
  58a6c8:	e08f3003 	add	r3, pc, r3
  58a6cc:	e58d3018 	str	r3, [sp, #24]
  58a6d0:	e59f3fcc 	ldr	r3, [pc, #4044]	; 58b6a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2794>
  58a6d4:	e08f3003 	add	r3, pc, r3
  58a6d8:	e58d302c 	str	r3, [sp, #44]
  58a6dc:	e59f3fc4 	ldr	r3, [pc, #4036]	; 58b6a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2798>
  58a6e0:	e08f3003 	add	r3, pc, r3
  58a6e4:	e58d3038 	str	r3, [sp, #56]
  58a6e8:	e59f3fbc 	ldr	r3, [pc, #4028]	; 58b6ac <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x279c>
  58a6ec:	e08f3003 	add	r3, pc, r3
  58a6f0:	e58d301c 	str	r3, [sp, #28]
  58a6f4:	e59d2014 	ldr	r2, [sp, #20]
  58a6f8:	e1a00004 	mov	r0, r4
  58a6fc:	e08f1002 	add	r1, pc, r2
  58a700:	e1a02009 	mov	r2, r9
  58a704:	ebf79ac0 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58a708:	e1a00004 	mov	r0, r4
  58a70c:	ebf79794 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58a710:	e2505000 	subs	r5, r0, #0	; 0x0
  58a714:	0a00003e 	beq	58a814 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1904>
  58a718:	e59d605c 	ldr	r6, [sp, #92]
  58a71c:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  58a720:	e3433fff 	movt	r3, #16383	; 0x3fff
  58a724:	e246800c 	sub	r8, r6, #12	; 0xc
  58a728:	e516200c 	ldr	r2, [r6, #-12]
  58a72c:	e0623003 	rsb	r3, r2, r3
  58a730:	e1530005 	cmp	r3, r5
  58a734:	3a000b79 	bcc	58d520 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4610>
  58a738:	e5981004 	ldr	r1, [r8, #4]
  58a73c:	e0857002 	add	r7, r5, r2
  58a740:	e1570001 	cmp	r7, r1
  58a744:	8a000004 	bhi	58a75c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x184c>
  58a748:	e5983008 	ldr	r3, [r8, #8]
  58a74c:	e3530000 	cmp	r3, #0	; 0x0
  58a750:	d0860002 	addle	r0, r6, r2
  58a754:	d1a01004 	movle	r1, r4
  58a758:	da000022 	ble	58a7e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x18d8>
  58a75c:	e1560004 	cmp	r6, r4
  58a760:	8a0006f3 	bhi	58c334 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3424>
  58a764:	e0860002 	add	r0, r6, r2
  58a768:	e1500004 	cmp	r0, r4
  58a76c:	3a0006f0 	bcc	58c334 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3424>
  58a770:	e1570001 	cmp	r7, r1
  58a774:	e0663004 	rsb	r3, r6, r4
  58a778:	e58d3028 	str	r3, [sp, #40]
  58a77c:	0a000811 	beq	58c7c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x38b8>
  58a780:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58a784:	e1570002 	cmp	r7, r2
  58a788:	21a00007 	movcs	r0, r7
  58a78c:	31a00002 	movcc	r0, r2
  58a790:	e1a02003 	mov	r2, r3
  58a794:	e58d300c 	str	r3, [sp, #12]
  58a798:	ebfa15b3 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58a79c:	e5982000 	ldr	r2, [r8]
  58a7a0:	e59d300c 	ldr	r3, [sp, #12]
  58a7a4:	e3520000 	cmp	r2, #0	; 0x0
  58a7a8:	e1a0a000 	mov	sl, r0
  58a7ac:	0280600c 	addeq	r6, r0, #12	; 0xc
  58a7b0:	1a000842 	bne	58c8c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x39b0>
  58a7b4:	e58a2000 	str	r2, [sl]
  58a7b8:	e3a00000 	mov	r0, #0	; 0x0
  58a7bc:	e58a0008 	str	r0, [sl, #8]
  58a7c0:	e1a01003 	mov	r1, r3
  58a7c4:	e7c60002 	strb	r0, [r6, r2]
  58a7c8:	e59d005c 	ldr	r0, [sp, #92]
  58a7cc:	e240000c 	sub	r0, r0, #12	; 0xc
  58a7d0:	ebf9ea22 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58a7d4:	e58d605c 	str	r6, [sp, #92]
  58a7d8:	e516000c 	ldr	r0, [r6, #-12]
  58a7dc:	e0860000 	add	r0, r6, r0
  58a7e0:	e59d3028 	ldr	r3, [sp, #40]
  58a7e4:	e0861003 	add	r1, r6, r3
  58a7e8:	e3550001 	cmp	r5, #1	; 0x1
  58a7ec:	0a00064b 	beq	58c120 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3210>
  58a7f0:	e1a02005 	mov	r2, r5
  58a7f4:	ebf799ee 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58a7f8:	e59d205c 	ldr	r2, [sp, #92]
  58a7fc:	e3a03000 	mov	r3, #0	; 0x0
  58a800:	e242100c 	sub	r1, r2, #12	; 0xc
  58a804:	e0810007 	add	r0, r1, r7
  58a808:	e5813008 	str	r3, [r1, #8]
  58a80c:	e502700c 	str	r7, [r2, #-12]
  58a810:	e5c0300c 	strb	r3, [r0, #12]
  58a814:	e59d305c 	ldr	r3, [sp, #92]
  58a818:	e243100c 	sub	r1, r3, #12	; 0xc
  58a81c:	e513200c 	ldr	r2, [r3, #-12]
  58a820:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  58a824:	0a000b3a 	beq	58d514 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4604>
  58a828:	e5910004 	ldr	r0, [r1, #4]
  58a82c:	e2825001 	add	r5, r2, #1	; 0x1
  58a830:	e1550000 	cmp	r5, r0
  58a834:	8a000003 	bhi	58a848 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1938>
  58a838:	e5911008 	ldr	r1, [r1, #8]
  58a83c:	e3510000 	cmp	r1, #0	; 0x0
  58a840:	d59d6038 	ldrle	r6, [sp, #56]
  58a844:	da00000d 	ble	58a880 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1970>
  58a848:	e59dc018 	ldr	ip, [sp, #24]
  58a84c:	e153000c 	cmp	r3, ip
  58a850:	8a000696 	bhi	58c2b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33a0>
  58a854:	e0832002 	add	r2, r3, r2
  58a858:	e152000c 	cmp	r2, ip
  58a85c:	3a000693 	bcc	58c2b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33a0>
  58a860:	e59dc018 	ldr	ip, [sp, #24]
  58a864:	e1a01005 	mov	r1, r5
  58a868:	e59d0020 	ldr	r0, [sp, #32]
  58a86c:	e063600c 	rsb	r6, r3, ip
  58a870:	ebfa1600 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58a874:	e59d305c 	ldr	r3, [sp, #92]
  58a878:	e0836006 	add	r6, r3, r6
  58a87c:	e513200c 	ldr	r2, [r3, #-12]
  58a880:	e5d60000 	ldrb	r0, [r6]
  58a884:	e3a01000 	mov	r1, #0	; 0x0
  58a888:	e7c30002 	strb	r0, [r3, r2]
  58a88c:	e59d305c 	ldr	r3, [sp, #92]
  58a890:	e243200c 	sub	r2, r3, #12	; 0xc
  58a894:	e0820005 	add	r0, r2, r5
  58a898:	e5821008 	str	r1, [r2, #8]
  58a89c:	e503500c 	str	r5, [r3, #-12]
  58a8a0:	e5c0100c 	strb	r1, [r0, #12]
  58a8a4:	e5bb8004 	ldr	r8, [fp, #4]!
  58a8a8:	e1a00008 	mov	r0, r8
  58a8ac:	ebf7972c 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58a8b0:	e2506000 	subs	r6, r0, #0	; 0x0
  58a8b4:	0a000027 	beq	58a958 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1a48>
  58a8b8:	e59d505c 	ldr	r5, [sp, #92]
  58a8bc:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  58a8c0:	e3433fff 	movt	r3, #16383	; 0x3fff
  58a8c4:	e245a00c 	sub	sl, r5, #12	; 0xc
  58a8c8:	e515200c 	ldr	r2, [r5, #-12]
  58a8cc:	e0623003 	rsb	r3, r2, r3
  58a8d0:	e1530006 	cmp	r3, r6
  58a8d4:	3a000b0b 	bcc	58d508 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45f8>
  58a8d8:	e59a1004 	ldr	r1, [sl, #4]
  58a8dc:	e0867002 	add	r7, r6, r2
  58a8e0:	e1570001 	cmp	r7, r1
  58a8e4:	8a000002 	bhi	58a8f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x19e4>
  58a8e8:	e59a3008 	ldr	r3, [sl, #8]
  58a8ec:	e3530000 	cmp	r3, #0	; 0x0
  58a8f0:	da00000b 	ble	58a924 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1a14>
  58a8f4:	e1580005 	cmp	r8, r5
  58a8f8:	3a000673 	bcc	58c2cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33bc>
  58a8fc:	e0853002 	add	r3, r5, r2
  58a900:	e1580003 	cmp	r8, r3
  58a904:	8a000670 	bhi	58c2cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33bc>
  58a908:	e59d0020 	ldr	r0, [sp, #32]
  58a90c:	e1a01007 	mov	r1, r7
  58a910:	e0658008 	rsb	r8, r5, r8
  58a914:	ebfa15d7 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58a918:	e59d505c 	ldr	r5, [sp, #92]
  58a91c:	e0858008 	add	r8, r5, r8
  58a920:	e515200c 	ldr	r2, [r5, #-12]
  58a924:	e3560001 	cmp	r6, #1	; 0x1
  58a928:	e0850002 	add	r0, r5, r2
  58a92c:	0a0005fe 	beq	58c12c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x321c>
  58a930:	e1a01008 	mov	r1, r8
  58a934:	e1a02006 	mov	r2, r6
  58a938:	ebf7999d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58a93c:	e59d205c 	ldr	r2, [sp, #92]
  58a940:	e3a03000 	mov	r3, #0	; 0x0
  58a944:	e242100c 	sub	r1, r2, #12	; 0xc
  58a948:	e0810007 	add	r0, r1, r7
  58a94c:	e5813008 	str	r3, [r1, #8]
  58a950:	e502700c 	str	r7, [r2, #-12]
  58a954:	e5c0300c 	strb	r3, [r0, #12]
  58a958:	e59d505c 	ldr	r5, [sp, #92]
  58a95c:	e245700c 	sub	r7, r5, #12	; 0xc
  58a960:	e515000c 	ldr	r0, [r5, #-12]
  58a964:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58a968:	0a000ae3 	beq	58d4fc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45ec>
  58a96c:	e5971004 	ldr	r1, [r7, #4]
  58a970:	e2806001 	add	r6, r0, #1	; 0x1
  58a974:	e1560001 	cmp	r6, r1
  58a978:	8a000002 	bhi	58a988 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1a78>
  58a97c:	e5973008 	ldr	r3, [r7, #8]
  58a980:	e3530000 	cmp	r3, #0	; 0x0
  58a984:	da000771 	ble	58c750 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3840>
  58a988:	e59de01c 	ldr	lr, [sp, #28]
  58a98c:	e155000e 	cmp	r5, lr
  58a990:	8a00066f 	bhi	58c354 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3444>
  58a994:	e0853000 	add	r3, r5, r0
  58a998:	e153000e 	cmp	r3, lr
  58a99c:	3a00066c 	bcc	58c354 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3444>
  58a9a0:	e59d0020 	ldr	r0, [sp, #32]
  58a9a4:	e1a01006 	mov	r1, r6
  58a9a8:	ebfa15b2 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58a9ac:	e59de01c 	ldr	lr, [sp, #28]
  58a9b0:	e065300e 	rsb	r3, r5, lr
  58a9b4:	e59d505c 	ldr	r5, [sp, #92]
  58a9b8:	e0853003 	add	r3, r5, r3
  58a9bc:	e515000c 	ldr	r0, [r5, #-12]
  58a9c0:	e5d32000 	ldrb	r2, [r3]
  58a9c4:	e2899001 	add	r9, r9, #1	; 0x1
  58a9c8:	e35900eb 	cmp	r9, #235	; 0xeb
  58a9cc:	e3a03000 	mov	r3, #0	; 0x0
  58a9d0:	e7c52000 	strb	r2, [r5, r0]
  58a9d4:	e59d205c 	ldr	r2, [sp, #92]
  58a9d8:	e242100c 	sub	r1, r2, #12	; 0xc
  58a9dc:	e0810006 	add	r0, r1, r6
  58a9e0:	e5813008 	str	r3, [r1, #8]
  58a9e4:	e502600c 	str	r6, [r2, #-12]
  58a9e8:	e5c0300c 	strb	r3, [r0, #12]
  58a9ec:	1affff40 	bne	58a6f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x17e4>
  58a9f0:	e59d2024 	ldr	r2, [sp, #36]
  58a9f4:	e3a07001 	mov	r7, #1	; 0x1
  58a9f8:	e59f6cb4 	ldr	r6, [pc, #3252]	; 58b6b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27a4>
  58a9fc:	e59d5040 	ldr	r5, [sp, #64]
  58aa00:	e59f1cb0 	ldr	r1, [pc, #3248]	; 58b6b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27a8>
  58aa04:	e08f6006 	add	r6, pc, r6
  58aa08:	e1a00005 	mov	r0, r5
  58aa0c:	e58d2014 	str	r2, [sp, #20]
  58aa10:	e08f1001 	add	r1, pc, r1
  58aa14:	e59d205c 	ldr	r2, [sp, #92]
  58aa18:	e1a03006 	mov	r3, r6
  58aa1c:	e1a09005 	mov	r9, r5
  58aa20:	ebf80441 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58aa24:	e59fcc90 	ldr	ip, [pc, #3216]	; 58b6bc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27ac>
  58aa28:	e59f3c90 	ldr	r3, [pc, #3216]	; 58b6c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27b0>
  58aa2c:	e28d1e15 	add	r1, sp, #336	; 0x150
  58aa30:	e59d005c 	ldr	r0, [sp, #92]
  58aa34:	e58dc038 	str	ip, [sp, #56]
  58aa38:	e240000c 	sub	r0, r0, #12	; 0xc
  58aa3c:	e58d3018 	str	r3, [sp, #24]
  58aa40:	ebf9e986 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58aa44:	e59f1c78 	ldr	r1, [pc, #3192]	; 58b6c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27b4>
  58aa48:	e1a00005 	mov	r0, r5
  58aa4c:	e08f1001 	add	r1, pc, r1
  58aa50:	ebff55eb 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58aa54:	e1a02005 	mov	r2, r5
  58aa58:	e59f1c68 	ldr	r1, [pc, #3176]	; 58b6c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27b8>
  58aa5c:	e3e03000 	mvn	r3, #0	; 0x0
  58aa60:	e1a00005 	mov	r0, r5
  58aa64:	e5a23174 	str	r3, [r2, #372]!
  58aa68:	e08f1001 	add	r1, pc, r1
  58aa6c:	ebff5595 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58aa70:	e59d0020 	ldr	r0, [sp, #32]
  58aa74:	e1a01006 	mov	r1, r6
  58aa78:	e28d2e16 	add	r2, sp, #352	; 0x160
  58aa7c:	ebf9a971 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58aa80:	e59f3c44 	ldr	r3, [pc, #3140]	; 58b6cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27bc>
  58aa84:	e08f3003 	add	r3, pc, r3
  58aa88:	e58d301c 	str	r3, [sp, #28]
  58aa8c:	e59f3c3c 	ldr	r3, [pc, #3132]	; 58b6d0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27c0>
  58aa90:	e08f3003 	add	r3, pc, r3
  58aa94:	e58d3030 	str	r3, [sp, #48]
  58aa98:	e59f3c34 	ldr	r3, [pc, #3124]	; 58b6d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27c4>
  58aa9c:	e08f3003 	add	r3, pc, r3
  58aaa0:	e58d3040 	str	r3, [sp, #64]
  58aaa4:	e59f3c2c 	ldr	r3, [pc, #3116]	; 58b6d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27c8>
  58aaa8:	e08f3003 	add	r3, pc, r3
  58aaac:	e58d3028 	str	r3, [sp, #40]
  58aab0:	e5993174 	ldr	r3, [r9, #372]
  58aab4:	e1a02007 	mov	r2, r7
  58aab8:	e1a00004 	mov	r0, r4
  58aabc:	e3730001 	cmn	r3, #1	; 0x1
  58aac0:	05897174 	streq	r7, [r9, #372]
  58aac4:	e59de018 	ldr	lr, [sp, #24]
  58aac8:	e08f100e 	add	r1, pc, lr
  58aacc:	ebf799ce 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58aad0:	e1a00004 	mov	r0, r4
  58aad4:	ebf796a2 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58aad8:	e2505000 	subs	r5, r0, #0	; 0x0
  58aadc:	0a00003c 	beq	58abd4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1cc4>
  58aae0:	e59d605c 	ldr	r6, [sp, #92]
  58aae4:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  58aae8:	e3432fff 	movt	r2, #16383	; 0x3fff
  58aaec:	e246a00c 	sub	sl, r6, #12	; 0xc
  58aaf0:	e516300c 	ldr	r3, [r6, #-12]
  58aaf4:	e0632002 	rsb	r2, r3, r2
  58aaf8:	e1520005 	cmp	r2, r5
  58aafc:	3a000a7b 	bcc	58d4f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45e0>
  58ab00:	e59a1004 	ldr	r1, [sl, #4]
  58ab04:	e0858003 	add	r8, r5, r3
  58ab08:	e1580001 	cmp	r8, r1
  58ab0c:	8a000004 	bhi	58ab24 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c14>
  58ab10:	e59a2008 	ldr	r2, [sl, #8]
  58ab14:	e3520000 	cmp	r2, #0	; 0x0
  58ab18:	d0860003 	addle	r0, r6, r3
  58ab1c:	d1a01004 	movle	r1, r4
  58ab20:	da000020 	ble	58aba8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c98>
  58ab24:	e1560004 	cmp	r6, r4
  58ab28:	8a00063d 	bhi	58c424 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3514>
  58ab2c:	e0860003 	add	r0, r6, r3
  58ab30:	e1500004 	cmp	r0, r4
  58ab34:	3a00063a 	bcc	58c424 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3514>
  58ab38:	e1580001 	cmp	r8, r1
  58ab3c:	e0662004 	rsb	r2, r6, r4
  58ab40:	e58d202c 	str	r2, [sp, #44]
  58ab44:	0a000739 	beq	58c830 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3920>
  58ab48:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58ab4c:	e1580003 	cmp	r8, r3
  58ab50:	21a00008 	movcs	r0, r8
  58ab54:	31a00003 	movcc	r0, r3
  58ab58:	e1a0200b 	mov	r2, fp
  58ab5c:	ebfa14c2 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58ab60:	e59a2000 	ldr	r2, [sl]
  58ab64:	e3520000 	cmp	r2, #0	; 0x0
  58ab68:	e1a03000 	mov	r3, r0
  58ab6c:	0280600c 	addeq	r6, r0, #12	; 0xc
  58ab70:	1a00076f 	bne	58c934 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3a24>
  58ab74:	e5832000 	str	r2, [r3]
  58ab78:	e3a00000 	mov	r0, #0	; 0x0
  58ab7c:	e5830008 	str	r0, [r3, #8]
  58ab80:	e1a0100b 	mov	r1, fp
  58ab84:	e7c60002 	strb	r0, [r6, r2]
  58ab88:	e59d005c 	ldr	r0, [sp, #92]
  58ab8c:	e240000c 	sub	r0, r0, #12	; 0xc
  58ab90:	ebf9e932 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58ab94:	e58d605c 	str	r6, [sp, #92]
  58ab98:	e516000c 	ldr	r0, [r6, #-12]
  58ab9c:	e0860000 	add	r0, r6, r0
  58aba0:	e59d202c 	ldr	r2, [sp, #44]
  58aba4:	e0861002 	add	r1, r6, r2
  58aba8:	e3550001 	cmp	r5, #1	; 0x1
  58abac:	0a000561 	beq	58c138 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3228>
  58abb0:	e1a02005 	mov	r2, r5
  58abb4:	ebf798fe 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58abb8:	e59d205c 	ldr	r2, [sp, #92]
  58abbc:	e3a03000 	mov	r3, #0	; 0x0
  58abc0:	e242100c 	sub	r1, r2, #12	; 0xc
  58abc4:	e0810008 	add	r0, r1, r8
  58abc8:	e5813008 	str	r3, [r1, #8]
  58abcc:	e502800c 	str	r8, [r2, #-12]
  58abd0:	e5c0300c 	strb	r3, [r0, #12]
  58abd4:	e59d305c 	ldr	r3, [sp, #92]
  58abd8:	e243100c 	sub	r1, r3, #12	; 0xc
  58abdc:	e513200c 	ldr	r2, [r3, #-12]
  58abe0:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  58abe4:	0a000a3e 	beq	58d4e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45d4>
  58abe8:	e5910004 	ldr	r0, [r1, #4]
  58abec:	e2825001 	add	r5, r2, #1	; 0x1
  58abf0:	e1550000 	cmp	r5, r0
  58abf4:	8a000003 	bhi	58ac08 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1cf8>
  58abf8:	e5911008 	ldr	r1, [r1, #8]
  58abfc:	e3510000 	cmp	r1, #0	; 0x0
  58ac00:	d59d6040 	ldrle	r6, [sp, #64]
  58ac04:	da00000d 	ble	58ac40 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1d30>
  58ac08:	e59dc01c 	ldr	ip, [sp, #28]
  58ac0c:	e153000c 	cmp	r3, ip
  58ac10:	8a000624 	bhi	58c4a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3598>
  58ac14:	e0832002 	add	r2, r3, r2
  58ac18:	e152000c 	cmp	r2, ip
  58ac1c:	3a000621 	bcc	58c4a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3598>
  58ac20:	e59dc01c 	ldr	ip, [sp, #28]
  58ac24:	e1a01005 	mov	r1, r5
  58ac28:	e59d0020 	ldr	r0, [sp, #32]
  58ac2c:	e063600c 	rsb	r6, r3, ip
  58ac30:	ebfa1510 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58ac34:	e59d305c 	ldr	r3, [sp, #92]
  58ac38:	e0836006 	add	r6, r3, r6
  58ac3c:	e513200c 	ldr	r2, [r3, #-12]
  58ac40:	e5d60000 	ldrb	r0, [r6]
  58ac44:	e3a01000 	mov	r1, #0	; 0x0
  58ac48:	e7c30002 	strb	r0, [r3, r2]
  58ac4c:	e59d305c 	ldr	r3, [sp, #92]
  58ac50:	e243200c 	sub	r2, r3, #12	; 0xc
  58ac54:	e0820005 	add	r0, r2, r5
  58ac58:	e5821008 	str	r1, [r2, #8]
  58ac5c:	e503500c 	str	r5, [r3, #-12]
  58ac60:	e5c0100c 	strb	r1, [r0, #12]
  58ac64:	e59de014 	ldr	lr, [sp, #20]
  58ac68:	e5beb004 	ldr	fp, [lr, #4]!
  58ac6c:	e1a0000b 	mov	r0, fp
  58ac70:	e58de014 	str	lr, [sp, #20]
  58ac74:	ebf7963a 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58ac78:	e2506000 	subs	r6, r0, #0	; 0x0
  58ac7c:	0a00003c 	beq	58ad74 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e64>
  58ac80:	e59d505c 	ldr	r5, [sp, #92]
  58ac84:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  58ac88:	e3432fff 	movt	r2, #16383	; 0x3fff
  58ac8c:	e245a00c 	sub	sl, r5, #12	; 0xc
  58ac90:	e515300c 	ldr	r3, [r5, #-12]
  58ac94:	e0632002 	rsb	r2, r3, r2
  58ac98:	e1520006 	cmp	r2, r6
  58ac9c:	3a000a0d 	bcc	58d4d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45c8>
  58aca0:	e59a1004 	ldr	r1, [sl, #4]
  58aca4:	e0868003 	add	r8, r6, r3
  58aca8:	e1580001 	cmp	r8, r1
  58acac:	8a000003 	bhi	58acc0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1db0>
  58acb0:	e59a2008 	ldr	r2, [sl, #8]
  58acb4:	e3520000 	cmp	r2, #0	; 0x0
  58acb8:	d0850003 	addle	r0, r5, r3
  58acbc:	da000020 	ble	58ad44 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e34>
  58acc0:	e15b0005 	cmp	fp, r5
  58acc4:	3a0005fe 	bcc	58c4c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x35b4>
  58acc8:	e0850003 	add	r0, r5, r3
  58accc:	e15b0000 	cmp	fp, r0
  58acd0:	8a0005fb 	bhi	58c4c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x35b4>
  58acd4:	e1580001 	cmp	r8, r1
  58acd8:	e065b00b 	rsb	fp, r5, fp
  58acdc:	e58db02c 	str	fp, [sp, #44]
  58ace0:	0a0006d6 	beq	58c840 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3930>
  58ace4:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58ace8:	e1580003 	cmp	r8, r3
  58acec:	21a00008 	movcs	r0, r8
  58acf0:	31a00003 	movcc	r0, r3
  58acf4:	e1a0200b 	mov	r2, fp
  58acf8:	ebfa145b 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58acfc:	e59a2000 	ldr	r2, [sl]
  58ad00:	e3520000 	cmp	r2, #0	; 0x0
  58ad04:	e1a03000 	mov	r3, r0
  58ad08:	0280500c 	addeq	r5, r0, #12	; 0xc
  58ad0c:	1a000712 	bne	58c95c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3a4c>
  58ad10:	e5832000 	str	r2, [r3]
  58ad14:	e3a00000 	mov	r0, #0	; 0x0
  58ad18:	e5830008 	str	r0, [r3, #8]
  58ad1c:	e1a0100b 	mov	r1, fp
  58ad20:	e7c50002 	strb	r0, [r5, r2]
  58ad24:	e59d005c 	ldr	r0, [sp, #92]
  58ad28:	e240000c 	sub	r0, r0, #12	; 0xc
  58ad2c:	ebf9e8cb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58ad30:	e58d505c 	str	r5, [sp, #92]
  58ad34:	e515000c 	ldr	r0, [r5, #-12]
  58ad38:	e0850000 	add	r0, r5, r0
  58ad3c:	e59d102c 	ldr	r1, [sp, #44]
  58ad40:	e085b001 	add	fp, r5, r1
  58ad44:	e3560001 	cmp	r6, #1	; 0x1
  58ad48:	0a0004fd 	beq	58c144 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3234>
  58ad4c:	e1a0100b 	mov	r1, fp
  58ad50:	e1a02006 	mov	r2, r6
  58ad54:	ebf79896 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58ad58:	e59d205c 	ldr	r2, [sp, #92]
  58ad5c:	e3a03000 	mov	r3, #0	; 0x0
  58ad60:	e242100c 	sub	r1, r2, #12	; 0xc
  58ad64:	e0810008 	add	r0, r1, r8
  58ad68:	e5813008 	str	r3, [r1, #8]
  58ad6c:	e502800c 	str	r8, [r2, #-12]
  58ad70:	e5c0300c 	strb	r3, [r0, #12]
  58ad74:	e59d505c 	ldr	r5, [sp, #92]
  58ad78:	e245800c 	sub	r8, r5, #12	; 0xc
  58ad7c:	e515000c 	ldr	r0, [r5, #-12]
  58ad80:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58ad84:	0a0009d0 	beq	58d4cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45bc>
  58ad88:	e5981004 	ldr	r1, [r8, #4]
  58ad8c:	e2806001 	add	r6, r0, #1	; 0x1
  58ad90:	e1560001 	cmp	r6, r1
  58ad94:	8a000002 	bhi	58ada4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e94>
  58ad98:	e5983008 	ldr	r3, [r8, #8]
  58ad9c:	e3530000 	cmp	r3, #0	; 0x0
  58ada0:	da00066d 	ble	58c75c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x384c>
  58ada4:	e59d2028 	ldr	r2, [sp, #40]
  58ada8:	e1550002 	cmp	r5, r2
  58adac:	8a0005a4 	bhi	58c444 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3534>
  58adb0:	e0853000 	add	r3, r5, r0
  58adb4:	e1530002 	cmp	r3, r2
  58adb8:	3a0005a1 	bcc	58c444 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3534>
  58adbc:	e59d0020 	ldr	r0, [sp, #32]
  58adc0:	e1a01006 	mov	r1, r6
  58adc4:	ebfa14ab 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58adc8:	e59de028 	ldr	lr, [sp, #40]
  58adcc:	e065300e 	rsb	r3, r5, lr
  58add0:	e59d505c 	ldr	r5, [sp, #92]
  58add4:	e0853003 	add	r3, r5, r3
  58add8:	e515000c 	ldr	r0, [r5, #-12]
  58addc:	e5d32000 	ldrb	r2, [r3]
  58ade0:	e2877001 	add	r7, r7, #1	; 0x1
  58ade4:	e35700eb 	cmp	r7, #235	; 0xeb
  58ade8:	e3a03000 	mov	r3, #0	; 0x0
  58adec:	e7c52000 	strb	r2, [r5, r0]
  58adf0:	e59d205c 	ldr	r2, [sp, #92]
  58adf4:	e242100c 	sub	r1, r2, #12	; 0xc
  58adf8:	e0810006 	add	r0, r1, r6
  58adfc:	e5813008 	str	r3, [r1, #8]
  58ae00:	e502600c 	str	r6, [r2, #-12]
  58ae04:	e5c0300c 	strb	r3, [r0, #12]
  58ae08:	1affff28 	bne	58aab0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ba0>
  58ae0c:	e59f68c8 	ldr	r6, [pc, #2248]	; 58b6dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27cc>
  58ae10:	e1a00009 	mov	r0, r9
  58ae14:	e59de024 	ldr	lr, [sp, #36]
  58ae18:	e3a07001 	mov	r7, #1	; 0x1
  58ae1c:	e59f18bc 	ldr	r1, [pc, #2236]	; 58b6e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27d0>
  58ae20:	e08f6006 	add	r6, pc, r6
  58ae24:	e59d205c 	ldr	r2, [sp, #92]
  58ae28:	e1a03006 	mov	r3, r6
  58ae2c:	e08f1001 	add	r1, pc, r1
  58ae30:	e58de014 	str	lr, [sp, #20]
  58ae34:	ebf8033c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58ae38:	e59f38a4 	ldr	r3, [pc, #2212]	; 58b6e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27d4>
  58ae3c:	e59f28a4 	ldr	r2, [pc, #2212]	; 58b6e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27d8>
  58ae40:	e28d1f53 	add	r1, sp, #332	; 0x14c
  58ae44:	e59d005c 	ldr	r0, [sp, #92]
  58ae48:	e1a0b009 	mov	fp, r9
  58ae4c:	e58d3028 	str	r3, [sp, #40]
  58ae50:	e240000c 	sub	r0, r0, #12	; 0xc
  58ae54:	e58d2018 	str	r2, [sp, #24]
  58ae58:	ebf9e880 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58ae5c:	e59f1888 	ldr	r1, [pc, #2184]	; 58b6ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27dc>
  58ae60:	e1a00009 	mov	r0, r9
  58ae64:	e59d2034 	ldr	r2, [sp, #52]
  58ae68:	e08f1001 	add	r1, pc, r1
  58ae6c:	ebf80295 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58ae70:	e59f1878 	ldr	r1, [pc, #2168]	; 58b6f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27e0>
  58ae74:	e1a00009 	mov	r0, r9
  58ae78:	e59d2034 	ldr	r2, [sp, #52]
  58ae7c:	e08f1001 	add	r1, pc, r1
  58ae80:	ebf80290 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58ae84:	e59f1868 	ldr	r1, [pc, #2152]	; 58b6f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27e4>
  58ae88:	e59d2034 	ldr	r2, [sp, #52]
  58ae8c:	e1a00009 	mov	r0, r9
  58ae90:	e08f1001 	add	r1, pc, r1
  58ae94:	ebf8028b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58ae98:	e599303c 	ldr	r3, [r9, #60]
  58ae9c:	e59f1854 	ldr	r1, [pc, #2132]	; 58b6f8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27e8>
  58aea0:	e1a00009 	mov	r0, r9
  58aea4:	e593301c 	ldr	r3, [r3, #28]
  58aea8:	e08f1001 	add	r1, pc, r1
  58aeac:	e589303c 	str	r3, [r9, #60]
  58aeb0:	ebff54d3 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58aeb4:	e1a02009 	mov	r2, r9
  58aeb8:	e59f183c 	ldr	r1, [pc, #2108]	; 58b6fc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27ec>
  58aebc:	e3e03000 	mvn	r3, #0	; 0x0
  58aec0:	e1a00009 	mov	r0, r9
  58aec4:	e5a23178 	str	r3, [r2, #376]!
  58aec8:	e08f1001 	add	r1, pc, r1
  58aecc:	ebff547d 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58aed0:	e59d0020 	ldr	r0, [sp, #32]
  58aed4:	e1a01006 	mov	r1, r6
  58aed8:	e28d2f57 	add	r2, sp, #348	; 0x15c
  58aedc:	ebf9a859 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58aee0:	e59f3818 	ldr	r3, [pc, #2072]	; 58b700 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27f0>
  58aee4:	e08f3003 	add	r3, pc, r3
  58aee8:	e58d301c 	str	r3, [sp, #28]
  58aeec:	e59f3810 	ldr	r3, [pc, #2064]	; 58b704 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27f4>
  58aef0:	e08f3003 	add	r3, pc, r3
  58aef4:	e58d302c 	str	r3, [sp, #44]
  58aef8:	e59f3808 	ldr	r3, [pc, #2056]	; 58b708 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27f8>
  58aefc:	e08f3003 	add	r3, pc, r3
  58af00:	e58d3038 	str	r3, [sp, #56]
  58af04:	e59f3800 	ldr	r3, [pc, #2048]	; 58b70c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x27fc>
  58af08:	e08f3003 	add	r3, pc, r3
  58af0c:	e58d3030 	str	r3, [sp, #48]
  58af10:	e59b3178 	ldr	r3, [fp, #376]
  58af14:	e1a02007 	mov	r2, r7
  58af18:	e1a00004 	mov	r0, r4
  58af1c:	e3730001 	cmn	r3, #1	; 0x1
  58af20:	058b7178 	streq	r7, [fp, #376]
  58af24:	e59dc018 	ldr	ip, [sp, #24]
  58af28:	e08f100c 	add	r1, pc, ip
  58af2c:	ebf798b6 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58af30:	e1a00004 	mov	r0, r4
  58af34:	ebf7958a 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58af38:	e2506000 	subs	r6, r0, #0	; 0x0
  58af3c:	0a000026 	beq	58afdc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x20cc>
  58af40:	e59d505c 	ldr	r5, [sp, #92]
  58af44:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  58af48:	e3433fff 	movt	r3, #16383	; 0x3fff
  58af4c:	e245a00c 	sub	sl, r5, #12	; 0xc
  58af50:	e515200c 	ldr	r2, [r5, #-12]
  58af54:	e0623003 	rsb	r3, r2, r3
  58af58:	e1530006 	cmp	r3, r6
  58af5c:	3a000957 	bcc	58d4c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45b0>
  58af60:	e59a1004 	ldr	r1, [sl, #4]
  58af64:	e0868002 	add	r8, r6, r2
  58af68:	e1580001 	cmp	r8, r1
  58af6c:	8a000002 	bhi	58af7c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x206c>
  58af70:	e59a3008 	ldr	r3, [sl, #8]
  58af74:	e3530000 	cmp	r3, #0	; 0x0
  58af78:	da0004ca 	ble	58c2a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3398>
  58af7c:	e1550004 	cmp	r5, r4
  58af80:	8a0004af 	bhi	58c244 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3334>
  58af84:	e0853002 	add	r3, r5, r2
  58af88:	e1540003 	cmp	r4, r3
  58af8c:	8a0004ac 	bhi	58c244 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3334>
  58af90:	e1a01008 	mov	r1, r8
  58af94:	e59d0020 	ldr	r0, [sp, #32]
  58af98:	ebfa1436 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58af9c:	e0651004 	rsb	r1, r5, r4
  58afa0:	e59d505c 	ldr	r5, [sp, #92]
  58afa4:	e0851001 	add	r1, r5, r1
  58afa8:	e515200c 	ldr	r2, [r5, #-12]
  58afac:	e3560001 	cmp	r6, #1	; 0x1
  58afb0:	e0850002 	add	r0, r5, r2
  58afb4:	0a000465 	beq	58c150 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3240>
  58afb8:	e1a02006 	mov	r2, r6
  58afbc:	ebf797fc 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58afc0:	e59d205c 	ldr	r2, [sp, #92]
  58afc4:	e3a03000 	mov	r3, #0	; 0x0
  58afc8:	e242100c 	sub	r1, r2, #12	; 0xc
  58afcc:	e0810008 	add	r0, r1, r8
  58afd0:	e5813008 	str	r3, [r1, #8]
  58afd4:	e502800c 	str	r8, [r2, #-12]
  58afd8:	e5c0300c 	strb	r3, [r0, #12]
  58afdc:	e59d505c 	ldr	r5, [sp, #92]
  58afe0:	e245800c 	sub	r8, r5, #12	; 0xc
  58afe4:	e515000c 	ldr	r0, [r5, #-12]
  58afe8:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58afec:	0a000930 	beq	58d4b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x45a4>
  58aff0:	e5981004 	ldr	r1, [r8, #4]
  58aff4:	e2806001 	add	r6, r0, #1	; 0x1
  58aff8:	e1560001 	cmp	r6, r1
  58affc:	8a000003 	bhi	58b010 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2100>
  58b000:	e5983008 	ldr	r3, [r8, #8]
  58b004:	e3530000 	cmp	r3, #0	; 0x0
  58b008:	d59d3030 	ldrle	r3, [sp, #48]
  58b00c:	da00000d 	ble	58b048 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2138>
  58b010:	e59de01c 	ldr	lr, [sp, #28]
  58b014:	e155000e 	cmp	r5, lr
  58b018:	8a000530 	bhi	58c4e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x35d0>
  58b01c:	e0853000 	add	r3, r5, r0
  58b020:	e153000e 	cmp	r3, lr
  58b024:	3a00052d 	bcc	58c4e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x35d0>
  58b028:	e59d0020 	ldr	r0, [sp, #32]
  58b02c:	e1a01006 	mov	r1, r6
  58b030:	ebfa1410 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b034:	e59d101c 	ldr	r1, [sp, #28]
  58b038:	e0653001 	rsb	r3, r5, r1
  58b03c:	e59d505c 	ldr	r5, [sp, #92]
  58b040:	e0853003 	add	r3, r5, r3
  58b044:	e515000c 	ldr	r0, [r5, #-12]
  58b048:	e5d32000 	ldrb	r2, [r3]
  58b04c:	e3a03000 	mov	r3, #0	; 0x0
  58b050:	e7c52000 	strb	r2, [r5, r0]
  58b054:	e59d205c 	ldr	r2, [sp, #92]
  58b058:	e242100c 	sub	r1, r2, #12	; 0xc
  58b05c:	e0810006 	add	r0, r1, r6
  58b060:	e5813008 	str	r3, [r1, #8]
  58b064:	e502600c 	str	r6, [r2, #-12]
  58b068:	e5c0300c 	strb	r3, [r0, #12]
  58b06c:	e59d1014 	ldr	r1, [sp, #20]
  58b070:	e5b1a004 	ldr	sl, [r1, #4]!
  58b074:	e1a0000a 	mov	r0, sl
  58b078:	e58d1014 	str	r1, [sp, #20]
  58b07c:	ebf79538 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58b080:	e2506000 	subs	r6, r0, #0	; 0x0
  58b084:	0a000027 	beq	58b128 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2218>
  58b088:	e59d505c 	ldr	r5, [sp, #92]
  58b08c:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  58b090:	e3433fff 	movt	r3, #16383	; 0x3fff
  58b094:	e245900c 	sub	r9, r5, #12	; 0xc
  58b098:	e515200c 	ldr	r2, [r5, #-12]
  58b09c:	e0623003 	rsb	r3, r2, r3
  58b0a0:	e1530006 	cmp	r3, r6
  58b0a4:	3a0008ff 	bcc	58d4a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4598>
  58b0a8:	e5991004 	ldr	r1, [r9, #4]
  58b0ac:	e0868002 	add	r8, r6, r2
  58b0b0:	e1580001 	cmp	r8, r1
  58b0b4:	8a000002 	bhi	58b0c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x21b4>
  58b0b8:	e5993008 	ldr	r3, [r9, #8]
  58b0bc:	e3530000 	cmp	r3, #0	; 0x0
  58b0c0:	da00000b 	ble	58b0f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x21e4>
  58b0c4:	e15a0005 	cmp	sl, r5
  58b0c8:	3a00051e 	bcc	58c548 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3638>
  58b0cc:	e0853002 	add	r3, r5, r2
  58b0d0:	e15a0003 	cmp	sl, r3
  58b0d4:	8a00051b 	bhi	58c548 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3638>
  58b0d8:	e59d0020 	ldr	r0, [sp, #32]
  58b0dc:	e1a01008 	mov	r1, r8
  58b0e0:	e065a00a 	rsb	sl, r5, sl
  58b0e4:	ebfa13e3 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b0e8:	e59d505c 	ldr	r5, [sp, #92]
  58b0ec:	e085a00a 	add	sl, r5, sl
  58b0f0:	e515200c 	ldr	r2, [r5, #-12]
  58b0f4:	e3560001 	cmp	r6, #1	; 0x1
  58b0f8:	e0850002 	add	r0, r5, r2
  58b0fc:	0a000416 	beq	58c15c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x324c>
  58b100:	e1a0100a 	mov	r1, sl
  58b104:	e1a02006 	mov	r2, r6
  58b108:	ebf797a9 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58b10c:	e59d205c 	ldr	r2, [sp, #92]
  58b110:	e3a03000 	mov	r3, #0	; 0x0
  58b114:	e242100c 	sub	r1, r2, #12	; 0xc
  58b118:	e0810008 	add	r0, r1, r8
  58b11c:	e5813008 	str	r3, [r1, #8]
  58b120:	e502800c 	str	r8, [r2, #-12]
  58b124:	e5c0300c 	strb	r3, [r0, #12]
  58b128:	e59d505c 	ldr	r5, [sp, #92]
  58b12c:	e245800c 	sub	r8, r5, #12	; 0xc
  58b130:	e515000c 	ldr	r0, [r5, #-12]
  58b134:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58b138:	0a0008d7 	beq	58d49c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x458c>
  58b13c:	e5981004 	ldr	r1, [r8, #4]
  58b140:	e2806001 	add	r6, r0, #1	; 0x1
  58b144:	e1560001 	cmp	r6, r1
  58b148:	8a000002 	bhi	58b158 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2248>
  58b14c:	e5983008 	ldr	r3, [r8, #8]
  58b150:	e3530000 	cmp	r3, #0	; 0x0
  58b154:	da000583 	ble	58c768 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3858>
  58b158:	e59d2028 	ldr	r2, [sp, #40]
  58b15c:	e08f3002 	add	r3, pc, r2
  58b160:	e1550003 	cmp	r5, r3
  58b164:	8a000511 	bhi	58c5b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x36a0>
  58b168:	e0852000 	add	r2, r5, r0
  58b16c:	e1520003 	cmp	r2, r3
  58b170:	3a00050e 	bcc	58c5b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x36a0>
  58b174:	e59d0020 	ldr	r0, [sp, #32]
  58b178:	e1a01006 	mov	r1, r6
  58b17c:	e0658003 	rsb	r8, r5, r3
  58b180:	ebfa13bc 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b184:	e59d505c 	ldr	r5, [sp, #92]
  58b188:	e0858008 	add	r8, r5, r8
  58b18c:	e515000c 	ldr	r0, [r5, #-12]
  58b190:	e5d82000 	ldrb	r2, [r8]
  58b194:	e2877001 	add	r7, r7, #1	; 0x1
  58b198:	e35700eb 	cmp	r7, #235	; 0xeb
  58b19c:	e3a03000 	mov	r3, #0	; 0x0
  58b1a0:	e7c52000 	strb	r2, [r5, r0]
  58b1a4:	e59d205c 	ldr	r2, [sp, #92]
  58b1a8:	e242100c 	sub	r1, r2, #12	; 0xc
  58b1ac:	e0810006 	add	r0, r1, r6
  58b1b0:	e5813008 	str	r3, [r1, #8]
  58b1b4:	e502600c 	str	r6, [r2, #-12]
  58b1b8:	e5c0300c 	strb	r3, [r0, #12]
  58b1bc:	1affff53 	bne	58af10 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2000>
  58b1c0:	e59f6548 	ldr	r6, [pc, #1352]	; 58b710 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2800>
  58b1c4:	e1a0000b 	mov	r0, fp
  58b1c8:	e59f1544 	ldr	r1, [pc, #1348]	; 58b714 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2804>
  58b1cc:	e3e07000 	mvn	r7, #0	; 0x0
  58b1d0:	e08f6006 	add	r6, pc, r6
  58b1d4:	e59d205c 	ldr	r2, [sp, #92]
  58b1d8:	e08f1001 	add	r1, pc, r1
  58b1dc:	e1a03006 	mov	r3, r6
  58b1e0:	ebf80251 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b1e4:	e59f352c 	ldr	r3, [pc, #1324]	; 58b718 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2808>
  58b1e8:	e59fc52c 	ldr	ip, [pc, #1324]	; 58b71c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x280c>
  58b1ec:	e28d1f52 	add	r1, sp, #328	; 0x148
  58b1f0:	e59d005c 	ldr	r0, [sp, #92]
  58b1f4:	e3a09001 	mov	r9, #1	; 0x1
  58b1f8:	e58d3014 	str	r3, [sp, #20]
  58b1fc:	e240000c 	sub	r0, r0, #12	; 0xc
  58b200:	e58dc01c 	str	ip, [sp, #28]
  58b204:	ebf9e795 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58b208:	e1a0200b 	mov	r2, fp
  58b20c:	e59f150c 	ldr	r1, [pc, #1292]	; 58b720 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2810>
  58b210:	e1a0000b 	mov	r0, fp
  58b214:	e5a2717c 	str	r7, [r2, #380]!
  58b218:	e08f1001 	add	r1, pc, r1
  58b21c:	ebff53a9 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58b220:	e1a01006 	mov	r1, r6
  58b224:	e28d2f56 	add	r2, sp, #344	; 0x158
  58b228:	e59d0020 	ldr	r0, [sp, #32]
  58b22c:	ebf9a785 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58b230:	e59f14ec 	ldr	r1, [pc, #1260]	; 58b724 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2814>
  58b234:	e1a02007 	mov	r2, r7
  58b238:	e1a00004 	mov	r0, r4
  58b23c:	e08f1001 	add	r1, pc, r1
  58b240:	ebf797f1 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58b244:	e1a01004 	mov	r1, r4
  58b248:	e59d0020 	ldr	r0, [sp, #32]
  58b24c:	eb002afe 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  58b250:	e59f14d0 	ldr	r1, [pc, #1232]	; 58b728 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2818>
  58b254:	e59d0020 	ldr	r0, [sp, #32]
  58b258:	e08f1001 	add	r1, pc, r1
  58b25c:	eb002afa 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  58b260:	e59f14c4 	ldr	r1, [pc, #1220]	; 58b72c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x281c>
  58b264:	e59d0020 	ldr	r0, [sp, #32]
  58b268:	e08f1001 	add	r1, pc, r1
  58b26c:	eb002af6 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  58b270:	e59f14b8 	ldr	r1, [pc, #1208]	; 58b730 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2820>
  58b274:	e59d0020 	ldr	r0, [sp, #32]
  58b278:	e08f1001 	add	r1, pc, r1
  58b27c:	eb002af2 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  58b280:	e59f34ac 	ldr	r3, [pc, #1196]	; 58b734 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2824>
  58b284:	e58db038 	str	fp, [sp, #56]
  58b288:	e08f3003 	add	r3, pc, r3
  58b28c:	e58d3018 	str	r3, [sp, #24]
  58b290:	e59f34a0 	ldr	r3, [pc, #1184]	; 58b738 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2828>
  58b294:	e08f3003 	add	r3, pc, r3
  58b298:	e58d3028 	str	r3, [sp, #40]
  58b29c:	e59f3498 	ldr	r3, [pc, #1176]	; 58b73c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x282c>
  58b2a0:	e08f3003 	add	r3, pc, r3
  58b2a4:	e58d3030 	str	r3, [sp, #48]
  58b2a8:	e59f3490 	ldr	r3, [pc, #1168]	; 58b740 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2830>
  58b2ac:	e08f3003 	add	r3, pc, r3
  58b2b0:	e58d302c 	str	r3, [sp, #44]
  58b2b4:	e59de014 	ldr	lr, [sp, #20]
  58b2b8:	e1a02009 	mov	r2, r9
  58b2bc:	e1a00004 	mov	r0, r4
  58b2c0:	e08f100e 	add	r1, pc, lr
  58b2c4:	ebf797d0 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58b2c8:	e1a00004 	mov	r0, r4
  58b2cc:	ebf794a4 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58b2d0:	e2506000 	subs	r6, r0, #0	; 0x0
  58b2d4:	0a000026 	beq	58b374 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2464>
  58b2d8:	e59d505c 	ldr	r5, [sp, #92]
  58b2dc:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  58b2e0:	e3432fff 	movt	r2, #16383	; 0x3fff
  58b2e4:	e245800c 	sub	r8, r5, #12	; 0xc
  58b2e8:	e515300c 	ldr	r3, [r5, #-12]
  58b2ec:	e0632002 	rsb	r2, r3, r2
  58b2f0:	e1520006 	cmp	r2, r6
  58b2f4:	3a000865 	bcc	58d490 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4580>
  58b2f8:	e5981004 	ldr	r1, [r8, #4]
  58b2fc:	e0867003 	add	r7, r6, r3
  58b300:	e1570001 	cmp	r7, r1
  58b304:	8a000002 	bhi	58b314 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2404>
  58b308:	e5982008 	ldr	r2, [r8, #8]
  58b30c:	e3520000 	cmp	r2, #0	; 0x0
  58b310:	da000441 	ble	58c41c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x350c>
  58b314:	e1550004 	cmp	r5, r4
  58b318:	8a000428 	bhi	58c3c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x34b0>
  58b31c:	e0852003 	add	r2, r5, r3
  58b320:	e1540002 	cmp	r4, r2
  58b324:	8a000425 	bhi	58c3c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x34b0>
  58b328:	e1a01007 	mov	r1, r7
  58b32c:	e59d0020 	ldr	r0, [sp, #32]
  58b330:	ebfa1350 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b334:	e0651004 	rsb	r1, r5, r4
  58b338:	e59d505c 	ldr	r5, [sp, #92]
  58b33c:	e0851001 	add	r1, r5, r1
  58b340:	e515300c 	ldr	r3, [r5, #-12]
  58b344:	e3560001 	cmp	r6, #1	; 0x1
  58b348:	e0850003 	add	r0, r5, r3
  58b34c:	0a000385 	beq	58c168 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3258>
  58b350:	e1a02006 	mov	r2, r6
  58b354:	ebf79716 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58b358:	e59d205c 	ldr	r2, [sp, #92]
  58b35c:	e3a03000 	mov	r3, #0	; 0x0
  58b360:	e242100c 	sub	r1, r2, #12	; 0xc
  58b364:	e0810007 	add	r0, r1, r7
  58b368:	e5813008 	str	r3, [r1, #8]
  58b36c:	e502700c 	str	r7, [r2, #-12]
  58b370:	e5c0300c 	strb	r3, [r0, #12]
  58b374:	e59d505c 	ldr	r5, [sp, #92]
  58b378:	e245700c 	sub	r7, r5, #12	; 0xc
  58b37c:	e515000c 	ldr	r0, [r5, #-12]
  58b380:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58b384:	0a00083b 	beq	58d478 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4568>
  58b388:	e5971004 	ldr	r1, [r7, #4]
  58b38c:	e2806001 	add	r6, r0, #1	; 0x1
  58b390:	e1560001 	cmp	r6, r1
  58b394:	8a000003 	bhi	58b3a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2498>
  58b398:	e5973008 	ldr	r3, [r7, #8]
  58b39c:	e3530000 	cmp	r3, #0	; 0x0
  58b3a0:	d59d302c 	ldrle	r3, [sp, #44]
  58b3a4:	da00000d 	ble	58b3e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x24d0>
  58b3a8:	e59d2018 	ldr	r2, [sp, #24]
  58b3ac:	e1550002 	cmp	r5, r2
  58b3b0:	8a000499 	bhi	58c61c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x370c>
  58b3b4:	e0853000 	add	r3, r5, r0
  58b3b8:	e1530002 	cmp	r3, r2
  58b3bc:	3a000496 	bcc	58c61c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x370c>
  58b3c0:	e59d0020 	ldr	r0, [sp, #32]
  58b3c4:	e1a01006 	mov	r1, r6
  58b3c8:	ebfa132a 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b3cc:	e59d2018 	ldr	r2, [sp, #24]
  58b3d0:	e0653002 	rsb	r3, r5, r2
  58b3d4:	e59d505c 	ldr	r5, [sp, #92]
  58b3d8:	e0853003 	add	r3, r5, r3
  58b3dc:	e515000c 	ldr	r0, [r5, #-12]
  58b3e0:	e5d32000 	ldrb	r2, [r3]
  58b3e4:	e3a03000 	mov	r3, #0	; 0x0
  58b3e8:	e7c52000 	strb	r2, [r5, r0]
  58b3ec:	e59d205c 	ldr	r2, [sp, #92]
  58b3f0:	e242100c 	sub	r1, r2, #12	; 0xc
  58b3f4:	e0810006 	add	r0, r1, r6
  58b3f8:	e5813008 	str	r3, [r1, #8]
  58b3fc:	e502600c 	str	r6, [r2, #-12]
  58b400:	e5c0300c 	strb	r3, [r0, #12]
  58b404:	e59d3024 	ldr	r3, [sp, #36]
  58b408:	e5b38004 	ldr	r8, [r3, #4]!
  58b40c:	e1a00008 	mov	r0, r8
  58b410:	e58d3024 	str	r3, [sp, #36]
  58b414:	ebf79452 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58b418:	e2506000 	subs	r6, r0, #0	; 0x0
  58b41c:	0a000027 	beq	58b4c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x25b0>
  58b420:	e59d505c 	ldr	r5, [sp, #92]
  58b424:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  58b428:	e3432fff 	movt	r2, #16383	; 0x3fff
  58b42c:	e245a00c 	sub	sl, r5, #12	; 0xc
  58b430:	e515300c 	ldr	r3, [r5, #-12]
  58b434:	e0632002 	rsb	r2, r3, r2
  58b438:	e1520006 	cmp	r2, r6
  58b43c:	3a00080a 	bcc	58d46c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x455c>
  58b440:	e59a1004 	ldr	r1, [sl, #4]
  58b444:	e0867003 	add	r7, r6, r3
  58b448:	e1570001 	cmp	r7, r1
  58b44c:	8a000002 	bhi	58b45c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x254c>
  58b450:	e59a2008 	ldr	r2, [sl, #8]
  58b454:	e3520000 	cmp	r2, #0	; 0x0
  58b458:	da00000b 	ble	58b48c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x257c>
  58b45c:	e1580005 	cmp	r8, r5
  58b460:	3a000485 	bcc	58c67c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x376c>
  58b464:	e0852003 	add	r2, r5, r3
  58b468:	e1580002 	cmp	r8, r2
  58b46c:	8a000482 	bhi	58c67c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x376c>
  58b470:	e59d0020 	ldr	r0, [sp, #32]
  58b474:	e1a01007 	mov	r1, r7
  58b478:	e0658008 	rsb	r8, r5, r8
  58b47c:	ebfa12fd 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b480:	e59d505c 	ldr	r5, [sp, #92]
  58b484:	e0858008 	add	r8, r5, r8
  58b488:	e515300c 	ldr	r3, [r5, #-12]
  58b48c:	e3560001 	cmp	r6, #1	; 0x1
  58b490:	e0850003 	add	r0, r5, r3
  58b494:	0a000336 	beq	58c174 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3264>
  58b498:	e1a01008 	mov	r1, r8
  58b49c:	e1a02006 	mov	r2, r6
  58b4a0:	ebf796c3 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58b4a4:	e59d205c 	ldr	r2, [sp, #92]
  58b4a8:	e3a03000 	mov	r3, #0	; 0x0
  58b4ac:	e242100c 	sub	r1, r2, #12	; 0xc
  58b4b0:	e0810007 	add	r0, r1, r7
  58b4b4:	e5813008 	str	r3, [r1, #8]
  58b4b8:	e502700c 	str	r7, [r2, #-12]
  58b4bc:	e5c0300c 	strb	r3, [r0, #12]
  58b4c0:	e59d505c 	ldr	r5, [sp, #92]
  58b4c4:	e245600c 	sub	r6, r5, #12	; 0xc
  58b4c8:	e515000c 	ldr	r0, [r5, #-12]
  58b4cc:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58b4d0:	0a0007eb 	beq	58d484 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4574>
  58b4d4:	e5961004 	ldr	r1, [r6, #4]
  58b4d8:	e2807001 	add	r7, r0, #1	; 0x1
  58b4dc:	e1570001 	cmp	r7, r1
  58b4e0:	8a000002 	bhi	58b4f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x25e0>
  58b4e4:	e5963008 	ldr	r3, [r6, #8]
  58b4e8:	e3530000 	cmp	r3, #0	; 0x0
  58b4ec:	da0004a0 	ble	58c774 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3864>
  58b4f0:	e59dc01c 	ldr	ip, [sp, #28]
  58b4f4:	e08f300c 	add	r3, pc, ip
  58b4f8:	e1550003 	cmp	r5, r3
  58b4fc:	8a000476 	bhi	58c6dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37cc>
  58b500:	e0852000 	add	r2, r5, r0
  58b504:	e1520003 	cmp	r2, r3
  58b508:	3a000473 	bcc	58c6dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37cc>
  58b50c:	e59d0020 	ldr	r0, [sp, #32]
  58b510:	e1a01007 	mov	r1, r7
  58b514:	e0656003 	rsb	r6, r5, r3
  58b518:	ebfa12d6 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58b51c:	e59d505c 	ldr	r5, [sp, #92]
  58b520:	e0856006 	add	r6, r5, r6
  58b524:	e515000c 	ldr	r0, [r5, #-12]
  58b528:	e5d63000 	ldrb	r3, [r6]
  58b52c:	e2899001 	add	r9, r9, #1	; 0x1
  58b530:	e35900eb 	cmp	r9, #235	; 0xeb
  58b534:	e3a06000 	mov	r6, #0	; 0x0
  58b538:	e7c53000 	strb	r3, [r5, r0]
  58b53c:	e59d305c 	ldr	r3, [sp, #92]
  58b540:	e243200c 	sub	r2, r3, #12	; 0xc
  58b544:	e0821007 	add	r1, r2, r7
  58b548:	e5826008 	str	r6, [r2, #8]
  58b54c:	e503700c 	str	r7, [r3, #-12]
  58b550:	e5c1600c 	strb	r6, [r1, #12]
  58b554:	1affff56 	bne	58b2b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x23a4>
  58b558:	e59f41e4 	ldr	r4, [pc, #484]	; 58b744 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2834>
  58b55c:	ed9f8a53 	flds	s16, [pc, #332]
  58b560:	e59d5038 	ldr	r5, [sp, #56]
  58b564:	e59f11dc 	ldr	r1, [pc, #476]	; 58b748 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2838>
  58b568:	e08f4004 	add	r4, pc, r4
  58b56c:	e1a03004 	mov	r3, r4
  58b570:	e59d205c 	ldr	r2, [sp, #92]
  58b574:	e1a00005 	mov	r0, r5
  58b578:	e08f1001 	add	r1, pc, r1
  58b57c:	ebf8016a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b580:	e59d005c 	ldr	r0, [sp, #92]
  58b584:	e28d1f51 	add	r1, sp, #324	; 0x144
  58b588:	e59f71bc 	ldr	r7, [pc, #444]	; 58b74c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x283c>
  58b58c:	e240000c 	sub	r0, r0, #12	; 0xc
  58b590:	e59fa1b8 	ldr	sl, [pc, #440]	; 58b750 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2840>
  58b594:	ebf9e6b1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58b598:	e59f11b4 	ldr	r1, [pc, #436]	; 58b754 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2844>
  58b59c:	e1a00005 	mov	r0, r5
  58b5a0:	e59d2034 	ldr	r2, [sp, #52]
  58b5a4:	e08f1001 	add	r1, pc, r1
  58b5a8:	e08f7007 	add	r7, pc, r7
  58b5ac:	ebf800c5 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58b5b0:	e1a02005 	mov	r2, r5
  58b5b4:	ee18ea10 	fmrs	lr, s16
  58b5b8:	e08fa00a 	add	sl, pc, sl
  58b5bc:	e5a2e154 	str	lr, [r2, #340]!
  58b5c0:	e1a01007 	mov	r1, r7
  58b5c4:	e1a00005 	mov	r0, r5
  58b5c8:	e59f8188 	ldr	r8, [pc, #392]	; 58b758 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2848>
  58b5cc:	ebf8008a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58b5d0:	e1a01007 	mov	r1, r7
  58b5d4:	e1a0200a 	mov	r2, sl
  58b5d8:	e1a00005 	mov	r0, r5
  58b5dc:	e1a03004 	mov	r3, r4
  58b5e0:	e08f8008 	add	r8, pc, r8
  58b5e4:	ebf80150 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b5e8:	e1a02005 	mov	r2, r5
  58b5ec:	e1a01008 	mov	r1, r8
  58b5f0:	ee183a10 	fmrs	r3, s16
  58b5f4:	e1a00005 	mov	r0, r5
  58b5f8:	e5a23158 	str	r3, [r2, #344]!
  58b5fc:	ebf8007e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58b600:	e1a01008 	mov	r1, r8
  58b604:	e1a0200a 	mov	r2, sl
  58b608:	e1a03004 	mov	r3, r4
  58b60c:	e1a00005 	mov	r0, r5
  58b610:	e59f8144 	ldr	r8, [pc, #324]	; 58b75c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x284c>
  58b614:	ebf80144 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b618:	e59f7140 	ldr	r7, [pc, #320]	; 58b760 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2850>
  58b61c:	e1a02005 	mov	r2, r5
  58b620:	e08f8008 	add	r8, pc, r8
  58b624:	ee18ca10 	fmrs	ip, s16
  58b628:	e08f7007 	add	r7, pc, r7
  58b62c:	e5a2c15c 	str	ip, [r2, #348]!
  58b630:	e1a01008 	mov	r1, r8
  58b634:	e1a00005 	mov	r0, r5
  58b638:	e59fa124 	ldr	sl, [pc, #292]	; 58b764 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2854>
  58b63c:	ebf8006e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58b640:	e1a01008 	mov	r1, r8
  58b644:	e1a03004 	mov	r3, r4
  58b648:	e1a00005 	mov	r0, r5
  58b64c:	e1a02007 	mov	r2, r7
  58b650:	e08fa00a 	add	sl, pc, sl
  58b654:	ebf80134 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b658:	e1a02005 	mov	r2, r5
  58b65c:	ee18ea10 	fmrs	lr, s16
  58b660:	e1a00005 	mov	r0, r5
  58b664:	e5a2e160 	str	lr, [r2, #352]!
  58b668:	e1a0100a 	mov	r1, sl
  58b66c:	ebf80062 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58b670:	e59f80f0 	ldr	r8, [pc, #240]	; 58b768 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2858>
  58b674:	e1a03004 	mov	r3, r4
  58b678:	e1a00005 	mov	r0, r5
  58b67c:	e1a0100a 	mov	r1, sl
  58b680:	e1a02007 	mov	r2, r7
  58b684:	ebf80128 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b688:	e1a02005 	mov	r2, r5
  58b68c:	e08f8008 	add	r8, pc, r8
  58b690:	e1a00005 	mov	r0, r5
  58b694:	ea000082 	b	58b8a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2994>
  58b698:	007c4af0 	.word	0x007c4af0
  58b69c:	007c4ae8 	.word	0x007c4ae8
  58b6a0:	0081d334 	.word	0x0081d334
  58b6a4:	0081d328 	.word	0x0081d328
  58b6a8:	0081d31c 	.word	0x0081d31c
  58b6ac:	007c7204 	.word	0x007c7204
  58b6b0:	00000000 	.word	0x00000000
  58b6b4:	007e9ae0 	.word	0x007e9ae0
  58b6b8:	007c4784 	.word	0x007c4784
  58b6bc:	007c5454 	.word	0x007c5454
  58b6c0:	007c52b4 	.word	0x007c52b4
  58b6c4:	007c475c 	.word	0x007c475c
  58b6c8:	007c92f0 	.word	0x007c92f0
  58b6cc:	0081cf78 	.word	0x0081cf78
  58b6d0:	0081cf6c 	.word	0x0081cf6c
  58b6d4:	0081cf60 	.word	0x0081cf60
  58b6d8:	007c6e48 	.word	0x007c6e48
  58b6dc:	007e96c4 	.word	0x007e96c4
  58b6e0:	007c8f2c 	.word	0x007c8f2c
  58b6e4:	007c6794 	.word	0x007c6794
  58b6e8:	007c4e54 	.word	0x007c4e54
  58b6ec:	007c434c 	.word	0x007c434c
  58b6f0:	007c4348 	.word	0x007c4348
  58b6f4:	007c4348 	.word	0x007c4348
  58b6f8:	007c4340 	.word	0x007c4340
  58b6fc:	007c4328 	.word	0x007c4328
  58b700:	0081cb18 	.word	0x0081cb18
  58b704:	0081cb0c 	.word	0x0081cb0c
  58b708:	0081cb00 	.word	0x0081cb00
  58b70c:	0081caf4 	.word	0x0081caf4
  58b710:	007e9314 	.word	0x007e9314
  58b714:	007c4018 	.word	0x007c4018
  58b718:	007c4abc 	.word	0x007c4abc
  58b71c:	007c63fc 	.word	0x007c63fc
  58b720:	007c3fe4 	.word	0x007c3fe4
  58b724:	007c4b40 	.word	0x007c4b40
  58b728:	0081c7a4 	.word	0x0081c7a4
  58b72c:	007c3fa0 	.word	0x007c3fa0
  58b730:	007c6678 	.word	0x007c6678
  58b734:	0081c774 	.word	0x0081c774
  58b738:	0081c768 	.word	0x0081c768
  58b73c:	0081c75c 	.word	0x0081c75c
  58b740:	0081c750 	.word	0x0081c750
  58b744:	007e8f7c 	.word	0x007e8f7c
  58b748:	007c3c84 	.word	0x007c3c84
  58b74c:	007c3c78 	.word	0x007c3c78
  58b750:	007c3c70 	.word	0x007c3c70
  58b754:	007c3c6c 	.word	0x007c3c6c
  58b758:	007c3c58 	.word	0x007c3c58
  58b75c:	007c3c20 	.word	0x007c3c20
  58b760:	0079fea8 	.word	0x0079fea8
  58b764:	007c3bf8 	.word	0x007c3bf8
  58b768:	007c3bc4 	.word	0x007c3bc4
  58b76c:	007c8374 	.word	0x007c8374
  58b770:	00002d50 	.word	0x00002d50
  58b774:	00000d30 	.word	0x00000d30
  58b778:	000005f8 	.word	0x000005f8
  58b77c:	00000f28 	.word	0x00000f28
  58b780:	007c3884 	.word	0x007c3884
  58b784:	007e8b04 	.word	0x007e8b04
  58b788:	007c3868 	.word	0x007c3868
  58b78c:	007c3874 	.word	0x007c3874
  58b790:	007c3868 	.word	0x007c3868
  58b794:	007c385c 	.word	0x007c385c
  58b798:	007c2a40 	.word	0x007c2a40
  58b79c:	007c2278 	.word	0x007c2278
  58b7a0:	007c2a78 	.word	0x007c2a78
  58b7a4:	007c26b8 	.word	0x007c26b8
  58b7a8:	007c37f8 	.word	0x007c37f8
  58b7ac:	007c268c 	.word	0x007c268c
  58b7b0:	007c387c 	.word	0x007c387c
  58b7b4:	007c2684 	.word	0x007c2684
  58b7b8:	007c3858 	.word	0x007c3858
  58b7bc:	007c267c 	.word	0x007c267c
  58b7c0:	007c3424 	.word	0x007c3424
  58b7c4:	007c379c 	.word	0x007c379c
  58b7c8:	007c3794 	.word	0x007c3794
  58b7cc:	007c3808 	.word	0x007c3808
  58b7d0:	007c28c8 	.word	0x007c28c8
  58b7d4:	007c2db0 	.word	0x007c2db0
  58b7d8:	007c2898 	.word	0x007c2898
  58b7dc:	007c1eb8 	.word	0x007c1eb8
  58b7e0:	007c387c 	.word	0x007c387c
  58b7e4:	007c37d8 	.word	0x007c37d8
  58b7e8:	007c294c 	.word	0x007c294c
  58b7ec:	007c27ac 	.word	0x007c27ac
  58b7f0:	007c3788 	.word	0x007c3788
  58b7f4:	007c27b4 	.word	0x007c27b4
  58b7f8:	007c36c4 	.word	0x007c36c4
  58b7fc:	007c2760 	.word	0x007c2760
  58b800:	007c3748 	.word	0x007c3748
  58b804:	007c2768 	.word	0x007c2768
  58b808:	007c284c 	.word	0x007c284c
  58b80c:	007c2750 	.word	0x007c2750
  58b810:	007c3710 	.word	0x007c3710
  58b814:	007c22ec 	.word	0x007c22ec
  58b818:	007c22fc 	.word	0x007c22fc
  58b81c:	007c231c 	.word	0x007c231c
  58b820:	007c36e8 	.word	0x007c36e8
  58b824:	007c22ac 	.word	0x007c22ac
  58b828:	007c22c4 	.word	0x007c22c4
  58b82c:	007c36c4 	.word	0x007c36c4
  58b830:	007c22d8 	.word	0x007c22d8
  58b834:	007c22dc 	.word	0x007c22dc
  58b838:	007c26c0 	.word	0x007c26c0
  58b83c:	007c2710 	.word	0x007c2710
  58b840:	007c36b0 	.word	0x007c36b0
  58b844:	007c24d8 	.word	0x007c24d8
  58b848:	007c3534 	.word	0x007c3534
  58b84c:	007c352c 	.word	0x007c352c
  58b850:	007c3528 	.word	0x007c3528
  58b854:	007c3520 	.word	0x007c3520
  58b858:	007c20cc 	.word	0x007c20cc
  58b85c:	007c1ed0 	.word	0x007c1ed0
  58b860:	007c1ea8 	.word	0x007c1ea8
  58b864:	007c2414 	.word	0x007c2414
  58b868:	007c3494 	.word	0x007c3494
  58b86c:	007c348c 	.word	0x007c348c
  58b870:	007c2df4 	.word	0x007c2df4
  58b874:	007c3488 	.word	0x007c3488
  58b878:	007bbf44 	.word	0x007bbf44
  58b87c:	007c51ac 	.word	0x007c51ac
  58b880:	007c52e4 	.word	0x007c52e4
  58b884:	007c51c0 	.word	0x007c51c0
  58b888:	007c51a8 	.word	0x007c51a8
  58b88c:	007c519c 	.word	0x007c519c
  58b890:	007c5190 	.word	0x007c5190
  58b894:	007c5184 	.word	0x007c5184
  58b898:	007c5178 	.word	0x007c5178
  58b89c:	007c5130 	.word	0x007c5130
  58b8a0:	007c5090 	.word	0x007c5090
  58b8a4:	ee181a10 	fmrs	r1, s16
  58b8a8:	e5a21164 	str	r1, [r2, #356]!
  58b8ac:	e1a01008 	mov	r1, r8
  58b8b0:	ebf7ffd1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58b8b4:	e1a02007 	mov	r2, r7
  58b8b8:	e1a00005 	mov	r0, r5
  58b8bc:	e1a01008 	mov	r1, r8
  58b8c0:	e1a03004 	mov	r3, r4
  58b8c4:	ebf80098 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58b8c8:	e595303c 	ldr	r3, [r5, #60]
  58b8cc:	e51f1168 	ldr	r1, [pc, #-360]	; 58b76c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x285c>
  58b8d0:	e1a00005 	mov	r0, r5
  58b8d4:	e593301c 	ldr	r3, [r3, #28]
  58b8d8:	e08f1001 	add	r1, pc, r1
  58b8dc:	e585303c 	str	r3, [r5, #60]
  58b8e0:	e593301c 	ldr	r3, [r3, #28]
  58b8e4:	e585303c 	str	r3, [r5, #60]
  58b8e8:	ebff5245 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58b8ec:	e5953064 	ldr	r3, [r5, #100]
  58b8f0:	e1a00003 	mov	r0, r3
  58b8f4:	e5933000 	ldr	r3, [r3]
  58b8f8:	e1a0e00f 	mov	lr, pc
  58b8fc:	e593f17c 	ldr	pc, [r3, #380]
  58b900:	ebfb0b67 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58b904:	e59d203c 	ldr	r2, [sp, #60]
  58b908:	e51f31a0 	ldr	r3, [pc, #-416]	; 58b770 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2860>
  58b90c:	e7923003 	ldr	r3, [r2, r3]
  58b910:	e5933000 	ldr	r3, [r3]
  58b914:	e1530000 	cmp	r3, r0
  58b918:	05856168 	streq	r6, [r5, #360]
  58b91c:	0a000028 	beq	58b9c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2ab4>
  58b920:	e5953064 	ldr	r3, [r5, #100]
  58b924:	e1a00003 	mov	r0, r3
  58b928:	e5933000 	ldr	r3, [r3]
  58b92c:	e1a0e00f 	mov	lr, pc
  58b930:	e593f17c 	ldr	pc, [r3, #380]
  58b934:	ebfb0b5a 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58b938:	e59dc03c 	ldr	ip, [sp, #60]
  58b93c:	e51f31d0 	ldr	r3, [pc, #-464]	; 58b774 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2864>
  58b940:	e79c3003 	ldr	r3, [ip, r3]
  58b944:	e5933000 	ldr	r3, [r3]
  58b948:	e1530000 	cmp	r3, r0
  58b94c:	03a03001 	moveq	r3, #1	; 0x1
  58b950:	05853168 	streq	r3, [r5, #360]
  58b954:	0a00001a 	beq	58b9c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2ab4>
  58b958:	e5953064 	ldr	r3, [r5, #100]
  58b95c:	e1a00003 	mov	r0, r3
  58b960:	e5933000 	ldr	r3, [r3]
  58b964:	e1a0e00f 	mov	lr, pc
  58b968:	e593f17c 	ldr	pc, [r3, #380]
  58b96c:	ebfb0b4c 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58b970:	e59de03c 	ldr	lr, [sp, #60]
  58b974:	e51f3204 	ldr	r3, [pc, #-516]	; 58b778 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2868>
  58b978:	e79e3003 	ldr	r3, [lr, r3]
  58b97c:	e5933000 	ldr	r3, [r3]
  58b980:	e1530000 	cmp	r3, r0
  58b984:	03a03002 	moveq	r3, #2	; 0x2
  58b988:	05853168 	streq	r3, [r5, #360]
  58b98c:	0a00000c 	beq	58b9c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2ab4>
  58b990:	e5953064 	ldr	r3, [r5, #100]
  58b994:	e1a00003 	mov	r0, r3
  58b998:	e5933000 	ldr	r3, [r3]
  58b99c:	e1a0e00f 	mov	lr, pc
  58b9a0:	e593f17c 	ldr	pc, [r3, #380]
  58b9a4:	ebfb0b3e 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58b9a8:	e59d103c 	ldr	r1, [sp, #60]
  58b9ac:	e51f3238 	ldr	r3, [pc, #-568]	; 58b77c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x286c>
  58b9b0:	e7913003 	ldr	r3, [r1, r3]
  58b9b4:	e5933000 	ldr	r3, [r3]
  58b9b8:	e1530000 	cmp	r3, r0
  58b9bc:	03a03003 	moveq	r3, #3	; 0x3
  58b9c0:	05853168 	streq	r3, [r5, #360]
  58b9c4:	e51f624c 	ldr	r6, [pc, #-588]	; 58b780 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2870>
  58b9c8:	e1a00005 	mov	r0, r5
  58b9cc:	e2852f5a 	add	r2, r5, #360	; 0x168
  58b9d0:	e51f4254 	ldr	r4, [pc, #-596]	; 58b784 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2874>
  58b9d4:	e08f6006 	add	r6, pc, r6
  58b9d8:	e285bc01 	add	fp, r5, #256	; 0x100
  58b9dc:	e1a01006 	mov	r1, r6
  58b9e0:	e08f4004 	add	r4, pc, r4
  58b9e4:	ebff51b7 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58b9e8:	e51f2268 	ldr	r2, [pc, #-616]	; 58b788 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2878>
  58b9ec:	e1a01006 	mov	r1, r6
  58b9f0:	e1a03004 	mov	r3, r4
  58b9f4:	e08f2002 	add	r2, pc, r2
  58b9f8:	e1a00005 	mov	r0, r5
  58b9fc:	ebf8004a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58ba00:	e51f127c 	ldr	r1, [pc, #-636]	; 58b78c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x287c>
  58ba04:	e59d3044 	ldr	r3, [sp, #68]
  58ba08:	e1a00005 	mov	r0, r5
  58ba0c:	e59d2034 	ldr	r2, [sp, #52]
  58ba10:	e08f1001 	add	r1, pc, r1
  58ba14:	e2836e8f 	add	r6, r3, #2288	; 0x8f0
  58ba18:	ebf7ffaa 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58ba1c:	e5952064 	ldr	r2, [r5, #100]
  58ba20:	e1a00005 	mov	r0, r5
  58ba24:	e51f129c 	ldr	r1, [pc, #-668]	; 58b790 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2880>
  58ba28:	e59dc044 	ldr	ip, [sp, #68]
  58ba2c:	e2822e75 	add	r2, r2, #1872	; 0x750
  58ba30:	e2822004 	add	r2, r2, #4	; 0x4
  58ba34:	e08f1001 	add	r1, pc, r1
  58ba38:	e28cce61 	add	ip, ip, #1552	; 0x610
  58ba3c:	e58dc048 	str	ip, [sp, #72]
  58ba40:	ebf7ffd3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58ba44:	e51f12b8 	ldr	r1, [pc, #-696]	; 58b794 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2884>
  58ba48:	e59de044 	ldr	lr, [sp, #68]
  58ba4c:	e1a00005 	mov	r0, r5
  58ba50:	e59d2044 	ldr	r2, [sp, #68]
  58ba54:	e08f1001 	add	r1, pc, r1
  58ba58:	e28eec09 	add	lr, lr, #2304	; 0x900
  58ba5c:	e58de04c 	str	lr, [sp, #76]
  58ba60:	e2822e62 	add	r2, r2, #1568	; 0x620
  58ba64:	e58d2054 	str	r2, [sp, #84]
  58ba68:	ebff51e5 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58ba6c:	e51f12dc 	ldr	r1, [pc, #-732]	; 58b798 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2888>
  58ba70:	e28b2001 	add	r2, fp, #1	; 0x1
  58ba74:	e1a00005 	mov	r0, r5
  58ba78:	e08f1001 	add	r1, pc, r1
  58ba7c:	e51f82e8 	ldr	r8, [pc, #-744]	; 58b79c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x288c>
  58ba80:	ebf7ffc3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58ba84:	e51f12ec 	ldr	r1, [pc, #-748]	; 58b7a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2890>
  58ba88:	e2852f41 	add	r2, r5, #260	; 0x104
  58ba8c:	e1a00005 	mov	r0, r5
  58ba90:	e08f1001 	add	r1, pc, r1
  58ba94:	e2822003 	add	r2, r2, #3	; 0x3
  58ba98:	ebf7ffbd 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58ba9c:	e51f1300 	ldr	r1, [pc, #-768]	; 58b7a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2894>
  58baa0:	e2862004 	add	r2, r6, #4	; 0x4
  58baa4:	e1a00005 	mov	r0, r5
  58baa8:	e08f1001 	add	r1, pc, r1
  58baac:	e08f8008 	add	r8, pc, r8
  58bab0:	ebf7ffb7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bab4:	e51f1314 	ldr	r1, [pc, #-788]	; 58b7a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2898>
  58bab8:	e59d3044 	ldr	r3, [sp, #68]
  58babc:	e2862005 	add	r2, r6, #5	; 0x5
  58bac0:	e1a00005 	mov	r0, r5
  58bac4:	e08f1001 	add	r1, pc, r1
  58bac8:	e2833e77 	add	r3, r3, #1904	; 0x770
  58bacc:	e58d3040 	str	r3, [sp, #64]
  58bad0:	ebf7ffaf 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bad4:	e51f1330 	ldr	r1, [pc, #-816]	; 58b7ac <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x289c>
  58bad8:	e2862006 	add	r2, r6, #6	; 0x6
  58badc:	e1a00005 	mov	r0, r5
  58bae0:	e08f1001 	add	r1, pc, r1
  58bae4:	e51fa33c 	ldr	sl, [pc, #-828]	; 58b7b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28a0>
  58bae8:	ebf7ffa9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58baec:	e51f1340 	ldr	r1, [pc, #-832]	; 58b7b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28a4>
  58baf0:	e2862007 	add	r2, r6, #7	; 0x7
  58baf4:	e1a00005 	mov	r0, r5
  58baf8:	e08f1001 	add	r1, pc, r1
  58bafc:	e08fa00a 	add	sl, pc, sl
  58bb00:	ebf7ffa3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bb04:	e51fc354 	ldr	ip, [pc, #-852]	; 58b7b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28a8>
  58bb08:	e51f1354 	ldr	r1, [pc, #-852]	; 58b7bc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28ac>
  58bb0c:	e2862008 	add	r2, r6, #8	; 0x8
  58bb10:	e1a00005 	mov	r0, r5
  58bb14:	e51f735c 	ldr	r7, [pc, #-860]	; 58b7c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28b0>
  58bb18:	e08f1001 	add	r1, pc, r1
  58bb1c:	e58dc014 	str	ip, [sp, #20]
  58bb20:	ebf7ff9b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bb24:	e51f1368 	ldr	r1, [pc, #-872]	; 58b7c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28b4>
  58bb28:	e2862009 	add	r2, r6, #9	; 0x9
  58bb2c:	e1a00005 	mov	r0, r5
  58bb30:	e08f1001 	add	r1, pc, r1
  58bb34:	e08f7007 	add	r7, pc, r7
  58bb38:	ebf7ff95 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bb3c:	e51f137c 	ldr	r1, [pc, #-892]	; 58b7c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28b8>
  58bb40:	e59de014 	ldr	lr, [sp, #20]
  58bb44:	e286200a 	add	r2, r6, #10	; 0xa
  58bb48:	e1a00005 	mov	r0, r5
  58bb4c:	e08f1001 	add	r1, pc, r1
  58bb50:	e08fe00e 	add	lr, pc, lr
  58bb54:	e58de014 	str	lr, [sp, #20]
  58bb58:	ebf7ff8d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bb5c:	e51f3398 	ldr	r3, [pc, #-920]	; 58b7cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28bc>
  58bb60:	e51f1398 	ldr	r1, [pc, #-920]	; 58b7d0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28c0>
  58bb64:	e1a00005 	mov	r0, r5
  58bb68:	e28520fa 	add	r2, r5, #250	; 0xfa
  58bb6c:	e51f63a0 	ldr	r6, [pc, #-928]	; 58b7d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28c4>
  58bb70:	e08f1001 	add	r1, pc, r1
  58bb74:	e58d3024 	str	r3, [sp, #36]
  58bb78:	ebf7ff85 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bb7c:	e51f13ac 	ldr	r1, [pc, #-940]	; 58b7d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28c8>
  58bb80:	e1a00005 	mov	r0, r5
  58bb84:	e28520f9 	add	r2, r5, #249	; 0xf9
  58bb88:	e08f1001 	add	r1, pc, r1
  58bb8c:	e08f6006 	add	r6, pc, r6
  58bb90:	ebf7ff7f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bb94:	e59dc048 	ldr	ip, [sp, #72]
  58bb98:	e51f13c4 	ldr	r1, [pc, #-964]	; 58b7dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28cc>
  58bb9c:	e1a00005 	mov	r0, r5
  58bba0:	e59de024 	ldr	lr, [sp, #36]
  58bba4:	e28c200e 	add	r2, ip, #14	; 0xe
  58bba8:	e08f1001 	add	r1, pc, r1
  58bbac:	e51f93d4 	ldr	r9, [pc, #-980]	; 58b7e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28d0>
  58bbb0:	e08fe00e 	add	lr, pc, lr
  58bbb4:	e58de024 	str	lr, [sp, #36]
  58bbb8:	ebf7ff75 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bbbc:	e51f33e0 	ldr	r3, [pc, #-992]	; 58b7e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28d4>
  58bbc0:	e51f13e0 	ldr	r1, [pc, #-992]	; 58b7e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28d8>
  58bbc4:	e1a00005 	mov	r0, r5
  58bbc8:	e2852f42 	add	r2, r5, #264	; 0x108
  58bbcc:	e08f9009 	add	r9, pc, r9
  58bbd0:	e08f1001 	add	r1, pc, r1
  58bbd4:	e58d3018 	str	r3, [sp, #24]
  58bbd8:	ebf7ff6d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bbdc:	e51f13f8 	ldr	r1, [pc, #-1016]	; 58b7ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28dc>
  58bbe0:	e59dc018 	ldr	ip, [sp, #24]
  58bbe4:	e1a00005 	mov	r0, r5
  58bbe8:	e28520f2 	add	r2, r5, #242	; 0xf2
  58bbec:	e08f1001 	add	r1, pc, r1
  58bbf0:	e08fc00c 	add	ip, pc, ip
  58bbf4:	e58dc018 	str	ip, [sp, #24]
  58bbf8:	ebf7ff65 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bbfc:	e51fe414 	ldr	lr, [pc, #-1044]	; 58b7f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28e0>
  58bc00:	e51f1414 	ldr	r1, [pc, #-1044]	; 58b7f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28e4>
  58bc04:	e1a00005 	mov	r0, r5
  58bc08:	e28520f4 	add	r2, r5, #244	; 0xf4
  58bc0c:	e08f1001 	add	r1, pc, r1
  58bc10:	e58de01c 	str	lr, [sp, #28]
  58bc14:	ebf7ff5e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bc18:	e59d1044 	ldr	r1, [sp, #68]
  58bc1c:	e1a00005 	mov	r0, r5
  58bc20:	e2812e6a 	add	r2, r1, #1696	; 0x6a0
  58bc24:	e51f1434 	ldr	r1, [pc, #-1076]	; 58b7f8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28e8>
  58bc28:	e2822008 	add	r2, r2, #8	; 0x8
  58bc2c:	e08f1001 	add	r1, pc, r1
  58bc30:	ebf7ff57 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bc34:	e1a00005 	mov	r0, r5
  58bc38:	ebff51b5 	bl	560314 <_ZN3glf8debugger9Tweakable9AddColumnEv>
  58bc3c:	e51f1448 	ldr	r1, [pc, #-1096]	; 58b7fc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28ec>
  58bc40:	e59d301c 	ldr	r3, [sp, #28]
  58bc44:	e1a00005 	mov	r0, r5
  58bc48:	e28520f3 	add	r2, r5, #243	; 0xf3
  58bc4c:	e08f1001 	add	r1, pc, r1
  58bc50:	e08f3003 	add	r3, pc, r3
  58bc54:	e58d301c 	str	r3, [sp, #28]
  58bc58:	ebf7ff4d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bc5c:	e51fc464 	ldr	ip, [pc, #-1124]	; 58b800 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28f0>
  58bc60:	e51f1464 	ldr	r1, [pc, #-1124]	; 58b804 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28f4>
  58bc64:	e1a00005 	mov	r0, r5
  58bc68:	e28520f5 	add	r2, r5, #245	; 0xf5
  58bc6c:	e08f1001 	add	r1, pc, r1
  58bc70:	e58dc028 	str	ip, [sp, #40]
  58bc74:	ebf7ff46 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bc78:	e51f1478 	ldr	r1, [pc, #-1144]	; 58b808 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28f8>
  58bc7c:	e28b2003 	add	r2, fp, #3	; 0x3
  58bc80:	e1a00005 	mov	r0, r5
  58bc84:	e08f1001 	add	r1, pc, r1
  58bc88:	ebf7ff41 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bc8c:	e51f1488 	ldr	r1, [pc, #-1160]	; 58b80c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x28fc>
  58bc90:	e59de028 	ldr	lr, [sp, #40]
  58bc94:	e1a00005 	mov	r0, r5
  58bc98:	e28520f6 	add	r2, r5, #246	; 0xf6
  58bc9c:	e08f1001 	add	r1, pc, r1
  58bca0:	e08fe00e 	add	lr, pc, lr
  58bca4:	e58de028 	str	lr, [sp, #40]
  58bca8:	ebf7ff39 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bcac:	e51f34a4 	ldr	r3, [pc, #-1188]	; 58b810 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2900>
  58bcb0:	e51f14a4 	ldr	r1, [pc, #-1188]	; 58b814 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2904>
  58bcb4:	e1a00005 	mov	r0, r5
  58bcb8:	e28520bb 	add	r2, r5, #187	; 0xbb
  58bcbc:	e08f1001 	add	r1, pc, r1
  58bcc0:	e58d302c 	str	r3, [sp, #44]
  58bcc4:	ebf7ff32 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bcc8:	e51f14b8 	ldr	r1, [pc, #-1208]	; 58b818 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2908>
  58bccc:	e1a00005 	mov	r0, r5
  58bcd0:	e28520bd 	add	r2, r5, #189	; 0xbd
  58bcd4:	e08f1001 	add	r1, pc, r1
  58bcd8:	ebf7ff2d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bcdc:	e51f14c8 	ldr	r1, [pc, #-1224]	; 58b81c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x290c>
  58bce0:	e59dc02c 	ldr	ip, [sp, #44]
  58bce4:	e1a00005 	mov	r0, r5
  58bce8:	e28520bf 	add	r2, r5, #191	; 0xbf
  58bcec:	e08f1001 	add	r1, pc, r1
  58bcf0:	e08fc00c 	add	ip, pc, ip
  58bcf4:	e58dc02c 	str	ip, [sp, #44]
  58bcf8:	ebf7ff25 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bcfc:	e51fe4e4 	ldr	lr, [pc, #-1252]	; 58b820 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2910>
  58bd00:	e51f14e4 	ldr	r1, [pc, #-1252]	; 58b824 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2914>
  58bd04:	e1a00005 	mov	r0, r5
  58bd08:	e28520bc 	add	r2, r5, #188	; 0xbc
  58bd0c:	e08f1001 	add	r1, pc, r1
  58bd10:	e58de030 	str	lr, [sp, #48]
  58bd14:	ebf7ff1e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bd18:	e51f14f8 	ldr	r1, [pc, #-1272]	; 58b828 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2918>
  58bd1c:	e59d3030 	ldr	r3, [sp, #48]
  58bd20:	e1a00005 	mov	r0, r5
  58bd24:	e28520be 	add	r2, r5, #190	; 0xbe
  58bd28:	e08f1001 	add	r1, pc, r1
  58bd2c:	e08f3003 	add	r3, pc, r3
  58bd30:	e58d3030 	str	r3, [sp, #48]
  58bd34:	ebf7ff16 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bd38:	e51fc514 	ldr	ip, [pc, #-1300]	; 58b82c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x291c>
  58bd3c:	e51f1514 	ldr	r1, [pc, #-1300]	; 58b830 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2920>
  58bd40:	e1a00005 	mov	r0, r5
  58bd44:	e28520c0 	add	r2, r5, #192	; 0xc0
  58bd48:	e08f1001 	add	r1, pc, r1
  58bd4c:	e58dc038 	str	ip, [sp, #56]
  58bd50:	ebf7ff0f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bd54:	e51f1528 	ldr	r1, [pc, #-1320]	; 58b834 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2924>
  58bd58:	e59de038 	ldr	lr, [sp, #56]
  58bd5c:	e28520c1 	add	r2, r5, #193	; 0xc1
  58bd60:	e08f1001 	add	r1, pc, r1
  58bd64:	e1a00005 	mov	r0, r5
  58bd68:	e08fe00e 	add	lr, pc, lr
  58bd6c:	e58de038 	str	lr, [sp, #56]
  58bd70:	ebf7ff07 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bd74:	e1a00005 	mov	r0, r5
  58bd78:	ebff5165 	bl	560314 <_ZN3glf8debugger9Tweakable9AddColumnEv>
  58bd7c:	e51f154c 	ldr	r1, [pc, #-1356]	; 58b838 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2928>
  58bd80:	e1a00005 	mov	r0, r5
  58bd84:	e28520fb 	add	r2, r5, #251	; 0xfb
  58bd88:	e08f1001 	add	r1, pc, r1
  58bd8c:	ebf7ff00 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bd90:	e51f155c 	ldr	r1, [pc, #-1372]	; 58b83c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x292c>
  58bd94:	e1a0200b 	mov	r2, fp
  58bd98:	e1a00005 	mov	r0, r5
  58bd9c:	e08f1001 	add	r1, pc, r1
  58bda0:	e51fb568 	ldr	fp, [pc, #-1384]	; 58b840 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2930>
  58bda4:	ebf7fefa 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bda8:	e51f156c 	ldr	r1, [pc, #-1388]	; 58b844 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2934>
  58bdac:	e1a00005 	mov	r0, r5
  58bdb0:	e28520e0 	add	r2, r5, #224	; 0xe0
  58bdb4:	e08f1001 	add	r1, pc, r1
  58bdb8:	e08fb00b 	add	fp, pc, fp
  58bdbc:	ebf7fef4 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bdc0:	e59d104c 	ldr	r1, [sp, #76]
  58bdc4:	e1a00005 	mov	r0, r5
  58bdc8:	e2812002 	add	r2, r1, #2	; 0x2
  58bdcc:	e51f158c 	ldr	r1, [pc, #-1420]	; 58b848 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2938>
  58bdd0:	e08f1001 	add	r1, pc, r1
  58bdd4:	ebf7feee 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bdd8:	e59d3048 	ldr	r3, [sp, #72]
  58bddc:	e51f1598 	ldr	r1, [pc, #-1432]	; 58b84c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x293c>
  58bde0:	e1a00005 	mov	r0, r5
  58bde4:	e283200c 	add	r2, r3, #12	; 0xc
  58bde8:	e08f1001 	add	r1, pc, r1
  58bdec:	ebf7fee8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bdf0:	e59dc054 	ldr	ip, [sp, #84]
  58bdf4:	e51f15ac 	ldr	r1, [pc, #-1452]	; 58b850 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2940>
  58bdf8:	e1a00005 	mov	r0, r5
  58bdfc:	e28c2001 	add	r2, ip, #1	; 0x1
  58be00:	e08f1001 	add	r1, pc, r1
  58be04:	ebf7fee2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be08:	e59de054 	ldr	lr, [sp, #84]
  58be0c:	e51f15c0 	ldr	r1, [pc, #-1472]	; 58b854 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2944>
  58be10:	e1a00005 	mov	r0, r5
  58be14:	e28e2002 	add	r2, lr, #2	; 0x2
  58be18:	e08f1001 	add	r1, pc, r1
  58be1c:	ebf7fedc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be20:	e59d1044 	ldr	r1, [sp, #68]
  58be24:	e1a00005 	mov	r0, r5
  58be28:	e2812e8e 	add	r2, r1, #2272	; 0x8e0
  58be2c:	e51f15dc 	ldr	r1, [pc, #-1500]	; 58b858 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2948>
  58be30:	e08f1001 	add	r1, pc, r1
  58be34:	ebf7fed6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be38:	e59d3044 	ldr	r3, [sp, #68]
  58be3c:	e51f15e8 	ldr	r1, [pc, #-1512]	; 58b85c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x294c>
  58be40:	e1a00005 	mov	r0, r5
  58be44:	e2832e8d 	add	r2, r3, #2256	; 0x8d0
  58be48:	e08f1001 	add	r1, pc, r1
  58be4c:	e282200f 	add	r2, r2, #15	; 0xf
  58be50:	ebf7fecf 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be54:	e59dc040 	ldr	ip, [sp, #64]
  58be58:	e1a00005 	mov	r0, r5
  58be5c:	e1a01008 	mov	r1, r8
  58be60:	e28c2005 	add	r2, ip, #5	; 0x5
  58be64:	ebf7feca 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be68:	e59de040 	ldr	lr, [sp, #64]
  58be6c:	e1a00005 	mov	r0, r5
  58be70:	e1a01008 	mov	r1, r8
  58be74:	e28e200c 	add	r2, lr, #12	; 0xc
  58be78:	ebf7fec5 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be7c:	e59d1040 	ldr	r1, [sp, #64]
  58be80:	e1a00005 	mov	r0, r5
  58be84:	e281200d 	add	r2, r1, #13	; 0xd
  58be88:	e51f1630 	ldr	r1, [pc, #-1584]	; 58b860 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2950>
  58be8c:	e08f1001 	add	r1, pc, r1
  58be90:	ebf7febf 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58be94:	e59d3044 	ldr	r3, [sp, #68]
  58be98:	e51f163c 	ldr	r1, [pc, #-1596]	; 58b864 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2954>
  58be9c:	e1a00005 	mov	r0, r5
  58bea0:	e2832eaf 	add	r2, r3, #2800	; 0xaf0
  58bea4:	e08f1001 	add	r1, pc, r1
  58bea8:	ebf7feb9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58beac:	e59dc044 	ldr	ip, [sp, #68]
  58beb0:	e51f1650 	ldr	r1, [pc, #-1616]	; 58b868 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2958>
  58beb4:	e1a00005 	mov	r0, r5
  58beb8:	e28c2e95 	add	r2, ip, #2384	; 0x950
  58bebc:	e08f1001 	add	r1, pc, r1
  58bec0:	e282200c 	add	r2, r2, #12	; 0xc
  58bec4:	ebf7feb2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bec8:	e59de04c 	ldr	lr, [sp, #76]
  58becc:	e51f1668 	ldr	r1, [pc, #-1640]	; 58b86c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x295c>
  58bed0:	e1a00005 	mov	r0, r5
  58bed4:	e28e2003 	add	r2, lr, #3	; 0x3
  58bed8:	e08f1001 	add	r1, pc, r1
  58bedc:	ebf7feac 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58bee0:	e1a00005 	mov	r0, r5
  58bee4:	e1a0100a 	mov	r1, sl
  58bee8:	e2852f47 	add	r2, r5, #284	; 0x11c
  58beec:	ebf7fe42 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58bef0:	e51f2688 	ldr	r2, [pc, #-1672]	; 58b870 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2960>
  58bef4:	e51f3688 	ldr	r3, [pc, #-1672]	; 58b874 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2964>
  58bef8:	e1a0100a 	mov	r1, sl
  58befc:	e08f2002 	add	r2, pc, r2
  58bf00:	e1a00005 	mov	r0, r5
  58bf04:	e08f3003 	add	r3, pc, r3
  58bf08:	ebf7ff07 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58bf0c:	e595303c 	ldr	r3, [r5, #60]
  58bf10:	e51f16a0 	ldr	r1, [pc, #-1696]	; 58b878 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2968>
  58bf14:	e1a00005 	mov	r0, r5
  58bf18:	e59d2034 	ldr	r2, [sp, #52]
  58bf1c:	e593301c 	ldr	r3, [r3, #28]
  58bf20:	e08f1001 	add	r1, pc, r1
  58bf24:	e585303c 	str	r3, [r5, #60]
  58bf28:	ebf7fe66 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58bf2c:	e595303c 	ldr	r3, [r5, #60]
  58bf30:	e51f16bc 	ldr	r1, [pc, #-1724]	; 58b87c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x296c>
  58bf34:	e1a00005 	mov	r0, r5
  58bf38:	e593301c 	ldr	r3, [r3, #28]
  58bf3c:	e08f1001 	add	r1, pc, r1
  58bf40:	e585303c 	str	r3, [r5, #60]
  58bf44:	ebff50ae 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58bf48:	e1a00005 	mov	r0, r5
  58bf4c:	e59d1014 	ldr	r1, [sp, #20]
  58bf50:	e2852f65 	add	r2, r5, #404	; 0x194
  58bf54:	ebff505b 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58bf58:	e1a03004 	mov	r3, r4
  58bf5c:	e59d1014 	ldr	r1, [sp, #20]
  58bf60:	e1a00005 	mov	r0, r5
  58bf64:	e1a02007 	mov	r2, r7
  58bf68:	ebf7feef 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58bf6c:	e1a00005 	mov	r0, r5
  58bf70:	e59d1024 	ldr	r1, [sp, #36]
  58bf74:	e2852f66 	add	r2, r5, #408	; 0x198
  58bf78:	ebff5052 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58bf7c:	e1a03004 	mov	r3, r4
  58bf80:	e1a00005 	mov	r0, r5
  58bf84:	e59d1024 	ldr	r1, [sp, #36]
  58bf88:	e1a02007 	mov	r2, r7
  58bf8c:	ebf7fee6 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58bf90:	e1a00005 	mov	r0, r5
  58bf94:	e59d1018 	ldr	r1, [sp, #24]
  58bf98:	e2852f67 	add	r2, r5, #412	; 0x19c
  58bf9c:	ebff5049 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58bfa0:	e1a03004 	mov	r3, r4
  58bfa4:	e1a00005 	mov	r0, r5
  58bfa8:	e59d1018 	ldr	r1, [sp, #24]
  58bfac:	e1a02007 	mov	r2, r7
  58bfb0:	ebf7fedd 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58bfb4:	e1a00005 	mov	r0, r5
  58bfb8:	e59d101c 	ldr	r1, [sp, #28]
  58bfbc:	e2852e1a 	add	r2, r5, #416	; 0x1a0
  58bfc0:	ebff5040 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58bfc4:	e1a03004 	mov	r3, r4
  58bfc8:	e1a00005 	mov	r0, r5
  58bfcc:	e59d101c 	ldr	r1, [sp, #28]
  58bfd0:	e1a02007 	mov	r2, r7
  58bfd4:	ebf7fed4 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58bfd8:	e1a00005 	mov	r0, r5
  58bfdc:	e59d1028 	ldr	r1, [sp, #40]
  58bfe0:	e2852f69 	add	r2, r5, #420	; 0x1a4
  58bfe4:	ebff5037 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58bfe8:	e1a03004 	mov	r3, r4
  58bfec:	e59d1028 	ldr	r1, [sp, #40]
  58bff0:	e1a00005 	mov	r0, r5
  58bff4:	e1a02006 	mov	r2, r6
  58bff8:	ebf7fecb 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58bffc:	e1a00005 	mov	r0, r5
  58c000:	e59d102c 	ldr	r1, [sp, #44]
  58c004:	e2852f6a 	add	r2, r5, #424	; 0x1a8
  58c008:	ebff502e 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58c00c:	e1a03004 	mov	r3, r4
  58c010:	e1a00005 	mov	r0, r5
  58c014:	e59d102c 	ldr	r1, [sp, #44]
  58c018:	e1a02006 	mov	r2, r6
  58c01c:	ebf7fec2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58c020:	e1a00005 	mov	r0, r5
  58c024:	e59d1030 	ldr	r1, [sp, #48]
  58c028:	e2852f6b 	add	r2, r5, #428	; 0x1ac
  58c02c:	ebff5025 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58c030:	e1a03004 	mov	r3, r4
  58c034:	e1a00005 	mov	r0, r5
  58c038:	e59d1030 	ldr	r1, [sp, #48]
  58c03c:	e1a02006 	mov	r2, r6
  58c040:	ebf7feb9 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58c044:	e1a00005 	mov	r0, r5
  58c048:	e59d1038 	ldr	r1, [sp, #56]
  58c04c:	e2852e1b 	add	r2, r5, #432	; 0x1b0
  58c050:	ebff501c 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58c054:	e1a03004 	mov	r3, r4
  58c058:	e1a00005 	mov	r0, r5
  58c05c:	e59d1038 	ldr	r1, [sp, #56]
  58c060:	e1a02006 	mov	r2, r6
  58c064:	ebf7feb0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58c068:	e1a00005 	mov	r0, r5
  58c06c:	e1a01009 	mov	r1, r9
  58c070:	e2852f6d 	add	r2, r5, #436	; 0x1b4
  58c074:	ebff5013 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58c078:	e1a03004 	mov	r3, r4
  58c07c:	e1a00005 	mov	r0, r5
  58c080:	e1a01009 	mov	r1, r9
  58c084:	e1a02006 	mov	r2, r6
  58c088:	ebf7fea7 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58c08c:	e1a00005 	mov	r0, r5
  58c090:	e1a0100b 	mov	r1, fp
  58c094:	e2852f6e 	add	r2, r5, #440	; 0x1b8
  58c098:	ebff500a 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58c09c:	e1a00005 	mov	r0, r5
  58c0a0:	e1a0100b 	mov	r1, fp
  58c0a4:	e1a02006 	mov	r2, r6
  58c0a8:	e1a03004 	mov	r3, r4
  58c0ac:	ebf7fe9e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58c0b0:	e595303c 	ldr	r3, [r5, #60]
  58c0b4:	e5950064 	ldr	r0, [r5, #100]
  58c0b8:	e593301c 	ldr	r3, [r3, #28]
  58c0bc:	e585303c 	str	r3, [r5, #60]
  58c0c0:	ebff7b0f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58c0c4:	e3500000 	cmp	r0, #0	; 0x0
  58c0c8:	1a00045c 	bne	58d240 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4330>
  58c0cc:	e5950064 	ldr	r0, [r5, #100]
  58c0d0:	ebff7b0b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58c0d4:	e3500000 	cmp	r0, #0	; 0x0
  58c0d8:	1a00030e 	bne	58cd18 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3e08>
  58c0dc:	e59d203c 	ldr	r2, [sp, #60]
  58c0e0:	e1a00005 	mov	r0, r5
  58c0e4:	e59d1050 	ldr	r1, [sp, #80]
  58c0e8:	e7923001 	ldr	r3, [r2, r1]
  58c0ec:	e59d21bc 	ldr	r2, [sp, #444]
  58c0f0:	e5933000 	ldr	r3, [r3]
  58c0f4:	e1520003 	cmp	r2, r3
  58c0f8:	1a000511 	bne	58d544 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4634>
  58c0fc:	e28ddf71 	add	sp, sp, #452	; 0x1c4
  58c100:	ecbd8b02 	vldmia	sp!, {d8}
  58c104:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  58c108:	e5d11000 	ldrb	r1, [r1]
  58c10c:	e7c31002 	strb	r1, [r3, r2]
  58c110:	eafff8bb 	b	58a404 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x14f4>
  58c114:	e5da3000 	ldrb	r3, [sl]
  58c118:	e7c53002 	strb	r3, [r5, r2]
  58c11c:	eafff909 	b	58a548 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1638>
  58c120:	e5d13000 	ldrb	r3, [r1]
  58c124:	e5c03000 	strb	r3, [r0]
  58c128:	eafff9b2 	b	58a7f8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x18e8>
  58c12c:	e5d83000 	ldrb	r3, [r8]
  58c130:	e7c53002 	strb	r3, [r5, r2]
  58c134:	eafffa00 	b	58a93c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1a2c>
  58c138:	e5d13000 	ldrb	r3, [r1]
  58c13c:	e5c03000 	strb	r3, [r0]
  58c140:	eafffa9c 	b	58abb8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ca8>
  58c144:	e5db3000 	ldrb	r3, [fp]
  58c148:	e5c03000 	strb	r3, [r0]
  58c14c:	eafffb01 	b	58ad58 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e48>
  58c150:	e5d13000 	ldrb	r3, [r1]
  58c154:	e7c53002 	strb	r3, [r5, r2]
  58c158:	eafffb98 	b	58afc0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x20b0>
  58c15c:	e5da3000 	ldrb	r3, [sl]
  58c160:	e7c53002 	strb	r3, [r5, r2]
  58c164:	eafffbe8 	b	58b10c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x21fc>
  58c168:	e5d12000 	ldrb	r2, [r1]
  58c16c:	e7c52003 	strb	r2, [r5, r3]
  58c170:	eafffc78 	b	58b358 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2448>
  58c174:	e5d82000 	ldrb	r2, [r8]
  58c178:	e7c52003 	strb	r2, [r5, r3]
  58c17c:	eafffcc8 	b	58b4a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2594>
  58c180:	e59d0020 	ldr	r0, [sp, #32]
  58c184:	e1a01005 	mov	r1, r5
  58c188:	ebfa0fba 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c18c:	e59d305c 	ldr	r3, [sp, #92]
  58c190:	e59d7028 	ldr	r7, [sp, #40]
  58c194:	e513200c 	ldr	r2, [r3, #-12]
  58c198:	eafff8bb 	b	58a48c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x157c>
  58c19c:	e1580001 	cmp	r8, r1
  58c1a0:	0a000176 	beq	58c780 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3870>
  58c1a4:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c1a8:	e1580002 	cmp	r8, r2
  58c1ac:	21a00008 	movcs	r0, r8
  58c1b0:	31a00002 	movcc	r0, r2
  58c1b4:	e1a02003 	mov	r2, r3
  58c1b8:	e58d300c 	str	r3, [sp, #12]
  58c1bc:	ebfa0f2a 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c1c0:	e5992000 	ldr	r2, [r9]
  58c1c4:	e59d300c 	ldr	r3, [sp, #12]
  58c1c8:	e3520000 	cmp	r2, #0	; 0x0
  58c1cc:	e1a0c000 	mov	ip, r0
  58c1d0:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c1d4:	1a000189 	bne	58c800 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x38f0>
  58c1d8:	e58c2000 	str	r2, [ip]
  58c1dc:	e3a00000 	mov	r0, #0	; 0x0
  58c1e0:	e58c0008 	str	r0, [ip, #8]
  58c1e4:	e1a01003 	mov	r1, r3
  58c1e8:	e7c50002 	strb	r0, [r5, r2]
  58c1ec:	e59d005c 	ldr	r0, [sp, #92]
  58c1f0:	e240000c 	sub	r0, r0, #12	; 0xc
  58c1f4:	ebf9e399 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c1f8:	e58d505c 	str	r5, [sp, #92]
  58c1fc:	e515200c 	ldr	r2, [r5, #-12]
  58c200:	eafff8ca 	b	58a530 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1620>
  58c204:	e1a01005 	mov	r1, r5
  58c208:	e59d0020 	ldr	r0, [sp, #32]
  58c20c:	ebfa0f99 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c210:	e59d305c 	ldr	r3, [sp, #92]
  58c214:	e1a01004 	mov	r1, r4
  58c218:	e513200c 	ldr	r2, [r3, #-12]
  58c21c:	eafff873 	b	58a3f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x14e0>
  58c220:	e1a01007 	mov	r1, r7
  58c224:	e59d0020 	ldr	r0, [sp, #32]
  58c228:	ebfa0f92 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c22c:	e59d305c 	ldr	r3, [sp, #92]
  58c230:	e59d102c 	ldr	r1, [sp, #44]
  58c234:	e513200c 	ldr	r2, [r3, #-12]
  58c238:	e08f5001 	add	r5, pc, r1
  58c23c:	e0833002 	add	r3, r3, r2
  58c240:	eafff8f5 	b	58a61c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x170c>
  58c244:	e1580001 	cmp	r8, r1
  58c248:	0a0001ac 	beq	58c900 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x39f0>
  58c24c:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c250:	e1580002 	cmp	r8, r2
  58c254:	21a00008 	movcs	r0, r8
  58c258:	31a00002 	movcc	r0, r2
  58c25c:	e1a02003 	mov	r2, r3
  58c260:	e58d300c 	str	r3, [sp, #12]
  58c264:	ebfa0f00 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c268:	e59a2000 	ldr	r2, [sl]
  58c26c:	e59d300c 	ldr	r3, [sp, #12]
  58c270:	e3520000 	cmp	r2, #0	; 0x0
  58c274:	e1a09000 	mov	r9, r0
  58c278:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c27c:	1a0001fb 	bne	58ca70 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3b60>
  58c280:	e5892000 	str	r2, [r9]
  58c284:	e3a00000 	mov	r0, #0	; 0x0
  58c288:	e5890008 	str	r0, [r9, #8]
  58c28c:	e1a01003 	mov	r1, r3
  58c290:	e7c50002 	strb	r0, [r5, r2]
  58c294:	e59d005c 	ldr	r0, [sp, #92]
  58c298:	e240000c 	sub	r0, r0, #12	; 0xc
  58c29c:	ebf9e36f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c2a0:	e58d505c 	str	r5, [sp, #92]
  58c2a4:	e515200c 	ldr	r2, [r5, #-12]
  58c2a8:	e1a01004 	mov	r1, r4
  58c2ac:	eafffb3e 	b	58afac <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x209c>
  58c2b0:	e59d0020 	ldr	r0, [sp, #32]
  58c2b4:	e1a01005 	mov	r1, r5
  58c2b8:	ebfa0f6e 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c2bc:	e59d305c 	ldr	r3, [sp, #92]
  58c2c0:	e59d602c 	ldr	r6, [sp, #44]
  58c2c4:	e513200c 	ldr	r2, [r3, #-12]
  58c2c8:	eafff96c 	b	58a880 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1970>
  58c2cc:	e1570001 	cmp	r7, r1
  58c2d0:	0a000132 	beq	58c7a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3890>
  58c2d4:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c2d8:	e1570002 	cmp	r7, r2
  58c2dc:	21a00007 	movcs	r0, r7
  58c2e0:	31a00002 	movcc	r0, r2
  58c2e4:	e1a02003 	mov	r2, r3
  58c2e8:	e58d300c 	str	r3, [sp, #12]
  58c2ec:	ebfa0ede 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c2f0:	e59a2000 	ldr	r2, [sl]
  58c2f4:	e59d300c 	ldr	r3, [sp, #12]
  58c2f8:	e3520000 	cmp	r2, #0	; 0x0
  58c2fc:	e1a0c000 	mov	ip, r0
  58c300:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c304:	1a000157 	bne	58c868 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3958>
  58c308:	e58c2000 	str	r2, [ip]
  58c30c:	e3a00000 	mov	r0, #0	; 0x0
  58c310:	e58c0008 	str	r0, [ip, #8]
  58c314:	e1a01003 	mov	r1, r3
  58c318:	e7c50002 	strb	r0, [r5, r2]
  58c31c:	e59d005c 	ldr	r0, [sp, #92]
  58c320:	e240000c 	sub	r0, r0, #12	; 0xc
  58c324:	ebf9e34d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c328:	e58d505c 	str	r5, [sp, #92]
  58c32c:	e515200c 	ldr	r2, [r5, #-12]
  58c330:	eafff97b 	b	58a924 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1a14>
  58c334:	e59d0020 	ldr	r0, [sp, #32]
  58c338:	e1a01007 	mov	r1, r7
  58c33c:	ebfa0f4d 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c340:	e59d305c 	ldr	r3, [sp, #92]
  58c344:	e1a01004 	mov	r1, r4
  58c348:	e513000c 	ldr	r0, [r3, #-12]
  58c34c:	e0830000 	add	r0, r3, r0
  58c350:	eafff924 	b	58a7e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x18d8>
  58c354:	e1560001 	cmp	r6, r1
  58c358:	0a000114 	beq	58c7b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x38a0>
  58c35c:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c360:	e1560000 	cmp	r6, r0
  58c364:	21a00006 	movcs	r0, r6
  58c368:	e1a02003 	mov	r2, r3
  58c36c:	e58d300c 	str	r3, [sp, #12]
  58c370:	ebfa0ebd 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c374:	e5972000 	ldr	r2, [r7]
  58c378:	e59d300c 	ldr	r3, [sp, #12]
  58c37c:	e3520000 	cmp	r2, #0	; 0x0
  58c380:	e1a08000 	mov	r8, r0
  58c384:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c388:	1a000142 	bne	58c898 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3988>
  58c38c:	e5882000 	str	r2, [r8]
  58c390:	e3a00000 	mov	r0, #0	; 0x0
  58c394:	e5880008 	str	r0, [r8, #8]
  58c398:	e1a01003 	mov	r1, r3
  58c39c:	e7c50002 	strb	r0, [r5, r2]
  58c3a0:	e59d005c 	ldr	r0, [sp, #92]
  58c3a4:	e240000c 	sub	r0, r0, #12	; 0xc
  58c3a8:	ebf9e32c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c3ac:	e59d1030 	ldr	r1, [sp, #48]
  58c3b0:	e58d505c 	str	r5, [sp, #92]
  58c3b4:	e08f3001 	add	r3, pc, r1
  58c3b8:	e515000c 	ldr	r0, [r5, #-12]
  58c3bc:	eafff97f 	b	58a9c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ab0>
  58c3c0:	e1570001 	cmp	r7, r1
  58c3c4:	0a000181 	beq	58c9d0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3ac0>
  58c3c8:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58c3cc:	e1570003 	cmp	r7, r3
  58c3d0:	21a00007 	movcs	r0, r7
  58c3d4:	31a00003 	movcc	r0, r3
  58c3d8:	e1a0200b 	mov	r2, fp
  58c3dc:	ebfa0ea2 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c3e0:	e5982000 	ldr	r2, [r8]
  58c3e4:	e3520000 	cmp	r2, #0	; 0x0
  58c3e8:	e1a0a000 	mov	sl, r0
  58c3ec:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c3f0:	1a0001b0 	bne	58cab8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3ba8>
  58c3f4:	e3a03000 	mov	r3, #0	; 0x0
  58c3f8:	e58a2000 	str	r2, [sl]
  58c3fc:	e58a3008 	str	r3, [sl, #8]
  58c400:	e1a0100b 	mov	r1, fp
  58c404:	e7c53002 	strb	r3, [r5, r2]
  58c408:	e59d005c 	ldr	r0, [sp, #92]
  58c40c:	e240000c 	sub	r0, r0, #12	; 0xc
  58c410:	ebf9e312 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c414:	e58d505c 	str	r5, [sp, #92]
  58c418:	e515300c 	ldr	r3, [r5, #-12]
  58c41c:	e1a01004 	mov	r1, r4
  58c420:	eafffbc7 	b	58b344 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2434>
  58c424:	e59d0020 	ldr	r0, [sp, #32]
  58c428:	e1a01008 	mov	r1, r8
  58c42c:	ebfa0f11 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c430:	e59d305c 	ldr	r3, [sp, #92]
  58c434:	e1a01004 	mov	r1, r4
  58c438:	e513000c 	ldr	r0, [r3, #-12]
  58c43c:	e0830000 	add	r0, r3, r0
  58c440:	eafff9d8 	b	58aba8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c98>
  58c444:	e1560001 	cmp	r6, r1
  58c448:	0a000100 	beq	58c850 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3940>
  58c44c:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58c450:	e1560000 	cmp	r6, r0
  58c454:	21a00006 	movcs	r0, r6
  58c458:	e1a0200b 	mov	r2, fp
  58c45c:	ebfa0e82 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c460:	e5982000 	ldr	r2, [r8]
  58c464:	e3520000 	cmp	r2, #0	; 0x0
  58c468:	e1a0a000 	mov	sl, r0
  58c46c:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c470:	1a000143 	bne	58c984 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3a74>
  58c474:	e3a03000 	mov	r3, #0	; 0x0
  58c478:	e58a2000 	str	r2, [sl]
  58c47c:	e58a3008 	str	r3, [sl, #8]
  58c480:	e1a0100b 	mov	r1, fp
  58c484:	e7c53002 	strb	r3, [r5, r2]
  58c488:	e59d005c 	ldr	r0, [sp, #92]
  58c48c:	e240000c 	sub	r0, r0, #12	; 0xc
  58c490:	ebf9e2f2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c494:	e59dc038 	ldr	ip, [sp, #56]
  58c498:	e58d505c 	str	r5, [sp, #92]
  58c49c:	e08f300c 	add	r3, pc, ip
  58c4a0:	e515000c 	ldr	r0, [r5, #-12]
  58c4a4:	eafffa4c 	b	58addc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ecc>
  58c4a8:	e59d0020 	ldr	r0, [sp, #32]
  58c4ac:	e1a01005 	mov	r1, r5
  58c4b0:	ebfa0ef0 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c4b4:	e59d305c 	ldr	r3, [sp, #92]
  58c4b8:	e59d6030 	ldr	r6, [sp, #48]
  58c4bc:	e513200c 	ldr	r2, [r3, #-12]
  58c4c0:	eafff9de 	b	58ac40 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1d30>
  58c4c4:	e59d0020 	ldr	r0, [sp, #32]
  58c4c8:	e1a01008 	mov	r1, r8
  58c4cc:	ebfa0ee9 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58c4d0:	e59d305c 	ldr	r3, [sp, #92]
  58c4d4:	e513000c 	ldr	r0, [r3, #-12]
  58c4d8:	e0830000 	add	r0, r3, r0
  58c4dc:	eafffa18 	b	58ad44 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e34>
  58c4e0:	e1560001 	cmp	r6, r1
  58c4e4:	0a00010d 	beq	58c920 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3a10>
  58c4e8:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c4ec:	e1560000 	cmp	r6, r0
  58c4f0:	21a00006 	movcs	r0, r6
  58c4f4:	e1a02003 	mov	r2, r3
  58c4f8:	e58d300c 	str	r3, [sp, #12]
  58c4fc:	ebfa0e5a 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c500:	e5982000 	ldr	r2, [r8]
  58c504:	e59d300c 	ldr	r3, [sp, #12]
  58c508:	e3520000 	cmp	r2, #0	; 0x0
  58c50c:	e1a0a000 	mov	sl, r0
  58c510:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c514:	1a000141 	bne	58ca20 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3b10>
  58c518:	e58a2000 	str	r2, [sl]
  58c51c:	e3a00000 	mov	r0, #0	; 0x0
  58c520:	e58a0008 	str	r0, [sl, #8]
  58c524:	e1a01003 	mov	r1, r3
  58c528:	e7c50002 	strb	r0, [r5, r2]
  58c52c:	e59d005c 	ldr	r0, [sp, #92]
  58c530:	e240000c 	sub	r0, r0, #12	; 0xc
  58c534:	ebf9e2c9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c538:	e58d505c 	str	r5, [sp, #92]
  58c53c:	e59d302c 	ldr	r3, [sp, #44]
  58c540:	e515000c 	ldr	r0, [r5, #-12]
  58c544:	eafffabf 	b	58b048 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2138>
  58c548:	e1580001 	cmp	r8, r1
  58c54c:	0a0000ef 	beq	58c910 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3a00>
  58c550:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c554:	e1580002 	cmp	r8, r2
  58c558:	21a00008 	movcs	r0, r8
  58c55c:	31a00002 	movcc	r0, r2
  58c560:	e1a02003 	mov	r2, r3
  58c564:	e58d300c 	str	r3, [sp, #12]
  58c568:	ebfa0e3f 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c56c:	e5992000 	ldr	r2, [r9]
  58c570:	e59d300c 	ldr	r3, [sp, #12]
  58c574:	e3520000 	cmp	r2, #0	; 0x0
  58c578:	e1a0c000 	mov	ip, r0
  58c57c:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c580:	1a00011a 	bne	58c9f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3ae0>
  58c584:	e58c2000 	str	r2, [ip]
  58c588:	e3a00000 	mov	r0, #0	; 0x0
  58c58c:	e58c0008 	str	r0, [ip, #8]
  58c590:	e1a01003 	mov	r1, r3
  58c594:	e7c50002 	strb	r0, [r5, r2]
  58c598:	e59d005c 	ldr	r0, [sp, #92]
  58c59c:	e240000c 	sub	r0, r0, #12	; 0xc
  58c5a0:	ebf9e2ae 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c5a4:	e58d505c 	str	r5, [sp, #92]
  58c5a8:	e515200c 	ldr	r2, [r5, #-12]
  58c5ac:	eafffad0 	b	58b0f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x21e4>
  58c5b0:	e1560001 	cmp	r6, r1
  58c5b4:	0a0000cb 	beq	58c8e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x39d8>
  58c5b8:	e28d3f4d 	add	r3, sp, #308	; 0x134
  58c5bc:	e1560000 	cmp	r6, r0
  58c5c0:	21a00006 	movcs	r0, r6
  58c5c4:	e1a02003 	mov	r2, r3
  58c5c8:	e58d300c 	str	r3, [sp, #12]
  58c5cc:	ebfa0e26 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c5d0:	e5982000 	ldr	r2, [r8]
  58c5d4:	e59d300c 	ldr	r3, [sp, #12]
  58c5d8:	e3520000 	cmp	r2, #0	; 0x0
  58c5dc:	e1a0a000 	mov	sl, r0
  58c5e0:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c5e4:	1a000117 	bne	58ca48 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3b38>
  58c5e8:	e58a2000 	str	r2, [sl]
  58c5ec:	e3a00000 	mov	r0, #0	; 0x0
  58c5f0:	e58a0008 	str	r0, [sl, #8]
  58c5f4:	e1a01003 	mov	r1, r3
  58c5f8:	e7c50002 	strb	r0, [r5, r2]
  58c5fc:	e59d005c 	ldr	r0, [sp, #92]
  58c600:	e51f8d88 	ldr	r8, [pc, #-3464]	; 58b880 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2970>
  58c604:	e240000c 	sub	r0, r0, #12	; 0xc
  58c608:	ebf9e294 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c60c:	e08f8008 	add	r8, pc, r8
  58c610:	e58d505c 	str	r5, [sp, #92]
  58c614:	e515000c 	ldr	r0, [r5, #-12]
  58c618:	eafffadc 	b	58b190 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2280>
  58c61c:	e1560001 	cmp	r6, r1
  58c620:	0a0000df 	beq	58c9a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3a94>
  58c624:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58c628:	e1560000 	cmp	r6, r0
  58c62c:	21a00006 	movcs	r0, r6
  58c630:	e1a0200b 	mov	r2, fp
  58c634:	ebfa0e0c 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c638:	e5972000 	ldr	r2, [r7]
  58c63c:	e3520000 	cmp	r2, #0	; 0x0
  58c640:	e1a08000 	mov	r8, r0
  58c644:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c648:	1a000122 	bne	58cad8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3bc8>
  58c64c:	e3a03000 	mov	r3, #0	; 0x0
  58c650:	e5882000 	str	r2, [r8]
  58c654:	e5883008 	str	r3, [r8, #8]
  58c658:	e1a0100b 	mov	r1, fp
  58c65c:	e7c53002 	strb	r3, [r5, r2]
  58c660:	e59d005c 	ldr	r0, [sp, #92]
  58c664:	e240000c 	sub	r0, r0, #12	; 0xc
  58c668:	ebf9e27c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c66c:	e58d505c 	str	r5, [sp, #92]
  58c670:	e59d3028 	ldr	r3, [sp, #40]
  58c674:	e515000c 	ldr	r0, [r5, #-12]
  58c678:	eafffb58 	b	58b3e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x24d0>
  58c67c:	e1570001 	cmp	r7, r1
  58c680:	0a0000d6 	beq	58c9e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3ad0>
  58c684:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58c688:	e1570003 	cmp	r7, r3
  58c68c:	21a00007 	movcs	r0, r7
  58c690:	31a00003 	movcc	r0, r3
  58c694:	e1a0200b 	mov	r2, fp
  58c698:	ebfa0df3 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c69c:	e59a2000 	ldr	r2, [sl]
  58c6a0:	e3520000 	cmp	r2, #0	; 0x0
  58c6a4:	e1a03000 	mov	r3, r0
  58c6a8:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c6ac:	1a000111 	bne	58caf8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3be8>
  58c6b0:	e5832000 	str	r2, [r3]
  58c6b4:	e3a00000 	mov	r0, #0	; 0x0
  58c6b8:	e5830008 	str	r0, [r3, #8]
  58c6bc:	e1a0100b 	mov	r1, fp
  58c6c0:	e7c50002 	strb	r0, [r5, r2]
  58c6c4:	e59d005c 	ldr	r0, [sp, #92]
  58c6c8:	e240000c 	sub	r0, r0, #12	; 0xc
  58c6cc:	ebf9e263 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c6d0:	e58d505c 	str	r5, [sp, #92]
  58c6d4:	e515300c 	ldr	r3, [r5, #-12]
  58c6d8:	eafffb6b 	b	58b48c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x257c>
  58c6dc:	e1570001 	cmp	r7, r1
  58c6e0:	0a0000b4 	beq	58c9b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3aa8>
  58c6e4:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58c6e8:	e1570000 	cmp	r7, r0
  58c6ec:	21a00007 	movcs	r0, r7
  58c6f0:	e1a0200b 	mov	r2, fp
  58c6f4:	ebfa0ddc 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58c6f8:	e5962000 	ldr	r2, [r6]
  58c6fc:	e3520000 	cmp	r2, #0	; 0x0
  58c700:	e1a08000 	mov	r8, r0
  58c704:	0280500c 	addeq	r5, r0, #12	; 0xc
  58c708:	1a0000e2 	bne	58ca98 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3b88>
  58c70c:	e5882000 	str	r2, [r8]
  58c710:	e3a03000 	mov	r3, #0	; 0x0
  58c714:	e5883008 	str	r3, [r8, #8]
  58c718:	e1a0100b 	mov	r1, fp
  58c71c:	e7c53002 	strb	r3, [r5, r2]
  58c720:	e59d005c 	ldr	r0, [sp, #92]
  58c724:	e51f6ea8 	ldr	r6, [pc, #-3752]	; 58b884 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2974>
  58c728:	e240000c 	sub	r0, r0, #12	; 0xc
  58c72c:	ebf9e24b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58c730:	e08f6006 	add	r6, pc, r6
  58c734:	e58d505c 	str	r5, [sp, #92]
  58c738:	e515000c 	ldr	r0, [r5, #-12]
  58c73c:	eafffb79 	b	58b528 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2618>
  58c740:	e0853000 	add	r3, r5, r0
  58c744:	e51f5ec4 	ldr	r5, [pc, #-3780]	; 58b888 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2978>
  58c748:	e08f5005 	add	r5, pc, r5
  58c74c:	eafff7b2 	b	58a61c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x170c>
  58c750:	e51f3ecc 	ldr	r3, [pc, #-3788]	; 58b88c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x297c>
  58c754:	e08f3003 	add	r3, pc, r3
  58c758:	eafff898 	b	58a9c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ab0>
  58c75c:	e51f3ed4 	ldr	r3, [pc, #-3796]	; 58b890 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2980>
  58c760:	e08f3003 	add	r3, pc, r3
  58c764:	eafff99c 	b	58addc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ecc>
  58c768:	e51f8edc 	ldr	r8, [pc, #-3804]	; 58b894 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2984>
  58c76c:	e08f8008 	add	r8, pc, r8
  58c770:	eafffa86 	b	58b190 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2280>
  58c774:	e51f6ee4 	ldr	r6, [pc, #-3812]	; 58b898 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2988>
  58c778:	e08f6006 	add	r6, pc, r6
  58c77c:	eafffb69 	b	58b528 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2618>
  58c780:	e5993008 	ldr	r3, [r9, #8]
  58c784:	e3530000 	cmp	r3, #0	; 0x0
  58c788:	cafffe85 	bgt	58c1a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3294>
  58c78c:	eafff767 	b	58a530 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1620>
  58c790:	e5982008 	ldr	r2, [r8, #8]
  58c794:	e3520000 	cmp	r2, #0	; 0x0
  58c798:	cafff787 	bgt	58a5bc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x16ac>
  58c79c:	eafff79d 	b	58a618 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1708>
  58c7a0:	e59a3008 	ldr	r3, [sl, #8]
  58c7a4:	e3530000 	cmp	r3, #0	; 0x0
  58c7a8:	cafffec9 	bgt	58c2d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33c4>
  58c7ac:	eafff85c 	b	58a924 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1a14>
  58c7b0:	e5973008 	ldr	r3, [r7, #8]
  58c7b4:	e3530000 	cmp	r3, #0	; 0x0
  58c7b8:	cafffee7 	bgt	58c35c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x344c>
  58c7bc:	e51f3f28 	ldr	r3, [pc, #-3880]	; 58b89c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x298c>
  58c7c0:	e08f3003 	add	r3, pc, r3
  58c7c4:	eafff87d 	b	58a9c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ab0>
  58c7c8:	e5983008 	ldr	r3, [r8, #8]
  58c7cc:	e3530000 	cmp	r3, #0	; 0x0
  58c7d0:	cafff7ea 	bgt	58a780 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1870>
  58c7d4:	eafff801 	b	58a7e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x18d0>
  58c7d8:	e3520001 	cmp	r2, #1	; 0x1
  58c7dc:	e280500c 	add	r5, r0, #12	; 0xc
  58c7e0:	e288100c 	add	r1, r8, #12	; 0xc
  58c7e4:	0a0000d1 	beq	58cb30 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c20>
  58c7e8:	e1a00005 	mov	r0, r5
  58c7ec:	e58d300c 	str	r3, [sp, #12]
  58c7f0:	ebf791ef 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c7f4:	e5982000 	ldr	r2, [r8]
  58c7f8:	e59d300c 	ldr	r3, [sp, #12]
  58c7fc:	eafff77a 	b	58a5ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x16dc>
  58c800:	e3520001 	cmp	r2, #1	; 0x1
  58c804:	e280500c 	add	r5, r0, #12	; 0xc
  58c808:	e289100c 	add	r1, r9, #12	; 0xc
  58c80c:	0a0000c3 	beq	58cb20 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c10>
  58c810:	e1a00005 	mov	r0, r5
  58c814:	e58d300c 	str	r3, [sp, #12]
  58c818:	e58dc010 	str	ip, [sp, #16]
  58c81c:	ebf791e4 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c820:	e5992000 	ldr	r2, [r9]
  58c824:	e59dc010 	ldr	ip, [sp, #16]
  58c828:	e59d300c 	ldr	r3, [sp, #12]
  58c82c:	eafffe69 	b	58c1d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x32c8>
  58c830:	e59a2008 	ldr	r2, [sl, #8]
  58c834:	e3520000 	cmp	r2, #0	; 0x0
  58c838:	cafff8c2 	bgt	58ab48 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c38>
  58c83c:	eafff8d7 	b	58aba0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c90>
  58c840:	e59a2008 	ldr	r2, [sl, #8]
  58c844:	e3520000 	cmp	r2, #0	; 0x0
  58c848:	cafff925 	bgt	58ace4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1dd4>
  58c84c:	eafff93a 	b	58ad3c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e2c>
  58c850:	e5983008 	ldr	r3, [r8, #8]
  58c854:	e3530000 	cmp	r3, #0	; 0x0
  58c858:	cafffefb 	bgt	58c44c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x353c>
  58c85c:	e51f3fc4 	ldr	r3, [pc, #-4036]	; 58b8a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2990>
  58c860:	e08f3003 	add	r3, pc, r3
  58c864:	eafff95c 	b	58addc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1ecc>
  58c868:	e3520001 	cmp	r2, #1	; 0x1
  58c86c:	e280500c 	add	r5, r0, #12	; 0xc
  58c870:	e28a100c 	add	r1, sl, #12	; 0xc
  58c874:	0a0000b9 	beq	58cb60 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c50>
  58c878:	e1a00005 	mov	r0, r5
  58c87c:	e58d300c 	str	r3, [sp, #12]
  58c880:	e58dc010 	str	ip, [sp, #16]
  58c884:	ebf791ca 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c888:	e59a2000 	ldr	r2, [sl]
  58c88c:	e59dc010 	ldr	ip, [sp, #16]
  58c890:	e59d300c 	ldr	r3, [sp, #12]
  58c894:	eafffe9b 	b	58c308 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33f8>
  58c898:	e3520001 	cmp	r2, #1	; 0x1
  58c89c:	e280500c 	add	r5, r0, #12	; 0xc
  58c8a0:	e287100c 	add	r1, r7, #12	; 0xc
  58c8a4:	0a0000a5 	beq	58cb40 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c30>
  58c8a8:	e1a00005 	mov	r0, r5
  58c8ac:	e58d300c 	str	r3, [sp, #12]
  58c8b0:	ebf791bf 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c8b4:	e5972000 	ldr	r2, [r7]
  58c8b8:	e59d300c 	ldr	r3, [sp, #12]
  58c8bc:	eafffeb2 	b	58c38c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x347c>
  58c8c0:	e3520001 	cmp	r2, #1	; 0x1
  58c8c4:	e280600c 	add	r6, r0, #12	; 0xc
  58c8c8:	e288100c 	add	r1, r8, #12	; 0xc
  58c8cc:	0a00009f 	beq	58cb50 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c40>
  58c8d0:	e1a00006 	mov	r0, r6
  58c8d4:	e58d300c 	str	r3, [sp, #12]
  58c8d8:	ebf791b5 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c8dc:	e5982000 	ldr	r2, [r8]
  58c8e0:	e59d300c 	ldr	r3, [sp, #12]
  58c8e4:	eafff7b2 	b	58a7b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x18a4>
  58c8e8:	e5983008 	ldr	r3, [r8, #8]
  58c8ec:	e3530000 	cmp	r3, #0	; 0x0
  58c8f0:	caffff30 	bgt	58c5b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x36a8>
  58c8f4:	e59f8c4c 	ldr	r8, [pc, #3148]	; 58d548 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4638>
  58c8f8:	e08f8008 	add	r8, pc, r8
  58c8fc:	eafffa23 	b	58b190 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2280>
  58c900:	e59a3008 	ldr	r3, [sl, #8]
  58c904:	e3530000 	cmp	r3, #0	; 0x0
  58c908:	cafffe4f 	bgt	58c24c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x333c>
  58c90c:	eafffe65 	b	58c2a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3398>
  58c910:	e5993008 	ldr	r3, [r9, #8]
  58c914:	e3530000 	cmp	r3, #0	; 0x0
  58c918:	caffff0c 	bgt	58c550 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3640>
  58c91c:	eafff9f4 	b	58b0f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x21e4>
  58c920:	e5983008 	ldr	r3, [r8, #8]
  58c924:	e3530000 	cmp	r3, #0	; 0x0
  58c928:	d59d3038 	ldrle	r3, [sp, #56]
  58c92c:	cafffeed 	bgt	58c4e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x35d8>
  58c930:	eafff9c4 	b	58b048 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2138>
  58c934:	e3520001 	cmp	r2, #1	; 0x1
  58c938:	e280600c 	add	r6, r0, #12	; 0xc
  58c93c:	e28a100c 	add	r1, sl, #12	; 0xc
  58c940:	0a000092 	beq	58cb90 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c80>
  58c944:	e1a00006 	mov	r0, r6
  58c948:	e58d300c 	str	r3, [sp, #12]
  58c94c:	ebf79198 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c950:	e59a2000 	ldr	r2, [sl]
  58c954:	e59d300c 	ldr	r3, [sp, #12]
  58c958:	eafff885 	b	58ab74 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c64>
  58c95c:	e3520001 	cmp	r2, #1	; 0x1
  58c960:	e280500c 	add	r5, r0, #12	; 0xc
  58c964:	e28a100c 	add	r1, sl, #12	; 0xc
  58c968:	0a000080 	beq	58cb70 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c60>
  58c96c:	e1a00005 	mov	r0, r5
  58c970:	e58d300c 	str	r3, [sp, #12]
  58c974:	ebf7918e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c978:	e59a2000 	ldr	r2, [sl]
  58c97c:	e59d300c 	ldr	r3, [sp, #12]
  58c980:	eafff8e2 	b	58ad10 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e00>
  58c984:	e3520001 	cmp	r2, #1	; 0x1
  58c988:	e280500c 	add	r5, r0, #12	; 0xc
  58c98c:	e288100c 	add	r1, r8, #12	; 0xc
  58c990:	0a00007a 	beq	58cb80 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c70>
  58c994:	e1a00005 	mov	r0, r5
  58c998:	ebf79185 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58c99c:	e5982000 	ldr	r2, [r8]
  58c9a0:	eafffeb3 	b	58c474 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3564>
  58c9a4:	e5973008 	ldr	r3, [r7, #8]
  58c9a8:	e3530000 	cmp	r3, #0	; 0x0
  58c9ac:	d59d3030 	ldrle	r3, [sp, #48]
  58c9b0:	caffff1b 	bgt	58c624 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3714>
  58c9b4:	eafffa89 	b	58b3e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x24d0>
  58c9b8:	e5963008 	ldr	r3, [r6, #8]
  58c9bc:	e3530000 	cmp	r3, #0	; 0x0
  58c9c0:	caffff47 	bgt	58c6e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37d4>
  58c9c4:	e59f6b80 	ldr	r6, [pc, #2944]	; 58d54c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x463c>
  58c9c8:	e08f6006 	add	r6, pc, r6
  58c9cc:	eafffad5 	b	58b528 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x2618>
  58c9d0:	e5982008 	ldr	r2, [r8, #8]
  58c9d4:	e3520000 	cmp	r2, #0	; 0x0
  58c9d8:	cafffe7a 	bgt	58c3c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x34b8>
  58c9dc:	eafffe8e 	b	58c41c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x350c>
  58c9e0:	e59a2008 	ldr	r2, [sl, #8]
  58c9e4:	e3520000 	cmp	r2, #0	; 0x0
  58c9e8:	caffff25 	bgt	58c684 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3774>
  58c9ec:	eafffaa6 	b	58b48c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x257c>
  58c9f0:	e3520001 	cmp	r2, #1	; 0x1
  58c9f4:	e280500c 	add	r5, r0, #12	; 0xc
  58c9f8:	e289100c 	add	r1, r9, #12	; 0xc
  58c9fc:	0a00006f 	beq	58cbc0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3cb0>
  58ca00:	e1a00005 	mov	r0, r5
  58ca04:	e58d300c 	str	r3, [sp, #12]
  58ca08:	e58dc010 	str	ip, [sp, #16]
  58ca0c:	ebf79168 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58ca10:	e5992000 	ldr	r2, [r9]
  58ca14:	e59dc010 	ldr	ip, [sp, #16]
  58ca18:	e59d300c 	ldr	r3, [sp, #12]
  58ca1c:	eafffed8 	b	58c584 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3674>
  58ca20:	e3520001 	cmp	r2, #1	; 0x1
  58ca24:	e280500c 	add	r5, r0, #12	; 0xc
  58ca28:	e288100c 	add	r1, r8, #12	; 0xc
  58ca2c:	0a00005f 	beq	58cbb0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3ca0>
  58ca30:	e1a00005 	mov	r0, r5
  58ca34:	e58d300c 	str	r3, [sp, #12]
  58ca38:	ebf7915d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58ca3c:	e5982000 	ldr	r2, [r8]
  58ca40:	e59d300c 	ldr	r3, [sp, #12]
  58ca44:	eafffeb3 	b	58c518 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3608>
  58ca48:	e3520001 	cmp	r2, #1	; 0x1
  58ca4c:	e280500c 	add	r5, r0, #12	; 0xc
  58ca50:	e288100c 	add	r1, r8, #12	; 0xc
  58ca54:	0a000051 	beq	58cba0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3c90>
  58ca58:	e1a00005 	mov	r0, r5
  58ca5c:	e58d300c 	str	r3, [sp, #12]
  58ca60:	ebf79153 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58ca64:	e5982000 	ldr	r2, [r8]
  58ca68:	e59d300c 	ldr	r3, [sp, #12]
  58ca6c:	eafffedd 	b	58c5e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x36d8>
  58ca70:	e3520001 	cmp	r2, #1	; 0x1
  58ca74:	e280500c 	add	r5, r0, #12	; 0xc
  58ca78:	e28a100c 	add	r1, sl, #12	; 0xc
  58ca7c:	0a000053 	beq	58cbd0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3cc0>
  58ca80:	e1a00005 	mov	r0, r5
  58ca84:	e58d300c 	str	r3, [sp, #12]
  58ca88:	ebf79149 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58ca8c:	e59a2000 	ldr	r2, [sl]
  58ca90:	e59d300c 	ldr	r3, [sp, #12]
  58ca94:	eafffdf9 	b	58c280 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3370>
  58ca98:	e3520001 	cmp	r2, #1	; 0x1
  58ca9c:	e280500c 	add	r5, r0, #12	; 0xc
  58caa0:	e286100c 	add	r1, r6, #12	; 0xc
  58caa4:	0a000051 	beq	58cbf0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3ce0>
  58caa8:	e1a00005 	mov	r0, r5
  58caac:	ebf79140 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58cab0:	e5962000 	ldr	r2, [r6]
  58cab4:	eaffff14 	b	58c70c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37fc>
  58cab8:	e3520001 	cmp	r2, #1	; 0x1
  58cabc:	e280500c 	add	r5, r0, #12	; 0xc
  58cac0:	e288100c 	add	r1, r8, #12	; 0xc
  58cac4:	0a000045 	beq	58cbe0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3cd0>
  58cac8:	e1a00005 	mov	r0, r5
  58cacc:	ebf79138 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58cad0:	e5982000 	ldr	r2, [r8]
  58cad4:	eafffe46 	b	58c3f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x34e4>
  58cad8:	e3520001 	cmp	r2, #1	; 0x1
  58cadc:	e280500c 	add	r5, r0, #12	; 0xc
  58cae0:	e287100c 	add	r1, r7, #12	; 0xc
  58cae4:	0a000045 	beq	58cc00 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3cf0>
  58cae8:	e1a00005 	mov	r0, r5
  58caec:	ebf79130 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58caf0:	e5972000 	ldr	r2, [r7]
  58caf4:	eafffed4 	b	58c64c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x373c>
  58caf8:	e3520001 	cmp	r2, #1	; 0x1
  58cafc:	e280500c 	add	r5, r0, #12	; 0xc
  58cb00:	e28a100c 	add	r1, sl, #12	; 0xc
  58cb04:	0a000041 	beq	58cc10 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3d00>
  58cb08:	e1a00005 	mov	r0, r5
  58cb0c:	e58d300c 	str	r3, [sp, #12]
  58cb10:	ebf79127 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58cb14:	e59a2000 	ldr	r2, [sl]
  58cb18:	e59d300c 	ldr	r3, [sp, #12]
  58cb1c:	eafffee3 	b	58c6b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37a0>
  58cb20:	e5d9200c 	ldrb	r2, [r9, #12]
  58cb24:	e5c0200c 	strb	r2, [r0, #12]
  58cb28:	e5992000 	ldr	r2, [r9]
  58cb2c:	eafffda9 	b	58c1d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x32c8>
  58cb30:	e5d8200c 	ldrb	r2, [r8, #12]
  58cb34:	e5c0200c 	strb	r2, [r0, #12]
  58cb38:	e5982000 	ldr	r2, [r8]
  58cb3c:	eafff6aa 	b	58a5ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x16dc>
  58cb40:	e5d7200c 	ldrb	r2, [r7, #12]
  58cb44:	e5c0200c 	strb	r2, [r0, #12]
  58cb48:	e5972000 	ldr	r2, [r7]
  58cb4c:	eafffe0e 	b	58c38c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x347c>
  58cb50:	e5d8200c 	ldrb	r2, [r8, #12]
  58cb54:	e5c0200c 	strb	r2, [r0, #12]
  58cb58:	e5982000 	ldr	r2, [r8]
  58cb5c:	eafff714 	b	58a7b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x18a4>
  58cb60:	e5da200c 	ldrb	r2, [sl, #12]
  58cb64:	e5c0200c 	strb	r2, [r0, #12]
  58cb68:	e59a2000 	ldr	r2, [sl]
  58cb6c:	eafffde5 	b	58c308 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x33f8>
  58cb70:	e5da200c 	ldrb	r2, [sl, #12]
  58cb74:	e5c0200c 	strb	r2, [r0, #12]
  58cb78:	e59a2000 	ldr	r2, [sl]
  58cb7c:	eafff863 	b	58ad10 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1e00>
  58cb80:	e5d8300c 	ldrb	r3, [r8, #12]
  58cb84:	e5c0300c 	strb	r3, [r0, #12]
  58cb88:	e5982000 	ldr	r2, [r8]
  58cb8c:	eafffe38 	b	58c474 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3564>
  58cb90:	e5da200c 	ldrb	r2, [sl, #12]
  58cb94:	e5c0200c 	strb	r2, [r0, #12]
  58cb98:	e59a2000 	ldr	r2, [sl]
  58cb9c:	eafff7f4 	b	58ab74 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x1c64>
  58cba0:	e5d8200c 	ldrb	r2, [r8, #12]
  58cba4:	e5c0200c 	strb	r2, [r0, #12]
  58cba8:	e5982000 	ldr	r2, [r8]
  58cbac:	eafffe8d 	b	58c5e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x36d8>
  58cbb0:	e5d8200c 	ldrb	r2, [r8, #12]
  58cbb4:	e5c0200c 	strb	r2, [r0, #12]
  58cbb8:	e5982000 	ldr	r2, [r8]
  58cbbc:	eafffe55 	b	58c518 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3608>
  58cbc0:	e5d9200c 	ldrb	r2, [r9, #12]
  58cbc4:	e5c0200c 	strb	r2, [r0, #12]
  58cbc8:	e5992000 	ldr	r2, [r9]
  58cbcc:	eafffe6c 	b	58c584 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3674>
  58cbd0:	e5da200c 	ldrb	r2, [sl, #12]
  58cbd4:	e5c0200c 	strb	r2, [r0, #12]
  58cbd8:	e59a2000 	ldr	r2, [sl]
  58cbdc:	eafffda7 	b	58c280 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3370>
  58cbe0:	e5d8300c 	ldrb	r3, [r8, #12]
  58cbe4:	e5c0300c 	strb	r3, [r0, #12]
  58cbe8:	e5982000 	ldr	r2, [r8]
  58cbec:	eafffe00 	b	58c3f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x34e4>
  58cbf0:	e5d6300c 	ldrb	r3, [r6, #12]
  58cbf4:	e5c0300c 	strb	r3, [r0, #12]
  58cbf8:	e5962000 	ldr	r2, [r6]
  58cbfc:	eafffec2 	b	58c70c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37fc>
  58cc00:	e5d7300c 	ldrb	r3, [r7, #12]
  58cc04:	e5c0300c 	strb	r3, [r0, #12]
  58cc08:	e5972000 	ldr	r2, [r7]
  58cc0c:	eafffe8e 	b	58c64c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x373c>
  58cc10:	e5da200c 	ldrb	r2, [sl, #12]
  58cc14:	e5c0200c 	strb	r2, [r0, #12]
  58cc18:	e59a2000 	ldr	r2, [sl]
  58cc1c:	eafffea3 	b	58c6b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x37a0>
  58cc20:	e59f1928 	ldr	r1, [pc, #2344]	; 58d550 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4640>
  58cc24:	e1a00005 	mov	r0, r5
  58cc28:	e59d2034 	ldr	r2, [sp, #52]
  58cc2c:	e08f1001 	add	r1, pc, r1
  58cc30:	ebf7fb24 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cc34:	e5950064 	ldr	r0, [r5, #100]
  58cc38:	ebff7831 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58cc3c:	e3500000 	cmp	r0, #0	; 0x0
  58cc40:	0afff454 	beq	589d98 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xe88>
  58cc44:	e59f1908 	ldr	r1, [pc, #2312]	; 58d554 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4644>
  58cc48:	e1a00005 	mov	r0, r5
  58cc4c:	e59d2034 	ldr	r2, [sp, #52]
  58cc50:	e08f1001 	add	r1, pc, r1
  58cc54:	ebf7fb1b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cc58:	eafff44e 	b	589d98 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xe88>
  58cc5c:	e5950064 	ldr	r0, [r5, #100]
  58cc60:	ebf8fb6d 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  58cc64:	e3500000 	cmp	r0, #0	; 0x0
  58cc68:	0a000024 	beq	58cd00 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3df0>
  58cc6c:	e59f18e4 	ldr	r1, [pc, #2276]	; 58d558 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4648>
  58cc70:	e1a00005 	mov	r0, r5
  58cc74:	e59d2034 	ldr	r2, [sp, #52]
  58cc78:	e08f1001 	add	r1, pc, r1
  58cc7c:	ebf7fb11 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cc80:	eafff1b6 	b	589360 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x450>
  58cc84:	e59f18d0 	ldr	r1, [pc, #2256]	; 58d55c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x464c>
  58cc88:	e1a00005 	mov	r0, r5
  58cc8c:	e59d2034 	ldr	r2, [sp, #52]
  58cc90:	e08f1001 	add	r1, pc, r1
  58cc94:	ebf7fb0b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cc98:	e59f18c0 	ldr	r1, [pc, #2240]	; 58d560 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4650>
  58cc9c:	e1a00005 	mov	r0, r5
  58cca0:	e59d2034 	ldr	r2, [sp, #52]
  58cca4:	e08f1001 	add	r1, pc, r1
  58cca8:	ebf7fb06 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58ccac:	e59f18b0 	ldr	r1, [pc, #2224]	; 58d564 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4654>
  58ccb0:	e1a00005 	mov	r0, r5
  58ccb4:	e59d2034 	ldr	r2, [sp, #52]
  58ccb8:	e08f1001 	add	r1, pc, r1
  58ccbc:	ebf7fb01 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58ccc0:	eafff18b 	b	5892f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3e4>
  58ccc4:	e28d7f4b 	add	r7, sp, #300	; 0x12c
  58ccc8:	e5951064 	ldr	r1, [r5, #100]
  58cccc:	e1a00007 	mov	r0, r7
  58ccd0:	e28d4f5b 	add	r4, sp, #364	; 0x16c
  58ccd4:	ebf903d1 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  58ccd8:	e59f1888 	ldr	r1, [pc, #2184]	; 58d568 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4658>
  58ccdc:	e1a02008 	mov	r2, r8
  58cce0:	e59d312c 	ldr	r3, [sp, #300]
  58cce4:	e1a00004 	mov	r0, r4
  58cce8:	e08f1001 	add	r1, pc, r1
  58ccec:	e58d6000 	str	r6, [sp]
  58ccf0:	ebf79145 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58ccf4:	e1a00007 	mov	r0, r7
  58ccf8:	ebfb16a3 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  58ccfc:	eafff0b8 	b	588fe4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xd4>
  58cd00:	e59f1864 	ldr	r1, [pc, #2148]	; 58d56c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x465c>
  58cd04:	e1a00005 	mov	r0, r5
  58cd08:	e59d2034 	ldr	r2, [sp, #52]
  58cd0c:	e08f1001 	add	r1, pc, r1
  58cd10:	ebf7faec 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cd14:	eafff191 	b	589360 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x450>
  58cd18:	e59f1850 	ldr	r1, [pc, #2128]	; 58d570 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4660>
  58cd1c:	e1a00005 	mov	r0, r5
  58cd20:	e59f484c 	ldr	r4, [pc, #2124]	; 58d574 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4664>
  58cd24:	e08f1001 	add	r1, pc, r1
  58cd28:	ebff4d35 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58cd2c:	e59f3844 	ldr	r3, [pc, #2116]	; 58d578 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4668>
  58cd30:	e59de03c 	ldr	lr, [sp, #60]
  58cd34:	e08f4004 	add	r4, pc, r4
  58cd38:	e1a00005 	mov	r0, r5
  58cd3c:	e1a01004 	mov	r1, r4
  58cd40:	e79e2003 	ldr	r2, [lr, r3]
  58cd44:	ebf7faac 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58cd48:	e59f282c 	ldr	r2, [pc, #2092]	; 58d57c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x466c>
  58cd4c:	e59f382c 	ldr	r3, [pc, #2092]	; 58d580 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4670>
  58cd50:	e1a01004 	mov	r1, r4
  58cd54:	e08f2002 	add	r2, pc, r2
  58cd58:	e1a00005 	mov	r0, r5
  58cd5c:	e08f3003 	add	r3, pc, r3
  58cd60:	ebf7fb71 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58cd64:	e595303c 	ldr	r3, [r5, #60]
  58cd68:	e593301c 	ldr	r3, [r3, #28]
  58cd6c:	e585303c 	str	r3, [r5, #60]
  58cd70:	eafffcd9 	b	58c0dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x31cc>
  58cd74:	e59f4808 	ldr	r4, [pc, #2056]	; 58d584 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4674>
  58cd78:	e1a00005 	mov	r0, r5
  58cd7c:	e2852f62 	add	r2, r5, #392	; 0x188
  58cd80:	e59fa800 	ldr	sl, [pc, #2048]	; 58d588 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4678>
  58cd84:	e08f4004 	add	r4, pc, r4
  58cd88:	e59f97fc 	ldr	r9, [pc, #2044]	; 58d58c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x467c>
  58cd8c:	e1a01004 	mov	r1, r4
  58cd90:	e08fa00a 	add	sl, pc, sl
  58cd94:	ebff4ccb 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58cd98:	e1a03006 	mov	r3, r6
  58cd9c:	e1a00005 	mov	r0, r5
  58cda0:	e1a01004 	mov	r1, r4
  58cda4:	e1a02008 	mov	r2, r8
  58cda8:	e28d4f6b 	add	r4, sp, #428	; 0x1ac
  58cdac:	ebf7fb5e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58cdb0:	e5952064 	ldr	r2, [r5, #100]
  58cdb4:	e1a00005 	mov	r0, r5
  58cdb8:	e1a0100a 	mov	r1, sl
  58cdbc:	e2822c06 	add	r2, r2, #1536	; 0x600
  58cdc0:	e08f9009 	add	r9, pc, r9
  58cdc4:	e282200c 	add	r2, r2, #12	; 0xc
  58cdc8:	ebff4cbe 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58cdcc:	e1a03006 	mov	r3, r6
  58cdd0:	e1a00005 	mov	r0, r5
  58cdd4:	e1a0100a 	mov	r1, sl
  58cdd8:	e1a02008 	mov	r2, r8
  58cddc:	ebf7fb52 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58cde0:	e59f17a8 	ldr	r1, [pc, #1960]	; 58d590 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4680>
  58cde4:	e3a02005 	mov	r2, #5	; 0x5
  58cde8:	e1a00004 	mov	r0, r4
  58cdec:	e08f1001 	add	r1, pc, r1
  58cdf0:	ebf79105 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58cdf4:	e1a00005 	mov	r0, r5
  58cdf8:	e1a01009 	mov	r1, r9
  58cdfc:	e2852e19 	add	r2, r5, #400	; 0x190
  58ce00:	ebff4cb0 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58ce04:	e1a00005 	mov	r0, r5
  58ce08:	e1a01009 	mov	r1, r9
  58ce0c:	e1a02004 	mov	r2, r4
  58ce10:	e1a03006 	mov	r3, r6
  58ce14:	ebf7fb44 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58ce18:	eafff0bf 	b	58911c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x20c>
  58ce1c:	e1a02005 	mov	r2, r5
  58ce20:	e59f176c 	ldr	r1, [pc, #1900]	; 58d594 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4684>
  58ce24:	e1a00005 	mov	r0, r5
  58ce28:	e3e03000 	mvn	r3, #0	; 0x0
  58ce2c:	e08f1001 	add	r1, pc, r1
  58ce30:	e5a231c4 	str	r3, [r2, #452]!
  58ce34:	e28d305c 	add	r3, sp, #92	; 0x5c
  58ce38:	e58d3020 	str	r3, [sp, #32]
  58ce3c:	ebff4ca1 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58ce40:	e59d0020 	ldr	r0, [sp, #32]
  58ce44:	eb00305d 	bl	598fc0 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd4c>
  58ce48:	e59f6748 	ldr	r6, [pc, #1864]	; 58d598 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4688>
  58ce4c:	e59dc03c 	ldr	ip, [sp, #60]
  58ce50:	e79c3006 	ldr	r3, [ip, r6]
  58ce54:	e893000c 	ldm	r3, {r2, r3}
  58ce58:	e0623003 	rsb	r3, r2, r3
  58ce5c:	e1b03123 	lsrs	r3, r3, #2
  58ce60:	0a000023 	beq	58cef4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3fe4>
  58ce64:	e59f3730 	ldr	r3, [pc, #1840]	; 58d59c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x468c>
  58ce68:	e3a0a000 	mov	sl, #0	; 0x0
  58ce6c:	e59f972c 	ldr	r9, [pc, #1836]	; 58d5a0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4690>
  58ce70:	e1a0800a 	mov	r8, sl
  58ce74:	e59de020 	ldr	lr, [sp, #32]
  58ce78:	e08f3003 	add	r3, pc, r3
  58ce7c:	e58d7014 	str	r7, [sp, #20]
  58ce80:	e08f9009 	add	r9, pc, r9
  58ce84:	e58d4024 	str	r4, [sp, #36]
  58ce88:	e28eb008 	add	fp, lr, #8	; 0x8
  58ce8c:	e1a0400c 	mov	r4, ip
  58ce90:	e1a07003 	mov	r7, r3
  58ce94:	e1a01008 	mov	r1, r8
  58ce98:	e1a0000b 	mov	r0, fp
  58ce9c:	eb1b6310 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  58cea0:	e1a01009 	mov	r1, r9
  58cea4:	eb1b66ef 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  58cea8:	e7943006 	ldr	r3, [r4, r6]
  58ceac:	e5933000 	ldr	r3, [r3]
  58ceb0:	e793310a 	ldr	r3, [r3, sl, lsl #2]
  58ceb4:	e5931030 	ldr	r1, [r3, #48]
  58ceb8:	eb1b66ea 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  58cebc:	e1a01007 	mov	r1, r7
  58cec0:	eb1b66e8 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  58cec4:	e59531c4 	ldr	r3, [r5, #452]
  58cec8:	e3730001 	cmn	r3, #1	; 0x1
  58cecc:	e7943006 	ldr	r3, [r4, r6]
  58ced0:	058581c4 	streq	r8, [r5, #452]
  58ced4:	e2888001 	add	r8, r8, #1	; 0x1
  58ced8:	e1a0a008 	mov	sl, r8
  58cedc:	e893000c 	ldm	r3, {r2, r3}
  58cee0:	e0623003 	rsb	r3, r2, r3
  58cee4:	e1580143 	cmp	r8, r3, asr #2
  58cee8:	3affffe9 	bcc	58ce94 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3f84>
  58ceec:	e59d7014 	ldr	r7, [sp, #20]
  58cef0:	e59d4024 	ldr	r4, [sp, #36]
  58cef4:	e59d2020 	ldr	r2, [sp, #32]
  58cef8:	e28d0f4a 	add	r0, sp, #296	; 0x128
  58cefc:	e282100c 	add	r1, r2, #12	; 0xc
  58cf00:	eb1b7884 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  58cf04:	e59f1698 	ldr	r1, [pc, #1688]	; 58d5a4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4694>
  58cf08:	e59f3698 	ldr	r3, [pc, #1688]	; 58d5a8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4698>
  58cf0c:	e1a00005 	mov	r0, r5
  58cf10:	e59d2128 	ldr	r2, [sp, #296]
  58cf14:	e08f1001 	add	r1, pc, r1
  58cf18:	e08f3003 	add	r3, pc, r3
  58cf1c:	ebf7fb02 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58cf20:	e59d0128 	ldr	r0, [sp, #296]
  58cf24:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  58cf28:	e240000c 	sub	r0, r0, #12	; 0xc
  58cf2c:	eb1b8411 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  58cf30:	e59f1674 	ldr	r1, [pc, #1652]	; 58d5ac <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x469c>
  58cf34:	e1a00005 	mov	r0, r5
  58cf38:	e59d2034 	ldr	r2, [sp, #52]
  58cf3c:	e08f1001 	add	r1, pc, r1
  58cf40:	ebf7fa60 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cf44:	e59d0020 	ldr	r0, [sp, #32]
  58cf48:	eb1b7244 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  58cf4c:	eafff110 	b	589394 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x484>
  58cf50:	e59f1658 	ldr	r1, [pc, #1624]	; 58d5b0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46a0>
  58cf54:	e1a00005 	mov	r0, r5
  58cf58:	e59d2034 	ldr	r2, [sp, #52]
  58cf5c:	e08f1001 	add	r1, pc, r1
  58cf60:	ebf7fa58 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cf64:	e59f1648 	ldr	r1, [pc, #1608]	; 58d5b4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46a4>
  58cf68:	e1a00005 	mov	r0, r5
  58cf6c:	e59d2034 	ldr	r2, [sp, #52]
  58cf70:	e08f1001 	add	r1, pc, r1
  58cf74:	ebf7fa53 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cf78:	eafff0e6 	b	589318 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x408>
  58cf7c:	e59f1634 	ldr	r1, [pc, #1588]	; 58d5b8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46a8>
  58cf80:	e1a00005 	mov	r0, r5
  58cf84:	e59d2034 	ldr	r2, [sp, #52]
  58cf88:	e08f1001 	add	r1, pc, r1
  58cf8c:	ebf7fa4d 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cf90:	e59f1624 	ldr	r1, [pc, #1572]	; 58d5bc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46ac>
  58cf94:	e1a00005 	mov	r0, r5
  58cf98:	e59d2034 	ldr	r2, [sp, #52]
  58cf9c:	e08f1001 	add	r1, pc, r1
  58cfa0:	ebf7fa48 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cfa4:	eafff478 	b	58a18c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x127c>
  58cfa8:	e59f1610 	ldr	r1, [pc, #1552]	; 58d5c0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46b0>
  58cfac:	e1a00005 	mov	r0, r5
  58cfb0:	e59d2034 	ldr	r2, [sp, #52]
  58cfb4:	e08f1001 	add	r1, pc, r1
  58cfb8:	ebf7fa42 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cfbc:	eafff368 	b	589d64 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xe54>
  58cfc0:	e59f15fc 	ldr	r1, [pc, #1532]	; 58d5c4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46b4>
  58cfc4:	e1a00005 	mov	r0, r5
  58cfc8:	e59d2034 	ldr	r2, [sp, #52]
  58cfcc:	e08f1001 	add	r1, pc, r1
  58cfd0:	e59f65f0 	ldr	r6, [pc, #1520]	; 58d5c8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46b8>
  58cfd4:	ebf7fa3b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cfd8:	e59f15ec 	ldr	r1, [pc, #1516]	; 58d5cc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46bc>
  58cfdc:	e1a00005 	mov	r0, r5
  58cfe0:	e59d2034 	ldr	r2, [sp, #52]
  58cfe4:	e08f1001 	add	r1, pc, r1
  58cfe8:	e59f85e0 	ldr	r8, [pc, #1504]	; 58d5d0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46c0>
  58cfec:	ebf7fa35 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58cff0:	e59dc03c 	ldr	ip, [sp, #60]
  58cff4:	e59f35d8 	ldr	r3, [pc, #1496]	; 58d5d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46c4>
  58cff8:	e08f6006 	add	r6, pc, r6
  58cffc:	e59fa5d4 	ldr	sl, [pc, #1492]	; 58d5d8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46c8>
  58d000:	e08f8008 	add	r8, pc, r8
  58d004:	e1a00005 	mov	r0, r5
  58d008:	e1a01006 	mov	r1, r6
  58d00c:	e79c2003 	ldr	r2, [ip, r3]
  58d010:	e08fa00a 	add	sl, pc, sl
  58d014:	ebff4c2b 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58d018:	e1a01006 	mov	r1, r6
  58d01c:	e1a00005 	mov	r0, r5
  58d020:	e1a02008 	mov	r2, r8
  58d024:	e1a0300a 	mov	r3, sl
  58d028:	e59f65ac 	ldr	r6, [pc, #1452]	; 58d5dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46cc>
  58d02c:	ebf7fabe 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58d030:	e59f35a8 	ldr	r3, [pc, #1448]	; 58d5e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46d0>
  58d034:	e59de03c 	ldr	lr, [sp, #60]
  58d038:	e08f6006 	add	r6, pc, r6
  58d03c:	e1a00005 	mov	r0, r5
  58d040:	e1a01006 	mov	r1, r6
  58d044:	e79e2003 	ldr	r2, [lr, r3]
  58d048:	ebff4c1e 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58d04c:	e1a00005 	mov	r0, r5
  58d050:	e1a01006 	mov	r1, r6
  58d054:	e1a02008 	mov	r2, r8
  58d058:	e1a0300a 	mov	r3, sl
  58d05c:	ebf7fab2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58d060:	eafff279 	b	589a4c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xb3c>
  58d064:	e5952064 	ldr	r2, [r5, #100]
  58d068:	e1a00005 	mov	r0, r5
  58d06c:	e59f6570 	ldr	r6, [pc, #1392]	; 58d5e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46d4>
  58d070:	e2822ea3 	add	r2, r2, #2608	; 0xa30
  58d074:	e59f956c 	ldr	r9, [pc, #1388]	; 58d5e8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46d8>
  58d078:	e08f6006 	add	r6, pc, r6
  58d07c:	e282200c 	add	r2, r2, #12	; 0xc
  58d080:	e1a01006 	mov	r1, r6
  58d084:	e08f9009 	add	r9, pc, r9
  58d088:	ebf7f9db 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58d08c:	e1a03008 	mov	r3, r8
  58d090:	e1a00005 	mov	r0, r5
  58d094:	e1a01006 	mov	r1, r6
  58d098:	e1a0200a 	mov	r2, sl
  58d09c:	ebf7faa2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58d0a0:	e5952064 	ldr	r2, [r5, #100]
  58d0a4:	e1a00005 	mov	r0, r5
  58d0a8:	e1a01009 	mov	r1, r9
  58d0ac:	e2822d29 	add	r2, r2, #2624	; 0xa40
  58d0b0:	ebf7f9d1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58d0b4:	e1a00005 	mov	r0, r5
  58d0b8:	e1a01009 	mov	r1, r9
  58d0bc:	e1a0200a 	mov	r2, sl
  58d0c0:	e1a03008 	mov	r3, r8
  58d0c4:	ebf7fa98 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58d0c8:	eafff25b 	b	589a3c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xb2c>
  58d0cc:	e59d1028 	ldr	r1, [sp, #40]
  58d0d0:	e1a00005 	mov	r0, r5
  58d0d4:	e281200c 	add	r2, r1, #12	; 0xc
  58d0d8:	e59f150c 	ldr	r1, [pc, #1292]	; 58d5ec <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46dc>
  58d0dc:	e08f1001 	add	r1, pc, r1
  58d0e0:	ebf7fa2b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58d0e4:	eafff224 	b	58997c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0xa6c>
  58d0e8:	e59dc03c 	ldr	ip, [sp, #60]
  58d0ec:	e1a00005 	mov	r0, r5
  58d0f0:	e59f34f8 	ldr	r3, [pc, #1272]	; 58d5f0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46e0>
  58d0f4:	e59fe4f8 	ldr	lr, [pc, #1272]	; 58d5f4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46e4>
  58d0f8:	e59f14f8 	ldr	r1, [pc, #1272]	; 58d5f8 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46e8>
  58d0fc:	e79c2003 	ldr	r2, [ip, r3]
  58d100:	e08f1001 	add	r1, pc, r1
  58d104:	e58de048 	str	lr, [sp, #72]
  58d108:	ebf7fa21 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58d10c:	e59de03c 	ldr	lr, [sp, #60]
  58d110:	e59f34e4 	ldr	r3, [pc, #1252]	; 58d5fc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46ec>
  58d114:	e1a00005 	mov	r0, r5
  58d118:	e59f14e0 	ldr	r1, [pc, #1248]	; 58d600 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46f0>
  58d11c:	e59f64e0 	ldr	r6, [pc, #1248]	; 58d604 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46f4>
  58d120:	e79e2003 	ldr	r2, [lr, r3]
  58d124:	e08f1001 	add	r1, pc, r1
  58d128:	ebf7fa19 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58d12c:	e59f34d4 	ldr	r3, [pc, #1236]	; 58d608 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46f8>
  58d130:	e59d103c 	ldr	r1, [sp, #60]
  58d134:	e1a00005 	mov	r0, r5
  58d138:	e08f6006 	add	r6, pc, r6
  58d13c:	e59fa4c8 	ldr	sl, [pc, #1224]	; 58d60c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x46fc>
  58d140:	e7912003 	ldr	r2, [r1, r3]
  58d144:	e08fa00a 	add	sl, pc, sl
  58d148:	e59f14c0 	ldr	r1, [pc, #1216]	; 58d610 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4700>
  58d14c:	e08f1001 	add	r1, pc, r1
  58d150:	ebf7fa0f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58d154:	ebfb4f50 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  58d158:	e59dc03c 	ldr	ip, [sp, #60]
  58d15c:	e59d2048 	ldr	r2, [sp, #72]
  58d160:	e79c3002 	ldr	r3, [ip, r2]
  58d164:	e1a09000 	mov	r9, r0
  58d168:	e5930000 	ldr	r0, [r3]
  58d16c:	ebfca956 	bl	4b76cc <_ZN6Player13getReputationEv>
  58d170:	e1a01000 	mov	r1, r0
  58d174:	e1a00009 	mov	r0, r9
  58d178:	ebfb578b 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  58d17c:	e1a02005 	mov	r2, r5
  58d180:	e1a01006 	mov	r1, r6
  58d184:	e5a201c0 	str	r0, [r2, #448]!
  58d188:	e1a00005 	mov	r0, r5
  58d18c:	ebff4bcd 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58d190:	e59f247c 	ldr	r2, [pc, #1148]	; 58d614 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4704>
  58d194:	e1a03008 	mov	r3, r8
  58d198:	e1a01006 	mov	r1, r6
  58d19c:	e08f2002 	add	r2, pc, r2
  58d1a0:	e1a00005 	mov	r0, r5
  58d1a4:	ebf7fa60 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58d1a8:	e59f1468 	ldr	r1, [pc, #1128]	; 58d618 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4708>
  58d1ac:	e1a00005 	mov	r0, r5
  58d1b0:	e59d2034 	ldr	r2, [sp, #52]
  58d1b4:	e08f1001 	add	r1, pc, r1
  58d1b8:	ebf7f9c2 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58d1bc:	e59f1458 	ldr	r1, [pc, #1112]	; 58d61c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x470c>
  58d1c0:	e1a00005 	mov	r0, r5
  58d1c4:	e59d2034 	ldr	r2, [sp, #52]
  58d1c8:	e08f1001 	add	r1, pc, r1
  58d1cc:	ebf7f9bd 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58d1d0:	e59f1448 	ldr	r1, [pc, #1096]	; 58d620 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4710>
  58d1d4:	e59d2034 	ldr	r2, [sp, #52]
  58d1d8:	e1a00005 	mov	r0, r5
  58d1dc:	e08f1001 	add	r1, pc, r1
  58d1e0:	ebf7f9b8 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58d1e4:	e1a00005 	mov	r0, r5
  58d1e8:	e1a0100a 	mov	r1, sl
  58d1ec:	ebff4c04 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58d1f0:	e1a02005 	mov	r2, r5
  58d1f4:	e3a0300f 	mov	r3, #15	; 0xf
  58d1f8:	e1a0100a 	mov	r1, sl
  58d1fc:	e5a231c8 	str	r3, [r2, #456]!
  58d200:	e1a00005 	mov	r0, r5
  58d204:	ebff4baf 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58d208:	e59f1414 	ldr	r1, [pc, #1044]	; 58d624 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4714>
  58d20c:	e1a00005 	mov	r0, r5
  58d210:	e59d2034 	ldr	r2, [sp, #52]
  58d214:	e08f1001 	add	r1, pc, r1
  58d218:	ebf7f9aa 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58d21c:	e59f1404 	ldr	r1, [pc, #1028]	; 58d628 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4718>
  58d220:	e1a00005 	mov	r0, r5
  58d224:	e59d2034 	ldr	r2, [sp, #52]
  58d228:	e08f1001 	add	r1, pc, r1
  58d22c:	ebf7f9a5 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58d230:	e595303c 	ldr	r3, [r5, #60]
  58d234:	e593301c 	ldr	r3, [r3, #28]
  58d238:	e585303c 	str	r3, [r5, #60]
  58d23c:	eafff1a8 	b	5898e4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x9d4>
  58d240:	e59f13e4 	ldr	r1, [pc, #996]	; 58d62c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x471c>
  58d244:	e1a00005 	mov	r0, r5
  58d248:	e28d2e12 	add	r2, sp, #288	; 0x120
  58d24c:	e58d2018 	str	r2, [sp, #24]
  58d250:	e08f1001 	add	r1, pc, r1
  58d254:	e2857058 	add	r7, r5, #88	; 0x58
  58d258:	ebff4be9 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58d25c:	e5950064 	ldr	r0, [r5, #100]
  58d260:	ebff5947 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  58d264:	e3a04000 	mov	r4, #0	; 0x0
  58d268:	e59fb3c0 	ldr	fp, [pc, #960]	; 58d630 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4720>
  58d26c:	e08fb00b 	add	fp, pc, fp
  58d270:	e1a06000 	mov	r6, r0
  58d274:	eb08fe27 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  58d278:	e59dc03c 	ldr	ip, [sp, #60]
  58d27c:	e28d2d07 	add	r2, sp, #448	; 0x1c0
  58d280:	e59f33ac 	ldr	r3, [pc, #940]	; 58d634 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4724>
  58d284:	e79c3003 	ldr	r3, [ip, r3]
  58d288:	e283300c 	add	r3, r3, #12	; 0xc
  58d28c:	e52230a8 	str	r3, [r2, #-168]!
  58d290:	e1a01000 	mov	r1, r0
  58d294:	e1a00007 	mov	r0, r7
  58d298:	eb002329 	bl	595f44 <_ZNSt6vectorIN12CharacterTab10ModuleInfoE13GameAllocatorIS1_EE6resizeEjS1_>
  58d29c:	e59d0118 	ldr	r0, [sp, #280]
  58d2a0:	e28d1d05 	add	r1, sp, #320	; 0x140
  58d2a4:	e240000c 	sub	r0, r0, #12	; 0xc
  58d2a8:	ebf9df6c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58d2ac:	e59f3384 	ldr	r3, [pc, #900]	; 58d638 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4728>
  58d2b0:	e1a00006 	mov	r0, r6
  58d2b4:	e58d5014 	str	r5, [sp, #20]
  58d2b8:	e08f9003 	add	r9, pc, r3
  58d2bc:	e59f3378 	ldr	r3, [pc, #888]	; 58d63c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x472c>
  58d2c0:	e08f3003 	add	r3, pc, r3
  58d2c4:	e58d301c 	str	r3, [sp, #28]
  58d2c8:	eb08fe12 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  58d2cc:	e1540000 	cmp	r4, r0
  58d2d0:	2a000056 	bcs	58d430 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4520>
  58d2d4:	e1a01004 	mov	r1, r4
  58d2d8:	e1a00006 	mov	r0, r6
  58d2dc:	eb08fe03 	bl	7ccaf0 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode15getCategoryNameEi>
  58d2e0:	e59de014 	ldr	lr, [sp, #20]
  58d2e4:	e59d2020 	ldr	r2, [sp, #32]
  58d2e8:	e1a08184 	lsl	r8, r4, #3
  58d2ec:	e3a05000 	mov	r5, #0	; 0x0
  58d2f0:	e282a008 	add	sl, r2, #8	; 0x8
  58d2f4:	e58d0024 	str	r0, [sp, #36]
  58d2f8:	e59e0058 	ldr	r0, [lr, #88]
  58d2fc:	e59d1024 	ldr	r1, [sp, #36]
  58d300:	e0800008 	add	r0, r0, r8
  58d304:	ebf9a35b 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  58d308:	e59d3014 	ldr	r3, [sp, #20]
  58d30c:	e1a01004 	mov	r1, r4
  58d310:	e1a00006 	mov	r0, r6
  58d314:	e5937058 	ldr	r7, [r3, #88]
  58d318:	eb08fdf8 	bl	7ccb00 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode18getCurrentModuleIdEi>
  58d31c:	e59d1024 	ldr	r1, [sp, #36]
  58d320:	e0877008 	add	r7, r7, r8
  58d324:	e5870004 	str	r0, [r7, #4]
  58d328:	e59d0014 	ldr	r0, [sp, #20]
  58d32c:	e5903058 	ldr	r3, [r0, #88]
  58d330:	e0833008 	add	r3, r3, r8
  58d334:	e2832004 	add	r2, r3, #4	; 0x4
  58d338:	ebff4b62 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58d33c:	e59d0020 	ldr	r0, [sp, #32]
  58d340:	eb002f1e 	bl	598fc0 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd4c>
  58d344:	ea00000a 	b	58d374 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4464>
  58d348:	e1a00007 	mov	r0, r7
  58d34c:	ebf78c84 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58d350:	e1a01007 	mov	r1, r7
  58d354:	e1a02000 	mov	r2, r0
  58d358:	e1a00008 	mov	r0, r8
  58d35c:	eb1b649d 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  58d360:	e3a02001 	mov	r2, #1	; 0x1
  58d364:	e1a00008 	mov	r0, r8
  58d368:	e1a01009 	mov	r1, r9
  58d36c:	e0855002 	add	r5, r5, r2
  58d370:	eb1b6498 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  58d374:	e1a00006 	mov	r0, r6
  58d378:	e1a01004 	mov	r1, r4
  58d37c:	eb08fde7 	bl	7ccb20 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode22getCategoryModuleCountEi>
  58d380:	e1550000 	cmp	r5, r0
  58d384:	2a000015 	bcs	58d3e0 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x44d0>
  58d388:	e1a02005 	mov	r2, r5
  58d38c:	e1a01004 	mov	r1, r4
  58d390:	e1a00006 	mov	r0, r6
  58d394:	eb08fddd 	bl	7ccb10 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getModuleNameEii>
  58d398:	e1a01005 	mov	r1, r5
  58d39c:	e1a07000 	mov	r7, r0
  58d3a0:	e1a0000a 	mov	r0, sl
  58d3a4:	eb1b61db 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  58d3a8:	e1a0100b 	mov	r1, fp
  58d3ac:	e3a02001 	mov	r2, #1	; 0x1
  58d3b0:	e1a08000 	mov	r8, r0
  58d3b4:	eb1b6487 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  58d3b8:	e3570000 	cmp	r7, #0	; 0x0
  58d3bc:	1affffe1 	bne	58d348 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4438>
  58d3c0:	e5983000 	ldr	r3, [r8]
  58d3c4:	e513300c 	ldr	r3, [r3, #-12]
  58d3c8:	e0883003 	add	r3, r8, r3
  58d3cc:	e1a00003 	mov	r0, r3
  58d3d0:	e5931014 	ldr	r1, [r3, #20]
  58d3d4:	e3811001 	orr	r1, r1, #1	; 0x1
  58d3d8:	eb1aeced 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  58d3dc:	eaffffdf 	b	58d360 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4450>
  58d3e0:	e59dc020 	ldr	ip, [sp, #32]
  58d3e4:	e2844001 	add	r4, r4, #1	; 0x1
  58d3e8:	e59d0018 	ldr	r0, [sp, #24]
  58d3ec:	e28c100c 	add	r1, ip, #12	; 0xc
  58d3f0:	eb1b7748 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  58d3f4:	e59d2120 	ldr	r2, [sp, #288]
  58d3f8:	e59d301c 	ldr	r3, [sp, #28]
  58d3fc:	e59d0014 	ldr	r0, [sp, #20]
  58d400:	e59d1024 	ldr	r1, [sp, #36]
  58d404:	ebf7f9c8 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58d408:	e59d0120 	ldr	r0, [sp, #288]
  58d40c:	e28d1e13 	add	r1, sp, #304	; 0x130
  58d410:	e240000c 	sub	r0, r0, #12	; 0xc
  58d414:	eb1b82d7 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  58d418:	e59d0020 	ldr	r0, [sp, #32]
  58d41c:	eb1b710f 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  58d420:	e1a00006 	mov	r0, r6
  58d424:	eb08fdbb 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  58d428:	e1540000 	cmp	r4, r0
  58d42c:	3affffa8 	bcc	58d2d4 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x43c4>
  58d430:	e59d5014 	ldr	r5, [sp, #20]
  58d434:	e595303c 	ldr	r3, [r5, #60]
  58d438:	e5950064 	ldr	r0, [r5, #100]
  58d43c:	e593301c 	ldr	r3, [r3, #28]
  58d440:	e585303c 	str	r3, [r5, #60]
  58d444:	ebff762e 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58d448:	e3500000 	cmp	r0, #0	; 0x0
  58d44c:	0afffb22 	beq	58c0dc <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x31cc>
  58d450:	eafffe30 	b	58cd18 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x3e08>
  58d454:	e59f01e4 	ldr	r0, [pc, #484]	; 58d640 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4730>
  58d458:	e08f0000 	add	r0, pc, r0
  58d45c:	eb1ab033 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d460:	e59f01dc 	ldr	r0, [pc, #476]	; 58d644 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4734>
  58d464:	e08f0000 	add	r0, pc, r0
  58d468:	eb1ab030 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d46c:	e59f01d4 	ldr	r0, [pc, #468]	; 58d648 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4738>
  58d470:	e08f0000 	add	r0, pc, r0
  58d474:	eb1ab02d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d478:	e59f01cc 	ldr	r0, [pc, #460]	; 58d64c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x473c>
  58d47c:	e08f0000 	add	r0, pc, r0
  58d480:	eb1ab02a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d484:	e59f01c4 	ldr	r0, [pc, #452]	; 58d650 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4740>
  58d488:	e08f0000 	add	r0, pc, r0
  58d48c:	eb1ab027 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d490:	e59f01bc 	ldr	r0, [pc, #444]	; 58d654 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4744>
  58d494:	e08f0000 	add	r0, pc, r0
  58d498:	eb1ab024 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d49c:	e59f01b4 	ldr	r0, [pc, #436]	; 58d658 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4748>
  58d4a0:	e08f0000 	add	r0, pc, r0
  58d4a4:	eb1ab021 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4a8:	e59f01ac 	ldr	r0, [pc, #428]	; 58d65c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x474c>
  58d4ac:	e08f0000 	add	r0, pc, r0
  58d4b0:	eb1ab01e 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4b4:	e59f01a4 	ldr	r0, [pc, #420]	; 58d660 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4750>
  58d4b8:	e08f0000 	add	r0, pc, r0
  58d4bc:	eb1ab01b 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4c0:	e59f019c 	ldr	r0, [pc, #412]	; 58d664 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4754>
  58d4c4:	e08f0000 	add	r0, pc, r0
  58d4c8:	eb1ab018 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4cc:	e59f0194 	ldr	r0, [pc, #404]	; 58d668 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4758>
  58d4d0:	e08f0000 	add	r0, pc, r0
  58d4d4:	eb1ab015 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4d8:	e59f018c 	ldr	r0, [pc, #396]	; 58d66c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x475c>
  58d4dc:	e08f0000 	add	r0, pc, r0
  58d4e0:	eb1ab012 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4e4:	e59f0184 	ldr	r0, [pc, #388]	; 58d670 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4760>
  58d4e8:	e08f0000 	add	r0, pc, r0
  58d4ec:	eb1ab00f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4f0:	e59f017c 	ldr	r0, [pc, #380]	; 58d674 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4764>
  58d4f4:	e08f0000 	add	r0, pc, r0
  58d4f8:	eb1ab00c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d4fc:	e59f0174 	ldr	r0, [pc, #372]	; 58d678 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4768>
  58d500:	e08f0000 	add	r0, pc, r0
  58d504:	eb1ab009 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d508:	e59f016c 	ldr	r0, [pc, #364]	; 58d67c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x476c>
  58d50c:	e08f0000 	add	r0, pc, r0
  58d510:	eb1ab006 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d514:	e59f0164 	ldr	r0, [pc, #356]	; 58d680 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4770>
  58d518:	e08f0000 	add	r0, pc, r0
  58d51c:	eb1ab003 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d520:	e59f015c 	ldr	r0, [pc, #348]	; 58d684 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4774>
  58d524:	e08f0000 	add	r0, pc, r0
  58d528:	eb1ab000 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d52c:	e59f0154 	ldr	r0, [pc, #340]	; 58d688 <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x4778>
  58d530:	e08f0000 	add	r0, pc, r0
  58d534:	eb1aaffd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d538:	e59f014c 	ldr	r0, [pc, #332]	; 58d68c <_ZN12CharacterTabC1EP9CharacterPKcS3_+0x477c>
  58d53c:	e08f0000 	add	r0, pc, r0
  58d540:	eb1aaffa 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  58d544:	ebf78d38 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  58d548:	007c4ff8 	.word	0x007c4ff8
  58d54c:	007c4f28 	.word	0x007c4f28
  58d550:	007c22c8 	.word	0x007c22c8
  58d554:	007c22b0 	.word	0x007c22b0
  58d558:	007bb0e4 	.word	0x007bb0e4
  58d55c:	007c1df4 	.word	0x007c1df4
  58d560:	007c1df0 	.word	0x007c1df0
  58d564:	007c1df4 	.word	0x007c1df4
  58d568:	007d73f4 	.word	0x007d73f4
  58d56c:	007c1de0 	.word	0x007c1de0
  58d570:	007a0168 	.word	0x007a0168
  58d574:	007c2768 	.word	0x007c2768
  58d578:	00001c8c 	.word	0x00001c8c
  58d57c:	007c2758 	.word	0x007c2758
  58d580:	007e7788 	.word	0x007e7788
  58d584:	007c1bc0 	.word	0x007c1bc0
  58d588:	007c1bc4 	.word	0x007c1bc4
  58d58c:	007c1bac 	.word	0x007c1bac
  58d590:	007c1b78 	.word	0x007c1b78
  58d594:	007c1cc8 	.word	0x007c1cc8
  58d598:	00003d74 	.word	0x00003d74
  58d59c:	007c4a78 	.word	0x007c4a78
  58d5a0:	0081ab7c 	.word	0x0081ab7c
  58d5a4:	007c1be0 	.word	0x007c1be0
  58d5a8:	007e75cc 	.word	0x007e75cc
  58d5ac:	007c1bc4 	.word	0x007c1bc4
  58d5b0:	007c1b74 	.word	0x007c1b74
  58d5b4:	007c1b6c 	.word	0x007c1b6c
  58d5b8:	007c20e4 	.word	0x007c20e4
  58d5bc:	007c20e0 	.word	0x007c20e0
  58d5c0:	007c1f24 	.word	0x007c1f24
  58d5c4:	007c1e5c 	.word	0x007c1e5c
  58d5c8:	007c1e58 	.word	0x007c1e58
  58d5cc:	007c1e58 	.word	0x007c1e58
  58d5d0:	007c1e5c 	.word	0x007c1e5c
  58d5d4:	00004728 	.word	0x00004728
  58d5d8:	007e74d4 	.word	0x007e74d4
  58d5dc:	007c1e2c 	.word	0x007c1e2c
  58d5e0:	00003a24 	.word	0x00003a24
  58d5e4:	007c1d90 	.word	0x007c1d90
  58d5e8:	007c1d94 	.word	0x007c1d94
  58d5ec:	007c1ce4 	.word	0x007c1ce4
  58d5f0:	00002630 	.word	0x00002630
  58d5f4:	00003748 	.word	0x00003748
  58d5f8:	007c1bf8 	.word	0x007c1bf8
  58d5fc:	0000457c 	.word	0x0000457c
  58d600:	007c1be0 	.word	0x007c1be0
  58d604:	007c1c08 	.word	0x007c1c08
  58d608:	000045fc 	.word	0x000045fc
  58d60c:	007c43a0 	.word	0x007c43a0
  58d610:	007c1bdc 	.word	0x007c1bdc
  58d614:	007c1bb0 	.word	0x007c1bb0
  58d618:	007c1ba0 	.word	0x007c1ba0
  58d61c:	007c1b98 	.word	0x007c1b98
  58d620:	007c1b90 	.word	0x007c1b90
  58d624:	007c1b64 	.word	0x007c1b64
  58d628:	007c1b5c 	.word	0x007c1b5c
  58d62c:	007c2244 	.word	0x007c2244
  58d630:	0081a790 	.word	0x0081a790
  58d634:	000041b8 	.word	0x000041b8
  58d638:	007c4638 	.word	0x007c4638
  58d63c:	007e7224 	.word	0x007e7224
  58d640:	0079f958 	.word	0x0079f958
  58d644:	0079f94c 	.word	0x0079f94c
  58d648:	0079f940 	.word	0x0079f940
  58d64c:	0079f934 	.word	0x0079f934
  58d650:	0079f928 	.word	0x0079f928
  58d654:	0079f91c 	.word	0x0079f91c
  58d658:	0079f910 	.word	0x0079f910
  58d65c:	0079f904 	.word	0x0079f904
  58d660:	0079f8f8 	.word	0x0079f8f8
  58d664:	0079f8ec 	.word	0x0079f8ec
  58d668:	0079f8e0 	.word	0x0079f8e0
  58d66c:	0079f8d4 	.word	0x0079f8d4
  58d670:	0079f8c8 	.word	0x0079f8c8
  58d674:	0079f8bc 	.word	0x0079f8bc
  58d678:	0079f8b0 	.word	0x0079f8b0
  58d67c:	0079f8a4 	.word	0x0079f8a4
  58d680:	0079f898 	.word	0x0079f898
  58d684:	0079f88c 	.word	0x0079f88c
  58d688:	0079f880 	.word	0x0079f880
  58d68c:	0079f874 	.word	0x0079f874
