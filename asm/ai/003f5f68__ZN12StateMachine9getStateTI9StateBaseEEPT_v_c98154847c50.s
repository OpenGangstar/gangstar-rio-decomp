/* _ZN12StateMachine9getStateTI9StateBaseEEPT_v
 * StateBase* StateMachine::getStateT<StateBase>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29372
 * Address: 0x003f5f68  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29372
 * Status: analysis listing
 */

003f5f68 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v>:
  3f5f68:	e92d4070 	push	{r4, r5, r6, lr}
  3f5f6c:	e5902010 	ldr	r2, [r0, #16]
  3f5f70:	e5903014 	ldr	r3, [r0, #20]
  3f5f74:	e59f406c 	ldr	r4, [pc, #108]	; 3f5fe8 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x80>
  3f5f78:	e0622003 	rsb	r2, r2, r3
  3f5f7c:	e1b02122 	lsrs	r2, r2, #2
  3f5f80:	e08f4004 	add	r4, pc, r4
  3f5f84:	0a000013 	beq	3f5fd8 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x70>
  3f5f88:	e5135004 	ldr	r5, [r3, #-4]
  3f5f8c:	e3550000 	cmp	r5, #0	; 0x0
  3f5f90:	0a000010 	beq	3f5fd8 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x70>
  3f5f94:	e5953000 	ldr	r3, [r5]
  3f5f98:	e1a00005 	mov	r0, r5
  3f5f9c:	e1a0e00f 	mov	lr, pc
  3f5fa0:	e593f008 	ldr	pc, [r3, #8]
  3f5fa4:	e3500000 	cmp	r0, #0	; 0x0
  3f5fa8:	0a00000a 	beq	3f5fd8 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x70>
  3f5fac:	e59f2038 	ldr	r2, [pc, #56]	; 3f5fec <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x84>
  3f5fb0:	e7943002 	ldr	r3, [r4, r2]
  3f5fb4:	e1500003 	cmp	r0, r3
  3f5fb8:	1a000003 	bne	3f5fcc <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x64>
  3f5fbc:	ea000007 	b	3f5fe0 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x78>
  3f5fc0:	e7943002 	ldr	r3, [r4, r2]
  3f5fc4:	e1500003 	cmp	r0, r3
  3f5fc8:	0a000004 	beq	3f5fe0 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x78>
  3f5fcc:	e5900004 	ldr	r0, [r0, #4]
  3f5fd0:	e3500000 	cmp	r0, #0	; 0x0
  3f5fd4:	1afffff9 	bne	3f5fc0 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v+0x58>
  3f5fd8:	e3a00000 	mov	r0, #0	; 0x0
  3f5fdc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f5fe0:	e1a00005 	mov	r0, r5
  3f5fe4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f5fe8:	00a8f524 	.word	0x00a8f524
  3f5fec:	00002488 	.word	0x00002488
