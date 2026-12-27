/* _ZN14ScriptCommands13ActorDriveBad7suspendEv
 * ScriptCommands::ActorDriveBad::suspend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12297
 * Address: 0x005fd078  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12297
 * Status: analysis listing
 */

005fd078 <_ZN14ScriptCommands13ActorDriveBad7suspendEv>:
  5fd078:	e92d4010 	push	{r4, lr}
  5fd07c:	ebf6369d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fd080:	e3a01000 	mov	r1, #0	; 0x0
  5fd084:	e8bd4010 	pop	{r4, lr}
  5fd088:	eaf89c8f 	b	4242cc <_ZN11CHudManager12showSpyGaugeEb>
