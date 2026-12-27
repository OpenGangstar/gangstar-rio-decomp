/* _ZN10FileStream4SizeEv
 * FileStream::Size()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6785
 * Address: 0x00535fd0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6785
 * Status: analysis listing
 */

00535fd0 <_ZN10FileStream4SizeEv>:
  535fd0:	e92d4010 	push	{r4, lr}
  535fd4:	e5903578 	ldr	r3, [r0, #1400]
  535fd8:	e3530000 	cmp	r3, #0	; 0x0
  535fdc:	0a000004 	beq	535ff4 <_ZN10FileStream4SizeEv+0x24>
  535fe0:	e1a00003 	mov	r0, r3
  535fe4:	e5933000 	ldr	r3, [r3]
  535fe8:	e1a0e00f 	mov	lr, pc
  535fec:	e593f020 	ldr	pc, [r3, #32]
  535ff0:	e8bd8010 	pop	{r4, pc}
  535ff4:	e2800008 	add	r0, r0, #8	; 0x8
  535ff8:	e8bd4010 	pop	{r4, lr}
  535ffc:	ea0f5e53 	b	90d950 <_ZNK3glf10FileStream7GetSizeEv>
