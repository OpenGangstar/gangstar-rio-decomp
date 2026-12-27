/* _ZN14ReadFileStream4readEPvj
 * ReadFileStream::read(void*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31000
 * Address: 0x00521df0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ReadFileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31000
 * Status: analysis listing
 */

00521df0 <_ZN14ReadFileStream4readEPvj>:
  521df0:	e92d4010 	push	{r4, lr}
  521df4:	e590c010 	ldr	ip, [r0, #16]
  521df8:	e1a03000 	mov	r3, r0
  521dfc:	e590e00c 	ldr	lr, [r0, #12]
  521e00:	e1a0000c 	mov	r0, ip
  521e04:	e08ee002 	add	lr, lr, r2
  521e08:	e583e00c 	str	lr, [r3, #12]
  521e0c:	e59c3000 	ldr	r3, [ip]
  521e10:	e1a0e00f 	mov	lr, pc
  521e14:	e593f00c 	ldr	pc, [r3, #12]
  521e18:	e8bd8010 	pop	{r4, pc}
