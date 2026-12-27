/* _ZN9AndroidOS12replaceCharsEPccc
 * AndroidOS::replaceChars(char*, char, char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17497
 * Address: 0x00377cd0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidOS
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17497
 * Status: analysis listing
 */

00377cd0 <_ZN9AndroidOS12replaceCharsEPccc>:
  377cd0:	e5d03000 	ldrb	r3, [r0]
  377cd4:	e3530000 	cmp	r3, #0	; 0x0
  377cd8:	012fff1e 	bxeq	lr
  377cdc:	e6af3073 	sxtb	r3, r3
  377ce0:	e1530001 	cmp	r3, r1
  377ce4:	05c02000 	strbeq	r2, [r0]
  377ce8:	e5f03001 	ldrb	r3, [r0, #1]!
  377cec:	e3530000 	cmp	r3, #0	; 0x0
  377cf0:	1afffff9 	bne	377cdc <_ZN9AndroidOS12replaceCharsEPccc+0xc>
  377cf4:	e12fff1e 	bx	lr
