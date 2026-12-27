/* _ZN11LevelObjectD0Ev
 * LevelObject::~LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17413
 * Address: 0x003caaec  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 17413
 * Status: analysis listing
 */

003caaec <_ZN11LevelObjectD0Ev>:
  3caaec:	e92d4010 	push	{r4, lr}
  3caaf0:	e1a04000 	mov	r4, r0
  3caaf4:	ebffffcb 	bl	3caa28 <_ZN11LevelObjectD1Ev>
  3caaf8:	e1a00004 	mov	r0, r4
  3caafc:	ebff06d8 	bl	38c664 <_ZdlPv>
  3cab00:	e1a00004 	mov	r0, r4
  3cab04:	e8bd8010 	pop	{r4, pc}
