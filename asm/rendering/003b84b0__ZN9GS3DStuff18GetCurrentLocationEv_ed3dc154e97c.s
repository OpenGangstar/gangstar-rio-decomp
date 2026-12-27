/* _ZN9GS3DStuff18GetCurrentLocationEv
 * GS3DStuff::GetCurrentLocation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13854
 * Address: 0x003b84b0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 13854
 * Status: analysis listing
 */

003b84b0 <_ZN9GS3DStuff18GetCurrentLocationEv>:
  3b84b0:	e59f3008 	ldr	r3, [pc, #8]	; 3b84c0 <_ZN9GS3DStuff18GetCurrentLocationEv+0x10>
  3b84b4:	e79f3003 	ldr	r3, [pc, r3]
  3b84b8:	e5930000 	ldr	r0, [r3]
  3b84bc:	e12fff1e 	bx	lr
  3b84c0:	00acdfbc 	.word	0x00acdfbc
