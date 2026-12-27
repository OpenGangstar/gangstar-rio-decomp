/* _Z12GetShopStatev
 * GetShopState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35117
 * Address: 0x005991f4  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GetShopState
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35117
 * Status: analysis listing
 */

005991f4 <_Z12GetShopStatev>:
  5991f4:	e92d4070 	push	{r4, r5, r6, lr}
  5991f8:	ebf7df37 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5991fc:	e59f4074 	ldr	r4, [pc, #116]	; 599278 <_Z12GetShopStatev+0x84>
  599200:	e08f4004 	add	r4, pc, r4
  599204:	e5902010 	ldr	r2, [r0, #16]
  599208:	e5903014 	ldr	r3, [r0, #20]
  59920c:	e0622003 	rsb	r2, r2, r3
  599210:	e1b02122 	lsrs	r2, r2, #2
  599214:	0a000013 	beq	599268 <_Z12GetShopStatev+0x74>
  599218:	e5135004 	ldr	r5, [r3, #-4]
  59921c:	e3550000 	cmp	r5, #0	; 0x0
  599220:	0a000010 	beq	599268 <_Z12GetShopStatev+0x74>
  599224:	e5953000 	ldr	r3, [r5]
  599228:	e1a00005 	mov	r0, r5
  59922c:	e1a0e00f 	mov	lr, pc
  599230:	e593f008 	ldr	pc, [r3, #8]
  599234:	e3500000 	cmp	r0, #0	; 0x0
  599238:	0a00000a 	beq	599268 <_Z12GetShopStatev+0x74>
  59923c:	e59f2038 	ldr	r2, [pc, #56]	; 59927c <_Z12GetShopStatev+0x88>
  599240:	e7943002 	ldr	r3, [r4, r2]
  599244:	e1500003 	cmp	r0, r3
  599248:	1a000003 	bne	59925c <_Z12GetShopStatev+0x68>
  59924c:	ea000007 	b	599270 <_Z12GetShopStatev+0x7c>
  599250:	e7943002 	ldr	r3, [r4, r2]
  599254:	e1500003 	cmp	r0, r3
  599258:	0a000004 	beq	599270 <_Z12GetShopStatev+0x7c>
  59925c:	e5900004 	ldr	r0, [r0, #4]
  599260:	e3500000 	cmp	r0, #0	; 0x0
  599264:	1afffff9 	bne	599250 <_Z12GetShopStatev+0x5c>
  599268:	e3a00000 	mov	r0, #0	; 0x0
  59926c:	e8bd8070 	pop	{r4, r5, r6, pc}
  599270:	e1a00005 	mov	r0, r5
  599274:	e8bd8070 	pop	{r4, r5, r6, pc}
  599278:	008ec2a4 	.word	0x008ec2a4
  59927c:	00003ae4 	.word	0x00003ae4
