/* _ZN12StateMachine7isStateI9GS3DStuffEEbv
 * bool StateMachine::isState<GS3DStuff>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3903
 * Address: 0x003f5ee0  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3903
 * Status: analysis listing
 */

003f5ee0 <_ZN12StateMachine7isStateI9GS3DStuffEEbv>:
  3f5ee0:	e92d4010 	push	{r4, lr}
  3f5ee4:	e5902010 	ldr	r2, [r0, #16]
  3f5ee8:	e5903014 	ldr	r3, [r0, #20]
  3f5eec:	e59f406c 	ldr	r4, [pc, #108]	; 3f5f60 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x80>
  3f5ef0:	e0622003 	rsb	r2, r2, r3
  3f5ef4:	e1b02122 	lsrs	r2, r2, #2
  3f5ef8:	e08f4004 	add	r4, pc, r4
  3f5efc:	0a000013 	beq	3f5f50 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x70>
  3f5f00:	e5133004 	ldr	r3, [r3, #-4]
  3f5f04:	e3530000 	cmp	r3, #0	; 0x0
  3f5f08:	0a000010 	beq	3f5f50 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x70>
  3f5f0c:	e1a00003 	mov	r0, r3
  3f5f10:	e5933000 	ldr	r3, [r3]
  3f5f14:	e1a0e00f 	mov	lr, pc
  3f5f18:	e593f008 	ldr	pc, [r3, #8]
  3f5f1c:	e3500000 	cmp	r0, #0	; 0x0
  3f5f20:	0a00000a 	beq	3f5f50 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x70>
  3f5f24:	e59f2038 	ldr	r2, [pc, #56]	; 3f5f64 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x84>
  3f5f28:	e7943002 	ldr	r3, [r4, r2]
  3f5f2c:	e1500003 	cmp	r0, r3
  3f5f30:	1a000003 	bne	3f5f44 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x64>
  3f5f34:	ea000007 	b	3f5f58 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x78>
  3f5f38:	e7943002 	ldr	r3, [r4, r2]
  3f5f3c:	e1500003 	cmp	r0, r3
  3f5f40:	0a000004 	beq	3f5f58 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x78>
  3f5f44:	e5900004 	ldr	r0, [r0, #4]
  3f5f48:	e3500000 	cmp	r0, #0	; 0x0
  3f5f4c:	1afffff9 	bne	3f5f38 <_ZN12StateMachine7isStateI9GS3DStuffEEbv+0x58>
  3f5f50:	e3a00000 	mov	r0, #0	; 0x0
  3f5f54:	e8bd8010 	pop	{r4, pc}
  3f5f58:	e3a00001 	mov	r0, #1	; 0x1
  3f5f5c:	e8bd8010 	pop	{r4, pc}
  3f5f60:	00a8f5ac 	.word	0x00a8f5ac
  3f5f64:	00000cd4 	.word	0x00000cd4
