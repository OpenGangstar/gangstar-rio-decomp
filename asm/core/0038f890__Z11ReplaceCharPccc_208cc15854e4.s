/* _Z11ReplaceCharPccc
 * ReplaceChar(char*, char, char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24616
 * Address: 0x0038f890  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ReplaceChar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24616
 * Status: analysis listing
 */

0038f890 <_Z11ReplaceCharPccc>:
  38f890:	e5d03000 	ldrb	r3, [r0]
  38f894:	e3530000 	cmp	r3, #0	; 0x0
  38f898:	01a00003 	moveq	r0, r3
  38f89c:	012fff1e 	bxeq	lr
  38f8a0:	e1a0c000 	mov	ip, r0
  38f8a4:	e3a00000 	mov	r0, #0	; 0x0
  38f8a8:	e6af3073 	sxtb	r3, r3
  38f8ac:	e1530001 	cmp	r3, r1
  38f8b0:	05cc2000 	strbeq	r2, [ip]
  38f8b4:	e5fc3001 	ldrb	r3, [ip, #1]!
  38f8b8:	02800001 	addeq	r0, r0, #1	; 0x1
  38f8bc:	e3530000 	cmp	r3, #0	; 0x0
  38f8c0:	1afffff8 	bne	38f8a8 <_Z11ReplaceCharPccc+0x18>
  38f8c4:	e12fff1e 	bx	lr
