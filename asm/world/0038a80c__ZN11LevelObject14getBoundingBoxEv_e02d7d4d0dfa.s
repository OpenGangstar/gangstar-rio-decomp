/* _ZN11LevelObject14getBoundingBoxEv
 * LevelObject::getBoundingBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26845
 * Address: 0x0038a80c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 26845
 * Status: analysis listing
 */

0038a80c <_ZN11LevelObject14getBoundingBoxEv>:
  38a80c:	e92d4010 	push	{r4, lr}
  38a810:	e5903024 	ldr	r3, [r0, #36]
  38a814:	e1a00003 	mov	r0, r3
  38a818:	e5933000 	ldr	r3, [r3]
  38a81c:	e1a0e00f 	mov	lr, pc
  38a820:	e593f048 	ldr	pc, [r3, #72]
  38a824:	e8bd8010 	pop	{r4, pc}
