/* _ZN13GhettoBlaster7ReleaseEv
 * GhettoBlaster::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19131
 * Address: 0x004f8124  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19131
 * Status: analysis listing
 */

004f8124 <_ZN13GhettoBlaster7ReleaseEv>:
  4f8124:	e92d4010 	push	{r4, lr}
  4f8128:	e1a04000 	mov	r4, r0
  4f812c:	eb000113 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f8130:	e1a00004 	mov	r0, r4
  4f8134:	e8bd4010 	pop	{r4, lr}
  4f8138:	eafff99a 	b	4f67a8 <_ZN10GameObject7ReleaseEv>
