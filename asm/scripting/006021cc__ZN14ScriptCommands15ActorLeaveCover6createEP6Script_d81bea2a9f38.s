/* _ZN14ScriptCommands15ActorLeaveCover6createEP6Script
 * ScriptCommands::ActorLeaveCover::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35203
 * Address: 0x006021cc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35203
 * Status: analysis listing
 */

006021cc <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script>:
  6021cc:	e59f104c 	ldr	r1, [pc, #76]	; 602220 <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script+0x54>
  6021d0:	e3002935 	movw	r2, #2357	; 0x935
  6021d4:	e92d4070 	push	{r4, r5, r6, lr}
  6021d8:	e08f1001 	add	r1, pc, r1
  6021dc:	e1a05000 	mov	r5, r0
  6021e0:	e3a03001 	mov	r3, #1	; 0x1
  6021e4:	e3a00014 	mov	r0, #20	; 0x14
  6021e8:	e59f4034 	ldr	r4, [pc, #52]	; 602224 <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script+0x58>
  6021ec:	ebf6282e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6021f0:	e59f2030 	ldr	r2, [pc, #48]	; 602228 <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script+0x5c>
  6021f4:	e08f4004 	add	r4, pc, r4
  6021f8:	e3a01000 	mov	r1, #0	; 0x0
  6021fc:	e7942002 	ldr	r2, [r4, r2]
  602200:	e5c01010 	strb	r1, [r0, #16]
  602204:	e580100c 	str	r1, [r0, #12]
  602208:	e2821040 	add	r1, r2, #64	; 0x40
  60220c:	e5805004 	str	r5, [r0, #4]
  602210:	e2822008 	add	r2, r2, #8	; 0x8
  602214:	e5801008 	str	r1, [r0, #8]
  602218:	e5802000 	str	r2, [r0]
  60221c:	e8bd8070 	pop	{r4, r5, r6, pc}
  602220:	0075120c 	.word	0x0075120c
  602224:	008832b0 	.word	0x008832b0
  602228:	00003164 	.word	0x00003164
