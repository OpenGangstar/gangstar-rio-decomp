/* _ZN5Gauge13setPercentageEf
 * Gauge::setPercentage(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17863
 * Address: 0x0042a6fc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17863
 * Status: analysis listing
 */

0042a6fc <_ZN5Gauge13setPercentageEf>:
  42a6fc:	edd07a1a 	flds	s15, [r0, #104]
  42a700:	eef87ae7 	fsitos	s15, s15
  42a704:	ee071a10 	fmsr	s14, r1
  42a708:	ee477ac7 	fnmacs	s15, s15, s14
  42a70c:	eefd7ae7 	ftosizs	s15, s15
  42a710:	edc07a22 	fsts	s15, [r0, #136]
  42a714:	e12fff1e 	bx	lr
