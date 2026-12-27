/* _ZN14ScriptCommands13ActorDriveBad6resumeEv
 * ScriptCommands::ActorDriveBad::resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26154
 * Address: 0x005fd08c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26154
 * Status: analysis listing
 */

005fd08c <_ZN14ScriptCommands13ActorDriveBad6resumeEv>:
  5fd08c:	e92d4010 	push	{r4, lr}
  5fd090:	ebf63698 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fd094:	e3a01001 	mov	r1, #1	; 0x1
  5fd098:	e8bd4010 	pop	{r4, lr}
  5fd09c:	eaf89c8a 	b	4242cc <_ZN11CHudManager12showSpyGaugeEb>
