/* _ZNK13SegmentHandleeqERKS_
 * SegmentHandle::operator==(SegmentHandle const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5331
 * Address: 0x0052e3fc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5331
 * Status: analysis listing
 */

0052e3fc <_ZNK13SegmentHandleeqERKS_>:
  52e3fc:	e5902000 	ldr	r2, [r0]
  52e400:	e5913000 	ldr	r3, [r1]
  52e404:	e1520003 	cmp	r2, r3
  52e408:	13a00000 	movne	r0, #0	; 0x0
  52e40c:	112fff1e 	bxne	lr
  52e410:	e5900004 	ldr	r0, [r0, #4]
  52e414:	e5913004 	ldr	r3, [r1, #4]
  52e418:	e1500003 	cmp	r0, r3
  52e41c:	13a00000 	movne	r0, #0	; 0x0
  52e420:	03a00001 	moveq	r0, #1	; 0x1
  52e424:	e12fff1e 	bx	lr
