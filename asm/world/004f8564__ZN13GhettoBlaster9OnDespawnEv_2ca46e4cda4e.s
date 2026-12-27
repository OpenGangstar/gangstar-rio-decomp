/* _ZN13GhettoBlaster9OnDespawnEv
 * GhettoBlaster::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30864
 * Address: 0x004f8564  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30864
 * Status: analysis listing
 */

004f8564 <_ZN13GhettoBlaster9OnDespawnEv>:
  4f8564:	e92d4010 	push	{r4, lr}
  4f8568:	e1a04000 	mov	r4, r0
  4f856c:	eb000003 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f8570:	e1a00004 	mov	r0, r4
  4f8574:	e8bd4010 	pop	{r4, lr}
  4f8578:	eafffb52 	b	4f72c8 <_ZN10GameObject9OnDespawnEv>
