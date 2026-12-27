/* _ZN11CByteStream15ReadBlockEndIntEv
 * CByteStream::ReadBlockEndInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19385
 * Address: 0x00534144  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19385
 * Status: analysis listing
 */

00534144 <_ZN11CByteStream15ReadBlockEndIntEv>:
  534144:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  534148:	e24dd00c 	sub	sp, sp, #12	; 0xc
  53414c:	e28d1007 	add	r1, sp, #7	; 0x7
  534150:	ebfffba4 	bl	532fe8 <_ZN11CByteStream4ReadERc>
  534154:	e28dd00c 	add	sp, sp, #12	; 0xc
  534158:	e8bd8000 	pop	{pc}
