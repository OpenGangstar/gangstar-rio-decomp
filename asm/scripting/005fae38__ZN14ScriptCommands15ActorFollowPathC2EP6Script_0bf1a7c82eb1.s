/* _ZN14ScriptCommands15ActorFollowPathC2EP6Script
 * ScriptCommands::ActorFollowPath::ActorFollowPath(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12363
 * Address: 0x005fae38  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12363
 * Status: analysis listing
 */

005fae38 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script>:
  5fae38:	e59f2040 	ldr	r2, [pc, #64]	; 5fae80 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script+0x48>
  5fae3c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fae40:	e59fc03c 	ldr	ip, [pc, #60]	; 5fae84 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script+0x4c>
  5fae44:	e59f403c 	ldr	r4, [pc, #60]	; 5fae88 <_ZN14ScriptCommands15ActorFollowPathC2EP6Script+0x50>
  5fae48:	e08f2002 	add	r2, pc, r2
  5fae4c:	e5801004 	str	r1, [r0, #4]
  5fae50:	e792c00c 	ldr	ip, [r2, ip]
  5fae54:	e7924004 	ldr	r4, [r2, r4]
  5fae58:	e3a02000 	mov	r2, #0	; 0x0
  5fae5c:	e580200c 	str	r2, [r0, #12]
  5fae60:	e28c2040 	add	r2, ip, #64	; 0x40
  5fae64:	e284400c 	add	r4, r4, #12	; 0xc
  5fae68:	e28cc008 	add	ip, ip, #8	; 0x8
  5fae6c:	e5804010 	str	r4, [r0, #16]
  5fae70:	e5802008 	str	r2, [r0, #8]
  5fae74:	e580c000 	str	ip, [r0]
  5fae78:	e8bd0010 	pop	{r4}
  5fae7c:	e12fff1e 	bx	lr
  5fae80:	0088a65c 	.word	0x0088a65c
  5fae84:	000025c8 	.word	0x000025c8
  5fae88:	000041b8 	.word	0x000041b8
