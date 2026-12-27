/* _ZN11LevelObject15setFrameActionsEi
 * LevelObject::setFrameActions(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34663
 * Address: 0x003cacbc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 34663
 * Status: analysis listing
 */

003cacbc <_ZN11LevelObject15setFrameActionsEi>:
  3cacbc:	e6ef1071 	uxtb	r1, r1
  3cacc0:	e92d4010 	push	{r4, lr}
  3cacc4:	e5c01038 	strb	r1, [r0, #56]
  3cacc8:	e1a04000 	mov	r4, r0
  3caccc:	e6af1071 	sxtb	r1, r1
  3cacd0:	e590000c 	ldr	r0, [r0, #12]
  3cacd4:	eb084bdc 	bl	5ddc4c <_ZN17GameObjectManager13getObjectListEi>
  3cacd8:	e5840034 	str	r0, [r4, #52]
  3cacdc:	e8bd8010 	pop	{r4, pc}
