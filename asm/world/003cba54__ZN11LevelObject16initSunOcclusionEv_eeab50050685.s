/* _ZN11LevelObject16initSunOcclusionEv
 * LevelObject::initSunOcclusion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26357
 * Address: 0x003cba54  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 26357
 * Status: analysis listing
 */

003cba54 <_ZN11LevelObject16initSunOcclusionEv>:
  3cba54:	e92d4010 	push	{r4, lr}
  3cba58:	e5903000 	ldr	r3, [r0]
  3cba5c:	e1a04000 	mov	r4, r0
  3cba60:	e1a0e00f 	mov	lr, pc
  3cba64:	e593f0e8 	ldr	pc, [r3, #232]
  3cba68:	e3500000 	cmp	r0, #0	; 0x0
  3cba6c:	08bd8010 	popeq	{r4, pc}
  3cba70:	e5941024 	ldr	r1, [r4, #36]
  3cba74:	e8bd4010 	pop	{r4, lr}
  3cba78:	eaffffff 	b	3cba7c <_ZN11LevelObject12SunOcclusion4initEPN6glitch7collada14CRootSceneNodeE>
