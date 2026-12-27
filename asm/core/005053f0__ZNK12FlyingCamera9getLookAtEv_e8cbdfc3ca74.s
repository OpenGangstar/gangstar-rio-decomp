/* _ZNK12FlyingCamera9getLookAtEv
 * FlyingCamera::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24695
 * Address: 0x005053f0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24695
 * Status: analysis listing
 */

005053f0 <_ZNK12FlyingCamera9getLookAtEv>:
  5053f0:	e92d4010 	push	{r4, lr}
  5053f4:	e1a04000 	mov	r4, r0
  5053f8:	e5911040 	ldr	r1, [r1, #64]
  5053fc:	ebfa2c6c 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505400:	e1a00004 	mov	r0, r4
  505404:	e8bd8010 	pop	{r4, pc}
