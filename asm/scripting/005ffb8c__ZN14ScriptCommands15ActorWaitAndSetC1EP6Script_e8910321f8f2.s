/* _ZN14ScriptCommands15ActorWaitAndSetC1EP6Script
 * ScriptCommands::ActorWaitAndSet::ActorWaitAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26333
 * Address: 0x005ffb8c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26333
 * Status: analysis listing
 */

005ffb8c <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script>:
  5ffb8c:	e59f2058 	ldr	r2, [pc, #88]	; 5ffbec <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script+0x60>
  5ffb90:	e92d0030 	push	{r4, r5}
  5ffb94:	e59fc054 	ldr	ip, [pc, #84]	; 5ffbf0 <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script+0x64>
  5ffb98:	e59f4054 	ldr	r4, [pc, #84]	; 5ffbf4 <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script+0x68>
  5ffb9c:	e08f2002 	add	r2, pc, r2
  5ffba0:	e30d58f1 	movw	r5, #55537	; 0xd8f1
  5ffba4:	e5801004 	str	r1, [r0, #4]
  5ffba8:	e792c00c 	ldr	ip, [r2, ip]
  5ffbac:	e3a01000 	mov	r1, #0	; 0x0
  5ffbb0:	e7924004 	ldr	r4, [r2, r4]
  5ffbb4:	e34f5fff 	movt	r5, #65535	; 0xffff
  5ffbb8:	e5805020 	str	r5, [r0, #32]
  5ffbbc:	e28c2040 	add	r2, ip, #64	; 0x40
  5ffbc0:	e284400c 	add	r4, r4, #12	; 0xc
  5ffbc4:	e28cc008 	add	ip, ip, #8	; 0x8
  5ffbc8:	e580101c 	str	r1, [r0, #28]
  5ffbcc:	e5804014 	str	r4, [r0, #20]
  5ffbd0:	e5802008 	str	r2, [r0, #8]
  5ffbd4:	e580c000 	str	ip, [r0]
  5ffbd8:	e580100c 	str	r1, [r0, #12]
  5ffbdc:	e5801010 	str	r1, [r0, #16]
  5ffbe0:	e5801018 	str	r1, [r0, #24]
  5ffbe4:	e8bd0030 	pop	{r4, r5}
  5ffbe8:	e12fff1e 	bx	lr
  5ffbec:	00885908 	.word	0x00885908
  5ffbf0:	000013d4 	.word	0x000013d4
  5ffbf4:	000041b8 	.word	0x000041b8
