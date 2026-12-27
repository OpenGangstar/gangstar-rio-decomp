/* _ZN9Character8setGuardEfb
 * Character::setGuard(float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2100
 * Address: 0x0057e6dc  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2100
 * Status: analysis listing
 */

0057e6dc <_ZN9Character8setGuardEfb>:
  57e6dc:	e92d4070 	push	{r4, r5, r6, lr}
  57e6e0:	ed2d8b02 	vstmdb	sp!, {d8}
  57e6e4:	ee081a10 	fmsr	s16, r1
  57e6e8:	eeb58ac0 	fcmpezs	s16
  57e6ec:	e24dd018 	sub	sp, sp, #24	; 0x18
  57e6f0:	e1a04000 	mov	r4, r0
  57e6f4:	e1a05002 	mov	r5, r2
  57e6f8:	eef1fa10 	fmstat
  57e6fc:	da000003 	ble	57e710 <_ZN9Character8setGuardEfb+0x34>
  57e700:	e5903914 	ldr	r3, [r0, #2324]
  57e704:	e3530000 	cmp	r3, #0	; 0x0
  57e708:	0a00000b 	beq	57e73c <_ZN9Character8setGuardEfb+0x60>
  57e70c:	e5c45948 	strb	r5, [r4, #2376]
  57e710:	e2843e95 	add	r3, r4, #2384	; 0x950
  57e714:	edd37a00 	flds	s15, [r3]
  57e718:	eef47ac8 	fcmpes	s15, s16
  57e71c:	ee182a10 	fmrs	r2, s16
  57e720:	e5842934 	str	r2, [r4, #2356]
  57e724:	eef1fa10 	fmstat
  57e728:	4e183a10 	fmrsmi	r3, s16
  57e72c:	45843938 	strmi	r3, [r4, #2360]
  57e730:	e28dd018 	add	sp, sp, #24	; 0x18
  57e734:	ecbd8b02 	vldmia	sp!, {d8}
  57e738:	e8bd8070 	pop	{r4, r5, r6, pc}
  57e73c:	e28d600c 	add	r6, sp, #12	; 0xc
  57e740:	e1a01000 	mov	r1, r0
  57e744:	e5943000 	ldr	r3, [r4]
  57e748:	e1a00006 	mov	r0, r6
  57e74c:	e1a0e00f 	mov	lr, pc
  57e750:	e593f06c 	ldr	pc, [r3, #108]
  57e754:	e5943000 	ldr	r3, [r4]
  57e758:	e1a00004 	mov	r0, r4
  57e75c:	e1a0e00f 	mov	lr, pc
  57e760:	e593f070 	ldr	pc, [r3, #112]
  57e764:	e2802008 	add	r2, r0, #8	; 0x8
  57e768:	e1a03000 	mov	r3, r0
  57e76c:	e8920003 	ldm	r2, {r0, r1}
  57e770:	e1a0200d 	mov	r2, sp
  57e774:	e8820003 	stm	r2, {r0, r1}
  57e778:	e1a01006 	mov	r1, r6
  57e77c:	e893000c 	ldm	r3, {r2, r3}
  57e780:	e1a00004 	mov	r0, r4
  57e784:	eb000000 	bl	57e78c <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE>
  57e788:	eaffffdf 	b	57e70c <_ZN9Character8setGuardEfb+0x30>
