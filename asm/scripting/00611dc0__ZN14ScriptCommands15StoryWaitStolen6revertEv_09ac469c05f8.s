/* _ZN14ScriptCommands15StoryWaitStolen6revertEv
 * ScriptCommands::StoryWaitStolen::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21156
 * Address: 0x00611dc0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21156
 * Status: analysis listing
 */

00611dc0 <_ZN14ScriptCommands15StoryWaitStolen6revertEv>:
  611dc0:	e92d4010 	push	{r4, lr}
  611dc4:	e5d02010 	ldrb	r2, [r0, #16]
  611dc8:	e5903004 	ldr	r3, [r0, #4]
  611dcc:	e3520000 	cmp	r2, #0	; 0x0
  611dd0:	e5934018 	ldr	r4, [r3, #24]
  611dd4:	08bd8010 	popeq	{r4, pc}
  611dd8:	e1a00004 	mov	r0, r4
  611ddc:	e3e01000 	mvn	r1, #0	; 0x0
  611de0:	ebf6e606 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  611de4:	e3a02001 	mov	r2, #1	; 0x1
  611de8:	e1a00004 	mov	r0, r4
  611dec:	e3a01000 	mov	r1, #0	; 0x0
  611df0:	ebf839c4 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  611df4:	ebf5fb04 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611df8:	e1a01004 	mov	r1, r4
  611dfc:	ebf90ee6 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  611e00:	ebf87d2f 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  611e04:	e1a04000 	mov	r4, r0
  611e08:	e5900000 	ldr	r0, [r0]
  611e0c:	ebf879cd 	bl	430548 <_ZN3GPS5cleanEv>
  611e10:	e5943044 	ldr	r3, [r4, #68]
  611e14:	e5843048 	str	r3, [r4, #72]
  611e18:	e8bd8010 	pop	{r4, pc}
