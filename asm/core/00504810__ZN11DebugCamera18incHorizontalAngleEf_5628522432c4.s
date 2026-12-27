/* _ZN11DebugCamera18incHorizontalAngleEf
 * DebugCamera::incHorizontalAngle(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31419
 * Address: 0x00504810  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31419
 * Status: analysis listing
 */

00504810 <_ZN11DebugCamera18incHorizontalAngleEf>:
  504810:	edd07a13 	flds	s15, [r0, #76]
  504814:	ee071a10 	fmsr	s14, r1
  504818:	ee777a87 	fadds	s15, s15, s14
  50481c:	edc07a13 	fsts	s15, [r0, #76]
  504820:	e12fff1e 	bx	lr
