/* _ZN6Player13driftFinishedEv
 * Player::driftFinished()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 676
 * Address: 0x004b5770  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 676
 * Status: analysis listing
 */

004b5770 <_ZN6Player13driftFinishedEv>:
  4b5770:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4b5774:	e308851f 	movw	r8, #34079	; 0x851f
  4b5778:	e5903c5c 	ldr	r3, [r0, #3164]
  4b577c:	e34581eb 	movt	r8, #20971	; 0x51eb
  4b5780:	e59f40ec 	ldr	r4, [pc, #236]	; 4b5874 <_ZN6Player13driftFinishedEv+0x104>
  4b5784:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  4b5788:	e59f60e8 	ldr	r6, [pc, #232]	; 4b5878 <_ZN6Player13driftFinishedEv+0x108>
  4b578c:	e1a05000 	mov	r5, r0
  4b5790:	e0ca2398 	smull	r2, sl, r8, r3
  4b5794:	e08f4004 	add	r4, pc, r4
  4b5798:	e1a03fc3 	asr	r3, r3, #31
  4b579c:	e7942006 	ldr	r2, [r4, r6]
  4b57a0:	e063a2ca 	rsb	sl, r3, sl, asr #5
  4b57a4:	e5922000 	ldr	r2, [r2]
  4b57a8:	e35a0028 	cmp	sl, #40	; 0x28
  4b57ac:	e58d2104 	str	r2, [sp, #260]
  4b57b0:	ca000008 	bgt	4b57d8 <_ZN6Player13driftFinishedEv+0x68>
  4b57b4:	e7943006 	ldr	r3, [r4, r6]
  4b57b8:	e3a02000 	mov	r2, #0	; 0x0
  4b57bc:	e5852c5c 	str	r2, [r5, #3164]
  4b57c0:	e59d2104 	ldr	r2, [sp, #260]
  4b57c4:	e5933000 	ldr	r3, [r3]
  4b57c8:	e1520003 	cmp	r2, r3
  4b57cc:	1a000027 	bne	4b5870 <_ZN6Player13driftFinishedEv+0x100>
  4b57d0:	e28ddf43 	add	sp, sp, #268	; 0x10c
  4b57d4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4b57d8:	e59f309c 	ldr	r3, [pc, #156]	; 4b587c <_ZN6Player13driftFinishedEv+0x10c>
  4b57dc:	e1a0100a 	mov	r1, sl
  4b57e0:	e28d7004 	add	r7, sp, #4	; 0x4
  4b57e4:	e7940003 	ldr	r0, [r4, r3]
  4b57e8:	ebfeab07 	bl	46040c <_ZN18AchievementManager11recordDriftEi>
  4b57ec:	e1a0320a 	lsl	r3, sl, #4
  4b57f0:	e1a00005 	mov	r0, r5
  4b57f4:	e0c82398 	smull	r2, r8, r8, r3
  4b57f8:	e1a03fc3 	asr	r3, r3, #31
  4b57fc:	e06382c8 	rsb	r8, r3, r8, asr #5
  4b5800:	eb0007b1 	bl	4b76cc <_ZN6Player13getReputationEv>
  4b5804:	e3580064 	cmp	r8, #100	; 0x64
  4b5808:	a3a08064 	movge	r8, #100	; 0x64
  4b580c:	e0801008 	add	r1, r0, r8
  4b5810:	e1a00005 	mov	r0, r5
  4b5814:	eb0007b1 	bl	4b76e0 <_ZN6Player13setReputationEi>
  4b5818:	e59f2060 	ldr	r2, [pc, #96]	; 4b5880 <_ZN6Player13driftFinishedEv+0x110>
  4b581c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4b5820:	e3031218 	movw	r1, #12824	; 0x3218
  4b5824:	e3403001 	movt	r3, #1	; 0x1
  4b5828:	e7942002 	ldr	r2, [r4, r2]
  4b582c:	e5922000 	ldr	r2, [r2]
  4b5830:	e7920003 	ldr	r0, [r2, r3]
  4b5834:	eb01bb43 	bl	524548 <_ZNK13StringManager9getStringEi>
  4b5838:	e1a03008 	mov	r3, r8
  4b583c:	e1a0200a 	mov	r2, sl
  4b5840:	e1a01000 	mov	r1, r0
  4b5844:	e1a00007 	mov	r0, r7
  4b5848:	ebfaee6f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4b584c:	ebfb6c6e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5850:	e5903004 	ldr	r3, [r0, #4]
  4b5854:	e3530000 	cmp	r3, #0	; 0x0
  4b5858:	0affffd5 	beq	4b57b4 <_ZN6Player13driftFinishedEv+0x44>
  4b585c:	ebfb6c6a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5860:	e1a01007 	mov	r1, r7
  4b5864:	e5900004 	ldr	r0, [r0, #4]
  4b5868:	eb041ff0 	bl	5bd830 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc>
  4b586c:	eaffffd0 	b	4b57b4 <_ZN6Player13driftFinishedEv+0x44>
  4b5870:	ebfaec6d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4b5874:	009cfd10 	.word	0x009cfd10
  4b5878:	00004038 	.word	0x00004038
  4b587c:	00001670 	.word	0x00001670
  4b5880:	000047e0 	.word	0x000047e0
