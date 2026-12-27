/* _ZNK9Character36hasUninterruptibleMonitoredAnimationEv
 * Character::hasUninterruptibleMonitoredAnimation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6934
 * Address: 0x00566728  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6934
 * Status: analysis listing
 */

00566728 <_ZNK9Character36hasUninterruptibleMonitoredAnimationEv>:
  566728:	e92d4010 	push	{r4, lr}
  56672c:	e1a04000 	mov	r4, r0
  566730:	ebfffff6 	bl	566710 <_ZNK9Character21hasMonitoredAnimationEv>
  566734:	e3500000 	cmp	r0, #0	; 0x0
  566738:	15d40768 	ldrbne	r0, [r4, #1896]
  56673c:	e8bd8010 	pop	{r4, pc}
