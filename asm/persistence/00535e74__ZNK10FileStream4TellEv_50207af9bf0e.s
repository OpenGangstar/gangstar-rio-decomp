/* _ZNK10FileStream4TellEv
 * FileStream::Tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20403
 * Address: 0x00535e74  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20403
 * Status: analysis listing
 */

00535e74 <_ZNK10FileStream4TellEv>:
  535e74:	e92d4010 	push	{r4, lr}
  535e78:	e5903578 	ldr	r3, [r0, #1400]
  535e7c:	e3530000 	cmp	r3, #0	; 0x0
  535e80:	0a000004 	beq	535e98 <_ZNK10FileStream4TellEv+0x24>
  535e84:	e1a00003 	mov	r0, r3
  535e88:	e5933000 	ldr	r3, [r3]
  535e8c:	e1a0e00f 	mov	lr, pc
  535e90:	e593f024 	ldr	pc, [r3, #36]
  535e94:	e8bd8010 	pop	{r4, pc}
  535e98:	e2800008 	add	r0, r0, #8	; 0x8
  535e9c:	e8bd4010 	pop	{r4, lr}
  535ea0:	ea0f5f10 	b	90dae8 <_ZNK3glf10FileStream4TellEv>
