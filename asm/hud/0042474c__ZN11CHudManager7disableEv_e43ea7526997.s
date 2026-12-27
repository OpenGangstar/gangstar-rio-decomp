/* _ZN11CHudManager7disableEv
 * CHudManager::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19399
 * Address: 0x0042474c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 19399
 * Status: analysis listing
 */

0042474c <_ZN11CHudManager7disableEv>:
  42474c:	e92d4010 	push	{r4, lr}
  424750:	e1a04000 	mov	r4, r0
  424754:	ebfffa0f 	bl	422f98 <_ZN11CHudManager23unregDrawableComponentsEv>
  424758:	e1a00004 	mov	r0, r4
  42475c:	ebfffa9f 	bl	4231e0 <_ZN11CHudManager24unregUpdatableComponentsEv>
  424760:	e59430c8 	ldr	r3, [r4, #200]
  424764:	e3a02000 	mov	r2, #0	; 0x0
  424768:	e5832084 	str	r2, [r3, #132]
  42476c:	e8bd8010 	pop	{r4, pc}
