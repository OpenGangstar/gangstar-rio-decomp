/* _ZN11SideMission8finishedEv
 * SideMission::finished()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6682
 * Address: 0x0047c82c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6682
 * Status: analysis listing
 */

0047c82c <_ZN11SideMission8finishedEv>:
  47c82c:	e5900014 	ldr	r0, [r0, #20]
  47c830:	e2400001 	sub	r0, r0, #1	; 0x1
  47c834:	e3500001 	cmp	r0, #1	; 0x1
  47c838:	83a00000 	movhi	r0, #0	; 0x0
  47c83c:	93a00001 	movls	r0, #1	; 0x1
  47c840:	e12fff1e 	bx	lr
