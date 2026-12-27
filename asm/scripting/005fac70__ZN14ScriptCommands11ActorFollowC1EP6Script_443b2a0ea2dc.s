/* _ZN14ScriptCommands11ActorFollowC1EP6Script
 * ScriptCommands::ActorFollow::ActorFollow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18620
 * Address: 0x005fac70  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18620
 * Status: analysis listing
 */

005fac70 <_ZN14ScriptCommands11ActorFollowC1EP6Script>:
  5fac70:	e59f2044 	ldr	r2, [pc, #68]	; 5facbc <_ZN14ScriptCommands11ActorFollowC1EP6Script+0x4c>
  5fac74:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fac78:	e59fc040 	ldr	ip, [pc, #64]	; 5facc0 <_ZN14ScriptCommands11ActorFollowC1EP6Script+0x50>
  5fac7c:	e59f4040 	ldr	r4, [pc, #64]	; 5facc4 <_ZN14ScriptCommands11ActorFollowC1EP6Script+0x54>
  5fac80:	e08f2002 	add	r2, pc, r2
  5fac84:	e5801004 	str	r1, [r0, #4]
  5fac88:	e792c00c 	ldr	ip, [r2, ip]
  5fac8c:	e7924004 	ldr	r4, [r2, r4]
  5fac90:	e3a02000 	mov	r2, #0	; 0x0
  5fac94:	e580200c 	str	r2, [r0, #12]
  5fac98:	e28c2040 	add	r2, ip, #64	; 0x40
  5fac9c:	e284400c 	add	r4, r4, #12	; 0xc
  5faca0:	e28cc008 	add	ip, ip, #8	; 0x8
  5faca4:	e5804014 	str	r4, [r0, #20]
  5faca8:	e5802008 	str	r2, [r0, #8]
  5facac:	e580c000 	str	ip, [r0]
  5facb0:	e5804010 	str	r4, [r0, #16]
  5facb4:	e8bd0010 	pop	{r4}
  5facb8:	e12fff1e 	bx	lr
  5facbc:	0088a824 	.word	0x0088a824
  5facc0:	00002cd0 	.word	0x00002cd0
  5facc4:	000041b8 	.word	0x000041b8
