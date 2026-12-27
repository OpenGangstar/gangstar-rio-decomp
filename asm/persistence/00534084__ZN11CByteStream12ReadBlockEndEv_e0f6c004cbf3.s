/* _ZN11CByteStream12ReadBlockEndEv
 * CByteStream::ReadBlockEnd()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5268
 * Address: 0x00534084  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5268
 * Status: analysis listing
 */

00534084 <_ZN11CByteStream12ReadBlockEndEv>:
  534084:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  534088:	e24dd00c 	sub	sp, sp, #12	; 0xc
  53408c:	e28d1007 	add	r1, sp, #7	; 0x7
  534090:	ebfffbd4 	bl	532fe8 <_ZN11CByteStream4ReadERc>
  534094:	e28dd00c 	add	sp, sp, #12	; 0xc
  534098:	e8bd8000 	pop	{pc}
