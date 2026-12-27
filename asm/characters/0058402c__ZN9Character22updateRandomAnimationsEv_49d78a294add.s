/* _ZN9Character22updateRandomAnimationsEv
 * Character::updateRandomAnimations()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7855
 * Address: 0x0058402c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7855
 * Status: analysis listing
 */

0058402c <_ZN9Character22updateRandomAnimationsEv>:
  58402c:	e59f3084 	ldr	r3, [pc, #132]	; 5840b8 <_ZN9Character22updateRandomAnimationsEv+0x8c>
  584030:	e92d4070 	push	{r4, r5, r6, lr}
  584034:	e79f5003 	ldr	r5, [pc, r3]
  584038:	e1a04000 	mov	r4, r0
  58403c:	e5950000 	ldr	r0, [r5]
  584040:	e3500000 	cmp	r0, #0	; 0x0
  584044:	0a00000e 	beq	584084 <_ZN9Character22updateRandomAnimationsEv+0x58>
  584048:	e2841070 	add	r1, r4, #112	; 0x70
  58404c:	e5942aa8 	ldr	r2, [r4, #2728]
  584050:	eb018b7f 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  584054:	eb01871a 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  584058:	e2201001 	eor	r1, r0, #1	; 0x1
  58405c:	e284006c 	add	r0, r4, #108	; 0x6c
  584060:	e6ef1071 	uxtb	r1, r1
  584064:	ebfd250d 	bl	4cd4a0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  584068:	e3500000 	cmp	r0, #0	; 0x0
  58406c:	08bd8070 	popeq	{r4, r5, r6, pc}
  584070:	e1a00004 	mov	r0, r4
  584074:	e5941aa0 	ldr	r1, [r4, #2720]
  584078:	e5942aa4 	ldr	r2, [r4, #2724]
  58407c:	e8bd4070 	pop	{r4, r5, r6, lr}
  584080:	ea00000e 	b	5840c0 <_ZN9Character18setRandomAnimationEii>
  584084:	e59f1030 	ldr	r1, [pc, #48]	; 5840bc <_ZN9Character22updateRandomAnimationsEv+0x90>
  584088:	e3a020c0 	mov	r2, #192	; 0xc0
  58408c:	e3a03001 	mov	r3, #1	; 0x1
  584090:	e3a0004c 	mov	r0, #76	; 0x4c
  584094:	e08f1001 	add	r1, pc, r1
  584098:	ebf82083 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58409c:	e1a06000 	mov	r6, r0
  5840a0:	eb018604 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5840a4:	e1a00006 	mov	r0, r6
  5840a8:	e5856000 	str	r6, [r5]
  5840ac:	eb018652 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5840b0:	e5950000 	ldr	r0, [r5]
  5840b4:	eaffffe3 	b	584048 <_ZN9Character22updateRandomAnimationsEv+0x1c>
  5840b8:	00905aa8 	.word	0x00905aa8
  5840bc:	007b2964 	.word	0x007b2964
