/* _ZN8SpawnMgr14IsForceRespawnEv
 * SpawnMgr::IsForceRespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13898
 * Address: 0x004bcaf0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13898
 * Status: analysis listing
 */

004bcaf0 <_ZN8SpawnMgr14IsForceRespawnEv>:
  4bcaf0:	e5900098 	ldr	r0, [r0, #152]
  4bcaf4:	e3500000 	cmp	r0, #0	; 0x0
  4bcaf8:	d3a00000 	movle	r0, #0	; 0x0
  4bcafc:	c3a00001 	movgt	r0, #1	; 0x1
  4bcb00:	e12fff1e 	bx	lr
