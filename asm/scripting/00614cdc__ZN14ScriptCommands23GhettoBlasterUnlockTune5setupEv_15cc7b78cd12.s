/* _ZN14ScriptCommands23GhettoBlasterUnlockTune5setupEv
 * ScriptCommands::GhettoBlasterUnlockTune::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28997
 * Address: 0x00614cdc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28997
 * Status: analysis listing
 */

00614cdc <_ZN14ScriptCommands23GhettoBlasterUnlockTune5setupEv>:
  614cdc:	e92d4010 	push	{r4, lr}
  614ce0:	e2801010 	add	r1, r0, #16	; 0x10
  614ce4:	e5900004 	ldr	r0, [r0, #4]
  614ce8:	ebf9b763 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  614cec:	e300310a 	movw	r3, #266	; 0x10a
  614cf0:	e5902050 	ldr	r2, [r0, #80]
  614cf4:	e1520003 	cmp	r2, r3
  614cf8:	18bd8010 	popne	{r4, pc}
  614cfc:	e8bd4010 	pop	{r4, lr}
  614d00:	eafb8e47 	b	4f8624 <_ZN13GhettoBlaster10unlockTuneEv>
