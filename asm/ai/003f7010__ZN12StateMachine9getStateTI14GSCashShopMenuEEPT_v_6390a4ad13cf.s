/* _ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v
 * GSCashShopMenu* StateMachine::getStateT<GSCashShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11576
 * Address: 0x003f7010  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11576
 * Status: analysis listing
 */

003f7010 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v>:
  3f7010:	e92d4070 	push	{r4, r5, r6, lr}
  3f7014:	e5902010 	ldr	r2, [r0, #16]
  3f7018:	e5903014 	ldr	r3, [r0, #20]
  3f701c:	e59f406c 	ldr	r4, [pc, #108]	; 3f7090 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x80>
  3f7020:	e0622003 	rsb	r2, r2, r3
  3f7024:	e1b02122 	lsrs	r2, r2, #2
  3f7028:	e08f4004 	add	r4, pc, r4
  3f702c:	0a000013 	beq	3f7080 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x70>
  3f7030:	e5135004 	ldr	r5, [r3, #-4]
  3f7034:	e3550000 	cmp	r5, #0	; 0x0
  3f7038:	0a000010 	beq	3f7080 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x70>
  3f703c:	e5953000 	ldr	r3, [r5]
  3f7040:	e1a00005 	mov	r0, r5
  3f7044:	e1a0e00f 	mov	lr, pc
  3f7048:	e593f008 	ldr	pc, [r3, #8]
  3f704c:	e3500000 	cmp	r0, #0	; 0x0
  3f7050:	0a00000a 	beq	3f7080 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x70>
  3f7054:	e59f2038 	ldr	r2, [pc, #56]	; 3f7094 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x84>
  3f7058:	e7943002 	ldr	r3, [r4, r2]
  3f705c:	e1500003 	cmp	r0, r3
  3f7060:	1a000003 	bne	3f7074 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x64>
  3f7064:	ea000007 	b	3f7088 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x78>
  3f7068:	e7943002 	ldr	r3, [r4, r2]
  3f706c:	e1500003 	cmp	r0, r3
  3f7070:	0a000004 	beq	3f7088 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x78>
  3f7074:	e5900004 	ldr	r0, [r0, #4]
  3f7078:	e3500000 	cmp	r0, #0	; 0x0
  3f707c:	1afffff9 	bne	3f7068 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v+0x58>
  3f7080:	e3a00000 	mov	r0, #0	; 0x0
  3f7084:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f7088:	e1a00005 	mov	r0, r5
  3f708c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f7090:	00a8e47c 	.word	0x00a8e47c
  3f7094:	00001a18 	.word	0x00001a18
