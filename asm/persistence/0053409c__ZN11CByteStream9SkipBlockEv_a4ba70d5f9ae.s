/* _ZN11CByteStream9SkipBlockEv
 * CByteStream::SkipBlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34974
 * Address: 0x0053409c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34974
 * Status: analysis listing
 */

0053409c <_ZN11CByteStream9SkipBlockEv>:
  53409c:	e92d4010 	push	{r4, lr}
  5340a0:	e1a04000 	mov	r4, r0
  5340a4:	ebffffef 	bl	534068 <_ZN11CByteStream14ReadBlockStartEv>
  5340a8:	e594300c 	ldr	r3, [r4, #12]
  5340ac:	e0833000 	add	r3, r3, r0
  5340b0:	e1a00004 	mov	r0, r4
  5340b4:	e584300c 	str	r3, [r4, #12]
  5340b8:	e8bd4010 	pop	{r4, lr}
  5340bc:	eafffff0 	b	534084 <_ZN11CByteStream12ReadBlockEndEv>
