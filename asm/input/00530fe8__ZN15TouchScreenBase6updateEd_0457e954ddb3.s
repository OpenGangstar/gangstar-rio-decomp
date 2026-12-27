/* _ZN15TouchScreenBase6updateEd
 * TouchScreenBase::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2115
 * Address: 0x00530fe8  Size: 0x6a8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2115
 * Status: analysis listing
 */

00530fe8 <_ZN15TouchScreenBase6updateEd>:
  530fe8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  530fec:	e59f5684 	ldr	r5, [pc, #1668]	; 531678 <_ZN15TouchScreenBase6updateEd+0x690>
  530ff0:	e3a01f72 	mov	r1, #456	; 0x1c8
  530ff4:	e18020f1 	strd	r2, [r0, r1]
  530ff8:	e59f367c 	ldr	r3, [pc, #1660]	; 53167c <_ZN15TouchScreenBase6updateEd+0x694>
  530ffc:	e08f5005 	add	r5, pc, r5
  531000:	e1a04000 	mov	r4, r0
  531004:	e7953003 	ldr	r3, [r5, r3]
  531008:	e5d33000 	ldrb	r3, [r3]
  53100c:	e3530000 	cmp	r3, #0	; 0x0
  531010:	0a000019 	beq	53107c <_ZN15TouchScreenBase6updateEd+0x94>
  531014:	e59f6664 	ldr	r6, [pc, #1636]	; 531680 <_ZN15TouchScreenBase6updateEd+0x698>
  531018:	e7957006 	ldr	r7, [r5, r6]
  53101c:	e5973000 	ldr	r3, [r7]
  531020:	e3530000 	cmp	r3, #0	; 0x0
  531024:	0a000014 	beq	53107c <_ZN15TouchScreenBase6updateEd+0x94>
  531028:	e1a00003 	mov	r0, r3
  53102c:	e5933000 	ldr	r3, [r3]
  531030:	e1a0e00f 	mov	lr, pc
  531034:	e593f140 	ldr	pc, [r3, #320]
  531038:	e3500000 	cmp	r0, #0	; 0x0
  53103c:	0a00000e 	beq	53107c <_ZN15TouchScreenBase6updateEd+0x94>
  531040:	e59f363c 	ldr	r3, [pc, #1596]	; 531684 <_ZN15TouchScreenBase6updateEd+0x69c>
  531044:	e7958003 	ldr	r8, [r5, r3]
  531048:	e5983000 	ldr	r3, [r8]
  53104c:	e3530000 	cmp	r3, #0	; 0x0
  531050:	1a00017d 	bne	53164c <_ZN15TouchScreenBase6updateEd+0x664>
  531054:	e59f362c 	ldr	r3, [pc, #1580]	; 531688 <_ZN15TouchScreenBase6updateEd+0x6a0>
  531058:	e7957003 	ldr	r7, [r5, r3]
  53105c:	e5973000 	ldr	r3, [r7]
  531060:	e3530000 	cmp	r3, #0	; 0x0
  531064:	1a00016c 	bne	53161c <_ZN15TouchScreenBase6updateEd+0x634>
  531068:	e59f361c 	ldr	r3, [pc, #1564]	; 53168c <_ZN15TouchScreenBase6updateEd+0x6a4>
  53106c:	e7957003 	ldr	r7, [r5, r3]
  531070:	e5973000 	ldr	r3, [r7]
  531074:	e3530000 	cmp	r3, #0	; 0x0
  531078:	1a00015d 	bne	5315f4 <_ZN15TouchScreenBase6updateEd+0x60c>
  53107c:	e5d43028 	ldrb	r3, [r4, #40]
  531080:	e3530000 	cmp	r3, #0	; 0x0
  531084:	1a000084 	bne	53129c <_ZN15TouchScreenBase6updateEd+0x2b4>
  531088:	eeb66b00 	fconstd	d6, #96
  53108c:	ed945b08 	vldr	d5, [r4, #32]
  531090:	e3a02f72 	mov	r2, #456	; 0x1c8
  531094:	e0822004 	add	r2, r2, r4
  531098:	ed927b00 	vldr	d7, [r2]
  53109c:	ee356b06 	faddd	d6, d5, d6
  5310a0:	eeb46bc7 	fcmped	d6, d7
  5310a4:	eef1fa10 	fmstat
  5310a8:	5a00007b 	bpl	53129c <_ZN15TouchScreenBase6updateEd+0x2b4>
  5310ac:	e5d42034 	ldrb	r2, [r4, #52]
  5310b0:	e3520000 	cmp	r2, #0	; 0x0
  5310b4:	1a000140 	bne	5315bc <_ZN15TouchScreenBase6updateEd+0x5d4>
  5310b8:	e5d43060 	ldrb	r3, [r4, #96]
  5310bc:	e3530000 	cmp	r3, #0	; 0x0
  5310c0:	1a000087 	bne	5312e4 <_ZN15TouchScreenBase6updateEd+0x2fc>
  5310c4:	eeb66b00 	fconstd	d6, #96
  5310c8:	ed945b16 	vldr	d5, [r4, #88]
  5310cc:	e3a02f72 	mov	r2, #456	; 0x1c8
  5310d0:	e0822004 	add	r2, r2, r4
  5310d4:	ed927b00 	vldr	d7, [r2]
  5310d8:	ee356b06 	faddd	d6, d5, d6
  5310dc:	eeb46bc7 	fcmped	d6, d7
  5310e0:	eef1fa10 	fmstat
  5310e4:	5a00007e 	bpl	5312e4 <_ZN15TouchScreenBase6updateEd+0x2fc>
  5310e8:	e5d4206c 	ldrb	r2, [r4, #108]
  5310ec:	e3520000 	cmp	r2, #0	; 0x0
  5310f0:	1a000138 	bne	5315d8 <_ZN15TouchScreenBase6updateEd+0x5f0>
  5310f4:	e5d43098 	ldrb	r3, [r4, #152]
  5310f8:	e3530000 	cmp	r3, #0	; 0x0
  5310fc:	1a00008a 	bne	53132c <_ZN15TouchScreenBase6updateEd+0x344>
  531100:	eeb66b00 	fconstd	d6, #96
  531104:	ed945b24 	vldr	d5, [r4, #144]
  531108:	e3a02f72 	mov	r2, #456	; 0x1c8
  53110c:	e0822004 	add	r2, r2, r4
  531110:	ed927b00 	vldr	d7, [r2]
  531114:	ee356b06 	faddd	d6, d5, d6
  531118:	eeb46bc7 	fcmped	d6, d7
  53111c:	eef1fa10 	fmstat
  531120:	5a000081 	bpl	53132c <_ZN15TouchScreenBase6updateEd+0x344>
  531124:	e5d420a4 	ldrb	r2, [r4, #164]
  531128:	e3520000 	cmp	r2, #0	; 0x0
  53112c:	1a000112 	bne	53157c <_ZN15TouchScreenBase6updateEd+0x594>
  531130:	e5d430d0 	ldrb	r3, [r4, #208]
  531134:	e3530000 	cmp	r3, #0	; 0x0
  531138:	1a00008d 	bne	531374 <_ZN15TouchScreenBase6updateEd+0x38c>
  53113c:	eeb66b00 	fconstd	d6, #96
  531140:	ed945b32 	vldr	d5, [r4, #200]
  531144:	e3a02f72 	mov	r2, #456	; 0x1c8
  531148:	e0822004 	add	r2, r2, r4
  53114c:	ed927b00 	vldr	d7, [r2]
  531150:	ee356b06 	faddd	d6, d5, d6
  531154:	eeb46bc7 	fcmped	d6, d7
  531158:	eef1fa10 	fmstat
  53115c:	5a000084 	bpl	531374 <_ZN15TouchScreenBase6updateEd+0x38c>
  531160:	e5d420dc 	ldrb	r2, [r4, #220]
  531164:	e3520000 	cmp	r2, #0	; 0x0
  531168:	1a00010b 	bne	53159c <_ZN15TouchScreenBase6updateEd+0x5b4>
  53116c:	e5d43108 	ldrb	r3, [r4, #264]
  531170:	e3530000 	cmp	r3, #0	; 0x0
  531174:	1a000090 	bne	5313bc <_ZN15TouchScreenBase6updateEd+0x3d4>
  531178:	eeb66b00 	fconstd	d6, #96
  53117c:	e3a02c01 	mov	r2, #256	; 0x100
  531180:	e0822004 	add	r2, r2, r4
  531184:	ed925b00 	vldr	d5, [r2]
  531188:	e3a02f72 	mov	r2, #456	; 0x1c8
  53118c:	e0822004 	add	r2, r2, r4
  531190:	ed927b00 	vldr	d7, [r2]
  531194:	ee356b06 	faddd	d6, d5, d6
  531198:	eeb46bc7 	fcmped	d6, d7
  53119c:	eef1fa10 	fmstat
  5311a0:	5a000085 	bpl	5313bc <_ZN15TouchScreenBase6updateEd+0x3d4>
  5311a4:	e5d42114 	ldrb	r2, [r4, #276]
  5311a8:	e3520000 	cmp	r2, #0	; 0x0
  5311ac:	1a0000e2 	bne	53153c <_ZN15TouchScreenBase6updateEd+0x554>
  5311b0:	e5d43140 	ldrb	r3, [r4, #320]
  5311b4:	e3530000 	cmp	r3, #0	; 0x0
  5311b8:	1a000091 	bne	531404 <_ZN15TouchScreenBase6updateEd+0x41c>
  5311bc:	eeb66b00 	fconstd	d6, #96
  5311c0:	e3a02f4e 	mov	r2, #312	; 0x138
  5311c4:	e0822004 	add	r2, r2, r4
  5311c8:	ed925b00 	vldr	d5, [r2]
  5311cc:	e3a02f72 	mov	r2, #456	; 0x1c8
  5311d0:	e0822004 	add	r2, r2, r4
  5311d4:	ed927b00 	vldr	d7, [r2]
  5311d8:	ee356b06 	faddd	d6, d5, d6
  5311dc:	eeb46bc7 	fcmped	d6, d7
  5311e0:	eef1fa10 	fmstat
  5311e4:	5a000086 	bpl	531404 <_ZN15TouchScreenBase6updateEd+0x41c>
  5311e8:	e5d4214c 	ldrb	r2, [r4, #332]
  5311ec:	e3520000 	cmp	r2, #0	; 0x0
  5311f0:	1a0000d9 	bne	53155c <_ZN15TouchScreenBase6updateEd+0x574>
  5311f4:	e5d43178 	ldrb	r3, [r4, #376]
  5311f8:	e3530000 	cmp	r3, #0	; 0x0
  5311fc:	1a000098 	bne	531464 <_ZN15TouchScreenBase6updateEd+0x47c>
  531200:	eeb66b00 	fconstd	d6, #96
  531204:	e3a02e17 	mov	r2, #368	; 0x170
  531208:	e0822004 	add	r2, r2, r4
  53120c:	ed925b00 	vldr	d5, [r2]
  531210:	e3a02f72 	mov	r2, #456	; 0x1c8
  531214:	e0822004 	add	r2, r2, r4
  531218:	ed927b00 	vldr	d7, [r2]
  53121c:	ee356b06 	faddd	d6, d5, d6
  531220:	eeb46bc7 	fcmped	d6, d7
  531224:	eef1fa10 	fmstat
  531228:	5a00008d 	bpl	531464 <_ZN15TouchScreenBase6updateEd+0x47c>
  53122c:	e5d42184 	ldrb	r2, [r4, #388]
  531230:	e3520000 	cmp	r2, #0	; 0x0
  531234:	1a0000b8 	bne	53151c <_ZN15TouchScreenBase6updateEd+0x534>
  531238:	e5d431b0 	ldrb	r3, [r4, #432]
  53123c:	e3530000 	cmp	r3, #0	; 0x0
  531240:	1a00009f 	bne	5314c4 <_ZN15TouchScreenBase6updateEd+0x4dc>
  531244:	eeb66b00 	fconstd	d6, #96
  531248:	e3a02f6a 	mov	r2, #424	; 0x1a8
  53124c:	e0822004 	add	r2, r2, r4
  531250:	ed925b00 	vldr	d5, [r2]
  531254:	e3a02f72 	mov	r2, #456	; 0x1c8
  531258:	e0822004 	add	r2, r2, r4
  53125c:	ed927b00 	vldr	d7, [r2]
  531260:	ee356b06 	faddd	d6, d5, d6
  531264:	eeb46bc7 	fcmped	d6, d7
  531268:	eef1fa10 	fmstat
  53126c:	5a000094 	bpl	5314c4 <_ZN15TouchScreenBase6updateEd+0x4dc>
  531270:	e5d421bc 	ldrb	r2, [r4, #444]
  531274:	e3520000 	cmp	r2, #0	; 0x0
  531278:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  53127c:	e59421d4 	ldr	r2, [r4, #468]
  531280:	e5c431bc 	strb	r3, [r4, #444]
  531284:	e3e03000 	mvn	r3, #0	; 0x0
  531288:	e3520007 	cmp	r2, #7	; 0x7
  53128c:	e58431c0 	str	r3, [r4, #448]
  531290:	03a03006 	moveq	r3, #6	; 0x6
  531294:	058431d4 	streq	r3, [r4, #468]
  531298:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  53129c:	e5d43034 	ldrb	r3, [r4, #52]
  5312a0:	e3530000 	cmp	r3, #0	; 0x0
  5312a4:	0affff83 	beq	5310b8 <_ZN15TouchScreenBase6updateEd+0xd0>
  5312a8:	e594300c 	ldr	r3, [r4, #12]
  5312ac:	e1d411b0 	ldrh	r1, [r4, #16]
  5312b0:	e1d421b2 	ldrh	r2, [r4, #18]
  5312b4:	e5843010 	str	r3, [r4, #16]
  5312b8:	e5d43060 	ldrb	r3, [r4, #96]
  5312bc:	e1d4c0bc 	ldrh	ip, [r4, #12]
  5312c0:	e1d400be 	ldrh	r0, [r4, #14]
  5312c4:	e3530000 	cmp	r3, #0	; 0x0
  5312c8:	e061100c 	rsb	r1, r1, ip
  5312cc:	e3a0c001 	mov	ip, #1	; 0x1
  5312d0:	e0622000 	rsb	r2, r2, r0
  5312d4:	e584c1d4 	str	ip, [r4, #468]
  5312d8:	e1c411b4 	strh	r1, [r4, #20]
  5312dc:	e1c421b6 	strh	r2, [r4, #22]
  5312e0:	0affff77 	beq	5310c4 <_ZN15TouchScreenBase6updateEd+0xdc>
  5312e4:	e5d4306c 	ldrb	r3, [r4, #108]
  5312e8:	e3530000 	cmp	r3, #0	; 0x0
  5312ec:	0affff80 	beq	5310f4 <_ZN15TouchScreenBase6updateEd+0x10c>
  5312f0:	e5943044 	ldr	r3, [r4, #68]
  5312f4:	e1d414b8 	ldrh	r1, [r4, #72]
  5312f8:	e1d424ba 	ldrh	r2, [r4, #74]
  5312fc:	e5843048 	str	r3, [r4, #72]
  531300:	e5d43098 	ldrb	r3, [r4, #152]
  531304:	e1d4c4b4 	ldrh	ip, [r4, #68]
  531308:	e1d404b6 	ldrh	r0, [r4, #70]
  53130c:	e3530000 	cmp	r3, #0	; 0x0
  531310:	e061100c 	rsb	r1, r1, ip
  531314:	e3a0c002 	mov	ip, #2	; 0x2
  531318:	e0622000 	rsb	r2, r2, r0
  53131c:	e584c1d4 	str	ip, [r4, #468]
  531320:	e1c414bc 	strh	r1, [r4, #76]
  531324:	e1c424be 	strh	r2, [r4, #78]
  531328:	0affff74 	beq	531100 <_ZN15TouchScreenBase6updateEd+0x118>
  53132c:	e5d430a4 	ldrb	r3, [r4, #164]
  531330:	e3530000 	cmp	r3, #0	; 0x0
  531334:	0affff7d 	beq	531130 <_ZN15TouchScreenBase6updateEd+0x148>
  531338:	e594307c 	ldr	r3, [r4, #124]
  53133c:	e1d418b0 	ldrh	r1, [r4, #128]
  531340:	e1d428b2 	ldrh	r2, [r4, #130]
  531344:	e5843080 	str	r3, [r4, #128]
  531348:	e5d430d0 	ldrb	r3, [r4, #208]
  53134c:	e1d4c7bc 	ldrh	ip, [r4, #124]
  531350:	e1d407be 	ldrh	r0, [r4, #126]
  531354:	e3530000 	cmp	r3, #0	; 0x0
  531358:	e061100c 	rsb	r1, r1, ip
  53135c:	e3a0c003 	mov	ip, #3	; 0x3
  531360:	e0622000 	rsb	r2, r2, r0
  531364:	e584c1d4 	str	ip, [r4, #468]
  531368:	e1c418b4 	strh	r1, [r4, #132]
  53136c:	e1c428b6 	strh	r2, [r4, #134]
  531370:	0affff71 	beq	53113c <_ZN15TouchScreenBase6updateEd+0x154>
  531374:	e5d430dc 	ldrb	r3, [r4, #220]
  531378:	e3530000 	cmp	r3, #0	; 0x0
  53137c:	0affff7a 	beq	53116c <_ZN15TouchScreenBase6updateEd+0x184>
  531380:	e59430b4 	ldr	r3, [r4, #180]
  531384:	e1d41bb8 	ldrh	r1, [r4, #184]
  531388:	e1d42bba 	ldrh	r2, [r4, #186]
  53138c:	e58430b8 	str	r3, [r4, #184]
  531390:	e5d43108 	ldrb	r3, [r4, #264]
  531394:	e1d4cbb4 	ldrh	ip, [r4, #180]
  531398:	e1d40bb6 	ldrh	r0, [r4, #182]
  53139c:	e3530000 	cmp	r3, #0	; 0x0
  5313a0:	e061100c 	rsb	r1, r1, ip
  5313a4:	e3a0c004 	mov	ip, #4	; 0x4
  5313a8:	e0622000 	rsb	r2, r2, r0
  5313ac:	e584c1d4 	str	ip, [r4, #468]
  5313b0:	e1c41bbc 	strh	r1, [r4, #188]
  5313b4:	e1c42bbe 	strh	r2, [r4, #190]
  5313b8:	0affff6e 	beq	531178 <_ZN15TouchScreenBase6updateEd+0x190>
  5313bc:	e5d43114 	ldrb	r3, [r4, #276]
  5313c0:	e3530000 	cmp	r3, #0	; 0x0
  5313c4:	0affff79 	beq	5311b0 <_ZN15TouchScreenBase6updateEd+0x1c8>
  5313c8:	e59430ec 	ldr	r3, [r4, #236]
  5313cc:	e1d41fb0 	ldrh	r1, [r4, #240]
  5313d0:	e1d42fb2 	ldrh	r2, [r4, #242]
  5313d4:	e58430f0 	str	r3, [r4, #240]
  5313d8:	e5d43140 	ldrb	r3, [r4, #320]
  5313dc:	e1d4cebc 	ldrh	ip, [r4, #236]
  5313e0:	e1d40ebe 	ldrh	r0, [r4, #238]
  5313e4:	e3530000 	cmp	r3, #0	; 0x0
  5313e8:	e061100c 	rsb	r1, r1, ip
  5313ec:	e3a0c005 	mov	ip, #5	; 0x5
  5313f0:	e0622000 	rsb	r2, r2, r0
  5313f4:	e584c1d4 	str	ip, [r4, #468]
  5313f8:	e1c41fb4 	strh	r1, [r4, #244]
  5313fc:	e1c42fb6 	strh	r2, [r4, #246]
  531400:	0affff6d 	beq	5311bc <_ZN15TouchScreenBase6updateEd+0x1d4>
  531404:	e5d4314c 	ldrb	r3, [r4, #332]
  531408:	e3530000 	cmp	r3, #0	; 0x0
  53140c:	0affff78 	beq	5311f4 <_ZN15TouchScreenBase6updateEd+0x20c>
  531410:	e3a02f4a 	mov	r2, #296	; 0x128
  531414:	e3a01f49 	mov	r1, #292	; 0x124
  531418:	e5943124 	ldr	r3, [r4, #292]
  53141c:	e19400b2 	ldrh	r0, [r4, r2]
  531420:	e300212a 	movw	r2, #298	; 0x12a
  531424:	e194c0b1 	ldrh	ip, [r4, r1]
  531428:	e3001126 	movw	r1, #294	; 0x126
  53142c:	e19420b2 	ldrh	r2, [r4, r2]
  531430:	e19410b1 	ldrh	r1, [r4, r1]
  531434:	e060c00c 	rsb	ip, r0, ip
  531438:	e3a00f4b 	mov	r0, #300	; 0x12c
  53143c:	e0621001 	rsb	r1, r2, r1
  531440:	e300212e 	movw	r2, #302	; 0x12e
  531444:	e184c0b0 	strh	ip, [r4, r0]
  531448:	e18410b2 	strh	r1, [r4, r2]
  53144c:	e3a02006 	mov	r2, #6	; 0x6
  531450:	e5843128 	str	r3, [r4, #296]
  531454:	e5d43178 	ldrb	r3, [r4, #376]
  531458:	e58421d4 	str	r2, [r4, #468]
  53145c:	e3530000 	cmp	r3, #0	; 0x0
  531460:	0affff66 	beq	531200 <_ZN15TouchScreenBase6updateEd+0x218>
  531464:	e5d43184 	ldrb	r3, [r4, #388]
  531468:	e3530000 	cmp	r3, #0	; 0x0
  53146c:	0affff71 	beq	531238 <_ZN15TouchScreenBase6updateEd+0x250>
  531470:	e3a02e16 	mov	r2, #352	; 0x160
  531474:	e3a01f57 	mov	r1, #348	; 0x15c
  531478:	e594315c 	ldr	r3, [r4, #348]
  53147c:	e19400b2 	ldrh	r0, [r4, r2]
  531480:	e3002162 	movw	r2, #354	; 0x162
  531484:	e194c0b1 	ldrh	ip, [r4, r1]
  531488:	e300115e 	movw	r1, #350	; 0x15e
  53148c:	e19420b2 	ldrh	r2, [r4, r2]
  531490:	e19410b1 	ldrh	r1, [r4, r1]
  531494:	e060c00c 	rsb	ip, r0, ip
  531498:	e3a00f59 	mov	r0, #356	; 0x164
  53149c:	e0621001 	rsb	r1, r2, r1
  5314a0:	e3002166 	movw	r2, #358	; 0x166
  5314a4:	e184c0b0 	strh	ip, [r4, r0]
  5314a8:	e18410b2 	strh	r1, [r4, r2]
  5314ac:	e3a02007 	mov	r2, #7	; 0x7
  5314b0:	e5843160 	str	r3, [r4, #352]
  5314b4:	e5d431b0 	ldrb	r3, [r4, #432]
  5314b8:	e58421d4 	str	r2, [r4, #468]
  5314bc:	e3530000 	cmp	r3, #0	; 0x0
  5314c0:	0affff5f 	beq	531244 <_ZN15TouchScreenBase6updateEd+0x25c>
  5314c4:	e5d431bc 	ldrb	r3, [r4, #444]
  5314c8:	e3530000 	cmp	r3, #0	; 0x0
  5314cc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5314d0:	e3a03f66 	mov	r3, #408	; 0x198
  5314d4:	e3a02f65 	mov	r2, #404	; 0x194
  5314d8:	e594c194 	ldr	ip, [r4, #404]
  5314dc:	e19410b3 	ldrh	r1, [r4, r3]
  5314e0:	e300319a 	movw	r3, #410	; 0x19a
  5314e4:	e19400b2 	ldrh	r0, [r4, r2]
  5314e8:	e3002196 	movw	r2, #406	; 0x196
  5314ec:	e19430b3 	ldrh	r3, [r4, r3]
  5314f0:	e19420b2 	ldrh	r2, [r4, r2]
  5314f4:	e0610000 	rsb	r0, r1, r0
  5314f8:	e3a01f67 	mov	r1, #412	; 0x19c
  5314fc:	e584c198 	str	ip, [r4, #408]
  531500:	e0632002 	rsb	r2, r3, r2
  531504:	e300319e 	movw	r3, #414	; 0x19e
  531508:	e18400b1 	strh	r0, [r4, r1]
  53150c:	e18420b3 	strh	r2, [r4, r3]
  531510:	e3a03007 	mov	r3, #7	; 0x7
  531514:	e58431d4 	str	r3, [r4, #468]
  531518:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  53151c:	e59421d4 	ldr	r2, [r4, #468]
  531520:	e5c43184 	strb	r3, [r4, #388]
  531524:	e3e03000 	mvn	r3, #0	; 0x0
  531528:	e3520006 	cmp	r2, #6	; 0x6
  53152c:	e5843188 	str	r3, [r4, #392]
  531530:	03a03005 	moveq	r3, #5	; 0x5
  531534:	058431d4 	streq	r3, [r4, #468]
  531538:	eaffff3e 	b	531238 <_ZN15TouchScreenBase6updateEd+0x250>
  53153c:	e59421d4 	ldr	r2, [r4, #468]
  531540:	e5c43114 	strb	r3, [r4, #276]
  531544:	e3e03000 	mvn	r3, #0	; 0x0
  531548:	e3520004 	cmp	r2, #4	; 0x4
  53154c:	e5843118 	str	r3, [r4, #280]
  531550:	03a03003 	moveq	r3, #3	; 0x3
  531554:	058431d4 	streq	r3, [r4, #468]
  531558:	eaffff14 	b	5311b0 <_ZN15TouchScreenBase6updateEd+0x1c8>
  53155c:	e59421d4 	ldr	r2, [r4, #468]
  531560:	e5c4314c 	strb	r3, [r4, #332]
  531564:	e3e03000 	mvn	r3, #0	; 0x0
  531568:	e3520005 	cmp	r2, #5	; 0x5
  53156c:	e5843150 	str	r3, [r4, #336]
  531570:	03a03004 	moveq	r3, #4	; 0x4
  531574:	058431d4 	streq	r3, [r4, #468]
  531578:	eaffff1d 	b	5311f4 <_ZN15TouchScreenBase6updateEd+0x20c>
  53157c:	e59421d4 	ldr	r2, [r4, #468]
  531580:	e5c430a4 	strb	r3, [r4, #164]
  531584:	e3e03000 	mvn	r3, #0	; 0x0
  531588:	e3520002 	cmp	r2, #2	; 0x2
  53158c:	e58430a8 	str	r3, [r4, #168]
  531590:	03a03001 	moveq	r3, #1	; 0x1
  531594:	058431d4 	streq	r3, [r4, #468]
  531598:	eafffee4 	b	531130 <_ZN15TouchScreenBase6updateEd+0x148>
  53159c:	e59421d4 	ldr	r2, [r4, #468]
  5315a0:	e5c430dc 	strb	r3, [r4, #220]
  5315a4:	e3e03000 	mvn	r3, #0	; 0x0
  5315a8:	e3520003 	cmp	r2, #3	; 0x3
  5315ac:	e58430e0 	str	r3, [r4, #224]
  5315b0:	03a03002 	moveq	r3, #2	; 0x2
  5315b4:	058431d4 	streq	r3, [r4, #468]
  5315b8:	eafffeeb 	b	53116c <_ZN15TouchScreenBase6updateEd+0x184>
  5315bc:	e59411d4 	ldr	r1, [r4, #468]
  5315c0:	e3e02000 	mvn	r2, #0	; 0x0
  5315c4:	e5c43034 	strb	r3, [r4, #52]
  5315c8:	e3510000 	cmp	r1, #0	; 0x0
  5315cc:	e5842038 	str	r2, [r4, #56]
  5315d0:	058421d4 	streq	r2, [r4, #468]
  5315d4:	eafffeb7 	b	5310b8 <_ZN15TouchScreenBase6updateEd+0xd0>
  5315d8:	e59421d4 	ldr	r2, [r4, #468]
  5315dc:	e3e01000 	mvn	r1, #0	; 0x0
  5315e0:	e5c4306c 	strb	r3, [r4, #108]
  5315e4:	e3520001 	cmp	r2, #1	; 0x1
  5315e8:	e5841070 	str	r1, [r4, #112]
  5315ec:	058431d4 	streq	r3, [r4, #468]
  5315f0:	eafffebf 	b	5310f4 <_ZN15TouchScreenBase6updateEd+0x10c>
  5315f4:	e7953006 	ldr	r3, [r5, r6]
  5315f8:	e5933000 	ldr	r3, [r3]
  5315fc:	e1a00003 	mov	r0, r3
  531600:	e5933000 	ldr	r3, [r3]
  531604:	e1a0e00f 	mov	lr, pc
  531608:	e593f140 	ldr	pc, [r3, #320]
  53160c:	edd77a00 	flds	s15, [r7]
  531610:	eef87ae7 	fsitos	s15, s15
  531614:	edc07a23 	fsts	s15, [r0, #140]
  531618:	eafffe97 	b	53107c <_ZN15TouchScreenBase6updateEd+0x94>
  53161c:	e7953006 	ldr	r3, [r5, r6]
  531620:	e5933000 	ldr	r3, [r3]
  531624:	e1a00003 	mov	r0, r3
  531628:	e5933000 	ldr	r3, [r3]
  53162c:	e1a0e00f 	mov	lr, pc
  531630:	e593f140 	ldr	pc, [r3, #320]
  531634:	eef67a00 	fconsts	s15, #96
  531638:	ed977a00 	flds	s14, [r7]
  53163c:	eeb87ac7 	fsitos	s14, s14
  531640:	ee677a27 	fmuls	s15, s14, s15
  531644:	edc07a25 	fsts	s15, [r0, #148]
  531648:	eafffe86 	b	531068 <_ZN15TouchScreenBase6updateEd+0x80>
  53164c:	e5973000 	ldr	r3, [r7]
  531650:	e1a00003 	mov	r0, r3
  531654:	e5933000 	ldr	r3, [r3]
  531658:	e1a0e00f 	mov	lr, pc
  53165c:	e593f140 	ldr	pc, [r3, #320]
  531660:	eef67a00 	fconsts	s15, #96
  531664:	ed987a00 	flds	s14, [r8]
  531668:	eeb87ac7 	fsitos	s14, s14
  53166c:	ee677a27 	fmuls	s15, s14, s15
  531670:	edc07a24 	fsts	s15, [r0, #144]
  531674:	eafffe76 	b	531054 <_ZN15TouchScreenBase6updateEd+0x6c>
  531678:	009544a8 	.word	0x009544a8
  53167c:	000009c0 	.word	0x000009c0
  531680:	00003748 	.word	0x00003748
  531684:	00002154 	.word	0x00002154
  531688:	000015e8 	.word	0x000015e8
  53168c:	000010c0 	.word	0x000010c0
