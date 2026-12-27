/* _ZN14VendingMachineC1Eb
 * VendingMachine::VendingMachine(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35920
 * Address: 0x00500564  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35920
 * Status: analysis listing
 */

00500564 <_ZN14VendingMachineC1Eb>:
  500564:	e92d4070 	push	{r4, r5, r6, lr}
  500568:	e59f505c 	ldr	r5, [pc, #92]	; 5005cc <_ZN14VendingMachineC1Eb+0x68>
  50056c:	e1a04000 	mov	r4, r0
  500570:	ebffd848 	bl	4f6698 <_ZN10GameObjectC2Eb>
  500574:	e59f3054 	ldr	r3, [pc, #84]	; 5005d0 <_ZN14VendingMachineC1Eb+0x6c>
  500578:	e08f5005 	add	r5, pc, r5
  50057c:	e3a02005 	mov	r2, #5	; 0x5
  500580:	e3a01014 	mov	r1, #20	; 0x14
  500584:	e1a00004 	mov	r0, r4
  500588:	e5841108 	str	r1, [r4, #264]
  50058c:	e7953003 	ldr	r3, [r5, r3]
  500590:	e3a01001 	mov	r1, #1	; 0x1
  500594:	e584110c 	str	r1, [r4, #268]
  500598:	e5842118 	str	r2, [r4, #280]
  50059c:	e2831e16 	add	r1, r3, #352	; 0x160
  5005a0:	e5842114 	str	r2, [r4, #276]
  5005a4:	e2833008 	add	r3, r3, #8	; 0x8
  5005a8:	e5841004 	str	r1, [r4, #4]
  5005ac:	e5843000 	str	r3, [r4]
  5005b0:	e3a03002 	mov	r3, #2	; 0x2
  5005b4:	e5843110 	str	r3, [r4, #272]
  5005b8:	e3033a98 	movw	r3, #15000	; 0x3a98
  5005bc:	e584311c 	str	r3, [r4, #284]
  5005c0:	e3a03000 	mov	r3, #0	; 0x0
  5005c4:	e5c43124 	strb	r3, [r4, #292]
  5005c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5005cc:	00984f2c 	.word	0x00984f2c
  5005d0:	00003238 	.word	0x00003238
