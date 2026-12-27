/* _ZNK7ASprite10GetFModuleEi
 * ASprite::GetFModule(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19230
 * Address: 0x005eb218  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 19230
 * Status: analysis listing
 */

005eb218 <_ZNK7ASprite10GetFModuleEi>:
  5eb218:	e5903004 	ldr	r3, [r0, #4]
  5eb21c:	e593202c 	ldr	r2, [r3, #44]
  5eb220:	e0833002 	add	r3, r3, r2
  5eb224:	e0830181 	add	r0, r3, r1, lsl #3
  5eb228:	e12fff1e 	bx	lr
