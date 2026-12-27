/* _ZNK4Cash8getColorEv
 * Cash::getColor() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10532
 * Address: 0x0042965c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10532
 * Status: analysis listing
 */

0042965c <_ZNK4Cash8getColorEv>:
  42965c:	e5903030 	ldr	r3, [r0, #48]
  429660:	e3530041 	cmp	r3, #65	; 0x41
  429664:	0a000005 	beq	429680 <_ZNK4Cash8getColorEv+0x24>
  429668:	e353004f 	cmp	r3, #79	; 0x4f
  42966c:	03a00001 	moveq	r0, #1	; 0x1
  429670:	012fff1e 	bxeq	lr
  429674:	e353005e 	cmp	r3, #94	; 0x5e
  429678:	03a00002 	moveq	r0, #2	; 0x2
  42967c:	012fff1e 	bxeq	lr
  429680:	e3a00000 	mov	r0, #0	; 0x0
  429684:	e12fff1e 	bx	lr
