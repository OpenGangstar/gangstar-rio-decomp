/* _ZN17GSSideMissionMenu4dtorEPK12StateMachine
 * GSSideMissionMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18505
 * Address: 0x003c3e28  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18505
 * Status: analysis listing
 */

003c3e28 <_ZN17GSSideMissionMenu4dtorEPK12StateMachine>:
  3c3e28:	e59f3020 	ldr	r3, [pc, #32]	; 3c3e50 <_ZN17GSSideMissionMenu4dtorEPK12StateMachine+0x28>
  3c3e2c:	e3a02000 	mov	r2, #0	; 0x0
  3c3e30:	e92d4010 	push	{r4, lr}
  3c3e34:	e79f3003 	ldr	r3, [pc, r3]
  3c3e38:	e5c32000 	strb	r2, [r3]
  3c3e3c:	ebff1b2d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3e40:	eb017adf 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c3e44:	ebff3375 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c3e48:	e8bd4010 	pop	{r4, lr}
  3c3e4c:	ea064546 	b	55536c <_ZN13ScriptManager6resumeEv>
  3c3e50:	00ac61a0 	.word	0x00ac61a0
