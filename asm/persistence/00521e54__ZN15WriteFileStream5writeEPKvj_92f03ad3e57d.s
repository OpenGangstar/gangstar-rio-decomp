/* _ZN15WriteFileStream5writeEPKvj
 * WriteFileStream::write(void const*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6486
 * Address: 0x00521e54  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:WriteFileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6486
 * Status: analysis listing
 */

00521e54 <_ZN15WriteFileStream5writeEPKvj>:
  521e54:	e92d4010 	push	{r4, lr}
  521e58:	e590c00c 	ldr	ip, [r0, #12]
  521e5c:	e1a03000 	mov	r3, r0
  521e60:	e590e008 	ldr	lr, [r0, #8]
  521e64:	e1a0000c 	mov	r0, ip
  521e68:	e08ee002 	add	lr, lr, r2
  521e6c:	e583e008 	str	lr, [r3, #8]
  521e70:	e59c3000 	ldr	r3, [ip]
  521e74:	e1a0e00f 	mov	lr, pc
  521e78:	e593f00c 	ldr	pc, [r3, #12]
  521e7c:	e8bd8010 	pop	{r4, pc}
