/* _ZN14ScriptCommands24ActorSetScriptedBehaviorC2EP6Script
 * ScriptCommands::ActorSetScriptedBehavior::ActorSetScriptedBehavior(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35574
 * Address: 0x00602764  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35574
 * Status: analysis listing
 */

00602764 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC2EP6Script>:
  602764:	e59f204c 	ldr	r2, [pc, #76]	; 6027b8 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC2EP6Script+0x54>
  602768:	e3a0c000 	mov	ip, #0	; 0x0
  60276c:	e92d0030 	push	{r4, r5}
  602770:	e59f5044 	ldr	r5, [pc, #68]	; 6027bc <_ZN14ScriptCommands24ActorSetScriptedBehaviorC2EP6Script+0x58>
  602774:	e59f4044 	ldr	r4, [pc, #68]	; 6027c0 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC2EP6Script+0x5c>
  602778:	e08f2002 	add	r2, pc, r2
  60277c:	e5801004 	str	r1, [r0, #4]
  602780:	e7925005 	ldr	r5, [r2, r5]
  602784:	e7924004 	ldr	r4, [r2, r4]
  602788:	e285500c 	add	r5, r5, #12	; 0xc
  60278c:	e5c0c01c 	strb	ip, [r0, #28]
  602790:	e2842040 	add	r2, r4, #64	; 0x40
  602794:	e5805018 	str	r5, [r0, #24]
  602798:	e2844008 	add	r4, r4, #8	; 0x8
  60279c:	e5802008 	str	r2, [r0, #8]
  6027a0:	e5804000 	str	r4, [r0]
  6027a4:	e580c00c 	str	ip, [r0, #12]
  6027a8:	e5c0c010 	strb	ip, [r0, #16]
  6027ac:	e580c014 	str	ip, [r0, #20]
  6027b0:	e8bd0030 	pop	{r4, r5}
  6027b4:	e12fff1e 	bx	lr
  6027b8:	00882d2c 	.word	0x00882d2c
  6027bc:	000041b8 	.word	0x000041b8
  6027c0:	00002444 	.word	0x00002444
