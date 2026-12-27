/* _ZN14ScriptCommands24ActorSetScriptedBehaviorC1EP6Script
 * ScriptCommands::ActorSetScriptedBehavior::ActorSetScriptedBehavior(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5772
 * Address: 0x006027c4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5772
 * Status: analysis listing
 */

006027c4 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC1EP6Script>:
  6027c4:	e59f204c 	ldr	r2, [pc, #76]	; 602818 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC1EP6Script+0x54>
  6027c8:	e3a0c000 	mov	ip, #0	; 0x0
  6027cc:	e92d0030 	push	{r4, r5}
  6027d0:	e59f5044 	ldr	r5, [pc, #68]	; 60281c <_ZN14ScriptCommands24ActorSetScriptedBehaviorC1EP6Script+0x58>
  6027d4:	e59f4044 	ldr	r4, [pc, #68]	; 602820 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC1EP6Script+0x5c>
  6027d8:	e08f2002 	add	r2, pc, r2
  6027dc:	e5801004 	str	r1, [r0, #4]
  6027e0:	e7925005 	ldr	r5, [r2, r5]
  6027e4:	e7924004 	ldr	r4, [r2, r4]
  6027e8:	e285500c 	add	r5, r5, #12	; 0xc
  6027ec:	e5c0c01c 	strb	ip, [r0, #28]
  6027f0:	e2842040 	add	r2, r4, #64	; 0x40
  6027f4:	e5805018 	str	r5, [r0, #24]
  6027f8:	e2844008 	add	r4, r4, #8	; 0x8
  6027fc:	e5802008 	str	r2, [r0, #8]
  602800:	e5804000 	str	r4, [r0]
  602804:	e580c00c 	str	ip, [r0, #12]
  602808:	e5c0c010 	strb	ip, [r0, #16]
  60280c:	e580c014 	str	ip, [r0, #20]
  602810:	e8bd0030 	pop	{r4, r5}
  602814:	e12fff1e 	bx	lr
  602818:	00882ccc 	.word	0x00882ccc
  60281c:	000041b8 	.word	0x000041b8
  602820:	00002444 	.word	0x00002444
