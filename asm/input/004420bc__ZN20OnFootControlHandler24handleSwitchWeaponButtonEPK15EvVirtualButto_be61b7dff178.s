/* _ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleSwitchWeaponButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20583
 * Address: 0x004420bc  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20583
 * Status: analysis listing
 */

004420bc <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton>:
  4420bc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4420c0:	e5913008 	ldr	r3, [r1, #8]
  4420c4:	e24dd014 	sub	sp, sp, #20	; 0x14
  4420c8:	e1a04001 	mov	r4, r1
  4420cc:	e3530002 	cmp	r3, #2	; 0x2
  4420d0:	0a000001 	beq	4420dc <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton+0x20>
  4420d4:	e28dd014 	add	sp, sp, #20	; 0x14
  4420d8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4420dc:	e59f3070 	ldr	r3, [pc, #112]	; 442154 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton+0x98>
  4420e0:	e79f5003 	ldr	r5, [pc, r3]
  4420e4:	e5953000 	ldr	r3, [r5]
  4420e8:	e1a00003 	mov	r0, r3
  4420ec:	e5933000 	ldr	r3, [r3]
  4420f0:	e1a0e00f 	mov	lr, pc
  4420f4:	e593f164 	ldr	pc, [r3, #356]
  4420f8:	e3500000 	cmp	r0, #0	; 0x0
  4420fc:	0a000010 	beq	442144 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton+0x88>
  442100:	e5953000 	ldr	r3, [r5]
  442104:	e28d6004 	add	r6, sp, #4	; 0x4
  442108:	e1a00003 	mov	r0, r3
  44210c:	e5933000 	ldr	r3, [r3]
  442110:	e1a0e00f 	mov	lr, pc
  442114:	e593f164 	ldr	pc, [r3, #356]
  442118:	e5953000 	ldr	r3, [r5]
  44211c:	e1a01003 	mov	r1, r3
  442120:	e5933000 	ldr	r3, [r3]
  442124:	e1a07000 	mov	r7, r0
  442128:	e1a00006 	mov	r0, r6
  44212c:	e1a0e00f 	mov	lr, pc
  442130:	e593f06c 	ldr	pc, [r3, #108]
  442134:	e1a00007 	mov	r0, r7
  442138:	e1a01006 	mov	r1, r6
  44213c:	e5952000 	ldr	r2, [r5]
  442140:	eb0012f3 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  442144:	e5940014 	ldr	r0, [r4, #20]
  442148:	e3a01001 	mov	r1, #1	; 0x1
  44214c:	eb01259d 	bl	48b7c8 <_ZN4Item6pickupEb>
  442150:	eaffffdf 	b	4420d4 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton+0x18>
  442154:	00a46b0c 	.word	0x00a46b0c
