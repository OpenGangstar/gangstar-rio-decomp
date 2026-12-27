/* _ZN12StoryManagerC2Ev
 * StoryManager::StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4290
 * Address: 0x0046095c  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 4290
 * Status: analysis listing
 */

0046095c <_ZN12StoryManagerC2Ev>:
  46095c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  460960:	e59f60e4 	ldr	r6, [pc, #228]	; 460a4c <_ZN12StoryManagerC2Ev+0xf0>
  460964:	e1a04000 	mov	r4, r0
  460968:	e3a05001 	mov	r5, #1	; 0x1
  46096c:	e08f6006 	add	r6, pc, r6
  460970:	e3a0c000 	mov	ip, #0	; 0x0
  460974:	e1a01006 	mov	r1, r6
  460978:	e580c00c 	str	ip, [r0, #12]
  46097c:	e580c010 	str	ip, [r0, #16]
  460980:	e1a03005 	mov	r3, r5
  460984:	e580c014 	str	ip, [r0, #20]
  460988:	e3a02046 	mov	r2, #70	; 0x46
  46098c:	e580c018 	str	ip, [r0, #24]
  460990:	e580c01c 	str	ip, [r0, #28]
  460994:	e3e00000 	mvn	r0, #0	; 0x0
  460998:	e584c020 	str	ip, [r4, #32]
  46099c:	e584c024 	str	ip, [r4, #36]
  4609a0:	e584c028 	str	ip, [r4, #40]
  4609a4:	e584c02c 	str	ip, [r4, #44]
  4609a8:	e584c030 	str	ip, [r4, #48]
  4609ac:	e584c034 	str	ip, [r4, #52]
  4609b0:	e584c038 	str	ip, [r4, #56]
  4609b4:	e584c03c 	str	ip, [r4, #60]
  4609b8:	e584c040 	str	ip, [r4, #64]
  4609bc:	e584c044 	str	ip, [r4, #68]
  4609c0:	e584c048 	str	ip, [r4, #72]
  4609c4:	e584c04c 	str	ip, [r4, #76]
  4609c8:	e584c050 	str	ip, [r4, #80]
  4609cc:	e584c054 	str	ip, [r4, #84]
  4609d0:	e584c058 	str	ip, [r4, #88]
  4609d4:	e584c05c 	str	ip, [r4, #92]
  4609d8:	e584c060 	str	ip, [r4, #96]
  4609dc:	e584c064 	str	ip, [r4, #100]
  4609e0:	e584c068 	str	ip, [r4, #104]
  4609e4:	e584c07c 	str	ip, [r4, #124]
  4609e8:	e584c080 	str	ip, [r4, #128]
  4609ec:	e584c084 	str	ip, [r4, #132]
  4609f0:	e584c088 	str	ip, [r4, #136]
  4609f4:	e5c4c08c 	strb	ip, [r4, #140]
  4609f8:	e5c4c08d 	strb	ip, [r4, #141]
  4609fc:	e584006c 	str	r0, [r4, #108]
  460a00:	e3a000e8 	mov	r0, #232	; 0xe8
  460a04:	e5845000 	str	r5, [r4]
  460a08:	e5c45070 	strb	r5, [r4, #112]
  460a0c:	e5c4c08f 	strb	ip, [r4, #143]
  460a10:	e5c4508e 	strb	r5, [r4, #142]
  460a14:	ebfcae24 	bl	38c2ac <_Z11CustomAllocjPKcii>
  460a18:	e1a07000 	mov	r7, r0
  460a1c:	eb05a8ea 	bl	5cadcc <_ZN7MissionC1Ev>
  460a20:	e1a03005 	mov	r3, r5
  460a24:	e1a01006 	mov	r1, r6
  460a28:	e3a02047 	mov	r2, #71	; 0x47
  460a2c:	e5847004 	str	r7, [r4, #4]
  460a30:	e3a00034 	mov	r0, #52	; 0x34
  460a34:	ebfcae1c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  460a38:	e1a05000 	mov	r5, r0
  460a3c:	eb007c72 	bl	47fc0c <_ZN4RaceC1Ev>
  460a40:	e5845008 	str	r5, [r4, #8]
  460a44:	e1a00004 	mov	r0, r4
  460a48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  460a4c:	008d70e0 	.word	0x008d70e0
