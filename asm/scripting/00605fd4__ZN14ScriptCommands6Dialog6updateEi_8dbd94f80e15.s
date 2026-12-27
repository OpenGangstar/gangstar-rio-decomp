/* _ZN14ScriptCommands6Dialog6updateEi
 * ScriptCommands::Dialog::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32542
 * Address: 0x00605fd4  Size: 0x3a0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32542
 * Status: analysis listing
 */

00605fd4 <_ZN14ScriptCommands6Dialog6updateEi>:
  605fd4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  605fd8:	e5903004 	ldr	r3, [r0, #4]
  605fdc:	e59f5370 	ldr	r5, [pc, #880]	; 606354 <_ZN14ScriptCommands6Dialog6updateEi+0x380>
  605fe0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  605fe4:	e1a04000 	mov	r4, r0
  605fe8:	e1a07001 	mov	r7, r1
  605fec:	e5936018 	ldr	r6, [r3, #24]
  605ff0:	e08f5005 	add	r5, pc, r5
  605ff4:	e3560000 	cmp	r6, #0	; 0x0
  605ff8:	0a000005 	beq	606014 <_ZN14ScriptCommands6Dialog6updateEi+0x40>
  605ffc:	e5963000 	ldr	r3, [r6]
  606000:	e1a00006 	mov	r0, r6
  606004:	e1a0e00f 	mov	lr, pc
  606008:	e593f098 	ldr	pc, [r3, #152]
  60600c:	e3500000 	cmp	r0, #0	; 0x0
  606010:	1a000041 	bne	60611c <_ZN14ScriptCommands6Dialog6updateEi+0x148>
  606014:	e59fa33c 	ldr	sl, [pc, #828]	; 606358 <_ZN14ScriptCommands6Dialog6updateEi+0x384>
  606018:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  60601c:	e59f2338 	ldr	r2, [pc, #824]	; 60635c <_ZN14ScriptCommands6Dialog6updateEi+0x388>
  606020:	e3403001 	movt	r3, #1	; 0x1
  606024:	e795800a 	ldr	r8, [r5, sl]
  606028:	e7952002 	ldr	r2, [r5, r2]
  60602c:	e5981000 	ldr	r1, [r8]
  606030:	e5922000 	ldr	r2, [r2]
  606034:	e3510000 	cmp	r1, #0	; 0x0
  606038:	e7929003 	ldr	r9, [r2, r3]
  60603c:	0a000089 	beq	606268 <_ZN14ScriptCommands6Dialog6updateEi+0x294>
  606040:	e59fb318 	ldr	fp, [pc, #792]	; 606360 <_ZN14ScriptCommands6Dialog6updateEi+0x38c>
  606044:	e795300b 	ldr	r3, [r5, fp]
  606048:	e5d33000 	ldrb	r3, [r3]
  60604c:	e3530000 	cmp	r3, #0	; 0x0
  606050:	1a000054 	bne	6061a8 <_ZN14ScriptCommands6Dialog6updateEi+0x1d4>
  606054:	ebf62af1 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606058:	e795300b 	ldr	r3, [r5, fp]
  60605c:	e5942030 	ldr	r2, [r4, #48]
  606060:	e5941034 	ldr	r1, [r4, #52]
  606064:	e0672002 	rsb	r2, r7, r2
  606068:	e5842030 	str	r2, [r4, #48]
  60606c:	e1a08000 	mov	r8, r0
  606070:	e5940060 	ldr	r0, [r4, #96]
  606074:	e0670000 	rsb	r0, r7, r0
  606078:	e0677001 	rsb	r7, r7, r1
  60607c:	e5840060 	str	r0, [r4, #96]
  606080:	e5847034 	str	r7, [r4, #52]
  606084:	e5d33000 	ldrb	r3, [r3]
  606088:	e3530000 	cmp	r3, #0	; 0x0
  60608c:	1a00004d 	bne	6061c8 <_ZN14ScriptCommands6Dialog6updateEi+0x1f4>
  606090:	e5d83018 	ldrb	r3, [r8, #24]
  606094:	e3530000 	cmp	r3, #0	; 0x0
  606098:	1a000038 	bne	606180 <_ZN14ScriptCommands6Dialog6updateEi+0x1ac>
  60609c:	e5942020 	ldr	r2, [r4, #32]
  6060a0:	e3520000 	cmp	r2, #0	; 0x0
  6060a4:	b3e00000 	mvnlt	r0, #0	; 0x0
  6060a8:	ba000005 	blt	6060c4 <_ZN14ScriptCommands6Dialog6updateEi+0xf0>
  6060ac:	e795500a 	ldr	r5, [r5, sl]
  6060b0:	e5950000 	ldr	r0, [r5]
  6060b4:	e3500000 	cmp	r0, #0	; 0x0
  6060b8:	0a000076 	beq	606298 <_ZN14ScriptCommands6Dialog6updateEi+0x2c4>
  6060bc:	e2861070 	add	r1, r6, #112	; 0x70
  6060c0:	ebff8363 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  6060c4:	e3560000 	cmp	r6, #0	; 0x0
  6060c8:	e5943024 	ldr	r3, [r4, #36]
  6060cc:	0a000006 	beq	6060ec <_ZN14ScriptCommands6Dialog6updateEi+0x118>
  6060d0:	e2732001 	rsbs	r2, r3, #1	; 0x1
  6060d4:	33a02000 	movcc	r2, #0	; 0x0
  6060d8:	e3500000 	cmp	r0, #0	; 0x0
  6060dc:	a3530000 	cmpge	r3, #0	; 0x0
  6060e0:	0a000011 	beq	60612c <_ZN14ScriptCommands6Dialog6updateEi+0x158>
  6060e4:	e3520000 	cmp	r2, #0	; 0x0
  6060e8:	1a00001e 	bne	606168 <_ZN14ScriptCommands6Dialog6updateEi+0x194>
  6060ec:	e5d43064 	ldrb	r3, [r4, #100]
  6060f0:	e3530000 	cmp	r3, #0	; 0x0
  6060f4:	0a000002 	beq	606104 <_ZN14ScriptCommands6Dialog6updateEi+0x130>
  6060f8:	e5943060 	ldr	r3, [r4, #96]
  6060fc:	e3530000 	cmp	r3, #0	; 0x0
  606100:	da000051 	ble	60624c <_ZN14ScriptCommands6Dialog6updateEi+0x278>
  606104:	e5d83018 	ldrb	r3, [r8, #24]
  606108:	e3530000 	cmp	r3, #0	; 0x0
  60610c:	1a00003c 	bne	606204 <_ZN14ScriptCommands6Dialog6updateEi+0x230>
  606110:	e3a00000 	mov	r0, #0	; 0x0
  606114:	e28dd00c 	add	sp, sp, #12	; 0xc
  606118:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  60611c:	e1a00004 	mov	r0, r4
  606120:	eb00009b 	bl	606394 <_ZN14ScriptCommands6Dialog3endEv>
  606124:	e3a00001 	mov	r0, #1	; 0x1
  606128:	eafffff9 	b	606114 <_ZN14ScriptCommands6Dialog6updateEi+0x140>
  60612c:	ebff7ee4 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  606130:	e286606c 	add	r6, r6, #108	; 0x6c
  606134:	e5941020 	ldr	r1, [r4, #32]
  606138:	e2205001 	eor	r5, r0, #1	; 0x1
  60613c:	e1a00006 	mov	r0, r6
  606140:	e6ef5075 	uxtb	r5, r5
  606144:	e1a02005 	mov	r2, r5
  606148:	ebfb1c88 	bl	4cd370 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  60614c:	e1a01005 	mov	r1, r5
  606150:	e1a07000 	mov	r7, r0
  606154:	e1a00006 	mov	r0, r6
  606158:	ebfb1cd0 	bl	4cd4a0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  60615c:	e3570000 	cmp	r7, #0	; 0x0
  606160:	03a00000 	moveq	r0, #0	; 0x0
  606164:	e5840024 	str	r0, [r4, #36]
  606168:	e5d43065 	ldrb	r3, [r4, #101]
  60616c:	e3530000 	cmp	r3, #0	; 0x0
  606170:	1affffdd 	bne	6060ec <_ZN14ScriptCommands6Dialog6updateEi+0x118>
  606174:	e1a00004 	mov	r0, r4
  606178:	eb0000b6 	bl	606458 <_ZN14ScriptCommands6Dialog18setListenAnimationEv>
  60617c:	eaffffda 	b	6060ec <_ZN14ScriptCommands6Dialog6updateEi+0x118>
  606180:	e1a00008 	mov	r0, r8
  606184:	ebfd46cd 	bl	557cc0 <_ZNK13ScriptManager13canSkipDialogEv>
  606188:	e3500000 	cmp	r0, #0	; 0x0
  60618c:	0affffc2 	beq	60609c <_ZN14ScriptCommands6Dialog6updateEi+0xc8>
  606190:	e1a00004 	mov	r0, r4
  606194:	eb00007e 	bl	606394 <_ZN14ScriptCommands6Dialog3endEv>
  606198:	e1a00008 	mov	r0, r8
  60619c:	e3a01000 	mov	r1, #0	; 0x0
  6061a0:	ebfd46cb 	bl	557cd4 <_ZN13ScriptManager16setCanSkipDialogEb>
  6061a4:	eaffffbc 	b	60609c <_ZN14ScriptCommands6Dialog6updateEi+0xc8>
  6061a8:	e5941028 	ldr	r1, [r4, #40]
  6061ac:	e1a00009 	mov	r0, r9
  6061b0:	ebfc78e4 	bl	524548 <_ZNK13StringManager9getStringEi>
  6061b4:	e1a01000 	mov	r1, r0
  6061b8:	e59f01a4 	ldr	r0, [pc, #420]	; 606364 <_ZN14ScriptCommands6Dialog6updateEi+0x390>
  6061bc:	e08f0000 	add	r0, pc, r0
  6061c0:	eb0bfb50 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6061c4:	eaffffa2 	b	606054 <_ZN14ScriptCommands6Dialog6updateEi+0x80>
  6061c8:	ebf62ad8 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6061cc:	e2841038 	add	r1, r4, #56	; 0x38
  6061d0:	ebfcf082 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  6061d4:	e594c030 	ldr	ip, [r4, #48]
  6061d8:	e5943034 	ldr	r3, [r4, #52]
  6061dc:	e5942060 	ldr	r2, [r4, #96]
  6061e0:	e58dc000 	str	ip, [sp]
  6061e4:	e1a01000 	mov	r1, r0
  6061e8:	e59f0178 	ldr	r0, [pc, #376]	; 606368 <_ZN14ScriptCommands6Dialog6updateEi+0x394>
  6061ec:	e08f0000 	add	r0, pc, r0
  6061f0:	eb0bfb44 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6061f4:	e5d83018 	ldrb	r3, [r8, #24]
  6061f8:	e3530000 	cmp	r3, #0	; 0x0
  6061fc:	0affffa6 	beq	60609c <_ZN14ScriptCommands6Dialog6updateEi+0xc8>
  606200:	eaffffde 	b	606180 <_ZN14ScriptCommands6Dialog6updateEi+0x1ac>
  606204:	e1a00008 	mov	r0, r8
  606208:	ebfd46ac 	bl	557cc0 <_ZNK13ScriptManager13canSkipDialogEv>
  60620c:	e3500000 	cmp	r0, #0	; 0x0
  606210:	0affffbe 	beq	606110 <_ZN14ScriptCommands6Dialog6updateEi+0x13c>
  606214:	e3e05000 	mvn	r5, #0	; 0x0
  606218:	e5845030 	str	r5, [r4, #48]
  60621c:	ebf62a7f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606220:	ebfd46a2 	bl	557cb0 <_ZNK13ScriptManager16getCurrentDialogEv>
  606224:	e1540000 	cmp	r4, r0
  606228:	0a000028 	beq	6062d0 <_ZN14ScriptCommands6Dialog6updateEi+0x2fc>
  60622c:	e5d43065 	ldrb	r3, [r4, #101]
  606230:	e3530000 	cmp	r3, #0	; 0x0
  606234:	13a00001 	movne	r0, #1	; 0x1
  606238:	1affffb5 	bne	606114 <_ZN14ScriptCommands6Dialog6updateEi+0x140>
  60623c:	e1a00004 	mov	r0, r4
  606240:	eb000084 	bl	606458 <_ZN14ScriptCommands6Dialog18setListenAnimationEv>
  606244:	e3a00001 	mov	r0, #1	; 0x1
  606248:	eaffffb1 	b	606114 <_ZN14ScriptCommands6Dialog6updateEi+0x140>
  60624c:	e5943034 	ldr	r3, [r4, #52]
  606250:	e3530000 	cmp	r3, #0	; 0x0
  606254:	caffffaa 	bgt	606104 <_ZN14ScriptCommands6Dialog6updateEi+0x130>
  606258:	e5943030 	ldr	r3, [r4, #48]
  60625c:	e3530000 	cmp	r3, #0	; 0x0
  606260:	caffffa7 	bgt	606104 <_ZN14ScriptCommands6Dialog6updateEi+0x130>
  606264:	eaffffea 	b	606214 <_ZN14ScriptCommands6Dialog6updateEi+0x240>
  606268:	e59f10fc 	ldr	r1, [pc, #252]	; 60636c <_ZN14ScriptCommands6Dialog6updateEi+0x398>
  60626c:	e3a020c0 	mov	r2, #192	; 0xc0
  606270:	e3a03001 	mov	r3, #1	; 0x1
  606274:	e3a0004c 	mov	r0, #76	; 0x4c
  606278:	e08f1001 	add	r1, pc, r1
  60627c:	ebf6180a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606280:	e1a0b000 	mov	fp, r0
  606284:	ebff7d8b 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  606288:	e1a0000b 	mov	r0, fp
  60628c:	e588b000 	str	fp, [r8]
  606290:	ebff7dd9 	bl	5e59fc <_ZN16AnimationManager4initEv>
  606294:	eaffff69 	b	606040 <_ZN14ScriptCommands6Dialog6updateEi+0x6c>
  606298:	e59f10d0 	ldr	r1, [pc, #208]	; 606370 <_ZN14ScriptCommands6Dialog6updateEi+0x39c>
  60629c:	e3a020c0 	mov	r2, #192	; 0xc0
  6062a0:	e3a03001 	mov	r3, #1	; 0x1
  6062a4:	e3a0004c 	mov	r0, #76	; 0x4c
  6062a8:	e08f1001 	add	r1, pc, r1
  6062ac:	ebf617fe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6062b0:	e1a07000 	mov	r7, r0
  6062b4:	ebff7d7f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  6062b8:	e1a00007 	mov	r0, r7
  6062bc:	e5857000 	str	r7, [r5]
  6062c0:	ebff7dcd 	bl	5e59fc <_ZN16AnimationManager4initEv>
  6062c4:	e5950000 	ldr	r0, [r5]
  6062c8:	e5942020 	ldr	r2, [r4, #32]
  6062cc:	eaffff7a 	b	6060bc <_ZN14ScriptCommands6Dialog6updateEi+0xe8>
  6062d0:	ebf629cd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6062d4:	e5903008 	ldr	r3, [r0, #8]
  6062d8:	e3530000 	cmp	r3, #0	; 0x0
  6062dc:	0a00000b 	beq	606310 <_ZN14ScriptCommands6Dialog6updateEi+0x33c>
  6062e0:	ebf629c9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6062e4:	e1a01005 	mov	r1, r5
  6062e8:	e5900008 	ldr	r0, [r0, #8]
  6062ec:	ebfee4ca 	bl	5bf61c <_ZN15CinematicLayout9setDialogEi>
  6062f0:	ebf629c5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6062f4:	e1a01005 	mov	r1, r5
  6062f8:	e5900008 	ldr	r0, [r0, #8]
  6062fc:	ebfee478 	bl	5bf4e4 <_ZN15CinematicLayout7setNameEi>
  606300:	ebf629c1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606304:	e1a01005 	mov	r1, r5
  606308:	e5900008 	ldr	r0, [r0, #8]
  60630c:	ebfee474 	bl	5bf4e4 <_ZN15CinematicLayout7setNameEi>
  606310:	ebf629bd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606314:	e5903004 	ldr	r3, [r0, #4]
  606318:	e3530000 	cmp	r3, #0	; 0x0
  60631c:	0affffc2 	beq	60622c <_ZN14ScriptCommands6Dialog6updateEi+0x258>
  606320:	ebf62a3e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606324:	ebfd4178 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  606328:	e3500000 	cmp	r0, #0	; 0x0
  60632c:	1affffbe 	bne	60622c <_ZN14ScriptCommands6Dialog6updateEi+0x258>
  606330:	ebf629b5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606334:	e3e01000 	mvn	r1, #0	; 0x0
  606338:	e5900004 	ldr	r0, [r0, #4]
  60633c:	ebfede13 	bl	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
  606340:	ebf629b1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606344:	e3e01000 	mvn	r1, #0	; 0x0
  606348:	e5900004 	ldr	r0, [r0, #4]
  60634c:	ebfede61 	bl	5bdcd8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi>
  606350:	eaffffb5 	b	60622c <_ZN14ScriptCommands6Dialog6updateEi+0x258>
  606354:	0087f4b4 	.word	0x0087f4b4
  606358:	00004638 	.word	0x00004638
  60635c:	000047e0 	.word	0x000047e0
  606360:	000044e4 	.word	0x000044e4
  606364:	0074df54 	.word	0x0074df54
  606368:	0074df30 	.word	0x0074df30
  60636c:	00730780 	.word	0x00730780
  606370:	00730750 	.word	0x00730750
