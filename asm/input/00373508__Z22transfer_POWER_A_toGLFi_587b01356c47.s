/* _Z22transfer_POWER_A_toGLFi
 * transfer_POWER_A_toGLF(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16672
 * Address: 0x00373508  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:transfer_POWER_A_toGLF
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16672
 * Status: analysis listing
 */

00373508 <_Z22transfer_POWER_A_toGLFi>:
  373508:	e2400013 	sub	r0, r0, #19	; 0x13
  37350c:	e3500068 	cmp	r0, #104	; 0x68
  373510:	83e00000 	mvnhi	r0, #0	; 0x0
  373514:	812fff1e 	bxhi	lr
  373518:	e59f3008 	ldr	r3, [pc, #8]	; 373528 <_Z22transfer_POWER_A_toGLFi+0x20>
  37351c:	e08f3003 	add	r3, pc, r3
  373520:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  373524:	e12fff1e 	bx	lr
  373528:	0091c9e4 	.word	0x0091c9e4
