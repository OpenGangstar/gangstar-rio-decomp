/* _ZN14ScriptCommands22SystemWaitForStreaming6updateEi
 * ScriptCommands::SystemWaitForStreaming::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4868
 * Address: 0x00613160  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4868
 * Status: analysis listing
 */

00613160 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi>:
  613160:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  613164:	e5906014 	ldr	r6, [r0, #20]
  613168:	e59f5190 	ldr	r5, [pc, #400]	; 613300 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1a0>
  61316c:	e1a04000 	mov	r4, r0
  613170:	e3560000 	cmp	r6, #0	; 0x0
  613174:	e1a07001 	mov	r7, r1
  613178:	e08f5005 	add	r5, pc, r5
  61317c:	1a00000c 	bne	6131b4 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x54>
  613180:	e5903018 	ldr	r3, [r0, #24]
  613184:	e3530004 	cmp	r3, #4	; 0x4
  613188:	ca00000f 	bgt	6131cc <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x6c>
  61318c:	e594201c 	ldr	r2, [r4, #28]
  613190:	e2833001 	add	r3, r3, #1	; 0x1
  613194:	e5843018 	str	r3, [r4, #24]
  613198:	e3a00000 	mov	r0, #0	; 0x0
  61319c:	e0823007 	add	r3, r2, r7
  6131a0:	e584301c 	str	r3, [r4, #28]
  6131a4:	e5943020 	ldr	r3, [r4, #32]
  6131a8:	e0837007 	add	r7, r3, r7
  6131ac:	e5847020 	str	r7, [r4, #32]
  6131b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6131b4:	e3560001 	cmp	r6, #1	; 0x1
  6131b8:	0a00002c 	beq	613270 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x110>
  6131bc:	e3560002 	cmp	r6, #2	; 0x2
  6131c0:	0a00001b 	beq	613234 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xd4>
  6131c4:	e5943018 	ldr	r3, [r4, #24]
  6131c8:	eaffffef 	b	61318c <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x2c>
  6131cc:	e59f3130 	ldr	r3, [pc, #304]	; 613304 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1a4>
  6131d0:	e1a01006 	mov	r1, r6
  6131d4:	e7950003 	ldr	r0, [r5, r3]
  6131d8:	e59f3128 	ldr	r3, [pc, #296]	; 613308 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1a8>
  6131dc:	e7952003 	ldr	r2, [r5, r3]
  6131e0:	e59f3124 	ldr	r3, [pc, #292]	; 61330c <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1ac>
  6131e4:	e7953003 	ldr	r3, [r5, r3]
  6131e8:	ebff2cb7 	bl	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  6131ec:	e59f311c 	ldr	r3, [pc, #284]	; 613310 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1b0>
  6131f0:	e7955003 	ldr	r5, [r5, r3]
  6131f4:	e5950000 	ldr	r0, [r5]
  6131f8:	e2800e55 	add	r0, r0, #1360	; 0x550
  6131fc:	e2800004 	add	r0, r0, #4	; 0x4
  613200:	eb0012ed 	bl	617dbc <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x20c>
  613204:	e5953000 	ldr	r3, [r5]
  613208:	e5c366b0 	strb	r6, [r3, #1712]
  61320c:	e3a03001 	mov	r3, #1	; 0x1
  613210:	e5843014 	str	r3, [r4, #20]
  613214:	e3a03000 	mov	r3, #0	; 0x0
  613218:	e584301c 	str	r3, [r4, #28]
  61321c:	e5843018 	str	r3, [r4, #24]
  613220:	e3a00000 	mov	r0, #0	; 0x0
  613224:	e5943020 	ldr	r3, [r4, #32]
  613228:	e0837007 	add	r7, r3, r7
  61322c:	e5847020 	str	r7, [r4, #32]
  613230:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  613234:	e59f30d8 	ldr	r3, [pc, #216]	; 613314 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1b4>
  613238:	e3a08000 	mov	r8, #0	; 0x0
  61323c:	e7953003 	ldr	r3, [r5, r3]
  613240:	e5c38000 	strb	r8, [r3]
  613244:	e5d03024 	ldrb	r3, [r0, #36]
  613248:	e1530008 	cmp	r3, r8
  61324c:	1a000027 	bne	6132f0 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x190>
  613250:	e5943018 	ldr	r3, [r4, #24]
  613254:	e353000a 	cmp	r3, #10	; 0xa
  613258:	ca000014 	bgt	6132b0 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x150>
  61325c:	e5943014 	ldr	r3, [r4, #20]
  613260:	e1560003 	cmp	r6, r3
  613264:	1affffea 	bne	613214 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xb4>
  613268:	e5943018 	ldr	r3, [r4, #24]
  61326c:	eaffffc6 	b	61318c <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x2c>
  613270:	ebf65307 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  613274:	e59f3098 	ldr	r3, [pc, #152]	; 613314 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1b4>
  613278:	e7953003 	ldr	r3, [r5, r3]
  61327c:	e5c36000 	strb	r6, [r3]
  613280:	e5943020 	ldr	r3, [r4, #32]
  613284:	e3530e7d 	cmp	r3, #2000	; 0x7d0
  613288:	e1a08000 	mov	r8, r0
  61328c:	ca00000e 	bgt	6132cc <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x16c>
  613290:	e3580000 	cmp	r8, #0	; 0x0
  613294:	0a000010 	beq	6132dc <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x17c>
  613298:	e5943018 	ldr	r3, [r4, #24]
  61329c:	e3530003 	cmp	r3, #3	; 0x3
  6132a0:	c3a03002 	movgt	r3, #2	; 0x2
  6132a4:	c5843014 	strgt	r3, [r4, #20]
  6132a8:	caffffd9 	bgt	613214 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xb4>
  6132ac:	eaffffea 	b	61325c <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xfc>
  6132b0:	e59f2058 	ldr	r2, [pc, #88]	; 613310 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x1b0>
  6132b4:	e3a03001 	mov	r3, #1	; 0x1
  6132b8:	e1a00003 	mov	r0, r3
  6132bc:	e7952002 	ldr	r2, [r5, r2]
  6132c0:	e5922000 	ldr	r2, [r2]
  6132c4:	e5c236b0 	strb	r3, [r2, #1712]
  6132c8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6132cc:	e5c46024 	strb	r6, [r4, #36]
  6132d0:	ebf5f652 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6132d4:	ebfd0d9c 	bl	55694c <_ZN13ScriptManager11showLoadingEv>
  6132d8:	eaffffec 	b	613290 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x130>
  6132dc:	e5848018 	str	r8, [r4, #24]
  6132e0:	e3a00010 	mov	r0, #16	; 0x10
  6132e4:	eb0b9f64 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  6132e8:	e5943014 	ldr	r3, [r4, #20]
  6132ec:	eaffffdb 	b	613260 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x100>
  6132f0:	ebf5f64a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6132f4:	ebfd0dad 	bl	5569b0 <_ZN13ScriptManager11hideLoadingEv>
  6132f8:	e5c48024 	strb	r8, [r4, #36]
  6132fc:	eaffffd3 	b	613250 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xf0>
  613300:	0087232c 	.word	0x0087232c
  613304:	00003600 	.word	0x00003600
  613308:	00004a5c 	.word	0x00004a5c
  61330c:	000017f0 	.word	0x000017f0
  613310:	00003748 	.word	0x00003748
  613314:	00003fd8 	.word	0x00003fd8
