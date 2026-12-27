/* _ZN16ReadBufferStream4readEPvj
 * ReadBufferStream::read(void*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30516
 * Address: 0x00521e1c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ReadBufferStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30516
 * Status: analysis listing
 */

00521e1c <_ZN16ReadBufferStream4readEPvj>:
  521e1c:	e92d4070 	push	{r4, r5, r6, lr}
  521e20:	e1a04000 	mov	r4, r0
  521e24:	e1a00001 	mov	r0, r1
  521e28:	e1a05002 	mov	r5, r2
  521e2c:	e5941010 	ldr	r1, [r4, #16]
  521e30:	ebf93c5f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  521e34:	e5942010 	ldr	r2, [r4, #16]
  521e38:	e594300c 	ldr	r3, [r4, #12]
  521e3c:	e1a00005 	mov	r0, r5
  521e40:	e0822005 	add	r2, r2, r5
  521e44:	e5842010 	str	r2, [r4, #16]
  521e48:	e0835005 	add	r5, r3, r5
  521e4c:	e584500c 	str	r5, [r4, #12]
  521e50:	e8bd8070 	pop	{r4, r5, r6, pc}
