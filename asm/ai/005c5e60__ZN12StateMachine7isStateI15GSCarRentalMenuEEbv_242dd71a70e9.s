/* _ZN12StateMachine7isStateI15GSCarRentalMenuEEbv
 * bool StateMachine::isState<GSCarRentalMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29023
 * Address: 0x005c5e60  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29023
 * Status: analysis listing
 */

005c5e60 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv>:
  5c5e60:	e92d4010 	push	{r4, lr}
  5c5e64:	e5902010 	ldr	r2, [r0, #16]
  5c5e68:	e5903014 	ldr	r3, [r0, #20]
  5c5e6c:	e59f406c 	ldr	r4, [pc, #108]	; 5c5ee0 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x80>
  5c5e70:	e0622003 	rsb	r2, r2, r3
  5c5e74:	e1b02122 	lsrs	r2, r2, #2
  5c5e78:	e08f4004 	add	r4, pc, r4
  5c5e7c:	0a000013 	beq	5c5ed0 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x70>
  5c5e80:	e5133004 	ldr	r3, [r3, #-4]
  5c5e84:	e3530000 	cmp	r3, #0	; 0x0
  5c5e88:	0a000010 	beq	5c5ed0 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x70>
  5c5e8c:	e1a00003 	mov	r0, r3
  5c5e90:	e5933000 	ldr	r3, [r3]
  5c5e94:	e1a0e00f 	mov	lr, pc
  5c5e98:	e593f008 	ldr	pc, [r3, #8]
  5c5e9c:	e3500000 	cmp	r0, #0	; 0x0
  5c5ea0:	0a00000a 	beq	5c5ed0 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x70>
  5c5ea4:	e59f2038 	ldr	r2, [pc, #56]	; 5c5ee4 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x84>
  5c5ea8:	e7943002 	ldr	r3, [r4, r2]
  5c5eac:	e1500003 	cmp	r0, r3
  5c5eb0:	1a000003 	bne	5c5ec4 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x64>
  5c5eb4:	ea000007 	b	5c5ed8 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x78>
  5c5eb8:	e7943002 	ldr	r3, [r4, r2]
  5c5ebc:	e1500003 	cmp	r0, r3
  5c5ec0:	0a000004 	beq	5c5ed8 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x78>
  5c5ec4:	e5900004 	ldr	r0, [r0, #4]
  5c5ec8:	e3500000 	cmp	r0, #0	; 0x0
  5c5ecc:	1afffff9 	bne	5c5eb8 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv+0x58>
  5c5ed0:	e3a00000 	mov	r0, #0	; 0x0
  5c5ed4:	e8bd8010 	pop	{r4, pc}
  5c5ed8:	e3a00001 	mov	r0, #1	; 0x1
  5c5edc:	e8bd8010 	pop	{r4, pc}
  5c5ee0:	008bf62c 	.word	0x008bf62c
  5c5ee4:	000025bc 	.word	0x000025bc
