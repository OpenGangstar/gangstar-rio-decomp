/* _ZN13CarRentalShopD1Ev
 * CarRentalShop::~CarRentalShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11683
 * Address: 0x00630424  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11683
 * Status: analysis listing
 */

00630424 <_ZN13CarRentalShopD1Ev>:
  630424:	e59f2064 	ldr	r2, [pc, #100]	; 630490 <_ZN13CarRentalShopD1Ev+0x6c>
  630428:	e59f1064 	ldr	r1, [pc, #100]	; 630494 <_ZN13CarRentalShopD1Ev+0x70>
  63042c:	e92d4010 	push	{r4, lr}
  630430:	e08f2002 	add	r2, pc, r2
  630434:	e590301c 	ldr	r3, [r0, #28]
  630438:	e1a04000 	mov	r4, r0
  63043c:	e7921001 	ldr	r1, [r2, r1]
  630440:	e3530000 	cmp	r3, #0	; 0x0
  630444:	e2811008 	add	r1, r1, #8	; 0x8
  630448:	e5801000 	str	r1, [r0]
  63044c:	0a000004 	beq	630464 <_ZN13CarRentalShopD1Ev+0x40>
  630450:	e1a00003 	mov	r0, r3
  630454:	e3a01000 	mov	r1, #0	; 0x0
  630458:	e5933000 	ldr	r3, [r3]
  63045c:	e1a0e00f 	mov	lr, pc
  630460:	e593f034 	ldr	pc, [r3, #52]
  630464:	e594000c 	ldr	r0, [r4, #12]
  630468:	e3a01000 	mov	r1, #0	; 0x0
  63046c:	e584101c 	str	r1, [r4, #28]
  630470:	e1500001 	cmp	r0, r1
  630474:	e5841018 	str	r1, [r4, #24]
  630478:	0a000000 	beq	630480 <_ZN13CarRentalShopD1Ev+0x5c>
  63047c:	ebf56fbf 	bl	38c380 <_Z10CustomFreePvi>
  630480:	e1a00004 	mov	r0, r4
  630484:	ebffff96 	bl	6302e4 <_ZN10CommonShopD2Ev>
  630488:	e1a00004 	mov	r0, r4
  63048c:	e8bd8010 	pop	{r4, pc}
  630490:	00855074 	.word	0x00855074
  630494:	00002168 	.word	0x00002168
