/* _ZN14ScriptCommands15ActorFollowPathC1EP6Script
 * ScriptCommands::ActorFollowPath::ActorFollowPath(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9031
 * Address: 0x005fae8c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9031
 * Status: analysis listing
 */

005fae8c <_ZN14ScriptCommands15ActorFollowPathC1EP6Script>:
  5fae8c:	e59f2040 	ldr	r2, [pc, #64]	; 5faed4 <_ZN14ScriptCommands15ActorFollowPathC1EP6Script+0x48>
  5fae90:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fae94:	e59fc03c 	ldr	ip, [pc, #60]	; 5faed8 <_ZN14ScriptCommands15ActorFollowPathC1EP6Script+0x4c>
  5fae98:	e59f403c 	ldr	r4, [pc, #60]	; 5faedc <_ZN14ScriptCommands15ActorFollowPathC1EP6Script+0x50>
  5fae9c:	e08f2002 	add	r2, pc, r2
  5faea0:	e5801004 	str	r1, [r0, #4]
  5faea4:	e792c00c 	ldr	ip, [r2, ip]
  5faea8:	e7924004 	ldr	r4, [r2, r4]
  5faeac:	e3a02000 	mov	r2, #0	; 0x0
  5faeb0:	e580200c 	str	r2, [r0, #12]
  5faeb4:	e28c2040 	add	r2, ip, #64	; 0x40
  5faeb8:	e284400c 	add	r4, r4, #12	; 0xc
  5faebc:	e28cc008 	add	ip, ip, #8	; 0x8
  5faec0:	e5804010 	str	r4, [r0, #16]
  5faec4:	e5802008 	str	r2, [r0, #8]
  5faec8:	e580c000 	str	ip, [r0]
  5faecc:	e8bd0010 	pop	{r4}
  5faed0:	e12fff1e 	bx	lr
  5faed4:	0088a608 	.word	0x0088a608
  5faed8:	000025c8 	.word	0x000025c8
  5faedc:	000041b8 	.word	0x000041b8
