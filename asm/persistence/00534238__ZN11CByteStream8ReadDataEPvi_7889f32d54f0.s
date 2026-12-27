/* _ZN11CByteStream8ReadDataEPvi
 * CByteStream::ReadData(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23747
 * Address: 0x00534238  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23747
 * Status: analysis listing
 */

00534238 <_ZN11CByteStream8ReadDataEPvi>:
  534238:	e92d4070 	push	{r4, r5, r6, lr}
  53423c:	e1a04000 	mov	r4, r0
  534240:	e1a00001 	mov	r0, r1
  534244:	e1a05002 	mov	r5, r2
  534248:	e594300c 	ldr	r3, [r4, #12]
  53424c:	e5941000 	ldr	r1, [r4]
  534250:	e0811003 	add	r1, r1, r3
  534254:	ebf8f356 	bl	370fb4 <memcpy@plt>
  534258:	e594300c 	ldr	r3, [r4, #12]
  53425c:	e0835005 	add	r5, r3, r5
  534260:	e584500c 	str	r5, [r4, #12]
  534264:	e8bd8070 	pop	{r4, r5, r6, pc}
