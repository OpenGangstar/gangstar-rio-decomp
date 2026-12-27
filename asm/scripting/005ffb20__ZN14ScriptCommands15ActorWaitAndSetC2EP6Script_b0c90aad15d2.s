/* _ZN14ScriptCommands15ActorWaitAndSetC2EP6Script
 * ScriptCommands::ActorWaitAndSet::ActorWaitAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26099
 * Address: 0x005ffb20  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26099
 * Status: analysis listing
 */

005ffb20 <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script>:
  5ffb20:	e59f2058 	ldr	r2, [pc, #88]	; 5ffb80 <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script+0x60>
  5ffb24:	e92d0030 	push	{r4, r5}
  5ffb28:	e59fc054 	ldr	ip, [pc, #84]	; 5ffb84 <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script+0x64>
  5ffb2c:	e59f4054 	ldr	r4, [pc, #84]	; 5ffb88 <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script+0x68>
  5ffb30:	e08f2002 	add	r2, pc, r2
  5ffb34:	e30d58f1 	movw	r5, #55537	; 0xd8f1
  5ffb38:	e5801004 	str	r1, [r0, #4]
  5ffb3c:	e792c00c 	ldr	ip, [r2, ip]
  5ffb40:	e3a01000 	mov	r1, #0	; 0x0
  5ffb44:	e7924004 	ldr	r4, [r2, r4]
  5ffb48:	e34f5fff 	movt	r5, #65535	; 0xffff
  5ffb4c:	e5805020 	str	r5, [r0, #32]
  5ffb50:	e28c2040 	add	r2, ip, #64	; 0x40
  5ffb54:	e284400c 	add	r4, r4, #12	; 0xc
  5ffb58:	e28cc008 	add	ip, ip, #8	; 0x8
  5ffb5c:	e580101c 	str	r1, [r0, #28]
  5ffb60:	e5804014 	str	r4, [r0, #20]
  5ffb64:	e5802008 	str	r2, [r0, #8]
  5ffb68:	e580c000 	str	ip, [r0]
  5ffb6c:	e580100c 	str	r1, [r0, #12]
  5ffb70:	e5801010 	str	r1, [r0, #16]
  5ffb74:	e5801018 	str	r1, [r0, #24]
  5ffb78:	e8bd0030 	pop	{r4, r5}
  5ffb7c:	e12fff1e 	bx	lr
  5ffb80:	00885974 	.word	0x00885974
  5ffb84:	000013d4 	.word	0x000013d4
  5ffb88:	000041b8 	.word	0x000041b8
