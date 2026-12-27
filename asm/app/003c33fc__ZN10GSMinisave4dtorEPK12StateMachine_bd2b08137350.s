/* _ZN10GSMinisave4dtorEPK12StateMachine
 * GSMinisave::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13856
 * Address: 0x003c33fc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13856
 * Status: analysis listing
 */

003c33fc <_ZN10GSMinisave4dtorEPK12StateMachine>:
  3c33fc:	e92d4010 	push	{r4, lr}
  3c3400:	ebff1dbc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3404:	eb017d6e 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c3408:	ebff3604 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c340c:	e8bd4010 	pop	{r4, lr}
  3c3410:	ea0647d5 	b	55536c <_ZN13ScriptManager6resumeEv>
