/* _Z5mstosd
 * mstos(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9064
 * Address: 0x0055bca0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:mstos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9064
 * Status: analysis listing
 */

0055bca0 <_Z5mstosd>:
  55bca0:	ed9f6b0c 	vldr	d6, [pc, #48]	; 55bcd8 <_Z5mstosd+0x38>
  55bca4:	ec410b17 	vmov	d7, r0, r1
  55bca8:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  55bcac:	ee876b06 	fdivd	d6, d7, d6
  55bcb0:	eefc5bc6 	ftouizd	s11, d6
  55bcb4:	ee150a90 	fmrs	r0, s11
  55bcb8:	e0030093 	mul	r3, r3, r0
  55bcbc:	ee063a10 	fmsr	s12, r3
  55bcc0:	eeb86b46 	fuitod	d6, s12
  55bcc4:	eeb46bc7 	fcmped	d6, d7
  55bcc8:	eef1fa10 	fmstat
  55bccc:	42800001 	addmi	r0, r0, #1	; 0x1
  55bcd0:	e12fff1e 	bx	lr
  55bcd4:	e320f000 	nop	{0}
  55bcd8:	00000000 	.word	0x00000000
  55bcdc:	408f4000 	.word	0x408f4000
