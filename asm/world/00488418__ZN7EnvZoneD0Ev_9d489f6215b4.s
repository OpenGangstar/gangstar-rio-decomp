/* _ZN7EnvZoneD0Ev
 * EnvZone::~EnvZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19225
 * Address: 0x00488418  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 19225
 * Status: analysis listing
 */

00488418 <_ZN7EnvZoneD0Ev>:
  488418:	e92d4010 	push	{r4, lr}
  48841c:	e1a04000 	mov	r4, r0
  488420:	ebffffd1 	bl	48836c <_ZN7EnvZoneD1Ev>
  488424:	e1a00004 	mov	r0, r4
  488428:	ebfc108d 	bl	38c664 <_ZdlPv>
  48842c:	e1a00004 	mov	r0, r4
  488430:	e8bd8010 	pop	{r4, pc}
