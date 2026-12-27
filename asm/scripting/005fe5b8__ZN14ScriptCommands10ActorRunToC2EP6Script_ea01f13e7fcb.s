/* _ZN14ScriptCommands10ActorRunToC2EP6Script
 * ScriptCommands::ActorRunTo::ActorRunTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2824
 * Address: 0x005fe5b8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2824
 * Status: analysis listing
 */

005fe5b8 <_ZN14ScriptCommands10ActorRunToC2EP6Script>:
  5fe5b8:	e59f2044 	ldr	r2, [pc, #68]	; 5fe604 <_ZN14ScriptCommands10ActorRunToC2EP6Script+0x4c>
  5fe5bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe5c0:	e59fc040 	ldr	ip, [pc, #64]	; 5fe608 <_ZN14ScriptCommands10ActorRunToC2EP6Script+0x50>
  5fe5c4:	e59f4040 	ldr	r4, [pc, #64]	; 5fe60c <_ZN14ScriptCommands10ActorRunToC2EP6Script+0x54>
  5fe5c8:	e08f2002 	add	r2, pc, r2
  5fe5cc:	e5801004 	str	r1, [r0, #4]
  5fe5d0:	e792c00c 	ldr	ip, [r2, ip]
  5fe5d4:	e7924004 	ldr	r4, [r2, r4]
  5fe5d8:	e3a02000 	mov	r2, #0	; 0x0
  5fe5dc:	e580200c 	str	r2, [r0, #12]
  5fe5e0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe5e4:	e284400c 	add	r4, r4, #12	; 0xc
  5fe5e8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe5ec:	e5804014 	str	r4, [r0, #20]
  5fe5f0:	e5802008 	str	r2, [r0, #8]
  5fe5f4:	e580c000 	str	ip, [r0]
  5fe5f8:	e5804010 	str	r4, [r0, #16]
  5fe5fc:	e8bd0010 	pop	{r4}
  5fe600:	e12fff1e 	bx	lr
  5fe604:	00886edc 	.word	0x00886edc
  5fe608:	00000be0 	.word	0x00000be0
  5fe60c:	000041b8 	.word	0x000041b8
