/* _ZN14ScriptCommands9ActorMoveC2EP6Script
 * ScriptCommands::ActorMove::ActorMove(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27036
 * Address: 0x005fb350  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27036
 * Status: analysis listing
 */

005fb350 <_ZN14ScriptCommands9ActorMoveC2EP6Script>:
  5fb350:	e59f2040 	ldr	r2, [pc, #64]	; 5fb398 <_ZN14ScriptCommands9ActorMoveC2EP6Script+0x48>
  5fb354:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb358:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb39c <_ZN14ScriptCommands9ActorMoveC2EP6Script+0x4c>
  5fb35c:	e59f403c 	ldr	r4, [pc, #60]	; 5fb3a0 <_ZN14ScriptCommands9ActorMoveC2EP6Script+0x50>
  5fb360:	e08f2002 	add	r2, pc, r2
  5fb364:	e5801004 	str	r1, [r0, #4]
  5fb368:	e792c00c 	ldr	ip, [r2, ip]
  5fb36c:	e7924004 	ldr	r4, [r2, r4]
  5fb370:	e3a02000 	mov	r2, #0	; 0x0
  5fb374:	e580200c 	str	r2, [r0, #12]
  5fb378:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb37c:	e284400c 	add	r4, r4, #12	; 0xc
  5fb380:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb384:	e5804010 	str	r4, [r0, #16]
  5fb388:	e5802008 	str	r2, [r0, #8]
  5fb38c:	e580c000 	str	ip, [r0]
  5fb390:	e8bd0010 	pop	{r4}
  5fb394:	e12fff1e 	bx	lr
  5fb398:	0088a144 	.word	0x0088a144
  5fb39c:	00002ea4 	.word	0x00002ea4
  5fb3a0:	000041b8 	.word	0x000041b8
