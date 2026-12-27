/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight5setupEv
 * ScriptCommands::PlayerWaitForTargetInSniperSight::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19065
 * Address: 0x0060bf90  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19065
 * Status: analysis listing
 */

0060bf90 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight5setupEv>:
  60bf90:	e92d4010 	push	{r4, lr}
  60bf94:	e2801014 	add	r1, r0, #20	; 0x14
  60bf98:	e1a04000 	mov	r4, r0
  60bf9c:	e5900004 	ldr	r0, [r0, #4]
  60bfa0:	ebf9dab5 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60bfa4:	e5d43010 	ldrb	r3, [r4, #16]
  60bfa8:	e3530000 	cmp	r3, #0	; 0x0
  60bfac:	e5840018 	str	r0, [r4, #24]
  60bfb0:	08bd8010 	popeq	{r4, pc}
  60bfb4:	e3a01000 	mov	r1, #0	; 0x0
  60bfb8:	ebf6fd90 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60bfbc:	e3a01001 	mov	r1, #1	; 0x1
  60bfc0:	e1a02001 	mov	r2, r1
  60bfc4:	e5940018 	ldr	r0, [r4, #24]
  60bfc8:	ebf8514e 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60bfcc:	ebf6128e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60bfd0:	e5941018 	ldr	r1, [r4, #24]
  60bfd4:	e8bd4010 	pop	{r4, lr}
  60bfd8:	eaf92649 	b	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
