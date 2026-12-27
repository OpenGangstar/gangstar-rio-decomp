/* _ZN12TrainManager17updatePostPhysicsEv
 * TrainManager::updatePostPhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34377
 * Address: 0x004ffd50  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34377
 * Status: analysis listing
 */

004ffd50 <_ZN12TrainManager17updatePostPhysicsEv>:
  4ffd50:	e59f3064 	ldr	r3, [pc, #100]	; 4ffdbc <_ZN12TrainManager17updatePostPhysicsEv+0x6c>
  4ffd54:	e92d4070 	push	{r4, r5, r6, lr}
  4ffd58:	e79f3003 	ldr	r3, [pc, r3]
  4ffd5c:	e1a05000 	mov	r5, r0
  4ffd60:	e5d33000 	ldrb	r3, [r3]
  4ffd64:	e3530000 	cmp	r3, #0	; 0x0
  4ffd68:	0a000010 	beq	4ffdb0 <_ZN12TrainManager17updatePostPhysicsEv+0x60>
  4ffd6c:	e590300c 	ldr	r3, [r0, #12]
  4ffd70:	e5902010 	ldr	r2, [r0, #16]
  4ffd74:	e0632002 	rsb	r2, r3, r2
  4ffd78:	e1b02122 	lsrs	r2, r2, #2
  4ffd7c:	0a00000b 	beq	4ffdb0 <_ZN12TrainManager17updatePostPhysicsEv+0x60>
  4ffd80:	e3a04000 	mov	r4, #0	; 0x0
  4ffd84:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4ffd88:	e2844001 	add	r4, r4, #1	; 0x1
  4ffd8c:	e1a00003 	mov	r0, r3
  4ffd90:	e5933000 	ldr	r3, [r3]
  4ffd94:	e1a0e00f 	mov	lr, pc
  4ffd98:	e593f160 	ldr	pc, [r3, #352]
  4ffd9c:	e595300c 	ldr	r3, [r5, #12]
  4ffda0:	e5952010 	ldr	r2, [r5, #16]
  4ffda4:	e0632002 	rsb	r2, r3, r2
  4ffda8:	e1540142 	cmp	r4, r2, asr #2
  4ffdac:	3afffff4 	bcc	4ffd84 <_ZN12TrainManager17updatePostPhysicsEv+0x34>
  4ffdb0:	e1a00005 	mov	r0, r5
  4ffdb4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ffdb8:	ea000091 	b	500004 <_ZN12TrainManager17updateTrainSoundsEv>
  4ffdbc:	00985f0c 	.word	0x00985f0c
