/* _ZN14ScriptCommands11ActorFollowC2EP6Script
 * ScriptCommands::ActorFollow::ActorFollow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4256
 * Address: 0x005fac18  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4256
 * Status: analysis listing
 */

005fac18 <_ZN14ScriptCommands11ActorFollowC2EP6Script>:
  5fac18:	e59f2044 	ldr	r2, [pc, #68]	; 5fac64 <_ZN14ScriptCommands11ActorFollowC2EP6Script+0x4c>
  5fac1c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fac20:	e59fc040 	ldr	ip, [pc, #64]	; 5fac68 <_ZN14ScriptCommands11ActorFollowC2EP6Script+0x50>
  5fac24:	e59f4040 	ldr	r4, [pc, #64]	; 5fac6c <_ZN14ScriptCommands11ActorFollowC2EP6Script+0x54>
  5fac28:	e08f2002 	add	r2, pc, r2
  5fac2c:	e5801004 	str	r1, [r0, #4]
  5fac30:	e792c00c 	ldr	ip, [r2, ip]
  5fac34:	e7924004 	ldr	r4, [r2, r4]
  5fac38:	e3a02000 	mov	r2, #0	; 0x0
  5fac3c:	e580200c 	str	r2, [r0, #12]
  5fac40:	e28c2040 	add	r2, ip, #64	; 0x40
  5fac44:	e284400c 	add	r4, r4, #12	; 0xc
  5fac48:	e28cc008 	add	ip, ip, #8	; 0x8
  5fac4c:	e5804014 	str	r4, [r0, #20]
  5fac50:	e5802008 	str	r2, [r0, #8]
  5fac54:	e580c000 	str	ip, [r0]
  5fac58:	e5804010 	str	r4, [r0, #16]
  5fac5c:	e8bd0010 	pop	{r4}
  5fac60:	e12fff1e 	bx	lr
  5fac64:	0088a87c 	.word	0x0088a87c
  5fac68:	00002cd0 	.word	0x00002cd0
  5fac6c:	000041b8 	.word	0x000041b8
