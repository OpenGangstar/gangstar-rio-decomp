/* _ZN12StateMachine11getInstanceEv
 * StateMachine::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3274
 * Address: 0x00390edc  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3274
 * Status: analysis listing
 */

00390edc <_ZN12StateMachine11getInstanceEv>:
  390edc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  390ee0:	e59f4068 	ldr	r4, [pc, #104]	; 390f50 <_ZN12StateMachine11getInstanceEv+0x74>
  390ee4:	e59f3068 	ldr	r3, [pc, #104]	; 390f54 <_ZN12StateMachine11getInstanceEv+0x78>
  390ee8:	e08f4004 	add	r4, pc, r4
  390eec:	e7946003 	ldr	r6, [r4, r3]
  390ef0:	e5963000 	ldr	r3, [r6]
  390ef4:	e3130001 	tst	r3, #1	; 0x1
  390ef8:	0a000002 	beq	390f08 <_ZN12StateMachine11getInstanceEv+0x2c>
  390efc:	e59f5054 	ldr	r5, [pc, #84]	; 390f58 <_ZN12StateMachine11getInstanceEv+0x7c>
  390f00:	e7940005 	ldr	r0, [r4, r5]
  390f04:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390f08:	e1a00006 	mov	r0, r6
  390f0c:	ebff7fe9 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  390f10:	e3500000 	cmp	r0, #0	; 0x0
  390f14:	0afffff8 	beq	390efc <_ZN12StateMachine11getInstanceEv+0x20>
  390f18:	e59f5038 	ldr	r5, [pc, #56]	; 390f58 <_ZN12StateMachine11getInstanceEv+0x7c>
  390f1c:	e7947005 	ldr	r7, [r4, r5]
  390f20:	e1a00007 	mov	r0, r7
  390f24:	eb005443 	bl	3a6038 <_ZN12StateMachineC1Ev>
  390f28:	e1a00006 	mov	r0, r6
  390f2c:	ebff808f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  390f30:	e59f3024 	ldr	r3, [pc, #36]	; 390f5c <_ZN12StateMachine11getInstanceEv+0x80>
  390f34:	e1a00007 	mov	r0, r7
  390f38:	e7941003 	ldr	r1, [r4, r3]
  390f3c:	e59f301c 	ldr	r3, [pc, #28]	; 390f60 <_ZN12StateMachine11getInstanceEv+0x84>
  390f40:	e7942003 	ldr	r2, [r4, r3]
  390f44:	ebff7eb5 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  390f48:	e7940005 	ldr	r0, [r4, r5]
  390f4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390f50:	00af45bc 	.word	0x00af45bc
  390f54:	00003298 	.word	0x00003298
  390f58:	00000d38 	.word	0x00000d38
  390f5c:	000044b4 	.word	0x000044b4
  390f60:	00001838 	.word	0x00001838
