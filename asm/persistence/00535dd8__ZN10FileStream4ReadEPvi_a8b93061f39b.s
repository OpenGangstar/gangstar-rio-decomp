/* _ZN10FileStream4ReadEPvi
 * FileStream::Read(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19429
 * Address: 0x00535dd8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19429
 * Status: analysis listing
 */

00535dd8 <_ZN10FileStream4ReadEPvi>:
  535dd8:	e92d4010 	push	{r4, lr}
  535ddc:	e5903578 	ldr	r3, [r0, #1400]
  535de0:	e3530000 	cmp	r3, #0	; 0x0
  535de4:	0a000004 	beq	535dfc <_ZN10FileStream4ReadEPvi+0x24>
  535de8:	e1a00003 	mov	r0, r3
  535dec:	e5933000 	ldr	r3, [r3]
  535df0:	e1a0e00f 	mov	lr, pc
  535df4:	e593f00c 	ldr	pc, [r3, #12]
  535df8:	e8bd8010 	pop	{r4, pc}
  535dfc:	e2800008 	add	r0, r0, #8	; 0x8
  535e00:	e8bd4010 	pop	{r4, lr}
  535e04:	ea0f611b 	b	90e278 <_ZN3glf10FileStream4ReadEPvj>
