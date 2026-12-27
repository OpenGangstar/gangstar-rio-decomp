/* _ZN14ScriptCommands13ActorWaitStopC1EP6Script
 * ScriptCommands::ActorWaitStop::ActorWaitStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27642
 * Address: 0x00601e68  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27642
 * Status: analysis listing
 */

00601e68 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script>:
  601e68:	e59f2040 	ldr	r2, [pc, #64]	; 601eb0 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script+0x48>
  601e6c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601e70:	e59fc03c 	ldr	ip, [pc, #60]	; 601eb4 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script+0x4c>
  601e74:	e59f403c 	ldr	r4, [pc, #60]	; 601eb8 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script+0x50>
  601e78:	e08f2002 	add	r2, pc, r2
  601e7c:	e5801004 	str	r1, [r0, #4]
  601e80:	e792c00c 	ldr	ip, [r2, ip]
  601e84:	e7924004 	ldr	r4, [r2, r4]
  601e88:	e3a02000 	mov	r2, #0	; 0x0
  601e8c:	e580200c 	str	r2, [r0, #12]
  601e90:	e28c2040 	add	r2, ip, #64	; 0x40
  601e94:	e284400c 	add	r4, r4, #12	; 0xc
  601e98:	e28cc008 	add	ip, ip, #8	; 0x8
  601e9c:	e5804010 	str	r4, [r0, #16]
  601ea0:	e5802008 	str	r2, [r0, #8]
  601ea4:	e580c000 	str	ip, [r0]
  601ea8:	e8bd0010 	pop	{r4}
  601eac:	e12fff1e 	bx	lr
  601eb0:	0088362c 	.word	0x0088362c
  601eb4:	00004158 	.word	0x00004158
  601eb8:	000041b8 	.word	0x000041b8
