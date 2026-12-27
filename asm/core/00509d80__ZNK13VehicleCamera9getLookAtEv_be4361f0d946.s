/* _ZNK13VehicleCamera9getLookAtEv
 * VehicleCamera::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29356
 * Address: 0x00509d80  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29356
 * Status: analysis listing
 */

00509d80 <_ZNK13VehicleCamera9getLookAtEv>:
  509d80:	e92d4010 	push	{r4, lr}
  509d84:	e1a04000 	mov	r4, r0
  509d88:	e5911040 	ldr	r1, [r1, #64]
  509d8c:	ebfa1a08 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  509d90:	e1a00004 	mov	r0, r4
  509d94:	e8bd8010 	pop	{r4, pc}
