/* _ZN14ScriptCommands12MissionStart4skipEv
 * ScriptCommands::MissionStart::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27487
 * Address: 0x00607060  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27487
 * Status: analysis listing
 */

00607060 <_ZN14ScriptCommands12MissionStart4skipEv>:
  607060:	e92d4010 	push	{r4, lr}
  607064:	e1a04000 	mov	r4, r0
  607068:	ebf9678b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60706c:	e3a02000 	mov	r2, #0	; 0x0
  607070:	e3a03001 	mov	r3, #1	; 0x1
  607074:	e5941010 	ldr	r1, [r4, #16]
  607078:	ebf96a84 	bl	461a90 <_ZN12StoryManager12missionStartEiib>
  60707c:	ebf626e7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  607080:	e3e02000 	mvn	r2, #0	; 0x0
  607084:	e5941004 	ldr	r1, [r4, #4]
  607088:	e1a03002 	mov	r3, r2
  60708c:	e8bd4010 	pop	{r4, lr}
  607090:	eafd3fbe 	b	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
