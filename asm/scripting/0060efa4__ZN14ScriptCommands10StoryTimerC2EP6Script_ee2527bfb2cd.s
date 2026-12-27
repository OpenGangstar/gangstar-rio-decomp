/* _ZN14ScriptCommands10StoryTimerC2EP6Script
 * ScriptCommands::StoryTimer::StoryTimer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23914
 * Address: 0x0060efa4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23914
 * Status: analysis listing
 */

0060efa4 <_ZN14ScriptCommands10StoryTimerC2EP6Script>:
  60efa4:	e59fc038 	ldr	ip, [pc, #56]	; 60efe4 <_ZN14ScriptCommands10StoryTimerC2EP6Script+0x40>
  60efa8:	e59f2038 	ldr	r2, [pc, #56]	; 60efe8 <_ZN14ScriptCommands10StoryTimerC2EP6Script+0x44>
  60efac:	e08fc00c 	add	ip, pc, ip
  60efb0:	e5801004 	str	r1, [r0, #4]
  60efb4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60efb8:	e79c2002 	ldr	r2, [ip, r2]
  60efbc:	e3a04000 	mov	r4, #0	; 0x0
  60efc0:	e5804014 	str	r4, [r0, #20]
  60efc4:	e2821040 	add	r1, r2, #64	; 0x40
  60efc8:	e580400c 	str	r4, [r0, #12]
  60efcc:	e2822008 	add	r2, r2, #8	; 0x8
  60efd0:	e5801008 	str	r1, [r0, #8]
  60efd4:	e5804010 	str	r4, [r0, #16]
  60efd8:	e5802000 	str	r2, [r0]
  60efdc:	e8bd0010 	pop	{r4}
  60efe0:	e12fff1e 	bx	lr
  60efe4:	008764f8 	.word	0x008764f8
  60efe8:	00001500 	.word	0x00001500
