/* _ZN11CByteStream12SkipBlockIntEv
 * CByteStream::SkipBlockInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8317
 * Address: 0x0053415c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8317
 * Status: analysis listing
 */

0053415c <_ZN11CByteStream12SkipBlockIntEv>:
  53415c:	e92d4010 	push	{r4, lr}
  534160:	e1a04000 	mov	r4, r0
  534164:	ebffffef 	bl	534128 <_ZN11CByteStream17ReadBlockStartIntEv>
  534168:	e594300c 	ldr	r3, [r4, #12]
  53416c:	e0833000 	add	r3, r3, r0
  534170:	e1a00004 	mov	r0, r4
  534174:	e584300c 	str	r3, [r4, #12]
  534178:	e8bd4010 	pop	{r4, lr}
  53417c:	eaffffc0 	b	534084 <_ZN11CByteStream12ReadBlockEndEv>
