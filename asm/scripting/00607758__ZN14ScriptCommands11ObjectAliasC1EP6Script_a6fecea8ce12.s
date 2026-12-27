/* _ZN14ScriptCommands11ObjectAliasC1EP6Script
 * ScriptCommands::ObjectAlias::ObjectAlias(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30418
 * Address: 0x00607758  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30418
 * Status: analysis listing
 */

00607758 <_ZN14ScriptCommands11ObjectAliasC1EP6Script>:
  607758:	e59f2044 	ldr	r2, [pc, #68]	; 6077a4 <_ZN14ScriptCommands11ObjectAliasC1EP6Script+0x4c>
  60775c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607760:	e59fc040 	ldr	ip, [pc, #64]	; 6077a8 <_ZN14ScriptCommands11ObjectAliasC1EP6Script+0x50>
  607764:	e59f4040 	ldr	r4, [pc, #64]	; 6077ac <_ZN14ScriptCommands11ObjectAliasC1EP6Script+0x54>
  607768:	e08f2002 	add	r2, pc, r2
  60776c:	e5801004 	str	r1, [r0, #4]
  607770:	e792c00c 	ldr	ip, [r2, ip]
  607774:	e7924004 	ldr	r4, [r2, r4]
  607778:	e3a02000 	mov	r2, #0	; 0x0
  60777c:	e580200c 	str	r2, [r0, #12]
  607780:	e28c2040 	add	r2, ip, #64	; 0x40
  607784:	e284400c 	add	r4, r4, #12	; 0xc
  607788:	e28cc008 	add	ip, ip, #8	; 0x8
  60778c:	e5804014 	str	r4, [r0, #20]
  607790:	e5802008 	str	r2, [r0, #8]
  607794:	e580c000 	str	ip, [r0]
  607798:	e5804010 	str	r4, [r0, #16]
  60779c:	e8bd0010 	pop	{r4}
  6077a0:	e12fff1e 	bx	lr
  6077a4:	0087dd3c 	.word	0x0087dd3c
  6077a8:	00001180 	.word	0x00001180
  6077ac:	000041b8 	.word	0x000041b8
