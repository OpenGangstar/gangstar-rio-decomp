/* _ZN14ScriptCommands11ObjectAliasC2EP6Script
 * ScriptCommands::ObjectAlias::ObjectAlias(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11192
 * Address: 0x00607700  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11192
 * Status: analysis listing
 */

00607700 <_ZN14ScriptCommands11ObjectAliasC2EP6Script>:
  607700:	e59f2044 	ldr	r2, [pc, #68]	; 60774c <_ZN14ScriptCommands11ObjectAliasC2EP6Script+0x4c>
  607704:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607708:	e59fc040 	ldr	ip, [pc, #64]	; 607750 <_ZN14ScriptCommands11ObjectAliasC2EP6Script+0x50>
  60770c:	e59f4040 	ldr	r4, [pc, #64]	; 607754 <_ZN14ScriptCommands11ObjectAliasC2EP6Script+0x54>
  607710:	e08f2002 	add	r2, pc, r2
  607714:	e5801004 	str	r1, [r0, #4]
  607718:	e792c00c 	ldr	ip, [r2, ip]
  60771c:	e7924004 	ldr	r4, [r2, r4]
  607720:	e3a02000 	mov	r2, #0	; 0x0
  607724:	e580200c 	str	r2, [r0, #12]
  607728:	e28c2040 	add	r2, ip, #64	; 0x40
  60772c:	e284400c 	add	r4, r4, #12	; 0xc
  607730:	e28cc008 	add	ip, ip, #8	; 0x8
  607734:	e5804014 	str	r4, [r0, #20]
  607738:	e5802008 	str	r2, [r0, #8]
  60773c:	e580c000 	str	ip, [r0]
  607740:	e5804010 	str	r4, [r0, #16]
  607744:	e8bd0010 	pop	{r4}
  607748:	e12fff1e 	bx	lr
  60774c:	0087dd94 	.word	0x0087dd94
  607750:	00001180 	.word	0x00001180
  607754:	000041b8 	.word	0x000041b8
