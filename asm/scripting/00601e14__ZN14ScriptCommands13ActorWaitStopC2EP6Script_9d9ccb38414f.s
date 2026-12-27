/* _ZN14ScriptCommands13ActorWaitStopC2EP6Script
 * ScriptCommands::ActorWaitStop::ActorWaitStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5564
 * Address: 0x00601e14  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5564
 * Status: analysis listing
 */

00601e14 <_ZN14ScriptCommands13ActorWaitStopC2EP6Script>:
  601e14:	e59f2040 	ldr	r2, [pc, #64]	; 601e5c <_ZN14ScriptCommands13ActorWaitStopC2EP6Script+0x48>
  601e18:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601e1c:	e59fc03c 	ldr	ip, [pc, #60]	; 601e60 <_ZN14ScriptCommands13ActorWaitStopC2EP6Script+0x4c>
  601e20:	e59f403c 	ldr	r4, [pc, #60]	; 601e64 <_ZN14ScriptCommands13ActorWaitStopC2EP6Script+0x50>
  601e24:	e08f2002 	add	r2, pc, r2
  601e28:	e5801004 	str	r1, [r0, #4]
  601e2c:	e792c00c 	ldr	ip, [r2, ip]
  601e30:	e7924004 	ldr	r4, [r2, r4]
  601e34:	e3a02000 	mov	r2, #0	; 0x0
  601e38:	e580200c 	str	r2, [r0, #12]
  601e3c:	e28c2040 	add	r2, ip, #64	; 0x40
  601e40:	e284400c 	add	r4, r4, #12	; 0xc
  601e44:	e28cc008 	add	ip, ip, #8	; 0x8
  601e48:	e5804010 	str	r4, [r0, #16]
  601e4c:	e5802008 	str	r2, [r0, #8]
  601e50:	e580c000 	str	ip, [r0]
  601e54:	e8bd0010 	pop	{r4}
  601e58:	e12fff1e 	bx	lr
  601e5c:	00883680 	.word	0x00883680
  601e60:	00004158 	.word	0x00004158
  601e64:	000041b8 	.word	0x000041b8
