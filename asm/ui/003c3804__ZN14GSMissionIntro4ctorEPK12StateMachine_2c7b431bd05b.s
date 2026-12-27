/* _ZN14GSMissionIntro4ctorEPK12StateMachine
 * GSMissionIntro::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19841
 * Address: 0x003c3804  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19841
 * Status: analysis listing
 */

003c3804 <_ZN14GSMissionIntro4ctorEPK12StateMachine>:
  3c3804:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c3808:	e1a07000 	mov	r7, r0
  3c380c:	ebff3547 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3810:	e59f4054 	ldr	r4, [pc, #84]	; 3c386c <_ZN14GSMissionIntro4ctorEPK12StateMachine+0x68>
  3c3814:	e3a06000 	mov	r6, #0	; 0x0
  3c3818:	e59f1050 	ldr	r1, [pc, #80]	; 3c3870 <_ZN14GSMissionIntro4ctorEPK12StateMachine+0x6c>
  3c381c:	e1a02006 	mov	r2, r6
  3c3820:	e08f4004 	add	r4, pc, r4
  3c3824:	e08f1001 	add	r1, pc, r1
  3c3828:	e1a05000 	mov	r5, r0
  3c382c:	eb05f734 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3c3830:	e1a02006 	mov	r2, r6
  3c3834:	e1a01004 	mov	r1, r4
  3c3838:	e1a00005 	mov	r0, r5
  3c383c:	eb05f730 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3c3840:	e1a00005 	mov	r0, r5
  3c3844:	eb05fb2b 	bl	5424f8 <_ZNK12SoundManager12getSfxVolumeEv>
  3c3848:	e1a01006 	mov	r1, r6
  3c384c:	e5870004 	str	r0, [r7, #4]
  3c3850:	e1a00005 	mov	r0, r5
  3c3854:	eb05fb57 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  3c3858:	ebff3534 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c385c:	e1a01004 	mov	r1, r4
  3c3860:	e3a02000 	mov	r2, #0	; 0x0
  3c3864:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3c3868:	ea05ff32 	b	543538 <_ZN12SoundManager17playPriorityAudioEPKcb>
  3c386c:	00969fc0 	.word	0x00969fc0
  3c3870:	00969fb0 	.word	0x00969fb0
