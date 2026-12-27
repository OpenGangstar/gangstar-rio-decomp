/* _ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script
 * ScriptCommands::ActorCutoffManeuver::ActorCutoffManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5154
 * Address: 0x005fe070  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5154
 * Status: analysis listing
 */

005fe070 <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script>:
  5fe070:	e59f2040 	ldr	r2, [pc, #64]	; 5fe0b8 <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script+0x48>
  5fe074:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe078:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe0bc <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script+0x4c>
  5fe07c:	e59f403c 	ldr	r4, [pc, #60]	; 5fe0c0 <_ZN14ScriptCommands19ActorCutoffManeuverC2EP6Script+0x50>
  5fe080:	e08f2002 	add	r2, pc, r2
  5fe084:	e5801004 	str	r1, [r0, #4]
  5fe088:	e792c00c 	ldr	ip, [r2, ip]
  5fe08c:	e7924004 	ldr	r4, [r2, r4]
  5fe090:	e3a02000 	mov	r2, #0	; 0x0
  5fe094:	e580200c 	str	r2, [r0, #12]
  5fe098:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe09c:	e284400c 	add	r4, r4, #12	; 0xc
  5fe0a0:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe0a4:	e5804010 	str	r4, [r0, #16]
  5fe0a8:	e5802008 	str	r2, [r0, #8]
  5fe0ac:	e580c000 	str	ip, [r0]
  5fe0b0:	e8bd0010 	pop	{r4}
  5fe0b4:	e12fff1e 	bx	lr
  5fe0b8:	00887424 	.word	0x00887424
  5fe0bc:	00003dd4 	.word	0x00003dd4
  5fe0c0:	000041b8 	.word	0x000041b8
