/* _ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE
 * LevelObject::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36407
 * Address: 0x003cd764  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 36407
 * Status: analysis listing
 */

003cd764 <_ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE>:
  3cd764:	e92d4010 	push	{r4, lr}
  3cd768:	e5903024 	ldr	r3, [r0, #36]
  3cd76c:	e3530000 	cmp	r3, #0	; 0x0
  3cd770:	08bd8010 	popeq	{r4, pc}
  3cd774:	e1a00003 	mov	r0, r3
  3cd778:	e5933000 	ldr	r3, [r3]
  3cd77c:	e1a0e00f 	mov	lr, pc
  3cd780:	e593f0a0 	ldr	pc, [r3, #160]
  3cd784:	e8bd8010 	pop	{r4, pc}
