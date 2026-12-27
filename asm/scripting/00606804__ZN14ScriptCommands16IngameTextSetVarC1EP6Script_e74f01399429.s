/* _ZN14ScriptCommands16IngameTextSetVarC1EP6Script
 * ScriptCommands::IngameTextSetVar::IngameTextSetVar(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1583
 * Address: 0x00606804  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1583
 * Status: analysis listing
 */

00606804 <_ZN14ScriptCommands16IngameTextSetVarC1EP6Script>:
  606804:	e59fc038 	ldr	ip, [pc, #56]	; 606844 <_ZN14ScriptCommands16IngameTextSetVarC1EP6Script+0x40>
  606808:	e59f2038 	ldr	r2, [pc, #56]	; 606848 <_ZN14ScriptCommands16IngameTextSetVarC1EP6Script+0x44>
  60680c:	e08fc00c 	add	ip, pc, ip
  606810:	e5801004 	str	r1, [r0, #4]
  606814:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606818:	e79c2002 	ldr	r2, [ip, r2]
  60681c:	e3a04000 	mov	r4, #0	; 0x0
  606820:	e5804014 	str	r4, [r0, #20]
  606824:	e2821040 	add	r1, r2, #64	; 0x40
  606828:	e580400c 	str	r4, [r0, #12]
  60682c:	e2822008 	add	r2, r2, #8	; 0x8
  606830:	e5801008 	str	r1, [r0, #8]
  606834:	e5804010 	str	r4, [r0, #16]
  606838:	e5802000 	str	r2, [r0]
  60683c:	e8bd0010 	pop	{r4}
  606840:	e12fff1e 	bx	lr
  606844:	0087ec98 	.word	0x0087ec98
  606848:	0000105c 	.word	0x0000105c
