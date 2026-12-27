/* _ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC1EP6Script
 * ScriptCommands::ActorActivateScriptedBehaviorScript::ActorActivateScriptedBehaviorScript(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12024
 * Address: 0x00602948  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12024
 * Status: analysis listing
 */

00602948 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC1EP6Script>:
  602948:	e59f2044 	ldr	r2, [pc, #68]	; 602994 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC1EP6Script+0x4c>
  60294c:	e92d0030 	push	{r4, r5}
  602950:	e59fc040 	ldr	ip, [pc, #64]	; 602998 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC1EP6Script+0x50>
  602954:	e59f4040 	ldr	r4, [pc, #64]	; 60299c <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC1EP6Script+0x54>
  602958:	e08f2002 	add	r2, pc, r2
  60295c:	e3a05000 	mov	r5, #0	; 0x0
  602960:	e5801004 	str	r1, [r0, #4]
  602964:	e792c00c 	ldr	ip, [r2, ip]
  602968:	e7924004 	ldr	r4, [r2, r4]
  60296c:	e5c05014 	strb	r5, [r0, #20]
  602970:	e28c2040 	add	r2, ip, #64	; 0x40
  602974:	e284400c 	add	r4, r4, #12	; 0xc
  602978:	e28cc008 	add	ip, ip, #8	; 0x8
  60297c:	e5804010 	str	r4, [r0, #16]
  602980:	e5802008 	str	r2, [r0, #8]
  602984:	e580c000 	str	ip, [r0]
  602988:	e580500c 	str	r5, [r0, #12]
  60298c:	e8bd0030 	pop	{r4, r5}
  602990:	e12fff1e 	bx	lr
  602994:	00882b4c 	.word	0x00882b4c
  602998:	00000dc8 	.word	0x00000dc8
  60299c:	000041b8 	.word	0x000041b8
