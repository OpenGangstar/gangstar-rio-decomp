/* _ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb
 * ScriptManager::getAvailableMissionScripts(std::vector<Script*, GameAllocator<Script*> >&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27895
 * Address: 0x005576c4  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 27895
 * Status: analysis listing
 */

005576c4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>:
  5576c4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5576c8:	e1a04000 	mov	r4, r0
  5576cc:	e1a05001 	mov	r5, r1
  5576d0:	e1a06002 	mov	r6, r2
  5576d4:	ebfc25f0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5576d8:	e5943470 	ldr	r3, [r4, #1136]
  5576dc:	e3530000 	cmp	r3, #0	; 0x0
  5576e0:	e5908004 	ldr	r8, [r0, #4]
  5576e4:	da00002e 	ble	5577a4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xe0>
  5576e8:	e3560000 	cmp	r6, #0	; 0x0
  5576ec:	13a06000 	movne	r6, #0	; 0x0
  5576f0:	1a000051 	bne	55783c <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x178>
  5576f4:	e5942458 	ldr	r2, [r4, #1112]
  5576f8:	e1a07106 	lsl	r7, r6, #2
  5576fc:	e7920106 	ldr	r0, [r2, r6, lsl #2]
  557700:	e590201c 	ldr	r2, [r0, #28]
  557704:	e3520002 	cmp	r2, #2	; 0x2
  557708:	0a000008 	beq	557730 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x6c>
  55770c:	e2866001 	add	r6, r6, #1	; 0x1
  557710:	e1530006 	cmp	r3, r6
  557714:	da000022 	ble	5577a4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xe0>
  557718:	e5942458 	ldr	r2, [r4, #1112]
  55771c:	e1a07106 	lsl	r7, r6, #2
  557720:	e7920106 	ldr	r0, [r2, r6, lsl #2]
  557724:	e590201c 	ldr	r2, [r0, #28]
  557728:	e3520002 	cmp	r2, #2	; 0x2
  55772c:	1afffff6 	bne	55770c <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x48>
  557730:	e3a01000 	mov	r1, #0	; 0x0
  557734:	ebfcafa8 	bl	4835dc <_ZNK6Script11peekCommandEi>
  557738:	e5943458 	ldr	r3, [r4, #1112]
  55773c:	e1a0a000 	mov	sl, r0
  557740:	e7930106 	ldr	r0, [r3, r6, lsl #2]
  557744:	ebfcafd3 	bl	483698 <_ZNK6Script12getMissionIDEv>
  557748:	e3700001 	cmn	r0, #1	; 0x1
  55774c:	0a000010 	beq	557794 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xd0>
  557750:	e5983014 	ldr	r3, [r8, #20]
  557754:	e1500003 	cmp	r0, r3
  557758:	0a00000d 	beq	557794 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xd0>
  55775c:	e35a0000 	cmp	sl, #0	; 0x0
  557760:	0a00000b 	beq	557794 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xd0>
  557764:	e59a3000 	ldr	r3, [sl]
  557768:	e1a0000a 	mov	r0, sl
  55776c:	e1a0e00f 	mov	lr, pc
  557770:	e593f020 	ldr	pc, [r3, #32]
  557774:	e35000cf 	cmp	r0, #207	; 0xcf
  557778:	0a00003c 	beq	557870 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x1ac>
  55777c:	e1a0000a 	mov	r0, sl
  557780:	e59a3000 	ldr	r3, [sl]
  557784:	e1a0e00f 	mov	lr, pc
  557788:	e593f020 	ldr	pc, [r3, #32]
  55778c:	e35000be 	cmp	r0, #190	; 0xbe
  557790:	0a000036 	beq	557870 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x1ac>
  557794:	e5943470 	ldr	r3, [r4, #1136]
  557798:	e2866001 	add	r6, r6, #1	; 0x1
  55779c:	e1530006 	cmp	r3, r6
  5577a0:	caffffdc 	bgt	557718 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x54>
  5577a4:	e5953000 	ldr	r3, [r5]
  5577a8:	e5950004 	ldr	r0, [r5, #4]
  5577ac:	e0630000 	rsb	r0, r3, r0
  5577b0:	e1a00140 	asr	r0, r0, #2
  5577b4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5577b8:	e3a01000 	mov	r1, #0	; 0x0
  5577bc:	ebfcaf86 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5577c0:	e5943458 	ldr	r3, [r4, #1112]
  5577c4:	e1a09000 	mov	r9, r0
  5577c8:	e7930106 	ldr	r0, [r3, r6, lsl #2]
  5577cc:	ebfcafb1 	bl	483698 <_ZNK6Script12getMissionIDEv>
  5577d0:	e3700001 	cmn	r0, #1	; 0x1
  5577d4:	e1a0a000 	mov	sl, r0
  5577d8:	0a000013 	beq	55782c <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x168>
  5577dc:	e5983014 	ldr	r3, [r8, #20]
  5577e0:	e1500003 	cmp	r0, r3
  5577e4:	0a00001b 	beq	557858 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x194>
  5577e8:	e3590000 	cmp	r9, #0	; 0x0
  5577ec:	0a00000e 	beq	55782c <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x168>
  5577f0:	e5993000 	ldr	r3, [r9]
  5577f4:	e1a00009 	mov	r0, r9
  5577f8:	e1a0e00f 	mov	lr, pc
  5577fc:	e593f020 	ldr	pc, [r3, #32]
  557800:	e35000cf 	cmp	r0, #207	; 0xcf
  557804:	0a000013 	beq	557858 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x194>
  557808:	e1a00009 	mov	r0, r9
  55780c:	e5993000 	ldr	r3, [r9]
  557810:	e1a0e00f 	mov	lr, pc
  557814:	e593f020 	ldr	pc, [r3, #32]
  557818:	e35000be 	cmp	r0, #190	; 0xbe
  55781c:	0a00000d 	beq	557858 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x194>
  557820:	e5983014 	ldr	r3, [r8, #20]
  557824:	e15a0003 	cmp	sl, r3
  557828:	0a00000a 	beq	557858 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x194>
  55782c:	e5943470 	ldr	r3, [r4, #1136]
  557830:	e2866001 	add	r6, r6, #1	; 0x1
  557834:	e1560003 	cmp	r6, r3
  557838:	aaffffd9 	bge	5577a4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xe0>
  55783c:	e5942458 	ldr	r2, [r4, #1112]
  557840:	e1a07106 	lsl	r7, r6, #2
  557844:	e7920106 	ldr	r0, [r2, r6, lsl #2]
  557848:	e590201c 	ldr	r2, [r0, #28]
  55784c:	e3520002 	cmp	r2, #2	; 0x2
  557850:	1afffff6 	bne	557830 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x16c>
  557854:	eaffffd7 	b	5577b8 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xf4>
  557858:	e5941458 	ldr	r1, [r4, #1112]
  55785c:	e1a00005 	mov	r0, r5
  557860:	e0811007 	add	r1, r1, r7
  557864:	eb000ec6 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  557868:	e5943470 	ldr	r3, [r4, #1136]
  55786c:	eaffffef 	b	557830 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x16c>
  557870:	e5941458 	ldr	r1, [r4, #1112]
  557874:	e1a00005 	mov	r0, r5
  557878:	e0811007 	add	r1, r1, r7
  55787c:	eb000ec0 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  557880:	e5943470 	ldr	r3, [r4, #1136]
  557884:	eaffffa0 	b	55770c <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x48>
