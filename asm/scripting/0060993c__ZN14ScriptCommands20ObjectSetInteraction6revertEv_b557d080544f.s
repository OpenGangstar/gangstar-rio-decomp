/* _ZN14ScriptCommands20ObjectSetInteraction6revertEv
 * ScriptCommands::ObjectSetInteraction::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11499
 * Address: 0x0060993c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11499
 * Status: analysis listing
 */

0060993c <_ZN14ScriptCommands20ObjectSetInteraction6revertEv>:
  60993c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  609940:	e2801020 	add	r1, r0, #32	; 0x20
  609944:	e24dd014 	sub	sp, sp, #20	; 0x14
  609948:	e5900004 	ldr	r0, [r0, #4]
  60994c:	ebf9e44a 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609950:	eeff7a00 	fconsts	s15, #240
  609954:	e59f3028 	ldr	r3, [pc, #40]	; 609984 <_ZN14ScriptCommands20ObjectSetInteraction6revertEv+0x48>
  609958:	e3e0c000 	mvn	ip, #0	; 0x0
  60995c:	e1a0200c 	mov	r2, ip
  609960:	e58dc000 	str	ip, [sp]
  609964:	e58dc004 	str	ip, [sp, #4]
  609968:	edcd7a02 	fsts	s15, [sp, #8]
  60996c:	e1a01000 	mov	r1, r0
  609970:	e79f0003 	ldr	r0, [pc, r3]
  609974:	e1a0300c 	mov	r3, ip
  609978:	ebff54b8 	bl	5dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>
  60997c:	e28dd014 	add	sp, sp, #20	; 0x14
  609980:	e8bd8000 	pop	{pc}
  609984:	0087f134 	.word	0x0087f134
