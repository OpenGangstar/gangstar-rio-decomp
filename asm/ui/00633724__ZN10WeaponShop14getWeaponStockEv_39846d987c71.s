/* _ZN10WeaponShop14getWeaponStockEv
 * WeaponShop::getWeaponStock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6284
 * Address: 0x00633724  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6284
 * Status: analysis listing
 */

00633724 <_ZN10WeaponShop14getWeaponStockEv>:
  633724:	e59f30ac 	ldr	r3, [pc, #172]	; 6337d8 <_ZN10WeaponShop14getWeaponStockEv+0xb4>
  633728:	e92d4070 	push	{r4, r5, r6, lr}
  63372c:	e79f3003 	ldr	r3, [pc, r3]
  633730:	e1a05001 	mov	r5, r1
  633734:	e1a04000 	mov	r4, r0
  633738:	e1a00001 	mov	r0, r1
  63373c:	e5931000 	ldr	r1, [r3]
  633740:	ebfffe13 	bl	632f94 <_ZN10WeaponShop18_updateWeaponStockEP6Player>
  633744:	e5956028 	ldr	r6, [r5, #40]
  633748:	e5952024 	ldr	r2, [r5, #36]
  63374c:	e3a03000 	mov	r3, #0	; 0x0
  633750:	e5843008 	str	r3, [r4, #8]
  633754:	e0626006 	rsb	r6, r2, r6
  633758:	e5843000 	str	r3, [r4]
  63375c:	e5843004 	str	r3, [r4, #4]
  633760:	e1b06146 	asrs	r6, r6, #2
  633764:	01a00006 	moveq	r0, r6
  633768:	1a000016 	bne	6337c8 <_ZN10WeaponShop14getWeaponStockEv+0xa4>
  63376c:	e5840000 	str	r0, [r4]
  633770:	e0806006 	add	r6, r0, r6
  633774:	e9840041 	stmib	r4, {r0, r6}
  633778:	e5952028 	ldr	r2, [r5, #40]
  63377c:	e5951024 	ldr	r1, [r5, #36]
  633780:	e1510002 	cmp	r1, r2
  633784:	0a00000c 	beq	6337bc <_ZN10WeaponShop14getWeaponStockEv+0x98>
  633788:	e281c004 	add	ip, r1, #4	; 0x4
  63378c:	e3a03000 	mov	r3, #0	; 0x0
  633790:	e06cc002 	rsb	ip, ip, r2
  633794:	e3ccc003 	bic	ip, ip, #3	; 0x3
  633798:	e28cc004 	add	ip, ip, #4	; 0x4
  63379c:	e0802003 	add	r2, r0, r3
  6337a0:	e3520000 	cmp	r2, #0	; 0x0
  6337a4:	17912003 	ldrne	r2, [r1, r3]
  6337a8:	17802003 	strne	r2, [r0, r3]
  6337ac:	e2833004 	add	r3, r3, #4	; 0x4
  6337b0:	e153000c 	cmp	r3, ip
  6337b4:	1afffff8 	bne	63379c <_ZN10WeaponShop14getWeaponStockEv+0x78>
  6337b8:	e0800003 	add	r0, r0, r3
  6337bc:	e5840004 	str	r0, [r4, #4]
  6337c0:	e1a00004 	mov	r0, r4
  6337c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6337c8:	e1a06106 	lsl	r6, r6, #2
  6337cc:	e1a00006 	mov	r0, r6
  6337d0:	ebf562e4 	bl	38c368 <_Z11CustomAllocj>
  6337d4:	eaffffe4 	b	63376c <_ZN10WeaponShop14getWeaponStockEv+0x48>
  6337d8:	008554c0 	.word	0x008554c0
