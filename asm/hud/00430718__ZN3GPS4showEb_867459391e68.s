/* _ZN3GPS4showEb
 * GPS::show(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7510
 * Address: 0x00430718  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 7510
 * Status: analysis listing
 */

00430718 <_ZN3GPS4showEb>:
  430718:	e3510000 	cmp	r1, #0	; 0x0
  43071c:	13a03001 	movne	r3, #1	; 0x1
  430720:	15c0303b 	strbne	r3, [r0, #59]
  430724:	1a000002 	bne	430734 <_ZN3GPS4showEb+0x1c>
  430728:	e5d0303b 	ldrb	r3, [r0, #59]
  43072c:	e3530000 	cmp	r3, #0	; 0x0
  430730:	012fff1e 	bxeq	lr
  430734:	e3a03001 	mov	r3, #1	; 0x1
  430738:	e5c0303a 	strb	r3, [r0, #58]
  43073c:	e12fff1e 	bx	lr
