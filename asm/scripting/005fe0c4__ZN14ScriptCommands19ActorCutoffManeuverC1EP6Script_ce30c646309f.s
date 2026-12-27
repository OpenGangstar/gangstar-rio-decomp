/* _ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script
 * ScriptCommands::ActorCutoffManeuver::ActorCutoffManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19849
 * Address: 0x005fe0c4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19849
 * Status: analysis listing
 */

005fe0c4 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script>:
  5fe0c4:	e59f2040 	ldr	r2, [pc, #64]	; 5fe10c <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script+0x48>
  5fe0c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe0cc:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe110 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script+0x4c>
  5fe0d0:	e59f403c 	ldr	r4, [pc, #60]	; 5fe114 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script+0x50>
  5fe0d4:	e08f2002 	add	r2, pc, r2
  5fe0d8:	e5801004 	str	r1, [r0, #4]
  5fe0dc:	e792c00c 	ldr	ip, [r2, ip]
  5fe0e0:	e7924004 	ldr	r4, [r2, r4]
  5fe0e4:	e3a02000 	mov	r2, #0	; 0x0
  5fe0e8:	e580200c 	str	r2, [r0, #12]
  5fe0ec:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe0f0:	e284400c 	add	r4, r4, #12	; 0xc
  5fe0f4:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe0f8:	e5804010 	str	r4, [r0, #16]
  5fe0fc:	e5802008 	str	r2, [r0, #8]
  5fe100:	e580c000 	str	ip, [r0]
  5fe104:	e8bd0010 	pop	{r4}
  5fe108:	e12fff1e 	bx	lr
  5fe10c:	008873d0 	.word	0x008873d0
  5fe110:	00003dd4 	.word	0x00003dd4
  5fe114:	000041b8 	.word	0x000041b8
