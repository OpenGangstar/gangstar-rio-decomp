/* _ZN7Jetpack13loadExplosionEv
 * Jetpack::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17301
 * Address: 0x004eb804  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 17301
 * Status: analysis listing
 */

004eb804 <_ZN7Jetpack13loadExplosionEv>:
  4eb804:	e59f1004 	ldr	r1, [pc, #4]	; 4eb810 <_ZN7Jetpack13loadExplosionEv+0xc>
  4eb808:	e08f1001 	add	r1, pc, r1
  4eb80c:	ea04f280 	b	628214 <_ZN7Vehicle13loadExplosionEPKc>
  4eb810:	0084f928 	.word	0x0084f928
