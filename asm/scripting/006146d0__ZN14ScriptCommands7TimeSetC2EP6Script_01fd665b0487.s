/* _ZN14ScriptCommands7TimeSetC2EP6Script
 * ScriptCommands::TimeSet::TimeSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13076
 * Address: 0x006146d0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13076
 * Status: analysis listing
 */

006146d0 <_ZN14ScriptCommands7TimeSetC2EP6Script>:
  6146d0:	e59fc038 	ldr	ip, [pc, #56]	; 614710 <_ZN14ScriptCommands7TimeSetC2EP6Script+0x40>
  6146d4:	e59f2038 	ldr	r2, [pc, #56]	; 614714 <_ZN14ScriptCommands7TimeSetC2EP6Script+0x44>
  6146d8:	e08fc00c 	add	ip, pc, ip
  6146dc:	e5801004 	str	r1, [r0, #4]
  6146e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6146e4:	e79c2002 	ldr	r2, [ip, r2]
  6146e8:	e3a04000 	mov	r4, #0	; 0x0
  6146ec:	e5804014 	str	r4, [r0, #20]
  6146f0:	e2821040 	add	r1, r2, #64	; 0x40
  6146f4:	e580400c 	str	r4, [r0, #12]
  6146f8:	e2822008 	add	r2, r2, #8	; 0x8
  6146fc:	e5801008 	str	r1, [r0, #8]
  614700:	e5804010 	str	r4, [r0, #16]
  614704:	e5802000 	str	r2, [r0]
  614708:	e8bd0010 	pop	{r4}
  61470c:	e12fff1e 	bx	lr
  614710:	00870dcc 	.word	0x00870dcc
  614714:	00001238 	.word	0x00001238
