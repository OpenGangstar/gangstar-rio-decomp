/* _ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script
 * ScriptCommands::ActorSteerTowardDeepWater::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32611
 * Address: 0x005fd560  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32611
 * Status: analysis listing
 */

005fd560 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script>:
  5fd560:	e59f1058 	ldr	r1, [pc, #88]	; 5fd5c0 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x60>
  5fd564:	e3002462 	movw	r2, #1122	; 0x462
  5fd568:	e92d4070 	push	{r4, r5, r6, lr}
  5fd56c:	e08f1001 	add	r1, pc, r1
  5fd570:	e1a05000 	mov	r5, r0
  5fd574:	e3a03001 	mov	r3, #1	; 0x1
  5fd578:	e3a00014 	mov	r0, #20	; 0x14
  5fd57c:	e59f4040 	ldr	r4, [pc, #64]	; 5fd5c4 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x64>
  5fd580:	ebf63b49 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd584:	e59f103c 	ldr	r1, [pc, #60]	; 5fd5c8 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x68>
  5fd588:	e59f203c 	ldr	r2, [pc, #60]	; 5fd5cc <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x6c>
  5fd58c:	e08f4004 	add	r4, pc, r4
  5fd590:	e3a0c000 	mov	ip, #0	; 0x0
  5fd594:	e7941001 	ldr	r1, [r4, r1]
  5fd598:	e7942002 	ldr	r2, [r4, r2]
  5fd59c:	e281100c 	add	r1, r1, #12	; 0xc
  5fd5a0:	e5805004 	str	r5, [r0, #4]
  5fd5a4:	e5801010 	str	r1, [r0, #16]
  5fd5a8:	e2821040 	add	r1, r2, #64	; 0x40
  5fd5ac:	e580c00c 	str	ip, [r0, #12]
  5fd5b0:	e2822008 	add	r2, r2, #8	; 0x8
  5fd5b4:	e5801008 	str	r1, [r0, #8]
  5fd5b8:	e5802000 	str	r2, [r0]
  5fd5bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fd5c0:	00755e78 	.word	0x00755e78
  5fd5c4:	00887f18 	.word	0x00887f18
  5fd5c8:	000041b8 	.word	0x000041b8
  5fd5cc:	000016c8 	.word	0x000016c8
