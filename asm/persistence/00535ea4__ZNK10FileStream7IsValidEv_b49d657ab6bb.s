/* _ZNK10FileStream7IsValidEv
 * FileStream::IsValid() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24879
 * Address: 0x00535ea4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24879
 * Status: analysis listing
 */

00535ea4 <_ZNK10FileStream7IsValidEv>:
  535ea4:	e5903578 	ldr	r3, [r0, #1400]
  535ea8:	e3530000 	cmp	r3, #0	; 0x0
  535eac:	0a000001 	beq	535eb8 <_ZNK10FileStream7IsValidEv+0x14>
  535eb0:	e3a00001 	mov	r0, #1	; 0x1
  535eb4:	e12fff1e 	bx	lr
  535eb8:	e2800008 	add	r0, r0, #8	; 0x8
  535ebc:	ea0f4f22 	b	909b4c <_ZNK3glf6Stream8IsOpenedEv>
