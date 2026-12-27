/* _ZN6StreamC1Ev
 * Stream::Stream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28419
 * Address: 0x00536398  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28419
 * Status: analysis listing
 */

00536398 <_ZN6StreamC1Ev>:
  536398:	e59f301c 	ldr	r3, [pc, #28]	; 5363bc <_ZN6StreamC1Ev+0x24>
  53639c:	e3a0c000 	mov	ip, #0	; 0x0
  5363a0:	e59f2018 	ldr	r2, [pc, #24]	; 5363c0 <_ZN6StreamC1Ev+0x28>
  5363a4:	e08f3003 	add	r3, pc, r3
  5363a8:	e5c0c004 	strb	ip, [r0, #4]
  5363ac:	e7932002 	ldr	r2, [r3, r2]
  5363b0:	e2822008 	add	r2, r2, #8	; 0x8
  5363b4:	e5802000 	str	r2, [r0]
  5363b8:	e12fff1e 	bx	lr
  5363bc:	0094f100 	.word	0x0094f100
  5363c0:	00003058 	.word	0x00003058
