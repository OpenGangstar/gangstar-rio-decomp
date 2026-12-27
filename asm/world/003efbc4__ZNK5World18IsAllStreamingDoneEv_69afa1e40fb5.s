/* _ZNK5World18IsAllStreamingDoneEv
 * World::IsAllStreamingDone() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5614
 * Address: 0x003efbc4  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 5614
 * Status: analysis listing
 */

003efbc4 <_ZNK5World18IsAllStreamingDoneEv>:
  3efbc4:	e59f3094 	ldr	r3, [pc, #148]	; 3efc60 <_ZNK5World18IsAllStreamingDoneEv+0x9c>
  3efbc8:	e92d4070 	push	{r4, r5, r6, lr}
  3efbcc:	e79f3003 	ldr	r3, [pc, r3]
  3efbd0:	e1a05000 	mov	r5, r0
  3efbd4:	e5d34000 	ldrb	r4, [r3]
  3efbd8:	e3540000 	cmp	r4, #0	; 0x0
  3efbdc:	0a000017 	beq	3efc40 <_ZNK5World18IsAllStreamingDoneEv+0x7c>
  3efbe0:	e3a04001 	mov	r4, #1	; 0x1
  3efbe4:	e59f3078 	ldr	r3, [pc, #120]	; 3efc64 <_ZNK5World18IsAllStreamingDoneEv+0xa0>
  3efbe8:	e79f3003 	ldr	r3, [pc, r3]
  3efbec:	e5d33000 	ldrb	r3, [r3]
  3efbf0:	e3530000 	cmp	r3, #0	; 0x0
  3efbf4:	0a00000c 	beq	3efc2c <_ZNK5World18IsAllStreamingDoneEv+0x68>
  3efbf8:	e3a06001 	mov	r6, #1	; 0x1
  3efbfc:	e59f3064 	ldr	r3, [pc, #100]	; 3efc68 <_ZNK5World18IsAllStreamingDoneEv+0xa4>
  3efc00:	e79f3003 	ldr	r3, [pc, r3]
  3efc04:	e5d33000 	ldrb	r3, [r3]
  3efc08:	e3530000 	cmp	r3, #0	; 0x0
  3efc0c:	13a00001 	movne	r0, #1	; 0x1
  3efc10:	0a00000f 	beq	3efc54 <_ZNK5World18IsAllStreamingDoneEv+0x90>
  3efc14:	e3540000 	cmp	r4, #0	; 0x0
  3efc18:	0a000001 	beq	3efc24 <_ZNK5World18IsAllStreamingDoneEv+0x60>
  3efc1c:	e3560000 	cmp	r6, #0	; 0x0
  3efc20:	18bd8070 	popne	{r4, r5, r6, pc}
  3efc24:	e3a00000 	mov	r0, #0	; 0x0
  3efc28:	e8bd8070 	pop	{r4, r5, r6, pc}
  3efc2c:	e1a00005 	mov	r0, r5
  3efc30:	ebffffa3 	bl	3efac4 <_ZNK5World19AreCollisionsLoadedEv>
  3efc34:	e2506000 	subs	r6, r0, #0	; 0x0
  3efc38:	0affffef 	beq	3efbfc <_ZNK5World18IsAllStreamingDoneEv+0x38>
  3efc3c:	eaffffed 	b	3efbf8 <_ZNK5World18IsAllStreamingDoneEv+0x34>
  3efc40:	eb02233b 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  3efc44:	e5d03000 	ldrb	r3, [r0]
  3efc48:	e3530000 	cmp	r3, #0	; 0x0
  3efc4c:	1affffe4 	bne	3efbe4 <_ZNK5World18IsAllStreamingDoneEv+0x20>
  3efc50:	eaffffe2 	b	3efbe0 <_ZNK5World18IsAllStreamingDoneEv+0x1c>
  3efc54:	e1a00005 	mov	r0, r5
  3efc58:	ebffff67 	bl	3ef9fc <_ZNK5World16IsAllLoadingDoneEv>
  3efc5c:	eaffffec 	b	3efc14 <_ZNK5World18IsAllStreamingDoneEv+0x50>
  3efc60:	00a980c4 	.word	0x00a980c4
  3efc64:	00a991ec 	.word	0x00a991ec
  3efc68:	00a997f4 	.word	0x00a997f4
