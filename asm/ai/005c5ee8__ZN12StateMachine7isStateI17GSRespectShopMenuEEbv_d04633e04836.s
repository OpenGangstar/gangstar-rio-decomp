/* _ZN12StateMachine7isStateI17GSRespectShopMenuEEbv
 * bool StateMachine::isState<GSRespectShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7521
 * Address: 0x005c5ee8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7521
 * Status: analysis listing
 */

005c5ee8 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv>:
  5c5ee8:	e92d4010 	push	{r4, lr}
  5c5eec:	e5902010 	ldr	r2, [r0, #16]
  5c5ef0:	e5903014 	ldr	r3, [r0, #20]
  5c5ef4:	e59f406c 	ldr	r4, [pc, #108]	; 5c5f68 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x80>
  5c5ef8:	e0622003 	rsb	r2, r2, r3
  5c5efc:	e1b02122 	lsrs	r2, r2, #2
  5c5f00:	e08f4004 	add	r4, pc, r4
  5c5f04:	0a000013 	beq	5c5f58 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x70>
  5c5f08:	e5133004 	ldr	r3, [r3, #-4]
  5c5f0c:	e3530000 	cmp	r3, #0	; 0x0
  5c5f10:	0a000010 	beq	5c5f58 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x70>
  5c5f14:	e1a00003 	mov	r0, r3
  5c5f18:	e5933000 	ldr	r3, [r3]
  5c5f1c:	e1a0e00f 	mov	lr, pc
  5c5f20:	e593f008 	ldr	pc, [r3, #8]
  5c5f24:	e3500000 	cmp	r0, #0	; 0x0
  5c5f28:	0a00000a 	beq	5c5f58 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x70>
  5c5f2c:	e59f2038 	ldr	r2, [pc, #56]	; 5c5f6c <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x84>
  5c5f30:	e7943002 	ldr	r3, [r4, r2]
  5c5f34:	e1500003 	cmp	r0, r3
  5c5f38:	1a000003 	bne	5c5f4c <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x64>
  5c5f3c:	ea000007 	b	5c5f60 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x78>
  5c5f40:	e7943002 	ldr	r3, [r4, r2]
  5c5f44:	e1500003 	cmp	r0, r3
  5c5f48:	0a000004 	beq	5c5f60 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x78>
  5c5f4c:	e5900004 	ldr	r0, [r0, #4]
  5c5f50:	e3500000 	cmp	r0, #0	; 0x0
  5c5f54:	1afffff9 	bne	5c5f40 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv+0x58>
  5c5f58:	e3a00000 	mov	r0, #0	; 0x0
  5c5f5c:	e8bd8010 	pop	{r4, pc}
  5c5f60:	e3a00001 	mov	r0, #1	; 0x1
  5c5f64:	e8bd8010 	pop	{r4, pc}
  5c5f68:	008bf5a4 	.word	0x008bf5a4
  5c5f6c:	0000412c 	.word	0x0000412c
