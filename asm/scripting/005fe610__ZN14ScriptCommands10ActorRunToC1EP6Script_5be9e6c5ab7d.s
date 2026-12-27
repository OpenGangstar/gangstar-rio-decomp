/* _ZN14ScriptCommands10ActorRunToC1EP6Script
 * ScriptCommands::ActorRunTo::ActorRunTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17718
 * Address: 0x005fe610  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17718
 * Status: analysis listing
 */

005fe610 <_ZN14ScriptCommands10ActorRunToC1EP6Script>:
  5fe610:	e59f2044 	ldr	r2, [pc, #68]	; 5fe65c <_ZN14ScriptCommands10ActorRunToC1EP6Script+0x4c>
  5fe614:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe618:	e59fc040 	ldr	ip, [pc, #64]	; 5fe660 <_ZN14ScriptCommands10ActorRunToC1EP6Script+0x50>
  5fe61c:	e59f4040 	ldr	r4, [pc, #64]	; 5fe664 <_ZN14ScriptCommands10ActorRunToC1EP6Script+0x54>
  5fe620:	e08f2002 	add	r2, pc, r2
  5fe624:	e5801004 	str	r1, [r0, #4]
  5fe628:	e792c00c 	ldr	ip, [r2, ip]
  5fe62c:	e7924004 	ldr	r4, [r2, r4]
  5fe630:	e3a02000 	mov	r2, #0	; 0x0
  5fe634:	e580200c 	str	r2, [r0, #12]
  5fe638:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe63c:	e284400c 	add	r4, r4, #12	; 0xc
  5fe640:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe644:	e5804014 	str	r4, [r0, #20]
  5fe648:	e5802008 	str	r2, [r0, #8]
  5fe64c:	e580c000 	str	ip, [r0]
  5fe650:	e5804010 	str	r4, [r0, #16]
  5fe654:	e8bd0010 	pop	{r4}
  5fe658:	e12fff1e 	bx	lr
  5fe65c:	00886e84 	.word	0x00886e84
  5fe660:	00000be0 	.word	0x00000be0
  5fe664:	000041b8 	.word	0x000041b8
