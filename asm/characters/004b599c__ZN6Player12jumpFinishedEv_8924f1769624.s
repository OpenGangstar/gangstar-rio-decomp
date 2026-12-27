/* _ZN6Player12jumpFinishedEv
 * Player::jumpFinished()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7699
 * Address: 0x004b599c  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7699
 * Status: analysis listing
 */

004b599c <_ZN6Player12jumpFinishedEv>:
  4b599c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4b59a0:	e308751f 	movw	r7, #34079	; 0x851f
  4b59a4:	e5903c60 	ldr	r3, [r0, #3168]
  4b59a8:	e34571eb 	movt	r7, #20971	; 0x51eb
  4b59ac:	e1a05000 	mov	r5, r0
  4b59b0:	e59f412c 	ldr	r4, [pc, #300]	; 4b5ae4 <_ZN6Player12jumpFinishedEv+0x148>
  4b59b4:	e59f612c 	ldr	r6, [pc, #300]	; 4b5ae8 <_ZN6Player12jumpFinishedEv+0x14c>
  4b59b8:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  4b59bc:	e0ca0397 	smull	r0, sl, r7, r3
  4b59c0:	e08f4004 	add	r4, pc, r4
  4b59c4:	e1a03fc3 	asr	r3, r3, #31
  4b59c8:	e7942006 	ldr	r2, [r4, r6]
  4b59cc:	e063a2ca 	rsb	sl, r3, sl, asr #5
  4b59d0:	e5922000 	ldr	r2, [r2]
  4b59d4:	e35a000f 	cmp	sl, #15	; 0xf
  4b59d8:	e58d2104 	str	r2, [sp, #260]
  4b59dc:	ca000008 	bgt	4b5a04 <_ZN6Player12jumpFinishedEv+0x68>
  4b59e0:	e7943006 	ldr	r3, [r4, r6]
  4b59e4:	e3a02000 	mov	r2, #0	; 0x0
  4b59e8:	e5852c60 	str	r2, [r5, #3168]
  4b59ec:	e59d2104 	ldr	r2, [sp, #260]
  4b59f0:	e5933000 	ldr	r3, [r3]
  4b59f4:	e1520003 	cmp	r2, r3
  4b59f8:	1a000038 	bne	4b5ae0 <_ZN6Player12jumpFinishedEv+0x144>
  4b59fc:	e28ddf43 	add	sp, sp, #268	; 0x10c
  4b5a00:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4b5a04:	e59f30e0 	ldr	r3, [pc, #224]	; 4b5aec <_ZN6Player12jumpFinishedEv+0x150>
  4b5a08:	e1a0100a 	mov	r1, sl
  4b5a0c:	e7940003 	ldr	r0, [r4, r3]
  4b5a10:	ebfeaa80 	bl	460418 <_ZN18AchievementManager10recordJumpEi>
  4b5a14:	e08a328a 	add	r3, sl, sl, lsl #5
  4b5a18:	e59f20d0 	ldr	r2, [pc, #208]	; 4b5af0 <_ZN6Player12jumpFinishedEv+0x154>
  4b5a1c:	e1a03083 	lsl	r3, r3, #1
  4b5a20:	e7941002 	ldr	r1, [r4, r2]
  4b5a24:	e1a02fc3 	asr	r2, r3, #31
  4b5a28:	e0c70397 	smull	r0, r7, r7, r3
  4b5a2c:	e5d13000 	ldrb	r3, [r1]
  4b5a30:	e3530000 	cmp	r3, #0	; 0x0
  4b5a34:	e06272c7 	rsb	r7, r2, r7, asr #5
  4b5a38:	1a00001d 	bne	4b5ab4 <_ZN6Player12jumpFinishedEv+0x118>
  4b5a3c:	e3a08000 	mov	r8, #0	; 0x0
  4b5a40:	e1a00005 	mov	r0, r5
  4b5a44:	e0888007 	add	r8, r8, r7
  4b5a48:	eb00071f 	bl	4b76cc <_ZN6Player13getReputationEv>
  4b5a4c:	e28d7004 	add	r7, sp, #4	; 0x4
  4b5a50:	e0881000 	add	r1, r8, r0
  4b5a54:	e1a00005 	mov	r0, r5
  4b5a58:	eb000720 	bl	4b76e0 <_ZN6Player13setReputationEi>
  4b5a5c:	e59f2090 	ldr	r2, [pc, #144]	; 4b5af4 <_ZN6Player12jumpFinishedEv+0x158>
  4b5a60:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4b5a64:	e303121b 	movw	r1, #12827	; 0x321b
  4b5a68:	e3403001 	movt	r3, #1	; 0x1
  4b5a6c:	e7942002 	ldr	r2, [r4, r2]
  4b5a70:	e5922000 	ldr	r2, [r2]
  4b5a74:	e7920003 	ldr	r0, [r2, r3]
  4b5a78:	eb01bab2 	bl	524548 <_ZNK13StringManager9getStringEi>
  4b5a7c:	e1a03008 	mov	r3, r8
  4b5a80:	e1a0200a 	mov	r2, sl
  4b5a84:	e1a01000 	mov	r1, r0
  4b5a88:	e1a00007 	mov	r0, r7
  4b5a8c:	ebfaedde 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4b5a90:	ebfb6bdd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5a94:	e5903004 	ldr	r3, [r0, #4]
  4b5a98:	e3530000 	cmp	r3, #0	; 0x0
  4b5a9c:	0affffcf 	beq	4b59e0 <_ZN6Player12jumpFinishedEv+0x44>
  4b5aa0:	ebfb6bd9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5aa4:	e1a01007 	mov	r1, r7
  4b5aa8:	e5900004 	ldr	r0, [r0, #4]
  4b5aac:	eb041f5f 	bl	5bd830 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc>
  4b5ab0:	eaffffca 	b	4b59e0 <_ZN6Player12jumpFinishedEv+0x44>
  4b5ab4:	e59f303c 	ldr	r3, [pc, #60]	; 4b5af8 <_ZN6Player12jumpFinishedEv+0x15c>
  4b5ab8:	e7942003 	ldr	r2, [r4, r3]
  4b5abc:	e59f3038 	ldr	r3, [pc, #56]	; 4b5afc <_ZN6Player12jumpFinishedEv+0x160>
  4b5ac0:	e5922000 	ldr	r2, [r2]
  4b5ac4:	e7943003 	ldr	r3, [r4, r3]
  4b5ac8:	e5933000 	ldr	r3, [r3]
  4b5acc:	e7d23003 	ldrb	r3, [r2, r3]
  4b5ad0:	e3530000 	cmp	r3, #0	; 0x0
  4b5ad4:	03a08064 	moveq	r8, #100	; 0x64
  4b5ad8:	0affffd8 	beq	4b5a40 <_ZN6Player12jumpFinishedEv+0xa4>
  4b5adc:	eaffffd6 	b	4b5a3c <_ZN6Player12jumpFinishedEv+0xa0>
  4b5ae0:	ebfaebd1 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4b5ae4:	009cfae4 	.word	0x009cfae4
  4b5ae8:	00004038 	.word	0x00004038
  4b5aec:	00001670 	.word	0x00001670
  4b5af0:	00001740 	.word	0x00001740
  4b5af4:	000047e0 	.word	0x000047e0
  4b5af8:	00002cac 	.word	0x00002cac
  4b5afc:	00000b08 	.word	0x00000b08
