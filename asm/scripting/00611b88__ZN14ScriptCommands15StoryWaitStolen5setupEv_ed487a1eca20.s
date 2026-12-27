/* _ZN14ScriptCommands15StoryWaitStolen5setupEv
 * ScriptCommands::StoryWaitStolen::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27503
 * Address: 0x00611b88  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27503
 * Status: analysis listing
 */

00611b88 <_ZN14ScriptCommands15StoryWaitStolen5setupEv>:
  611b88:	e92d4070 	push	{r4, r5, r6, lr}
  611b8c:	e5905004 	ldr	r5, [r0, #4]
  611b90:	e1a04000 	mov	r4, r0
  611b94:	e2801014 	add	r1, r0, #20	; 0x14
  611b98:	e24dd010 	sub	sp, sp, #16	; 0x10
  611b9c:	e1a00005 	mov	r0, r5
  611ba0:	ebf9c3b5 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  611ba4:	e5850018 	str	r0, [r5, #24]
  611ba8:	e5d42010 	ldrb	r2, [r4, #16]
  611bac:	e5943004 	ldr	r3, [r4, #4]
  611bb0:	e3520000 	cmp	r2, #0	; 0x0
  611bb4:	e5934018 	ldr	r4, [r3, #24]
  611bb8:	0a000014 	beq	611c10 <_ZN14ScriptCommands15StoryWaitStolen5setupEv+0x88>
  611bbc:	e3a01001 	mov	r1, #1	; 0x1
  611bc0:	e1a00004 	mov	r0, r4
  611bc4:	ebf6e68d 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  611bc8:	e3a01001 	mov	r1, #1	; 0x1
  611bcc:	e1a02001 	mov	r2, r1
  611bd0:	e1a00004 	mov	r0, r4
  611bd4:	ebf83a4b 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  611bd8:	e28d5004 	add	r5, sp, #4	; 0x4
  611bdc:	ebf5fb8a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611be0:	e1a01004 	mov	r1, r4
  611be4:	ebf90f46 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  611be8:	ebf87db5 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  611bec:	e1a01004 	mov	r1, r4
  611bf0:	e5943000 	ldr	r3, [r4]
  611bf4:	e1a06000 	mov	r6, r0
  611bf8:	e1a00005 	mov	r0, r5
  611bfc:	e1a0e00f 	mov	lr, pc
  611c00:	e593f06c 	ldr	pc, [r3, #108]
  611c04:	e1a00006 	mov	r0, r6
  611c08:	e1a01005 	mov	r1, r5
  611c0c:	ebf87ddc 	bl	431384 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE>
  611c10:	e28dd010 	add	sp, sp, #16	; 0x10
  611c14:	e8bd8070 	pop	{r4, r5, r6, pc}
