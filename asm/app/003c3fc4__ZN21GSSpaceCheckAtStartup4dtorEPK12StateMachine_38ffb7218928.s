/* _ZN21GSSpaceCheckAtStartup4dtorEPK12StateMachine
 * GSSpaceCheckAtStartup::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8744
 * Address: 0x003c3fc4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSpaceCheckAtStartup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8744
 * Status: analysis listing
 */

003c3fc4 <_ZN21GSSpaceCheckAtStartup4dtorEPK12StateMachine>:
  3c3fc4:	e92d4010 	push	{r4, lr}
  3c3fc8:	e5d03010 	ldrb	r3, [r0, #16]
  3c3fcc:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c3fd0:	e3530000 	cmp	r3, #0	; 0x0
  3c3fd4:	0a000003 	beq	3c3fe8 <_ZN21GSSpaceCheckAtStartup4dtorEPK12StateMachine+0x24>
  3c3fd8:	ebff3354 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3fdc:	eb05f91b 	bl	542450 <_ZNK12SoundManager14getMusicVolumeEv>
  3c3fe0:	e28dd008 	add	sp, sp, #8	; 0x8
  3c3fe4:	e8bd8010 	pop	{r4, pc}
  3c3fe8:	e1a0000d 	mov	r0, sp
  3c3fec:	e1a0400d 	mov	r4, sp
  3c3ff0:	eb02468a 	bl	455a20 <_ZN11PreferencesC1Ev>
  3c3ff4:	e1a0000d 	mov	r0, sp
  3c3ff8:	eb024b3c 	bl	456cf0 <_ZN11Preferences20LoadBasicPreferencesEv>
  3c3ffc:	e3500000 	cmp	r0, #0	; 0x0
  3c4000:	0a000002 	beq	3c4010 <_ZN21GSSpaceCheckAtStartup4dtorEPK12StateMachine+0x4c>
  3c4004:	e1a0000d 	mov	r0, sp
  3c4008:	eb02469e 	bl	455a88 <_ZN11PreferencesD1Ev>
  3c400c:	eafffff1 	b	3c3fd8 <_ZN21GSSpaceCheckAtStartup4dtorEPK12StateMachine+0x14>
  3c4010:	ebff3346 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c4014:	eb05f9c1 	bl	542720 <_ZN12SoundManager25setDefaultVolumesIfNotSetEv>
  3c4018:	eafffff9 	b	3c4004 <_ZN21GSSpaceCheckAtStartup4dtorEPK12StateMachine+0x40>
