/* _ZN14GSMissionIntro4dtorEPK12StateMachine
 * GSMissionIntro::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4064
 * Address: 0x003c3874  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4064
 * Status: analysis listing
 */

003c3874 <_ZN14GSMissionIntro4dtorEPK12StateMachine>:
  3c3874:	e92d4010 	push	{r4, lr}
  3c3878:	e1a04000 	mov	r4, r0
  3c387c:	ebff352b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3880:	e5941004 	ldr	r1, [r4, #4]
  3c3884:	e8bd4010 	pop	{r4, lr}
  3c3888:	ea05fb4a 	b	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
