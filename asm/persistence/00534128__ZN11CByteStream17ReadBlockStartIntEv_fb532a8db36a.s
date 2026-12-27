/* _ZN11CByteStream17ReadBlockStartIntEv
 * CByteStream::ReadBlockStartInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4266
 * Address: 0x00534128  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4266
 * Status: analysis listing
 */

00534128 <_ZN11CByteStream17ReadBlockStartIntEv>:
  534128:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  53412c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  534130:	e28d1004 	add	r1, sp, #4	; 0x4
  534134:	ebfffc96 	bl	533394 <_ZN11CByteStream4ReadERi>
  534138:	e59d0004 	ldr	r0, [sp, #4]
  53413c:	e28dd00c 	add	sp, sp, #12	; 0xc
  534140:	e8bd8000 	pop	{pc}
