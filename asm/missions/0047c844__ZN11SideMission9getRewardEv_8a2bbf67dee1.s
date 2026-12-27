/* _ZN11SideMission9getRewardEv
 * SideMission::getReward()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4349
 * Address: 0x0047c844  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4349
 * Status: analysis listing
 */

0047c844 <_ZN11SideMission9getRewardEv>:
  47c844:	edd07a04 	flds	s15, [r0, #16]
  47c848:	eefd7ae7 	ftosizs	s15, s15
  47c84c:	ee170a90 	fmrs	r0, s15
  47c850:	e12fff1e 	bx	lr
