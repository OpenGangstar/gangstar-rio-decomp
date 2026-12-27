/* _ZN14ScriptCommands15StoryWaitStolen4skipEv
 * ScriptCommands::StoryWaitStolen::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27662
 * Address: 0x00611d64  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27662
 * Status: analysis listing
 */

00611d64 <_ZN14ScriptCommands15StoryWaitStolen4skipEv>:
  611d64:	e92d4010 	push	{r4, lr}
  611d68:	e5d02010 	ldrb	r2, [r0, #16]
  611d6c:	e5903004 	ldr	r3, [r0, #4]
  611d70:	e3520000 	cmp	r2, #0	; 0x0
  611d74:	e5934018 	ldr	r4, [r3, #24]
  611d78:	08bd8010 	popeq	{r4, pc}
  611d7c:	e1a00004 	mov	r0, r4
  611d80:	e3e01000 	mvn	r1, #0	; 0x0
  611d84:	ebf6e61d 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  611d88:	e3a02001 	mov	r2, #1	; 0x1
  611d8c:	e1a00004 	mov	r0, r4
  611d90:	e3a01000 	mov	r1, #0	; 0x0
  611d94:	ebf839db 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  611d98:	ebf5fb1b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611d9c:	e1a01004 	mov	r1, r4
  611da0:	ebf90efd 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  611da4:	ebf87d46 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  611da8:	e1a04000 	mov	r4, r0
  611dac:	e5900000 	ldr	r0, [r0]
  611db0:	ebf879e4 	bl	430548 <_ZN3GPS5cleanEv>
  611db4:	e5943044 	ldr	r3, [r4, #68]
  611db8:	e5843048 	str	r3, [r4, #72]
  611dbc:	e8bd8010 	pop	{r4, pc}
