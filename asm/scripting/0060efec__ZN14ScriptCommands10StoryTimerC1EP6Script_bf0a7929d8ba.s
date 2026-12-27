/* _ZN14ScriptCommands10StoryTimerC1EP6Script
 * ScriptCommands::StoryTimer::StoryTimer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23803
 * Address: 0x0060efec  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23803
 * Status: analysis listing
 */

0060efec <_ZN14ScriptCommands10StoryTimerC1EP6Script>:
  60efec:	e59fc038 	ldr	ip, [pc, #56]	; 60f02c <_ZN14ScriptCommands10StoryTimerC1EP6Script+0x40>
  60eff0:	e59f2038 	ldr	r2, [pc, #56]	; 60f030 <_ZN14ScriptCommands10StoryTimerC1EP6Script+0x44>
  60eff4:	e08fc00c 	add	ip, pc, ip
  60eff8:	e5801004 	str	r1, [r0, #4]
  60effc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60f000:	e79c2002 	ldr	r2, [ip, r2]
  60f004:	e3a04000 	mov	r4, #0	; 0x0
  60f008:	e5804014 	str	r4, [r0, #20]
  60f00c:	e2821040 	add	r1, r2, #64	; 0x40
  60f010:	e580400c 	str	r4, [r0, #12]
  60f014:	e2822008 	add	r2, r2, #8	; 0x8
  60f018:	e5801008 	str	r1, [r0, #8]
  60f01c:	e5804010 	str	r4, [r0, #16]
  60f020:	e5802000 	str	r2, [r0]
  60f024:	e8bd0010 	pop	{r4}
  60f028:	e12fff1e 	bx	lr
  60f02c:	008764b0 	.word	0x008764b0
  60f030:	00001500 	.word	0x00001500
