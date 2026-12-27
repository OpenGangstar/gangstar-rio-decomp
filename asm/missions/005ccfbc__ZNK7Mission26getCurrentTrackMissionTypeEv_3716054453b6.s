/* _ZNK7Mission26getCurrentTrackMissionTypeEv
 * Mission::getCurrentTrackMissionType() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31527
 * Address: 0x005ccfbc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 31527
 * Status: analysis listing
 */

005ccfbc <_ZNK7Mission26getCurrentTrackMissionTypeEv>:
  5ccfbc:	e5903070 	ldr	r3, [r0, #112]
  5ccfc0:	e5902014 	ldr	r2, [r0, #20]
  5ccfc4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  5ccfc8:	e593301c 	ldr	r3, [r3, #28]
  5ccfcc:	e3530004 	cmp	r3, #4	; 0x4
  5ccfd0:	83a00000 	movhi	r0, #0	; 0x0
  5ccfd4:	812fff1e 	bxhi	lr
  5ccfd8:	e59f2008 	ldr	r2, [pc, #8]	; 5ccfe8 <_ZNK7Mission26getCurrentTrackMissionTypeEv+0x2c>
  5ccfdc:	e08f2002 	add	r2, pc, r2
  5ccfe0:	e7920103 	ldr	r0, [r2, r3, lsl #2]
  5ccfe4:	e12fff1e 	bx	lr
  5ccfe8:	00785300 	.word	0x00785300
