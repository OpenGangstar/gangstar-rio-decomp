/* _ZNK12FollowCamera9getLookAtEv
 * FollowCamera::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26771
 * Address: 0x0050623c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 26771
 * Status: analysis listing
 */

0050623c <_ZNK12FollowCamera9getLookAtEv>:
  50623c:	e92d4010 	push	{r4, lr}
  506240:	e1a04000 	mov	r4, r0
  506244:	e5911040 	ldr	r1, [r1, #64]
  506248:	ebfa28d9 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50624c:	e1a00004 	mov	r0, r4
  506250:	e8bd8010 	pop	{r4, pc}
