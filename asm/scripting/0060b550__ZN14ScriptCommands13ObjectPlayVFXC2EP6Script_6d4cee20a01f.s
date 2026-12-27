/* _ZN14ScriptCommands13ObjectPlayVFXC2EP6Script
 * ScriptCommands::ObjectPlayVFX::ObjectPlayVFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24950
 * Address: 0x0060b550  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24950
 * Status: analysis listing
 */

0060b550 <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script>:
  60b550:	e59f2044 	ldr	r2, [pc, #68]	; 60b59c <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script+0x4c>
  60b554:	e92d0030 	push	{r4, r5}
  60b558:	e59fc040 	ldr	ip, [pc, #64]	; 60b5a0 <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script+0x50>
  60b55c:	e59f4040 	ldr	r4, [pc, #64]	; 60b5a4 <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script+0x54>
  60b560:	e08f2002 	add	r2, pc, r2
  60b564:	e3a05000 	mov	r5, #0	; 0x0
  60b568:	e5801004 	str	r1, [r0, #4]
  60b56c:	e792c00c 	ldr	ip, [r2, ip]
  60b570:	e7924004 	ldr	r4, [r2, r4]
  60b574:	e5805010 	str	r5, [r0, #16]
  60b578:	e28c2040 	add	r2, ip, #64	; 0x40
  60b57c:	e284400c 	add	r4, r4, #12	; 0xc
  60b580:	e28cc008 	add	ip, ip, #8	; 0x8
  60b584:	e5804014 	str	r4, [r0, #20]
  60b588:	e5802008 	str	r2, [r0, #8]
  60b58c:	e580c000 	str	ip, [r0]
  60b590:	e580500c 	str	r5, [r0, #12]
  60b594:	e8bd0030 	pop	{r4, r5}
  60b598:	e12fff1e 	bx	lr
  60b59c:	00879f44 	.word	0x00879f44
  60b5a0:	000032f8 	.word	0x000032f8
  60b5a4:	000041b8 	.word	0x000041b8
