/* _ZN6GSMainC2Ev
 * GSMain::GSMain()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8078
 * Address: 0x003c4180  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8078
 * Status: analysis listing
 */

003c4180 <_ZN6GSMainC2Ev>:
  3c4180:	e59f303c 	ldr	r3, [pc, #60]	; 3c41c4 <_ZN6GSMainC2Ev+0x44>
  3c4184:	e59f203c 	ldr	r2, [pc, #60]	; 3c41c8 <_ZN6GSMainC2Ev+0x48>
  3c4188:	e08f3003 	add	r3, pc, r3
  3c418c:	e92d4070 	push	{r4, r5, r6, lr}
  3c4190:	e7932002 	ldr	r2, [r3, r2]
  3c4194:	e3a05000 	mov	r5, #0	; 0x0
  3c4198:	e5805004 	str	r5, [r0, #4]
  3c419c:	e2822008 	add	r2, r2, #8	; 0x8
  3c41a0:	e5802000 	str	r2, [r0]
  3c41a4:	e1a04000 	mov	r4, r0
  3c41a8:	ebff3217 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c41ac:	e5c4500c 	strb	r5, [r4, #12]
  3c41b0:	e1a03000 	mov	r3, r0
  3c41b4:	e1a00004 	mov	r0, r4
  3c41b8:	e5843008 	str	r3, [r4, #8]
  3c41bc:	e5c350b4 	strb	r5, [r3, #180]
  3c41c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c41c4:	00ac131c 	.word	0x00ac131c
  3c41c8:	00003b6c 	.word	0x00003b6c
