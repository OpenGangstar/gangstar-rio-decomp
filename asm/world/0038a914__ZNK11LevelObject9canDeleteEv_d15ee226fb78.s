/* _ZNK11LevelObject9canDeleteEv
 * LevelObject::canDelete() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18239
 * Address: 0x0038a914  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 18239
 * Status: analysis listing
 */

0038a914 <_ZNK11LevelObject9canDeleteEv>:
  38a914:	e5900044 	ldr	r0, [r0, #68]
  38a918:	e2700001 	rsbs	r0, r0, #1	; 0x1
  38a91c:	33a00000 	movcc	r0, #0	; 0x0
  38a920:	e12fff1e 	bx	lr
