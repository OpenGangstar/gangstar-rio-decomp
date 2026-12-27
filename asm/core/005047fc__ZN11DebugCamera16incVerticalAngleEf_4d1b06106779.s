/* _ZN11DebugCamera16incVerticalAngleEf
 * DebugCamera::incVerticalAngle(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29785
 * Address: 0x005047fc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29785
 * Status: analysis listing
 */

005047fc <_ZN11DebugCamera16incVerticalAngleEf>:
  5047fc:	edd07a12 	flds	s15, [r0, #72]
  504800:	ee071a10 	fmsr	s14, r1
  504804:	ee777a87 	fadds	s15, s15, s14
  504808:	edc07a12 	fsts	s15, [r0, #72]
  50480c:	e12fff1e 	bx	lr
