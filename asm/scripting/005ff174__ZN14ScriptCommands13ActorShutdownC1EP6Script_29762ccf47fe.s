/* _ZN14ScriptCommands13ActorShutdownC1EP6Script
 * ScriptCommands::ActorShutdown::ActorShutdown(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12509
 * Address: 0x005ff174  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12509
 * Status: analysis listing
 */

005ff174 <_ZN14ScriptCommands13ActorShutdownC1EP6Script>:
  5ff174:	e59f2040 	ldr	r2, [pc, #64]	; 5ff1bc <_ZN14ScriptCommands13ActorShutdownC1EP6Script+0x48>
  5ff178:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5ff17c:	e59fc03c 	ldr	ip, [pc, #60]	; 5ff1c0 <_ZN14ScriptCommands13ActorShutdownC1EP6Script+0x4c>
  5ff180:	e59f403c 	ldr	r4, [pc, #60]	; 5ff1c4 <_ZN14ScriptCommands13ActorShutdownC1EP6Script+0x50>
  5ff184:	e08f2002 	add	r2, pc, r2
  5ff188:	e5801004 	str	r1, [r0, #4]
  5ff18c:	e792c00c 	ldr	ip, [r2, ip]
  5ff190:	e7924004 	ldr	r4, [r2, r4]
  5ff194:	e3a02000 	mov	r2, #0	; 0x0
  5ff198:	e580200c 	str	r2, [r0, #12]
  5ff19c:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff1a0:	e284400c 	add	r4, r4, #12	; 0xc
  5ff1a4:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff1a8:	e5804010 	str	r4, [r0, #16]
  5ff1ac:	e5802008 	str	r2, [r0, #8]
  5ff1b0:	e580c000 	str	ip, [r0]
  5ff1b4:	e8bd0010 	pop	{r4}
  5ff1b8:	e12fff1e 	bx	lr
  5ff1bc:	00886320 	.word	0x00886320
  5ff1c0:	000019c0 	.word	0x000019c0
  5ff1c4:	000041b8 	.word	0x000041b8
