/* _ZN10FileStream4SeekEii
 * FileStream::Seek(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 560
 * Address: 0x00535e24  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 560
 * Status: analysis listing
 */

00535e24 <_ZN10FileStream4SeekEii>:
  535e24:	e3520000 	cmp	r2, #0	; 0x0
  535e28:	e92d4010 	push	{r4, lr}
  535e2c:	0a000003 	beq	535e40 <_ZN10FileStream4SeekEii+0x1c>
  535e30:	e3520001 	cmp	r2, #1	; 0x1
  535e34:	0a000002 	beq	535e44 <_ZN10FileStream4SeekEii+0x20>
  535e38:	e3520002 	cmp	r2, #2	; 0x2
  535e3c:	0a000000 	beq	535e44 <_ZN10FileStream4SeekEii+0x20>
  535e40:	e3a02000 	mov	r2, #0	; 0x0
  535e44:	e5903578 	ldr	r3, [r0, #1400]
  535e48:	e3530000 	cmp	r3, #0	; 0x0
  535e4c:	0a000005 	beq	535e68 <_ZN10FileStream4SeekEii+0x44>
  535e50:	e1a00003 	mov	r0, r3
  535e54:	e3a02000 	mov	r2, #0	; 0x0
  535e58:	e5933000 	ldr	r3, [r3]
  535e5c:	e1a0e00f 	mov	lr, pc
  535e60:	e593f018 	ldr	pc, [r3, #24]
  535e64:	e8bd8010 	pop	{r4, pc}
  535e68:	e2800008 	add	r0, r0, #8	; 0x8
  535e6c:	e8bd4010 	pop	{r4, lr}
  535e70:	ea0f5eb8 	b	90d958 <_ZN3glf10FileStream4SeekEiNS_3ios4seekE>
