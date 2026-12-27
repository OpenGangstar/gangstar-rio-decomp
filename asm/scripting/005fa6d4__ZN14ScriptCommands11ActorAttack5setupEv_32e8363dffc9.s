/* _ZN14ScriptCommands11ActorAttack5setupEv
 * ScriptCommands::ActorAttack::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15468
 * Address: 0x005fa6d4  Size: 0x208
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15468
 * Status: analysis listing
 */

005fa6d4 <_ZN14ScriptCommands11ActorAttack5setupEv>:
  5fa6d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5fa6d8:	e2801018 	add	r1, r0, #24	; 0x18
  5fa6dc:	e24dd004 	sub	sp, sp, #4	; 0x4
  5fa6e0:	e280701c 	add	r7, r0, #28	; 0x1c
  5fa6e4:	e1a05000 	mov	r5, r0
  5fa6e8:	e5900004 	ldr	r0, [r0, #4]
  5fa6ec:	ebfa20e2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fa6f0:	e59f11e0 	ldr	r1, [pc, #480]	; 5fa8d8 <_ZN14ScriptCommands11ActorAttack5setupEv+0x204>
  5fa6f4:	e08f1001 	add	r1, pc, r1
  5fa6f8:	e1a04000 	mov	r4, r0
  5fa6fc:	e1a00007 	mov	r0, r7
  5fa700:	ebf7f667 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5fa704:	e2506000 	subs	r6, r0, #0	; 0x0
  5fa708:	1a000019 	bne	5fa774 <_ZN14ScriptCommands11ActorAttack5setupEv+0xa0>
  5fa70c:	e3a01092 	mov	r1, #146	; 0x92
  5fa710:	e3a02001 	mov	r2, #1	; 0x1
  5fa714:	e1a00004 	mov	r0, r4
  5fa718:	e5943000 	ldr	r3, [r4]
  5fa71c:	e1a0e00f 	mov	lr, pc
  5fa720:	e593f028 	ldr	pc, [r3, #40]
  5fa724:	e5943000 	ldr	r3, [r4]
  5fa728:	e1a00004 	mov	r0, r4
  5fa72c:	e5935028 	ldr	r5, [r3, #40]
  5fa730:	e1a0e00f 	mov	lr, pc
  5fa734:	e593f180 	ldr	pc, [r3, #384]
  5fa738:	e3a01091 	mov	r1, #145	; 0x91
  5fa73c:	e1a02000 	mov	r2, r0
  5fa740:	e1a00004 	mov	r0, r4
  5fa744:	e12fff35 	blx	r5
  5fa748:	e5c466a8 	strb	r6, [r4, #1704]
  5fa74c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fa750:	e3a08c01 	mov	r8, #256	; 0x100
  5fa754:	e3a09000 	mov	r9, #0	; 0x0
  5fa758:	e18460d3 	ldrd	r6, [r4, r3]
  5fa75c:	e0060008 	and	r0, r6, r8
  5fa760:	e0071009 	and	r1, r7, r9
  5fa764:	e3500c01 	cmp	r0, #256	; 0x100
  5fa768:	0a000029 	beq	5fa814 <_ZN14ScriptCommands11ActorAttack5setupEv+0x140>
  5fa76c:	e28dd004 	add	sp, sp, #4	; 0x4
  5fa770:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5fa774:	e1a01007 	mov	r1, r7
  5fa778:	e5950004 	ldr	r0, [r5, #4]
  5fa77c:	ebfa20be 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fa780:	e2506000 	subs	r6, r0, #0	; 0x0
  5fa784:	0a000031 	beq	5fa850 <_ZN14ScriptCommands11ActorAttack5setupEv+0x17c>
  5fa788:	e5846960 	str	r6, [r4, #2400]
  5fa78c:	e1a00004 	mov	r0, r4
  5fa790:	ebfdc155 	bl	56acec <_ZNK9Character8isPlayerEv>
  5fa794:	e3500000 	cmp	r0, #0	; 0x0
  5fa798:	1a000009 	bne	5fa7c4 <_ZN14ScriptCommands11ActorAttack5setupEv+0xf0>
  5fa79c:	e596304c 	ldr	r3, [r6, #76]
  5fa7a0:	e3a01000 	mov	r1, #0	; 0x0
  5fa7a4:	e3a00002 	mov	r0, #2	; 0x2
  5fa7a8:	e1c381d8 	ldrd	r8, [r3, #24]
  5fa7ac:	e0082000 	and	r2, r8, r0
  5fa7b0:	e0093001 	and	r3, r9, r1
  5fa7b4:	e1921003 	orrs	r1, r2, r3
  5fa7b8:	1a000038 	bne	5fa8a0 <_ZN14ScriptCommands11ActorAttack5setupEv+0x1cc>
  5fa7bc:	e5953014 	ldr	r3, [r5, #20]
  5fa7c0:	e5843a58 	str	r3, [r4, #2648]
  5fa7c4:	e3a01092 	mov	r1, #146	; 0x92
  5fa7c8:	e3a02001 	mov	r2, #1	; 0x1
  5fa7cc:	e5846960 	str	r6, [r4, #2400]
  5fa7d0:	e1a00004 	mov	r0, r4
  5fa7d4:	e5943000 	ldr	r3, [r4]
  5fa7d8:	e1a0e00f 	mov	lr, pc
  5fa7dc:	e593f028 	ldr	pc, [r3, #40]
  5fa7e0:	e5943000 	ldr	r3, [r4]
  5fa7e4:	e1a00004 	mov	r0, r4
  5fa7e8:	e5936028 	ldr	r6, [r3, #40]
  5fa7ec:	e1a0e00f 	mov	lr, pc
  5fa7f0:	e593f180 	ldr	pc, [r3, #384]
  5fa7f4:	e3a01091 	mov	r1, #145	; 0x91
  5fa7f8:	e1a02000 	mov	r2, r0
  5fa7fc:	e1a00004 	mov	r0, r4
  5fa800:	e12fff36 	blx	r6
  5fa804:	e5d53010 	ldrb	r3, [r5, #16]
  5fa808:	e2233001 	eor	r3, r3, #1	; 0x1
  5fa80c:	e5c436a8 	strb	r3, [r4, #1704]
  5fa810:	eaffffcd 	b	5fa74c <_ZN14ScriptCommands11ActorAttack5setupEv+0x78>
  5fa814:	e3510000 	cmp	r1, #0	; 0x0
  5fa818:	1affffd3 	bne	5fa76c <_ZN14ScriptCommands11ActorAttack5setupEv+0x98>
  5fa81c:	e5942708 	ldr	r2, [r4, #1800]
  5fa820:	e3520000 	cmp	r2, #0	; 0x0
  5fa824:	1affffd0 	bne	5fa76c <_ZN14ScriptCommands11ActorAttack5setupEv+0x98>
  5fa828:	e3a0a502 	mov	sl, #8388608	; 0x800000
  5fa82c:	e3a0b000 	mov	fp, #0	; 0x0
  5fa830:	e186800a 	orr	r8, r6, sl
  5fa834:	e187900b 	orr	r9, r7, fp
  5fa838:	e1a00004 	mov	r0, r4
  5fa83c:	e18480f3 	strd	r8, [r4, r3]
  5fa840:	e3a01001 	mov	r1, #1	; 0x1
  5fa844:	e28dd004 	add	sp, sp, #4	; 0x4
  5fa848:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5fa84c:	eafdc0ff 	b	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  5fa850:	e5942960 	ldr	r2, [r4, #2400]
  5fa854:	e5943838 	ldr	r3, [r4, #2104]
  5fa858:	e1520003 	cmp	r2, r3
  5fa85c:	0a000019 	beq	5fa8c8 <_ZN14ScriptCommands11ActorAttack5setupEv+0x1f4>
  5fa860:	e3a05000 	mov	r5, #0	; 0x0
  5fa864:	e1a00004 	mov	r0, r4
  5fa868:	e3a01092 	mov	r1, #146	; 0x92
  5fa86c:	e1a02005 	mov	r2, r5
  5fa870:	e5943000 	ldr	r3, [r4]
  5fa874:	e5845960 	str	r5, [r4, #2400]
  5fa878:	e1a0e00f 	mov	lr, pc
  5fa87c:	e593f028 	ldr	pc, [r3, #40]
  5fa880:	e5943000 	ldr	r3, [r4]
  5fa884:	e1a00004 	mov	r0, r4
  5fa888:	e3a01091 	mov	r1, #145	; 0x91
  5fa88c:	e1a02005 	mov	r2, r5
  5fa890:	e1a0e00f 	mov	lr, pc
  5fa894:	e593f028 	ldr	pc, [r3, #40]
  5fa898:	e5c456a8 	strb	r5, [r4, #1704]
  5fa89c:	eaffffaa 	b	5fa74c <_ZN14ScriptCommands11ActorAttack5setupEv+0x78>
  5fa8a0:	ebf6570b 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  5fa8a4:	e59418d0 	ldr	r1, [r4, #2256]
  5fa8a8:	e59628d0 	ldr	r2, [r6, #2256]
  5fa8ac:	ebfa3e36 	bl	48a18c <_ZN15FactionsManager18getReputationLevelEii>
  5fa8b0:	e5850020 	str	r0, [r5, #32]
  5fa8b4:	ebf65706 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  5fa8b8:	e59418d0 	ldr	r1, [r4, #2256]
  5fa8bc:	e59628d0 	ldr	r2, [r6, #2256]
  5fa8c0:	ebfa3dff 	bl	48a0c4 <_ZN15FactionsManager15lowerReputationEii>
  5fa8c4:	eaffffbc 	b	5fa7bc <_ZN14ScriptCommands11ActorAttack5setupEv+0xe8>
  5fa8c8:	e1a01006 	mov	r1, r6
  5fa8cc:	e1a00004 	mov	r0, r4
  5fa8d0:	ebfdec5e 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5fa8d4:	eaffffe1 	b	5fa860 <_ZN14ScriptCommands11ActorAttack5setupEv+0x18c>
  5fa8d8:	00773cd4 	.word	0x00773cd4
