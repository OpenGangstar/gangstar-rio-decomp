/* _ZN14ScriptCommands14ActorDriveWell5setupEv
 * ScriptCommands::ActorDriveWell::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34878
 * Address: 0x005fd8a4  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34878
 * Status: analysis listing
 */

005fd8a4 <_ZN14ScriptCommands14ActorDriveWell5setupEv>:
  5fd8a4:	e59f3080 	ldr	r3, [pc, #128]	; 5fd92c <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x88>
  5fd8a8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5fd8ac:	e79f5003 	ldr	r5, [pc, r3]
  5fd8b0:	e1a04000 	mov	r4, r0
  5fd8b4:	e5953000 	ldr	r3, [r5]
  5fd8b8:	e1a00003 	mov	r0, r3
  5fd8bc:	e5933000 	ldr	r3, [r3]
  5fd8c0:	e1a0e00f 	mov	lr, pc
  5fd8c4:	e593f140 	ldr	pc, [r3, #320]
  5fd8c8:	e3500000 	cmp	r0, #0	; 0x0
  5fd8cc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5fd8d0:	ebf98d71 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5fd8d4:	e5952000 	ldr	r2, [r5]
  5fd8d8:	e5923000 	ldr	r3, [r2]
  5fd8dc:	e5906004 	ldr	r6, [r0, #4]
  5fd8e0:	e1a00002 	mov	r0, r2
  5fd8e4:	e1a0e00f 	mov	lr, pc
  5fd8e8:	e593f140 	ldr	pc, [r3, #320]
  5fd8ec:	e59f103c 	ldr	r1, [pc, #60]	; 5fd930 <_ZN14ScriptCommands14ActorDriveWell5setupEv+0x8c>
  5fd8f0:	e3002489 	movw	r2, #1161	; 0x489
  5fd8f4:	e3a03001 	mov	r3, #1	; 0x1
  5fd8f8:	e08f1001 	add	r1, pc, r1
  5fd8fc:	e1a07000 	mov	r7, r0
  5fd900:	e3a00034 	mov	r0, #52	; 0x34
  5fd904:	ebf63a68 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd908:	e1a01007 	mov	r1, r7
  5fd90c:	e5943010 	ldr	r3, [r4, #16]
  5fd910:	e5942014 	ldr	r2, [r4, #20]
  5fd914:	e1a05000 	mov	r5, r0
  5fd918:	ebfa00e9 	bl	47dcc4 <_ZN25MissionConditionDriveWellC1EP7VehiclePii>
  5fd91c:	e1a00006 	mov	r0, r6
  5fd920:	e1a01005 	mov	r1, r5
  5fd924:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5fd928:	eaff3ac6 	b	5cc448 <_ZN7Mission17registerConditionEP17IMissionCondition>
  5fd92c:	0088b340 	.word	0x0088b340
  5fd930:	00755aec 	.word	0x00755aec
