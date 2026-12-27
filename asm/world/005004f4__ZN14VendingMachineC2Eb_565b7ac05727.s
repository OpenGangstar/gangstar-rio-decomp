/* _ZN14VendingMachineC2Eb
 * VendingMachine::VendingMachine(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31015
 * Address: 0x005004f4  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31015
 * Status: analysis listing
 */

005004f4 <_ZN14VendingMachineC2Eb>:
  5004f4:	e92d4070 	push	{r4, r5, r6, lr}
  5004f8:	e59f505c 	ldr	r5, [pc, #92]	; 50055c <_ZN14VendingMachineC2Eb+0x68>
  5004fc:	e1a04000 	mov	r4, r0
  500500:	ebffd864 	bl	4f6698 <_ZN10GameObjectC2Eb>
  500504:	e59f3054 	ldr	r3, [pc, #84]	; 500560 <_ZN14VendingMachineC2Eb+0x6c>
  500508:	e08f5005 	add	r5, pc, r5
  50050c:	e3a02005 	mov	r2, #5	; 0x5
  500510:	e3a01014 	mov	r1, #20	; 0x14
  500514:	e1a00004 	mov	r0, r4
  500518:	e5841108 	str	r1, [r4, #264]
  50051c:	e7953003 	ldr	r3, [r5, r3]
  500520:	e3a01001 	mov	r1, #1	; 0x1
  500524:	e584110c 	str	r1, [r4, #268]
  500528:	e5842118 	str	r2, [r4, #280]
  50052c:	e2831e16 	add	r1, r3, #352	; 0x160
  500530:	e5842114 	str	r2, [r4, #276]
  500534:	e2833008 	add	r3, r3, #8	; 0x8
  500538:	e5841004 	str	r1, [r4, #4]
  50053c:	e5843000 	str	r3, [r4]
  500540:	e3a03002 	mov	r3, #2	; 0x2
  500544:	e5843110 	str	r3, [r4, #272]
  500548:	e3033a98 	movw	r3, #15000	; 0x3a98
  50054c:	e584311c 	str	r3, [r4, #284]
  500550:	e3a03000 	mov	r3, #0	; 0x0
  500554:	e5c43124 	strb	r3, [r4, #292]
  500558:	e8bd8070 	pop	{r4, r5, r6, pc}
  50055c:	00984f9c 	.word	0x00984f9c
  500560:	00003238 	.word	0x00003238
