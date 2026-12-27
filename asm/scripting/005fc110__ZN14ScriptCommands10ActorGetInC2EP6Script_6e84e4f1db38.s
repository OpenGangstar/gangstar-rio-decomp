/* _ZN14ScriptCommands10ActorGetInC2EP6Script
 * ScriptCommands::ActorGetIn::ActorGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7393
 * Address: 0x005fc110  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7393
 * Status: analysis listing
 */

005fc110 <_ZN14ScriptCommands10ActorGetInC2EP6Script>:
  5fc110:	e59f2050 	ldr	r2, [pc, #80]	; 5fc168 <_ZN14ScriptCommands10ActorGetInC2EP6Script+0x58>
  5fc114:	e3a0c000 	mov	ip, #0	; 0x0
  5fc118:	e92d0030 	push	{r4, r5}
  5fc11c:	e59f5048 	ldr	r5, [pc, #72]	; 5fc16c <_ZN14ScriptCommands10ActorGetInC2EP6Script+0x5c>
  5fc120:	e59f4048 	ldr	r4, [pc, #72]	; 5fc170 <_ZN14ScriptCommands10ActorGetInC2EP6Script+0x60>
  5fc124:	e08f2002 	add	r2, pc, r2
  5fc128:	e5801004 	str	r1, [r0, #4]
  5fc12c:	e7925005 	ldr	r5, [r2, r5]
  5fc130:	e7924004 	ldr	r4, [r2, r4]
  5fc134:	e285500c 	add	r5, r5, #12	; 0xc
  5fc138:	e5c0c01c 	strb	ip, [r0, #28]
  5fc13c:	e2842040 	add	r2, r4, #64	; 0x40
  5fc140:	e5805020 	str	r5, [r0, #32]
  5fc144:	e2844008 	add	r4, r4, #8	; 0x8
  5fc148:	e5802008 	str	r2, [r0, #8]
  5fc14c:	e5804000 	str	r4, [r0]
  5fc150:	e580c00c 	str	ip, [r0, #12]
  5fc154:	e580c010 	str	ip, [r0, #16]
  5fc158:	e5c0c014 	strb	ip, [r0, #20]
  5fc15c:	e5805018 	str	r5, [r0, #24]
  5fc160:	e8bd0030 	pop	{r4, r5}
  5fc164:	e12fff1e 	bx	lr
  5fc168:	00889380 	.word	0x00889380
  5fc16c:	000041b8 	.word	0x000041b8
  5fc170:	00001a0c 	.word	0x00001a0c
