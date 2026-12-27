/* _ZN11PostEffectsD0Ev
 * PostEffects::~PostEffects()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30091
 * Address: 0x0050c230  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 30091
 * Status: analysis listing
 */

0050c230 <_ZN11PostEffectsD0Ev>:
  50c230:	e92d4010 	push	{r4, lr}
  50c234:	e1a04000 	mov	r4, r0
  50c238:	ebfffffb 	bl	50c22c <_ZN11PostEffectsD1Ev>
  50c23c:	e1a00004 	mov	r0, r4
  50c240:	ebfa0107 	bl	38c664 <_ZdlPv>
  50c244:	e1a00004 	mov	r0, r4
  50c248:	e8bd8010 	pop	{r4, pc}
