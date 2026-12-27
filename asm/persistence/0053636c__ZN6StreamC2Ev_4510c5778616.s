/* _ZN6StreamC2Ev
 * Stream::Stream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36092
 * Address: 0x0053636c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36092
 * Status: analysis listing
 */

0053636c <_ZN6StreamC2Ev>:
  53636c:	e59f301c 	ldr	r3, [pc, #28]	; 536390 <_ZN6StreamC2Ev+0x24>
  536370:	e3a0c000 	mov	ip, #0	; 0x0
  536374:	e59f2018 	ldr	r2, [pc, #24]	; 536394 <_ZN6StreamC2Ev+0x28>
  536378:	e08f3003 	add	r3, pc, r3
  53637c:	e5c0c004 	strb	ip, [r0, #4]
  536380:	e7932002 	ldr	r2, [r3, r2]
  536384:	e2822008 	add	r2, r2, #8	; 0x8
  536388:	e5802000 	str	r2, [r0]
  53638c:	e12fff1e 	bx	lr
  536390:	0094f12c 	.word	0x0094f12c
  536394:	00003058 	.word	0x00003058
