/* _ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC2EP6Script
 * ScriptCommands::ActorActivateScriptedBehaviorScript::ActorActivateScriptedBehaviorScript(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1461
 * Address: 0x006028f0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1461
 * Status: analysis listing
 */

006028f0 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC2EP6Script>:
  6028f0:	e59f2044 	ldr	r2, [pc, #68]	; 60293c <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC2EP6Script+0x4c>
  6028f4:	e92d0030 	push	{r4, r5}
  6028f8:	e59fc040 	ldr	ip, [pc, #64]	; 602940 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC2EP6Script+0x50>
  6028fc:	e59f4040 	ldr	r4, [pc, #64]	; 602944 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC2EP6Script+0x54>
  602900:	e08f2002 	add	r2, pc, r2
  602904:	e3a05000 	mov	r5, #0	; 0x0
  602908:	e5801004 	str	r1, [r0, #4]
  60290c:	e792c00c 	ldr	ip, [r2, ip]
  602910:	e7924004 	ldr	r4, [r2, r4]
  602914:	e5c05014 	strb	r5, [r0, #20]
  602918:	e28c2040 	add	r2, ip, #64	; 0x40
  60291c:	e284400c 	add	r4, r4, #12	; 0xc
  602920:	e28cc008 	add	ip, ip, #8	; 0x8
  602924:	e5804010 	str	r4, [r0, #16]
  602928:	e5802008 	str	r2, [r0, #8]
  60292c:	e580c000 	str	ip, [r0]
  602930:	e580500c 	str	r5, [r0, #12]
  602934:	e8bd0030 	pop	{r4, r5}
  602938:	e12fff1e 	bx	lr
  60293c:	00882ba4 	.word	0x00882ba4
  602940:	00000dc8 	.word	0x00000dc8
  602944:	000041b8 	.word	0x000041b8
