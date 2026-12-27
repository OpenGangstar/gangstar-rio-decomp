/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6revertEv
 * ScriptCommands::PlayerWaitForTargetInSniperSight::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32149
 * Address: 0x0060c048  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32149
 * Status: analysis listing
 */

0060c048 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6revertEv>:
  60c048:	e92d4010 	push	{r4, lr}
  60c04c:	e5d03010 	ldrb	r3, [r0, #16]
  60c050:	e1a04000 	mov	r4, r0
  60c054:	e3530000 	cmp	r3, #0	; 0x0
  60c058:	08bd8010 	popeq	{r4, pc}
  60c05c:	e5900018 	ldr	r0, [r0, #24]
  60c060:	e3e01000 	mvn	r1, #0	; 0x0
  60c064:	ebf6fd65 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60c068:	e3a01000 	mov	r1, #0	; 0x0
  60c06c:	e5940018 	ldr	r0, [r4, #24]
  60c070:	e3a02001 	mov	r2, #1	; 0x1
  60c074:	ebf85123 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60c078:	ebf61263 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60c07c:	e5941018 	ldr	r1, [r4, #24]
  60c080:	e8bd4010 	pop	{r4, lr}
  60c084:	eaf92644 	b	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
