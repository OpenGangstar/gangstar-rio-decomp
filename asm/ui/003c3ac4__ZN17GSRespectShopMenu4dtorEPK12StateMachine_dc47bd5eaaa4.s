/* _ZN17GSRespectShopMenu4dtorEPK12StateMachine
 * GSRespectShopMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2792
 * Address: 0x003c3ac4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2792
 * Status: analysis listing
 */

003c3ac4 <_ZN17GSRespectShopMenu4dtorEPK12StateMachine>:
  3c3ac4:	e92d4010 	push	{r4, lr}
  3c3ac8:	ebff33cf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3acc:	e590302c 	ldr	r3, [r0, #44]
  3c3ad0:	e1a04000 	mov	r4, r0
  3c3ad4:	e3530000 	cmp	r3, #0	; 0x0
  3c3ad8:	0a000003 	beq	3c3aec <_ZN17GSRespectShopMenu4dtorEPK12StateMachine+0x28>
  3c3adc:	e1a00003 	mov	r0, r3
  3c3ae0:	e5933000 	ldr	r3, [r3]
  3c3ae4:	e1a0e00f 	mov	lr, pc
  3c3ae8:	e593f004 	ldr	pc, [r3, #4]
  3c3aec:	e3a03000 	mov	r3, #0	; 0x0
  3c3af0:	e584302c 	str	r3, [r4, #44]
  3c3af4:	e8bd8010 	pop	{r4, pc}
