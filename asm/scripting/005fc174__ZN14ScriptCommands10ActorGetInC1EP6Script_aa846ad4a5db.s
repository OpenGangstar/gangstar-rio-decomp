/* _ZN14ScriptCommands10ActorGetInC1EP6Script
 * ScriptCommands::ActorGetIn::ActorGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12666
 * Address: 0x005fc174  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12666
 * Status: analysis listing
 */

005fc174 <_ZN14ScriptCommands10ActorGetInC1EP6Script>:
  5fc174:	e59f2050 	ldr	r2, [pc, #80]	; 5fc1cc <_ZN14ScriptCommands10ActorGetInC1EP6Script+0x58>
  5fc178:	e3a0c000 	mov	ip, #0	; 0x0
  5fc17c:	e92d0030 	push	{r4, r5}
  5fc180:	e59f5048 	ldr	r5, [pc, #72]	; 5fc1d0 <_ZN14ScriptCommands10ActorGetInC1EP6Script+0x5c>
  5fc184:	e59f4048 	ldr	r4, [pc, #72]	; 5fc1d4 <_ZN14ScriptCommands10ActorGetInC1EP6Script+0x60>
  5fc188:	e08f2002 	add	r2, pc, r2
  5fc18c:	e5801004 	str	r1, [r0, #4]
  5fc190:	e7925005 	ldr	r5, [r2, r5]
  5fc194:	e7924004 	ldr	r4, [r2, r4]
  5fc198:	e285500c 	add	r5, r5, #12	; 0xc
  5fc19c:	e5c0c01c 	strb	ip, [r0, #28]
  5fc1a0:	e2842040 	add	r2, r4, #64	; 0x40
  5fc1a4:	e5805020 	str	r5, [r0, #32]
  5fc1a8:	e2844008 	add	r4, r4, #8	; 0x8
  5fc1ac:	e5802008 	str	r2, [r0, #8]
  5fc1b0:	e5804000 	str	r4, [r0]
  5fc1b4:	e580c00c 	str	ip, [r0, #12]
  5fc1b8:	e580c010 	str	ip, [r0, #16]
  5fc1bc:	e5c0c014 	strb	ip, [r0, #20]
  5fc1c0:	e5805018 	str	r5, [r0, #24]
  5fc1c4:	e8bd0030 	pop	{r4, r5}
  5fc1c8:	e12fff1e 	bx	lr
  5fc1cc:	0088931c 	.word	0x0088931c
  5fc1d0:	000041b8 	.word	0x000041b8
  5fc1d4:	00001a0c 	.word	0x00001a0c
