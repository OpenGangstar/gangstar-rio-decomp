/* _ZN14ScriptCommands9ActorMoveC1EP6Script
 * ScriptCommands::ActorMove::ActorMove(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26816
 * Address: 0x005fb3a4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26816
 * Status: analysis listing
 */

005fb3a4 <_ZN14ScriptCommands9ActorMoveC1EP6Script>:
  5fb3a4:	e59f2040 	ldr	r2, [pc, #64]	; 5fb3ec <_ZN14ScriptCommands9ActorMoveC1EP6Script+0x48>
  5fb3a8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb3ac:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb3f0 <_ZN14ScriptCommands9ActorMoveC1EP6Script+0x4c>
  5fb3b0:	e59f403c 	ldr	r4, [pc, #60]	; 5fb3f4 <_ZN14ScriptCommands9ActorMoveC1EP6Script+0x50>
  5fb3b4:	e08f2002 	add	r2, pc, r2
  5fb3b8:	e5801004 	str	r1, [r0, #4]
  5fb3bc:	e792c00c 	ldr	ip, [r2, ip]
  5fb3c0:	e7924004 	ldr	r4, [r2, r4]
  5fb3c4:	e3a02000 	mov	r2, #0	; 0x0
  5fb3c8:	e580200c 	str	r2, [r0, #12]
  5fb3cc:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb3d0:	e284400c 	add	r4, r4, #12	; 0xc
  5fb3d4:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb3d8:	e5804010 	str	r4, [r0, #16]
  5fb3dc:	e5802008 	str	r2, [r0, #8]
  5fb3e0:	e580c000 	str	ip, [r0]
  5fb3e4:	e8bd0010 	pop	{r4}
  5fb3e8:	e12fff1e 	bx	lr
  5fb3ec:	0088a0f0 	.word	0x0088a0f0
  5fb3f0:	00002ea4 	.word	0x00002ea4
  5fb3f4:	000041b8 	.word	0x000041b8
