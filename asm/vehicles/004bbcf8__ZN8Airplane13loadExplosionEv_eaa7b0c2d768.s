/* _ZN8Airplane13loadExplosionEv
 * Airplane::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11696
 * Address: 0x004bbcf8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 11696
 * Status: analysis listing
 */

004bbcf8 <_ZN8Airplane13loadExplosionEv>:
  4bbcf8:	e59f1004 	ldr	r1, [pc, #4]	; 4bbd04 <_ZN8Airplane13loadExplosionEv+0xc>
  4bbcfc:	e08f1001 	add	r1, pc, r1
  4bbd00:	ea05b143 	b	628214 <_ZN7Vehicle13loadExplosionEPKc>
  4bbd04:	0087f434 	.word	0x0087f434
