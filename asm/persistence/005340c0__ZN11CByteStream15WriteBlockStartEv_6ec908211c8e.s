/* _ZN11CByteStream15WriteBlockStartEv
 * CByteStream::WriteBlockStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4185
 * Address: 0x005340c0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4185
 * Status: analysis listing
 */

005340c0 <_ZN11CByteStream15WriteBlockStartEv>:
  5340c0:	e92d4010 	push	{r4, lr}
  5340c4:	e280100c 	add	r1, r0, #12	; 0xc
  5340c8:	e1a04000 	mov	r4, r0
  5340cc:	e2800010 	add	r0, r0, #16	; 0x10
  5340d0:	eb004fe7 	bl	548074 <_ZNSt6vectorIiSaIiEE9push_backERKi>
  5340d4:	e1a00004 	mov	r0, r4
  5340d8:	e3e01000 	mvn	r1, #0	; 0x0
  5340dc:	e8bd4010 	pop	{r4, lr}
  5340e0:	eafffc14 	b	533138 <_ZN11CByteStream5WriteEs>
