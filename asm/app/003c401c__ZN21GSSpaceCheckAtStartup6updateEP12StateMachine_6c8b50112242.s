/* _ZN21GSSpaceCheckAtStartup6updateEP12StateMachine
 * GSSpaceCheckAtStartup::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1216
 * Address: 0x003c401c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSpaceCheckAtStartup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1216
 * Status: analysis listing
 */

003c401c <_ZN21GSSpaceCheckAtStartup6updateEP12StateMachine>:
  3c401c:	e92d4070 	push	{r4, r5, r6, lr}
  3c4020:	e59f4088 	ldr	r4, [pc, #136]	; 3c40b0 <_ZN21GSSpaceCheckAtStartup6updateEP12StateMachine+0x94>
  3c4024:	e3a02059 	mov	r2, #89	; 0x59
  3c4028:	e3a03001 	mov	r3, #1	; 0x1
  3c402c:	e08f4004 	add	r4, pc, r4
  3c4030:	e1a05001 	mov	r5, r1
  3c4034:	e3a00024 	mov	r0, #36	; 0x24
  3c4038:	e1a01004 	mov	r1, r4
  3c403c:	ebff209a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c4040:	e1a06000 	mov	r6, r0
  3c4044:	ebff8f36 	bl	3a7d24 <_ZN9GS3DStuffC1Ev>
  3c4048:	e1a00005 	mov	r0, r5
  3c404c:	e1a01006 	mov	r1, r6
  3c4050:	ebff884a 	bl	3a6180 <_ZN12StateMachine12_switchStateEP9StateBase>
  3c4054:	e1a01004 	mov	r1, r4
  3c4058:	e3a03001 	mov	r3, #1	; 0x1
  3c405c:	e3a0205f 	mov	r2, #95	; 0x5f
  3c4060:	e3a00010 	mov	r0, #16	; 0x10
  3c4064:	ebff2090 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c4068:	e1a04000 	mov	r4, r0
  3c406c:	eb000056 	bl	3c41cc <_ZN6GSMainC1Ev>
  3c4070:	e1a00005 	mov	r0, r5
  3c4074:	e1a01004 	mov	r1, r4
  3c4078:	ebff8861 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  3c407c:	e5943004 	ldr	r3, [r4, #4]
  3c4080:	e3530000 	cmp	r3, #0	; 0x0
  3c4084:	0a000003 	beq	3c4098 <_ZN21GSSpaceCheckAtStartup6updateEP12StateMachine+0x7c>
  3c4088:	e1a00003 	mov	r0, r3
  3c408c:	e5933000 	ldr	r3, [r3]
  3c4090:	e1a0e00f 	mov	lr, pc
  3c4094:	e593f004 	ldr	pc, [r3, #4]
  3c4098:	e3a00010 	mov	r0, #16	; 0x10
  3c409c:	ebff216e 	bl	38c65c <_Znwj>
  3c40a0:	e1a05000 	mov	r5, r0
  3c40a4:	eb0009b0 	bl	3c676c <_ZN6GSMain11LoadingMenuC1Ev>
  3c40a8:	e5845004 	str	r5, [r4, #4]
  3c40ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c40b0:	00966424 	.word	0x00966424
