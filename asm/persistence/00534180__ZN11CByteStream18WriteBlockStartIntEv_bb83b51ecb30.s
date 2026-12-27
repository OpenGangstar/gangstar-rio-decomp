/* _ZN11CByteStream18WriteBlockStartIntEv
 * CByteStream::WriteBlockStartInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2283
 * Address: 0x00534180  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2283
 * Status: analysis listing
 */

00534180 <_ZN11CByteStream18WriteBlockStartIntEv>:
  534180:	e92d4010 	push	{r4, lr}
  534184:	e280100c 	add	r1, r0, #12	; 0xc
  534188:	e1a04000 	mov	r4, r0
  53418c:	e2800010 	add	r0, r0, #16	; 0x10
  534190:	eb004fb7 	bl	548074 <_ZNSt6vectorIiSaIiEE9push_backERKi>
  534194:	e1a00004 	mov	r0, r4
  534198:	e3e01000 	mvn	r1, #0	; 0x0
  53419c:	e8bd4010 	pop	{r4, lr}
  5341a0:	eafffc5f 	b	533324 <_ZN11CByteStream5WriteEi>
