/* _ZN14ScriptCommands21GhettoBlasterLockTune6revertEv
 * ScriptCommands::GhettoBlasterLockTune::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7104
 * Address: 0x00614bc4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7104
 * Status: analysis listing
 */

00614bc4 <_ZN14ScriptCommands21GhettoBlasterLockTune6revertEv>:
  614bc4:	e92d4010 	push	{r4, lr}
  614bc8:	e2801014 	add	r1, r0, #20	; 0x14
  614bcc:	e5900004 	ldr	r0, [r0, #4]
  614bd0:	ebf9b7a9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  614bd4:	e300310a 	movw	r3, #266	; 0x10a
  614bd8:	e5902050 	ldr	r2, [r0, #80]
  614bdc:	e1520003 	cmp	r2, r3
  614be0:	18bd8010 	popne	{r4, pc}
  614be4:	e8bd4010 	pop	{r4, lr}
  614be8:	eafb8e8d 	b	4f8624 <_ZN13GhettoBlaster10unlockTuneEv>
