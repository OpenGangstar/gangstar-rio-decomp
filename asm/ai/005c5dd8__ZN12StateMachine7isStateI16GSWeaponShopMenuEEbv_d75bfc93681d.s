/* _ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv
 * bool StateMachine::isState<GSWeaponShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1578
 * Address: 0x005c5dd8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1578
 * Status: analysis listing
 */

005c5dd8 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv>:
  5c5dd8:	e92d4010 	push	{r4, lr}
  5c5ddc:	e5902010 	ldr	r2, [r0, #16]
  5c5de0:	e5903014 	ldr	r3, [r0, #20]
  5c5de4:	e59f406c 	ldr	r4, [pc, #108]	; 5c5e58 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x80>
  5c5de8:	e0622003 	rsb	r2, r2, r3
  5c5dec:	e1b02122 	lsrs	r2, r2, #2
  5c5df0:	e08f4004 	add	r4, pc, r4
  5c5df4:	0a000013 	beq	5c5e48 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x70>
  5c5df8:	e5133004 	ldr	r3, [r3, #-4]
  5c5dfc:	e3530000 	cmp	r3, #0	; 0x0
  5c5e00:	0a000010 	beq	5c5e48 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x70>
  5c5e04:	e1a00003 	mov	r0, r3
  5c5e08:	e5933000 	ldr	r3, [r3]
  5c5e0c:	e1a0e00f 	mov	lr, pc
  5c5e10:	e593f008 	ldr	pc, [r3, #8]
  5c5e14:	e3500000 	cmp	r0, #0	; 0x0
  5c5e18:	0a00000a 	beq	5c5e48 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x70>
  5c5e1c:	e59f2038 	ldr	r2, [pc, #56]	; 5c5e5c <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x84>
  5c5e20:	e7943002 	ldr	r3, [r4, r2]
  5c5e24:	e1500003 	cmp	r0, r3
  5c5e28:	1a000003 	bne	5c5e3c <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x64>
  5c5e2c:	ea000007 	b	5c5e50 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x78>
  5c5e30:	e7943002 	ldr	r3, [r4, r2]
  5c5e34:	e1500003 	cmp	r0, r3
  5c5e38:	0a000004 	beq	5c5e50 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x78>
  5c5e3c:	e5900004 	ldr	r0, [r0, #4]
  5c5e40:	e3500000 	cmp	r0, #0	; 0x0
  5c5e44:	1afffff9 	bne	5c5e30 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv+0x58>
  5c5e48:	e3a00000 	mov	r0, #0	; 0x0
  5c5e4c:	e8bd8010 	pop	{r4, pc}
  5c5e50:	e3a00001 	mov	r0, #1	; 0x1
  5c5e54:	e8bd8010 	pop	{r4, pc}
  5c5e58:	008bf6b4 	.word	0x008bf6b4
  5c5e5c:	00000d04 	.word	0x00000d04
