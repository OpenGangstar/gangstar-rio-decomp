/* _ZNK16MemoryMappedFile4peekEPvj
 * MemoryMappedFile::peek(void*, unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15397
 * Address: 0x0038ca5c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15397
 * Status: analysis listing
 */

0038ca5c <_ZNK16MemoryMappedFile4peekEPvj>:
  38ca5c:	e92d4010 	push	{r4, lr}
  38ca60:	e5903004 	ldr	r3, [r0, #4]
  38ca64:	e590c00c 	ldr	ip, [r0, #12]
  38ca68:	e0824003 	add	r4, r2, r3
  38ca6c:	e154000c 	cmp	r4, ip
  38ca70:	83a00000 	movhi	r0, #0	; 0x0
  38ca74:	88bd8010 	pophi	{r4, pc}
  38ca78:	e590c008 	ldr	ip, [r0, #8]
  38ca7c:	e1a00001 	mov	r0, r1
  38ca80:	e08c1003 	add	r1, ip, r3
  38ca84:	ebff914a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  38ca88:	e3a00001 	mov	r0, #1	; 0x1
  38ca8c:	e8bd8010 	pop	{r4, pc}
