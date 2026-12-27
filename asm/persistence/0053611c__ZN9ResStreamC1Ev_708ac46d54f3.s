/* _ZN9ResStreamC1Ev
 * ResStream::ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4238
 * Address: 0x0053611c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4238
 * Status: analysis listing
 */

0053611c <_ZN9ResStreamC1Ev>:
  53611c:	e92d4070 	push	{r4, r5, r6, lr}
  536120:	e59f4020 	ldr	r4, [pc, #32]	; 536148 <_ZN9ResStreamC1Ev+0x2c>
  536124:	e1a05000 	mov	r5, r0
  536128:	ebfff0a0 	bl	5323b0 <_ZN12BufferStreamC2Ev>
  53612c:	e59f3018 	ldr	r3, [pc, #24]	; 53614c <_ZN9ResStreamC1Ev+0x30>
  536130:	e08f4004 	add	r4, pc, r4
  536134:	e1a00005 	mov	r0, r5
  536138:	e7943003 	ldr	r3, [r4, r3]
  53613c:	e2833008 	add	r3, r3, #8	; 0x8
  536140:	e5853000 	str	r3, [r5]
  536144:	e8bd8070 	pop	{r4, r5, r6, pc}
  536148:	0094f374 	.word	0x0094f374
  53614c:	0000326c 	.word	0x0000326c
