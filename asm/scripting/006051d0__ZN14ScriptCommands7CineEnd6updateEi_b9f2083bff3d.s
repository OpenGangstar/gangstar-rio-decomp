/* _ZN14ScriptCommands7CineEnd6updateEi
 * ScriptCommands::CineEnd::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9634
 * Address: 0x006051d0  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9634
 * Status: analysis listing
 */

006051d0 <_ZN14ScriptCommands7CineEnd6updateEi>:
  6051d0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  6051d4:	e59f4174 	ldr	r4, [pc, #372]	; 605350 <_ZN14ScriptCommands7CineEnd6updateEi+0x180>
  6051d8:	e59f8174 	ldr	r8, [pc, #372]	; 605354 <_ZN14ScriptCommands7CineEnd6updateEi+0x184>
  6051dc:	e1a06000 	mov	r6, r0
  6051e0:	e08f4004 	add	r4, pc, r4
  6051e4:	e1a0a001 	mov	sl, r1
  6051e8:	e7943008 	ldr	r3, [r4, r8]
  6051ec:	e5d33000 	ldrb	r3, [r3]
  6051f0:	e3530000 	cmp	r3, #0	; 0x0
  6051f4:	1a000034 	bne	6052cc <_ZN14ScriptCommands7CineEnd6updateEi+0xfc>
  6051f8:	e59f7158 	ldr	r7, [pc, #344]	; 605358 <_ZN14ScriptCommands7CineEnd6updateEi+0x188>
  6051fc:	e59f5158 	ldr	r5, [pc, #344]	; 60535c <_ZN14ScriptCommands7CineEnd6updateEi+0x18c>
  605200:	e5963010 	ldr	r3, [r6, #16]
  605204:	e3530000 	cmp	r3, #0	; 0x0
  605208:	da000021 	ble	605294 <_ZN14ScriptCommands7CineEnd6updateEi+0xc4>
  60520c:	e7942005 	ldr	r2, [r4, r5]
  605210:	e30f3c19 	movw	r3, #64537	; 0xfc19
  605214:	e34f3fff 	movt	r3, #65535	; 0xffff
  605218:	e5922000 	ldr	r2, [r2]
  60521c:	e1520003 	cmp	r2, r3
  605220:	0a000034 	beq	6052f8 <_ZN14ScriptCommands7CineEnd6updateEi+0x128>
  605224:	e7949007 	ldr	r9, [r4, r7]
  605228:	e5990000 	ldr	r0, [r9]
  60522c:	e3500000 	cmp	r0, #0	; 0x0
  605230:	da000010 	ble	605278 <_ZN14ScriptCommands7CineEnd6updateEi+0xa8>
  605234:	e7943008 	ldr	r3, [r4, r8]
  605238:	e5d33000 	ldrb	r3, [r3]
  60523c:	e3530000 	cmp	r3, #0	; 0x0
  605240:	1a00003d 	bne	60533c <_ZN14ScriptCommands7CineEnd6updateEi+0x16c>
  605244:	e7943007 	ldr	r3, [r4, r7]
  605248:	e06aa000 	rsb	sl, sl, r0
  60524c:	e3e000fe 	mvn	r0, #254	; 0xfe
  605250:	e7944005 	ldr	r4, [r4, r5]
  605254:	e583a000 	str	sl, [r3]
  605258:	e0000a90 	mul	r0, r0, sl
  60525c:	e5961010 	ldr	r1, [r6, #16]
  605260:	ebf5f0b2 	bl	381530 <__aeabi_idiv>
  605264:	e3a03000 	mov	r3, #0	; 0x0
  605268:	e28000ff 	add	r0, r0, #255	; 0xff
  60526c:	e5840000 	str	r0, [r4]
  605270:	e1a00003 	mov	r0, r3
  605274:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  605278:	e7943008 	ldr	r3, [r4, r8]
  60527c:	e5d33000 	ldrb	r3, [r3]
  605280:	e3530000 	cmp	r3, #0	; 0x0
  605284:	0a000002 	beq	605294 <_ZN14ScriptCommands7CineEnd6updateEi+0xc4>
  605288:	e59f00d0 	ldr	r0, [pc, #208]	; 605360 <_ZN14ScriptCommands7CineEnd6updateEi+0x190>
  60528c:	e08f0000 	add	r0, pc, r0
  605290:	eb0bff1c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605294:	e7941007 	ldr	r1, [r4, r7]
  605298:	e30f3c19 	movw	r3, #64537	; 0xfc19
  60529c:	e7942005 	ldr	r2, [r4, r5]
  6052a0:	e34f3fff 	movt	r3, #65535	; 0xffff
  6052a4:	e5813000 	str	r3, [r1]
  6052a8:	e3a030ff 	mov	r3, #255	; 0xff
  6052ac:	e5823000 	str	r3, [r2]
  6052b0:	ebf96ef9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6052b4:	ebf9728c 	bl	461cec <_ZN12StoryManager18missionSkipFadeOutEv>
  6052b8:	ebf62e58 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6052bc:	ebfd3f6f 	bl	555080 <_ZN13ScriptManager13skipCinematicEv>
  6052c0:	e3a03001 	mov	r3, #1	; 0x1
  6052c4:	e1a00003 	mov	r0, r3
  6052c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6052cc:	e59f7084 	ldr	r7, [pc, #132]	; 605358 <_ZN14ScriptCommands7CineEnd6updateEi+0x188>
  6052d0:	e59f5084 	ldr	r5, [pc, #132]	; 60535c <_ZN14ScriptCommands7CineEnd6updateEi+0x18c>
  6052d4:	e59f0088 	ldr	r0, [pc, #136]	; 605364 <_ZN14ScriptCommands7CineEnd6updateEi+0x194>
  6052d8:	e7942007 	ldr	r2, [r4, r7]
  6052dc:	e7943005 	ldr	r3, [r4, r5]
  6052e0:	e08f0000 	add	r0, pc, r0
  6052e4:	e5961010 	ldr	r1, [r6, #16]
  6052e8:	e5922000 	ldr	r2, [r2]
  6052ec:	e5933000 	ldr	r3, [r3]
  6052f0:	eb0bff04 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6052f4:	eaffffc1 	b	605200 <_ZN14ScriptCommands7CineEnd6updateEi+0x30>
  6052f8:	e7943008 	ldr	r3, [r4, r8]
  6052fc:	e5d33000 	ldrb	r3, [r3]
  605300:	e3530000 	cmp	r3, #0	; 0x0
  605304:	1a000008 	bne	60532c <_ZN14ScriptCommands7CineEnd6updateEi+0x15c>
  605308:	e7940005 	ldr	r0, [r4, r5]
  60530c:	e3a02000 	mov	r2, #0	; 0x0
  605310:	e1a03002 	mov	r3, r2
  605314:	e7941007 	ldr	r1, [r4, r7]
  605318:	e5802000 	str	r2, [r0]
  60531c:	e1a00003 	mov	r0, r3
  605320:	e5962010 	ldr	r2, [r6, #16]
  605324:	e5812000 	str	r2, [r1]
  605328:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  60532c:	e59f0034 	ldr	r0, [pc, #52]	; 605368 <_ZN14ScriptCommands7CineEnd6updateEi+0x198>
  605330:	e08f0000 	add	r0, pc, r0
  605334:	eb0bfef3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605338:	eafffff2 	b	605308 <_ZN14ScriptCommands7CineEnd6updateEi+0x138>
  60533c:	e59f0028 	ldr	r0, [pc, #40]	; 60536c <_ZN14ScriptCommands7CineEnd6updateEi+0x19c>
  605340:	e08f0000 	add	r0, pc, r0
  605344:	eb0bfeef 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605348:	e5990000 	ldr	r0, [r9]
  60534c:	eaffffbc 	b	605244 <_ZN14ScriptCommands7CineEnd6updateEi+0x74>
  605350:	008802c4 	.word	0x008802c4
  605354:	000044e4 	.word	0x000044e4
  605358:	00000db4 	.word	0x00000db4
  60535c:	000015a4 	.word	0x000015a4
  605360:	0074ed18 	.word	0x0074ed18
  605364:	0074ec5c 	.word	0x0074ec5c
  605368:	0074ec54 	.word	0x0074ec54
  60536c:	0074ec80 	.word	0x0074ec80
