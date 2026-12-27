/* _ZN14ScriptCommands6Dialog4skipEv
 * ScriptCommands::Dialog::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20835
 * Address: 0x00606374  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20835
 * Status: analysis listing
 */

00606374 <_ZN14ScriptCommands6Dialog4skipEv>:
  606374:	e92d4010 	push	{r4, lr}
  606378:	eb000005 	bl	606394 <_ZN14ScriptCommands6Dialog3endEv>
  60637c:	ebf629a2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606380:	e3e01000 	mvn	r1, #0	; 0x0
  606384:	e5900008 	ldr	r0, [r0, #8]
  606388:	e8bd4010 	pop	{r4, lr}
  60638c:	eafee4a2 	b	5bf61c <_ZN15CinematicLayout9setDialogEi>
