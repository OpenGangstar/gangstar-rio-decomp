/* _ZN12StateMachine7isStateI14GSCashShopMenuEEbv
 * bool StateMachine::isState<GSCashShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28366
 * Address: 0x005c5f70  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28366
 * Status: analysis listing
 */

005c5f70 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv>:
  5c5f70:	e92d4010 	push	{r4, lr}
  5c5f74:	e5902010 	ldr	r2, [r0, #16]
  5c5f78:	e5903014 	ldr	r3, [r0, #20]
  5c5f7c:	e59f406c 	ldr	r4, [pc, #108]	; 5c5ff0 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x80>
  5c5f80:	e0622003 	rsb	r2, r2, r3
  5c5f84:	e1b02122 	lsrs	r2, r2, #2
  5c5f88:	e08f4004 	add	r4, pc, r4
  5c5f8c:	0a000013 	beq	5c5fe0 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x70>
  5c5f90:	e5133004 	ldr	r3, [r3, #-4]
  5c5f94:	e3530000 	cmp	r3, #0	; 0x0
  5c5f98:	0a000010 	beq	5c5fe0 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x70>
  5c5f9c:	e1a00003 	mov	r0, r3
  5c5fa0:	e5933000 	ldr	r3, [r3]
  5c5fa4:	e1a0e00f 	mov	lr, pc
  5c5fa8:	e593f008 	ldr	pc, [r3, #8]
  5c5fac:	e3500000 	cmp	r0, #0	; 0x0
  5c5fb0:	0a00000a 	beq	5c5fe0 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x70>
  5c5fb4:	e59f2038 	ldr	r2, [pc, #56]	; 5c5ff4 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x84>
  5c5fb8:	e7943002 	ldr	r3, [r4, r2]
  5c5fbc:	e1500003 	cmp	r0, r3
  5c5fc0:	1a000003 	bne	5c5fd4 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x64>
  5c5fc4:	ea000007 	b	5c5fe8 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x78>
  5c5fc8:	e7943002 	ldr	r3, [r4, r2]
  5c5fcc:	e1500003 	cmp	r0, r3
  5c5fd0:	0a000004 	beq	5c5fe8 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x78>
  5c5fd4:	e5900004 	ldr	r0, [r0, #4]
  5c5fd8:	e3500000 	cmp	r0, #0	; 0x0
  5c5fdc:	1afffff9 	bne	5c5fc8 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv+0x58>
  5c5fe0:	e3a00000 	mov	r0, #0	; 0x0
  5c5fe4:	e8bd8010 	pop	{r4, pc}
  5c5fe8:	e3a00001 	mov	r0, #1	; 0x1
  5c5fec:	e8bd8010 	pop	{r4, pc}
  5c5ff0:	008bf51c 	.word	0x008bf51c
  5c5ff4:	00001a18 	.word	0x00001a18
