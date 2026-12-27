/* _Z10crcReflectjc
 * crcReflect(unsigned int, char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5378
 * Address: 0x003e50ec  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:crcReflect
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5378
 * Status: analysis listing
 */

003e50ec <_Z10crcReflectjc>:
  3e50ec:	e3510000 	cmp	r1, #0	; 0x0
  3e50f0:	e1a02000 	mov	r2, r0
  3e50f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  3e50f8:	d3a00000 	movle	r0, #0	; 0x0
  3e50fc:	da000009 	ble	3e5128 <_Z10crcReflectjc+0x3c>
  3e5100:	e3a03001 	mov	r3, #1	; 0x1
  3e5104:	e3a00000 	mov	r0, #0	; 0x0
  3e5108:	e1a04003 	mov	r4, r3
  3e510c:	e3120001 	tst	r2, #1	; 0x1
  3e5110:	e063c001 	rsb	ip, r3, r1
  3e5114:	e2833001 	add	r3, r3, #1	; 0x1
  3e5118:	11800c14 	orrne	r0, r0, r4, lsl ip
  3e511c:	e1530001 	cmp	r3, r1
  3e5120:	e1a020a2 	lsr	r2, r2, #1
  3e5124:	dafffff8 	ble	3e510c <_Z10crcReflectjc+0x20>
  3e5128:	e8bd0010 	pop	{r4}
  3e512c:	e12fff1e 	bx	lr
