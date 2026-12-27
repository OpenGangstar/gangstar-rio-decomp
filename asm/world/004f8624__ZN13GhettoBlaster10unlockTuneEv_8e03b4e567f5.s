/* _ZN13GhettoBlaster10unlockTuneEv
 * GhettoBlaster::unlockTune()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9617
 * Address: 0x004f8624  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9617
 * Status: analysis listing
 */

004f8624 <_ZN13GhettoBlaster10unlockTuneEv>:
  4f8624:	e92d4010 	push	{r4, lr}
  4f8628:	e1a04000 	mov	r4, r0
  4f862c:	ebffffd3 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f8630:	e3a03000 	mov	r3, #0	; 0x0
  4f8634:	e5c43189 	strb	r3, [r4, #393]
  4f8638:	e8bd8010 	pop	{r4, pc}
