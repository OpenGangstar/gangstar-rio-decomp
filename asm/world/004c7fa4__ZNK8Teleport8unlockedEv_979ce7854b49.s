/* _ZNK8Teleport8unlockedEv
 * Teleport::unlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35017
 * Address: 0x004c7fa4  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35017
 * Status: analysis listing
 */

004c7fa4 <_ZNK8Teleport8unlockedEv>:
  4c7fa4:	e5900008 	ldr	r0, [r0, #8]
  4c7fa8:	e2000001 	and	r0, r0, #1	; 0x1
  4c7fac:	e12fff1e 	bx	lr
