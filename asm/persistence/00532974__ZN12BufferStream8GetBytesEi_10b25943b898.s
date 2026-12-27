/* _ZN12BufferStream8GetBytesEi
 * BufferStream::GetBytes(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12462
 * Address: 0x00532974  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 12462
 * Status: analysis listing
 */

00532974 <_ZN12BufferStream8GetBytesEi>:
  532974:	e92d4070 	push	{r4, r5, r6, lr}
  532978:	e1a04000 	mov	r4, r0
  53297c:	e5903000 	ldr	r3, [r0]
  532980:	e3a02001 	mov	r2, #1	; 0x1
  532984:	e1a05001 	mov	r5, r1
  532988:	e1a0e00f 	mov	lr, pc
  53298c:	e593f014 	ldr	pc, [r3, #20]
  532990:	e5943418 	ldr	r3, [r4, #1048]
  532994:	e594040c 	ldr	r0, [r4, #1036]
  532998:	e0655003 	rsb	r5, r5, r3
  53299c:	e0800005 	add	r0, r0, r5
  5329a0:	e8bd8070 	pop	{r4, r5, r6, pc}
