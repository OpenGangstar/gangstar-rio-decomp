/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi
 * ScriptCommands::PlayerWaitForTargetInSniperSight::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20910
 * Address: 0x0060bfdc  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20910
 * Status: analysis listing
 */

0060bfdc <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi>:
  60bfdc:	e59f3060 	ldr	r3, [pc, #96]	; 60c044 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi+0x68>
  60bfe0:	e92d4070 	push	{r4, r5, r6, lr}
  60bfe4:	e79f3003 	ldr	r3, [pc, r3]
  60bfe8:	e5905018 	ldr	r5, [r0, #24]
  60bfec:	e1a04000 	mov	r4, r0
  60bff0:	e5930000 	ldr	r0, [r3]
  60bff4:	ebfa8fd6 	bl	4aff54 <_ZN6Player22getTargetInSniperScopeEv>
  60bff8:	e1550000 	cmp	r5, r0
  60bffc:	13a00000 	movne	r0, #0	; 0x0
  60c000:	18bd8070 	popne	{r4, r5, r6, pc}
  60c004:	e5d43010 	ldrb	r3, [r4, #16]
  60c008:	e3530000 	cmp	r3, #0	; 0x0
  60c00c:	03a00001 	moveq	r0, #1	; 0x1
  60c010:	08bd8070 	popeq	{r4, r5, r6, pc}
  60c014:	e5940018 	ldr	r0, [r4, #24]
  60c018:	e3e01000 	mvn	r1, #0	; 0x0
  60c01c:	ebf6fd77 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60c020:	e3a02001 	mov	r2, #1	; 0x1
  60c024:	e3a01000 	mov	r1, #0	; 0x0
  60c028:	e5940018 	ldr	r0, [r4, #24]
  60c02c:	ebf85135 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60c030:	ebf61275 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60c034:	e5941018 	ldr	r1, [r4, #24]
  60c038:	ebf92657 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  60c03c:	e3a00001 	mov	r0, #1	; 0x1
  60c040:	e8bd8070 	pop	{r4, r5, r6, pc}
  60c044:	0087cc08 	.word	0x0087cc08
