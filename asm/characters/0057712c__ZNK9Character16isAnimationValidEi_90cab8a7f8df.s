/* _ZNK9Character16isAnimationValidEi
 * Character::isAnimationValid(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30953
 * Address: 0x0057712c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30953
 * Status: analysis listing
 */

0057712c <_ZNK9Character16isAnimationValidEi>:
  57712c:	e3710001 	cmn	r1, #1	; 0x1
  577130:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  577134:	e1a05000 	mov	r5, r0
  577138:	e1a04001 	mov	r4, r1
  57713c:	03a00000 	moveq	r0, #0	; 0x0
  577140:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  577144:	e59f3058 	ldr	r3, [pc, #88]	; 5771a4 <_ZNK9Character16isAnimationValidEi+0x78>
  577148:	e79f6003 	ldr	r6, [pc, r3]
  57714c:	e5960000 	ldr	r0, [r6]
  577150:	e3500000 	cmp	r0, #0	; 0x0
  577154:	0a000005 	beq	577170 <_ZNK9Character16isAnimationValidEi+0x44>
  577158:	e2851070 	add	r1, r5, #112	; 0x70
  57715c:	e1a02004 	mov	r2, r4
  577160:	eb01bf3b 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  577164:	e1e00000 	mvn	r0, r0
  577168:	e1a00fa0 	lsr	r0, r0, #31
  57716c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  577170:	e59f1030 	ldr	r1, [pc, #48]	; 5771a8 <_ZNK9Character16isAnimationValidEi+0x7c>
  577174:	e3a020c0 	mov	r2, #192	; 0xc0
  577178:	e3a03001 	mov	r3, #1	; 0x1
  57717c:	e3a0004c 	mov	r0, #76	; 0x4c
  577180:	e08f1001 	add	r1, pc, r1
  577184:	ebf85448 	bl	38c2ac <_Z11CustomAllocjPKcii>
  577188:	e1a07000 	mov	r7, r0
  57718c:	eb01b9c9 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  577190:	e1a00007 	mov	r0, r7
  577194:	e5867000 	str	r7, [r6]
  577198:	eb01ba17 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57719c:	e5960000 	ldr	r0, [r6]
  5771a0:	eaffffec 	b	577158 <_ZNK9Character16isAnimationValidEi+0x2c>
  5771a4:	00912994 	.word	0x00912994
  5771a8:	007bf878 	.word	0x007bf878
