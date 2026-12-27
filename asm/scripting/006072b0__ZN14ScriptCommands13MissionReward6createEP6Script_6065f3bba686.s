/* _ZN14ScriptCommands13MissionReward6createEP6Script
 * ScriptCommands::MissionReward::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35505
 * Address: 0x006072b0  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35505
 * Status: analysis listing
 */

006072b0 <_ZN14ScriptCommands13MissionReward6createEP6Script>:
  6072b0:	e59f1060 	ldr	r1, [pc, #96]	; 607318 <_ZN14ScriptCommands13MissionReward6createEP6Script+0x68>
  6072b4:	e3002fa5 	movw	r2, #4005	; 0xfa5
  6072b8:	e92d4070 	push	{r4, r5, r6, lr}
  6072bc:	e08f1001 	add	r1, pc, r1
  6072c0:	e1a05000 	mov	r5, r0
  6072c4:	e3a03001 	mov	r3, #1	; 0x1
  6072c8:	e3a0001c 	mov	r0, #28	; 0x1c
  6072cc:	e59f4048 	ldr	r4, [pc, #72]	; 60731c <_ZN14ScriptCommands13MissionReward6createEP6Script+0x6c>
  6072d0:	ebf613f5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6072d4:	e59fc044 	ldr	ip, [pc, #68]	; 607320 <_ZN14ScriptCommands13MissionReward6createEP6Script+0x70>
  6072d8:	e59f2044 	ldr	r2, [pc, #68]	; 607324 <_ZN14ScriptCommands13MissionReward6createEP6Script+0x74>
  6072dc:	e08f4004 	add	r4, pc, r4
  6072e0:	e3a01000 	mov	r1, #0	; 0x0
  6072e4:	e794c00c 	ldr	ip, [r4, ip]
  6072e8:	e7942002 	ldr	r2, [r4, r2]
  6072ec:	e28cc00c 	add	ip, ip, #12	; 0xc
  6072f0:	e5805004 	str	r5, [r0, #4]
  6072f4:	e580c018 	str	ip, [r0, #24]
  6072f8:	e282c040 	add	ip, r2, #64	; 0x40
  6072fc:	e5801014 	str	r1, [r0, #20]
  607300:	e2822008 	add	r2, r2, #8	; 0x8
  607304:	e580c008 	str	ip, [r0, #8]
  607308:	e5802000 	str	r2, [r0]
  60730c:	e580100c 	str	r1, [r0, #12]
  607310:	e5801010 	str	r1, [r0, #16]
  607314:	e8bd8070 	pop	{r4, r5, r6, pc}
  607318:	0074c128 	.word	0x0074c128
  60731c:	0087e1c8 	.word	0x0087e1c8
  607320:	000041b8 	.word	0x000041b8
  607324:	00004690 	.word	0x00004690
