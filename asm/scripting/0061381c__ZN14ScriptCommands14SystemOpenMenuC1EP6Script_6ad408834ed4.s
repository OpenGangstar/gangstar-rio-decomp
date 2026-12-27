/* _ZN14ScriptCommands14SystemOpenMenuC1EP6Script
 * ScriptCommands::SystemOpenMenu::SystemOpenMenu(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6596
 * Address: 0x0061381c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6596
 * Status: analysis listing
 */

0061381c <_ZN14ScriptCommands14SystemOpenMenuC1EP6Script>:
  61381c:	e59f2040 	ldr	r2, [pc, #64]	; 613864 <_ZN14ScriptCommands14SystemOpenMenuC1EP6Script+0x48>
  613820:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613824:	e59fc03c 	ldr	ip, [pc, #60]	; 613868 <_ZN14ScriptCommands14SystemOpenMenuC1EP6Script+0x4c>
  613828:	e59f403c 	ldr	r4, [pc, #60]	; 61386c <_ZN14ScriptCommands14SystemOpenMenuC1EP6Script+0x50>
  61382c:	e08f2002 	add	r2, pc, r2
  613830:	e5801004 	str	r1, [r0, #4]
  613834:	e792c00c 	ldr	ip, [r2, ip]
  613838:	e7924004 	ldr	r4, [r2, r4]
  61383c:	e3a02000 	mov	r2, #0	; 0x0
  613840:	e580200c 	str	r2, [r0, #12]
  613844:	e28c2040 	add	r2, ip, #64	; 0x40
  613848:	e284400c 	add	r4, r4, #12	; 0xc
  61384c:	e28cc008 	add	ip, ip, #8	; 0x8
  613850:	e5804010 	str	r4, [r0, #16]
  613854:	e5802008 	str	r2, [r0, #8]
  613858:	e580c000 	str	ip, [r0]
  61385c:	e8bd0010 	pop	{r4}
  613860:	e12fff1e 	bx	lr
  613864:	00871c78 	.word	0x00871c78
  613868:	00003a58 	.word	0x00003a58
  61386c:	000041b8 	.word	0x000041b8
