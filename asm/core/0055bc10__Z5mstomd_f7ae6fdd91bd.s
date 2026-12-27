/* _Z5mstomd
 * mstom(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20107
 * Address: 0x0055bc10  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:mstom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20107
 * Status: analysis listing
 */

0055bc10 <_Z5mstomd>:
  55bc10:	ed9f6b0c 	vldr	d6, [pc, #48]	; 55bc48 <_Z5mstomd+0x38>
  55bc14:	ec410b17 	vmov	d7, r0, r1
  55bc18:	e30e3a60 	movw	r3, #60000	; 0xea60
  55bc1c:	ee876b06 	fdivd	d6, d7, d6
  55bc20:	eefc5bc6 	ftouizd	s11, d6
  55bc24:	ee150a90 	fmrs	r0, s11
  55bc28:	e0030093 	mul	r3, r3, r0
  55bc2c:	ee063a10 	fmsr	s12, r3
  55bc30:	eeb86b46 	fuitod	d6, s12
  55bc34:	eeb46bc7 	fcmped	d6, d7
  55bc38:	eef1fa10 	fmstat
  55bc3c:	42800001 	addmi	r0, r0, #1	; 0x1
  55bc40:	e12fff1e 	bx	lr
  55bc44:	e320f000 	nop	{0}
  55bc48:	00000000 	.word	0x00000000
  55bc4c:	40ed4c00 	.word	0x40ed4c00
