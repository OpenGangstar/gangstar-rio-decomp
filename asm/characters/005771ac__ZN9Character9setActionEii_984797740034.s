/* _ZN9Character9setActionEii
 * Character::setAction(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24052
 * Address: 0x005771ac  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24052
 * Status: analysis listing
 */

005771ac <_ZN9Character9setActionEii>:
  5771ac:	e59f3070 	ldr	r3, [pc, #112]	; 577224 <_ZN9Character9setActionEii+0x78>
  5771b0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5771b4:	e79f4003 	ldr	r4, [pc, r3]
  5771b8:	e1a07000 	mov	r7, r0
  5771bc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5771c0:	e5940000 	ldr	r0, [r4]
  5771c4:	e1a06001 	mov	r6, r1
  5771c8:	e1a05002 	mov	r5, r2
  5771cc:	e3500000 	cmp	r0, #0	; 0x0
  5771d0:	0a000006 	beq	5771f0 <_ZN9Character9setActionEii+0x44>
  5771d4:	e2871070 	add	r1, r7, #112	; 0x70
  5771d8:	e1a02006 	mov	r2, r6
  5771dc:	e1a03001 	mov	r3, r1
  5771e0:	e58d5000 	str	r5, [sp]
  5771e4:	eb01ba49 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  5771e8:	e28dd008 	add	sp, sp, #8	; 0x8
  5771ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5771f0:	e59f1030 	ldr	r1, [pc, #48]	; 577228 <_ZN9Character9setActionEii+0x7c>
  5771f4:	e3a020c0 	mov	r2, #192	; 0xc0
  5771f8:	e3a03001 	mov	r3, #1	; 0x1
  5771fc:	e3a0004c 	mov	r0, #76	; 0x4c
  577200:	e08f1001 	add	r1, pc, r1
  577204:	ebf85428 	bl	38c2ac <_Z11CustomAllocjPKcii>
  577208:	e1a08000 	mov	r8, r0
  57720c:	eb01b9a9 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  577210:	e1a00008 	mov	r0, r8
  577214:	e5848000 	str	r8, [r4]
  577218:	eb01b9f7 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57721c:	e5940000 	ldr	r0, [r4]
  577220:	eaffffeb 	b	5771d4 <_ZN9Character9setActionEii+0x28>
  577224:	00912928 	.word	0x00912928
  577228:	007bf7f8 	.word	0x007bf7f8
