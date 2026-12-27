/* _ZN14ScriptCommands16IngameTextSetVarC2EP6Script
 * ScriptCommands::IngameTextSetVar::IngameTextSetVar(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15376
 * Address: 0x006067bc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15376
 * Status: analysis listing
 */

006067bc <_ZN14ScriptCommands16IngameTextSetVarC2EP6Script>:
  6067bc:	e59fc038 	ldr	ip, [pc, #56]	; 6067fc <_ZN14ScriptCommands16IngameTextSetVarC2EP6Script+0x40>
  6067c0:	e59f2038 	ldr	r2, [pc, #56]	; 606800 <_ZN14ScriptCommands16IngameTextSetVarC2EP6Script+0x44>
  6067c4:	e08fc00c 	add	ip, pc, ip
  6067c8:	e5801004 	str	r1, [r0, #4]
  6067cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6067d0:	e79c2002 	ldr	r2, [ip, r2]
  6067d4:	e3a04000 	mov	r4, #0	; 0x0
  6067d8:	e5804014 	str	r4, [r0, #20]
  6067dc:	e2821040 	add	r1, r2, #64	; 0x40
  6067e0:	e580400c 	str	r4, [r0, #12]
  6067e4:	e2822008 	add	r2, r2, #8	; 0x8
  6067e8:	e5801008 	str	r1, [r0, #8]
  6067ec:	e5804010 	str	r4, [r0, #16]
  6067f0:	e5802000 	str	r2, [r0]
  6067f4:	e8bd0010 	pop	{r4}
  6067f8:	e12fff1e 	bx	lr
  6067fc:	0087ece0 	.word	0x0087ece0
  606800:	0000105c 	.word	0x0000105c
