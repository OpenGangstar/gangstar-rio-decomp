/* _ZN14ScriptCommands20ActorRelinquishToken6createEP6Script
 * ScriptCommands::ActorRelinquishToken::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24791
 * Address: 0x0060316c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24791
 * Status: analysis listing
 */

0060316c <_ZN14ScriptCommands20ActorRelinquishToken6createEP6Script>:
  60316c:	e59f1048 	ldr	r1, [pc, #72]	; 6031bc <_ZN14ScriptCommands20ActorRelinquishToken6createEP6Script+0x50>
  603170:	e3a02ea5 	mov	r2, #2640	; 0xa50
  603174:	e92d4070 	push	{r4, r5, r6, lr}
  603178:	e08f1001 	add	r1, pc, r1
  60317c:	e1a05000 	mov	r5, r0
  603180:	e3a03001 	mov	r3, #1	; 0x1
  603184:	e3a00010 	mov	r0, #16	; 0x10
  603188:	e59f4030 	ldr	r4, [pc, #48]	; 6031c0 <_ZN14ScriptCommands20ActorRelinquishToken6createEP6Script+0x54>
  60318c:	ebf62446 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603190:	e59f202c 	ldr	r2, [pc, #44]	; 6031c4 <_ZN14ScriptCommands20ActorRelinquishToken6createEP6Script+0x58>
  603194:	e08f4004 	add	r4, pc, r4
  603198:	e3a01000 	mov	r1, #0	; 0x0
  60319c:	e7942002 	ldr	r2, [r4, r2]
  6031a0:	e580100c 	str	r1, [r0, #12]
  6031a4:	e2821040 	add	r1, r2, #64	; 0x40
  6031a8:	e5805004 	str	r5, [r0, #4]
  6031ac:	e2822008 	add	r2, r2, #8	; 0x8
  6031b0:	e5801008 	str	r1, [r0, #8]
  6031b4:	e5802000 	str	r2, [r0]
  6031b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6031bc:	0075026c 	.word	0x0075026c
  6031c0:	00882310 	.word	0x00882310
  6031c4:	00000f04 	.word	0x00000f04
