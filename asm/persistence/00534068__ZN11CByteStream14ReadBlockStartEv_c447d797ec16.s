/* _ZN11CByteStream14ReadBlockStartEv
 * CByteStream::ReadBlockStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29940
 * Address: 0x00534068  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29940
 * Status: analysis listing
 */

00534068 <_ZN11CByteStream14ReadBlockStartEv>:
  534068:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  53406c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  534070:	e28d1006 	add	r1, sp, #6	; 0x6
  534074:	ebfffc43 	bl	533188 <_ZN11CByteStream4ReadERs>
  534078:	e1dd00b6 	ldrh	r0, [sp, #6]
  53407c:	e28dd00c 	add	sp, sp, #12	; 0xc
  534080:	e8bd8000 	pop	{pc}
