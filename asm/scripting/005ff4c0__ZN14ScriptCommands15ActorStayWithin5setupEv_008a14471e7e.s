/* _ZN14ScriptCommands15ActorStayWithin5setupEv
 * ScriptCommands::ActorStayWithin::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33350
 * Address: 0x005ff4c0  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33350
 * Status: analysis listing
 */

005ff4c0 <_ZN14ScriptCommands15ActorStayWithin5setupEv>:
  5ff4c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ff4c4:	e2801024 	add	r1, r0, #36	; 0x24
  5ff4c8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5ff4cc:	e1a04000 	mov	r4, r0
  5ff4d0:	e5900004 	ldr	r0, [r0, #4]
  5ff4d4:	ebfa0d68 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff4d8:	e1a07000 	mov	r7, r0
  5ff4dc:	ebf9866e 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ff4e0:	e59f104c 	ldr	r1, [pc, #76]	; 5ff534 <_ZN14ScriptCommands15ActorStayWithin5setupEv+0x74>
  5ff4e4:	e300264e 	movw	r2, #1614	; 0x64e
  5ff4e8:	e3a03001 	mov	r3, #1	; 0x1
  5ff4ec:	e08f1001 	add	r1, pc, r1
  5ff4f0:	e5906004 	ldr	r6, [r0, #4]
  5ff4f4:	e3a0002c 	mov	r0, #44	; 0x2c
  5ff4f8:	ebf6336b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff4fc:	e594e01c 	ldr	lr, [r4, #28]
  5ff500:	e5d4c018 	ldrb	ip, [r4, #24]
  5ff504:	e1a01007 	mov	r1, r7
  5ff508:	e5947014 	ldr	r7, [r4, #20]
  5ff50c:	e5942010 	ldr	r2, [r4, #16]
  5ff510:	e5943020 	ldr	r3, [r4, #32]
  5ff514:	e88d5080 	stm	sp, {r7, ip, lr}
  5ff518:	e1a05000 	mov	r5, r0
  5ff51c:	ebf9ffae 	bl	47f3dc <_ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi>
  5ff520:	e1a00006 	mov	r0, r6
  5ff524:	e1a01005 	mov	r1, r5
  5ff528:	e28dd014 	add	sp, sp, #20	; 0x14
  5ff52c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  5ff530:	eaff33c4 	b	5cc448 <_ZN7Mission17registerConditionEP17IMissionCondition>
  5ff534:	00753ef8 	.word	0x00753ef8
