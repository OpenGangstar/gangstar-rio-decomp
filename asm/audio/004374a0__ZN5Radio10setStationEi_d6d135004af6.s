/* _ZN5Radio10setStationEi
 * Radio::setStation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29100
 * Address: 0x004374a0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29100
 * Status: analysis listing
 */

004374a0 <_ZN5Radio10setStationEi>:
  4374a0:	e92d4010 	push	{r4, lr}
  4374a4:	e1a04000 	mov	r4, r0
  4374a8:	eb00009e 	bl	437728 <_ZNK5Radio23translateStationToFrameEi>
  4374ac:	e5840068 	str	r0, [r4, #104]
  4374b0:	e584006c 	str	r0, [r4, #108]
  4374b4:	e8bd8010 	pop	{r4, pc}
