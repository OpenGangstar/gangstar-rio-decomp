/* _ZN14ScriptCommands14ActorExitClimbC1EP6Script
 * ScriptCommands::ActorExitClimb::ActorExitClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35929
 * Address: 0x005fbacc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35929
 * Status: analysis listing
 */

005fbacc <_ZN14ScriptCommands14ActorExitClimbC1EP6Script>:
  5fbacc:	e59f2040 	ldr	r2, [pc, #64]	; 5fbb14 <_ZN14ScriptCommands14ActorExitClimbC1EP6Script+0x48>
  5fbad0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fbad4:	e59fc03c 	ldr	ip, [pc, #60]	; 5fbb18 <_ZN14ScriptCommands14ActorExitClimbC1EP6Script+0x4c>
  5fbad8:	e59f403c 	ldr	r4, [pc, #60]	; 5fbb1c <_ZN14ScriptCommands14ActorExitClimbC1EP6Script+0x50>
  5fbadc:	e08f2002 	add	r2, pc, r2
  5fbae0:	e5801004 	str	r1, [r0, #4]
  5fbae4:	e792c00c 	ldr	ip, [r2, ip]
  5fbae8:	e7924004 	ldr	r4, [r2, r4]
  5fbaec:	e3a02000 	mov	r2, #0	; 0x0
  5fbaf0:	e580200c 	str	r2, [r0, #12]
  5fbaf4:	e28c2040 	add	r2, ip, #64	; 0x40
  5fbaf8:	e284400c 	add	r4, r4, #12	; 0xc
  5fbafc:	e28cc008 	add	ip, ip, #8	; 0x8
  5fbb00:	e5804010 	str	r4, [r0, #16]
  5fbb04:	e5802008 	str	r2, [r0, #8]
  5fbb08:	e580c000 	str	ip, [r0]
  5fbb0c:	e8bd0010 	pop	{r4}
  5fbb10:	e12fff1e 	bx	lr
  5fbb14:	008899c8 	.word	0x008899c8
  5fbb18:	00002898 	.word	0x00002898
  5fbb1c:	000041b8 	.word	0x000041b8
