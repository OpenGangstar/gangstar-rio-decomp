/* _ZN14ScriptCommands14ActorExitClimbC2EP6Script
 * ScriptCommands::ActorExitClimb::ActorExitClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12703
 * Address: 0x005fba78  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12703
 * Status: analysis listing
 */

005fba78 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script>:
  5fba78:	e59f2040 	ldr	r2, [pc, #64]	; 5fbac0 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script+0x48>
  5fba7c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fba80:	e59fc03c 	ldr	ip, [pc, #60]	; 5fbac4 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script+0x4c>
  5fba84:	e59f403c 	ldr	r4, [pc, #60]	; 5fbac8 <_ZN14ScriptCommands14ActorExitClimbC2EP6Script+0x50>
  5fba88:	e08f2002 	add	r2, pc, r2
  5fba8c:	e5801004 	str	r1, [r0, #4]
  5fba90:	e792c00c 	ldr	ip, [r2, ip]
  5fba94:	e7924004 	ldr	r4, [r2, r4]
  5fba98:	e3a02000 	mov	r2, #0	; 0x0
  5fba9c:	e580200c 	str	r2, [r0, #12]
  5fbaa0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fbaa4:	e284400c 	add	r4, r4, #12	; 0xc
  5fbaa8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fbaac:	e5804010 	str	r4, [r0, #16]
  5fbab0:	e5802008 	str	r2, [r0, #8]
  5fbab4:	e580c000 	str	ip, [r0]
  5fbab8:	e8bd0010 	pop	{r4}
  5fbabc:	e12fff1e 	bx	lr
  5fbac0:	00889a1c 	.word	0x00889a1c
  5fbac4:	00002898 	.word	0x00002898
  5fbac8:	000041b8 	.word	0x000041b8
