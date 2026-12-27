/* _ZN14ScriptCommands13MissionReward5setupEv
 * ScriptCommands::MissionReward::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21013
 * Address: 0x00607338  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21013
 * Status: analysis listing
 */

00607338 <_ZN14ScriptCommands13MissionReward5setupEv>:
  607338:	e92d4010 	push	{r4, lr}
  60733c:	e1a04000 	mov	r4, r0
  607340:	ebf625b1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  607344:	e3003bb8 	movw	r3, #3000	; 0xbb8
  607348:	e5941010 	ldr	r1, [r4, #16]
  60734c:	e5942014 	ldr	r2, [r4, #20]
  607350:	e5900004 	ldr	r0, [r0, #4]
  607354:	ebfed59e 	bl	5bc9d4 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii>
  607358:	e5943018 	ldr	r3, [r4, #24]
  60735c:	e513300c 	ldr	r3, [r3, #-12]
  607360:	e3530000 	cmp	r3, #0	; 0x0
  607364:	08bd8010 	popeq	{r4, pc}
  607368:	ebf62670 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  60736c:	e5941018 	ldr	r1, [r4, #24]
  607370:	e3a02000 	mov	r2, #0	; 0x0
  607374:	e8bd4010 	pop	{r4, lr}
  607378:	eafcf06e 	b	543538 <_ZN12SoundManager17playPriorityAudioEPKcb>
