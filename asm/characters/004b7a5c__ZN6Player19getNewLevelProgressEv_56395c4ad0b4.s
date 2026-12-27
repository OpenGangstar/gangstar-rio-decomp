/* _ZN6Player19getNewLevelProgressEv
 * Player::getNewLevelProgress()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5305
 * Address: 0x004b7a5c  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5305
 * Status: analysis listing
 */

004b7a5c <_ZN6Player19getNewLevelProgressEv>:
  4b7a5c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b7a60:	e1a04000 	mov	r4, r0
  4b7a64:	ebfea50c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7a68:	e5947680 	ldr	r7, [r4, #1664]
  4b7a6c:	e3770001 	cmn	r7, #1	; 0x1
  4b7a70:	03a07000 	moveq	r7, #0	; 0x0
  4b7a74:	e1a06000 	mov	r6, r0
  4b7a78:	0a000002 	beq	4b7a88 <_ZN6Player19getNewLevelProgressEv+0x2c>
  4b7a7c:	e3570018 	cmp	r7, #24	; 0x18
  4b7a80:	13a07000 	movne	r7, #0	; 0x0
  4b7a84:	03a07001 	moveq	r7, #1	; 0x1
  4b7a88:	e1a00006 	mov	r0, r6
  4b7a8c:	e5941c18 	ldr	r1, [r4, #3096]
  4b7a90:	ebfead45 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  4b7a94:	e3500018 	cmp	r0, #24	; 0x18
  4b7a98:	03877001 	orreq	r7, r7, #1	; 0x1
  4b7a9c:	e1a05000 	mov	r5, r0
  4b7aa0:	e3570000 	cmp	r7, #0	; 0x0
  4b7aa4:	1a000019 	bne	4b7b10 <_ZN6Player19getNewLevelProgressEv+0xb4>
  4b7aa8:	e1a01000 	mov	r1, r0
  4b7aac:	e1a00006 	mov	r0, r6
  4b7ab0:	ebfead53 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  4b7ab4:	e2851001 	add	r1, r5, #1	; 0x1
  4b7ab8:	e1a08000 	mov	r8, r0
  4b7abc:	e1a00006 	mov	r0, r6
  4b7ac0:	ebfead4f 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  4b7ac4:	e1580000 	cmp	r8, r0
  4b7ac8:	01a01007 	moveq	r1, r7
  4b7acc:	0a00000b 	beq	4b7b00 <_ZN6Player19getNewLevelProgressEv+0xa4>
  4b7ad0:	e5943c18 	ldr	r3, [r4, #3096]
  4b7ad4:	ed9f7a12 	flds	s14, [pc, #72]
  4b7ad8:	e0680000 	rsb	r0, r8, r0
  4b7adc:	ee070a90 	fmsr	s15, r0
  4b7ae0:	e0683003 	rsb	r3, r8, r3
  4b7ae4:	ee063a90 	fmsr	s13, r3
  4b7ae8:	eef86ae6 	fsitos	s13, s13
  4b7aec:	ee267a87 	fmuls	s14, s13, s14
  4b7af0:	eef87ae7 	fsitos	s15, s15
  4b7af4:	eec77a27 	fdivs	s15, s14, s15
  4b7af8:	eefd7ae7 	ftosizs	s15, s15
  4b7afc:	ee171a90 	fmrs	r1, s15
  4b7b00:	e1a00004 	mov	r0, r4
  4b7b04:	eb000007 	bl	4b7b28 <_ZN6Player19setNewLevelProgressEi>
  4b7b08:	e5940d0c 	ldr	r0, [r4, #3340]
  4b7b0c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b7b10:	e1a00004 	mov	r0, r4
  4b7b14:	e3a01064 	mov	r1, #100	; 0x64
  4b7b18:	eb000002 	bl	4b7b28 <_ZN6Player19setNewLevelProgressEi>
  4b7b1c:	e5940d0c 	ldr	r0, [r4, #3340]
  4b7b20:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b7b24:	42c80000 	.word	0x42c80000
