/* _ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v
 * GSWeaponShopMenu* StateMachine::getStateT<GSWeaponShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33713
 * Address: 0x005b2d40  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33713
 * Status: analysis listing
 */

005b2d40 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v>:
  5b2d40:	e92d4070 	push	{r4, r5, r6, lr}
  5b2d44:	e5902010 	ldr	r2, [r0, #16]
  5b2d48:	e5903014 	ldr	r3, [r0, #20]
  5b2d4c:	e59f406c 	ldr	r4, [pc, #108]	; 5b2dc0 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x80>
  5b2d50:	e0622003 	rsb	r2, r2, r3
  5b2d54:	e1b02122 	lsrs	r2, r2, #2
  5b2d58:	e08f4004 	add	r4, pc, r4
  5b2d5c:	0a000013 	beq	5b2db0 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x70>
  5b2d60:	e5135004 	ldr	r5, [r3, #-4]
  5b2d64:	e3550000 	cmp	r5, #0	; 0x0
  5b2d68:	0a000010 	beq	5b2db0 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x70>
  5b2d6c:	e5953000 	ldr	r3, [r5]
  5b2d70:	e1a00005 	mov	r0, r5
  5b2d74:	e1a0e00f 	mov	lr, pc
  5b2d78:	e593f008 	ldr	pc, [r3, #8]
  5b2d7c:	e3500000 	cmp	r0, #0	; 0x0
  5b2d80:	0a00000a 	beq	5b2db0 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x70>
  5b2d84:	e59f2038 	ldr	r2, [pc, #56]	; 5b2dc4 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x84>
  5b2d88:	e7943002 	ldr	r3, [r4, r2]
  5b2d8c:	e1500003 	cmp	r0, r3
  5b2d90:	1a000003 	bne	5b2da4 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x64>
  5b2d94:	ea000007 	b	5b2db8 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x78>
  5b2d98:	e7943002 	ldr	r3, [r4, r2]
  5b2d9c:	e1500003 	cmp	r0, r3
  5b2da0:	0a000004 	beq	5b2db8 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x78>
  5b2da4:	e5900004 	ldr	r0, [r0, #4]
  5b2da8:	e3500000 	cmp	r0, #0	; 0x0
  5b2dac:	1afffff9 	bne	5b2d98 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v+0x58>
  5b2db0:	e3a00000 	mov	r0, #0	; 0x0
  5b2db4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b2db8:	e1a00005 	mov	r0, r5
  5b2dbc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b2dc0:	008d274c 	.word	0x008d274c
  5b2dc4:	00000d04 	.word	0x00000d04
