/* _ZN6GSMainC1Ev
 * GSMain::GSMain()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1691
 * Address: 0x003c41cc  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1691
 * Status: analysis listing
 */

003c41cc <_ZN6GSMainC1Ev>:
  3c41cc:	e59f303c 	ldr	r3, [pc, #60]	; 3c4210 <_ZN6GSMainC1Ev+0x44>
  3c41d0:	e59f203c 	ldr	r2, [pc, #60]	; 3c4214 <_ZN6GSMainC1Ev+0x48>
  3c41d4:	e08f3003 	add	r3, pc, r3
  3c41d8:	e92d4070 	push	{r4, r5, r6, lr}
  3c41dc:	e7932002 	ldr	r2, [r3, r2]
  3c41e0:	e3a05000 	mov	r5, #0	; 0x0
  3c41e4:	e5805004 	str	r5, [r0, #4]
  3c41e8:	e2822008 	add	r2, r2, #8	; 0x8
  3c41ec:	e5802000 	str	r2, [r0]
  3c41f0:	e1a04000 	mov	r4, r0
  3c41f4:	ebff3204 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c41f8:	e5c4500c 	strb	r5, [r4, #12]
  3c41fc:	e1a03000 	mov	r3, r0
  3c4200:	e1a00004 	mov	r0, r4
  3c4204:	e5843008 	str	r3, [r4, #8]
  3c4208:	e5c350b4 	strb	r5, [r3, #180]
  3c420c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c4210:	00ac12d0 	.word	0x00ac12d0
  3c4214:	00003b6c 	.word	0x00003b6c
