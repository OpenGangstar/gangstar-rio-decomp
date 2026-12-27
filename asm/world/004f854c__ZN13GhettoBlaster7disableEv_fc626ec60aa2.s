/* _ZN13GhettoBlaster7disableEv
 * GhettoBlaster::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14532
 * Address: 0x004f854c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14532
 * Status: analysis listing
 */

004f854c <_ZN13GhettoBlaster7disableEv>:
  4f854c:	e92d4010 	push	{r4, lr}
  4f8550:	e1a04000 	mov	r4, r0
  4f8554:	eb000009 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f8558:	e1a00004 	mov	r0, r4
  4f855c:	e8bd4010 	pop	{r4, lr}
  4f8560:	eafffa1f 	b	4f6de4 <_ZN10GameObject7disableEv>
