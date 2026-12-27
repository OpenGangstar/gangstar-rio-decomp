/* _ZN12StoryManagerC1Ev
 * StoryManager::StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10122
 * Address: 0x00460a50  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 10122
 * Status: analysis listing
 */

00460a50 <_ZN12StoryManagerC1Ev>:
  460a50:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  460a54:	e59f60e4 	ldr	r6, [pc, #228]	; 460b40 <_ZN12StoryManagerC1Ev+0xf0>
  460a58:	e1a04000 	mov	r4, r0
  460a5c:	e3a05001 	mov	r5, #1	; 0x1
  460a60:	e08f6006 	add	r6, pc, r6
  460a64:	e3a0c000 	mov	ip, #0	; 0x0
  460a68:	e1a01006 	mov	r1, r6
  460a6c:	e580c00c 	str	ip, [r0, #12]
  460a70:	e580c010 	str	ip, [r0, #16]
  460a74:	e1a03005 	mov	r3, r5
  460a78:	e580c014 	str	ip, [r0, #20]
  460a7c:	e3a02046 	mov	r2, #70	; 0x46
  460a80:	e580c018 	str	ip, [r0, #24]
  460a84:	e580c01c 	str	ip, [r0, #28]
  460a88:	e3e00000 	mvn	r0, #0	; 0x0
  460a8c:	e584c020 	str	ip, [r4, #32]
  460a90:	e584c024 	str	ip, [r4, #36]
  460a94:	e584c028 	str	ip, [r4, #40]
  460a98:	e584c02c 	str	ip, [r4, #44]
  460a9c:	e584c030 	str	ip, [r4, #48]
  460aa0:	e584c034 	str	ip, [r4, #52]
  460aa4:	e584c038 	str	ip, [r4, #56]
  460aa8:	e584c03c 	str	ip, [r4, #60]
  460aac:	e584c040 	str	ip, [r4, #64]
  460ab0:	e584c044 	str	ip, [r4, #68]
  460ab4:	e584c048 	str	ip, [r4, #72]
  460ab8:	e584c04c 	str	ip, [r4, #76]
  460abc:	e584c050 	str	ip, [r4, #80]
  460ac0:	e584c054 	str	ip, [r4, #84]
  460ac4:	e584c058 	str	ip, [r4, #88]
  460ac8:	e584c05c 	str	ip, [r4, #92]
  460acc:	e584c060 	str	ip, [r4, #96]
  460ad0:	e584c064 	str	ip, [r4, #100]
  460ad4:	e584c068 	str	ip, [r4, #104]
  460ad8:	e584c07c 	str	ip, [r4, #124]
  460adc:	e584c080 	str	ip, [r4, #128]
  460ae0:	e584c084 	str	ip, [r4, #132]
  460ae4:	e584c088 	str	ip, [r4, #136]
  460ae8:	e5c4c08c 	strb	ip, [r4, #140]
  460aec:	e5c4c08d 	strb	ip, [r4, #141]
  460af0:	e584006c 	str	r0, [r4, #108]
  460af4:	e3a000e8 	mov	r0, #232	; 0xe8
  460af8:	e5845000 	str	r5, [r4]
  460afc:	e5c45070 	strb	r5, [r4, #112]
  460b00:	e5c4c08f 	strb	ip, [r4, #143]
  460b04:	e5c4508e 	strb	r5, [r4, #142]
  460b08:	ebfcade7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  460b0c:	e1a07000 	mov	r7, r0
  460b10:	eb05a8ad 	bl	5cadcc <_ZN7MissionC1Ev>
  460b14:	e1a03005 	mov	r3, r5
  460b18:	e1a01006 	mov	r1, r6
  460b1c:	e3a02047 	mov	r2, #71	; 0x47
  460b20:	e5847004 	str	r7, [r4, #4]
  460b24:	e3a00034 	mov	r0, #52	; 0x34
  460b28:	ebfcaddf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  460b2c:	e1a05000 	mov	r5, r0
  460b30:	eb007c35 	bl	47fc0c <_ZN4RaceC1Ev>
  460b34:	e5845008 	str	r5, [r4, #8]
  460b38:	e1a00004 	mov	r0, r4
  460b3c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  460b40:	008d6fec 	.word	0x008d6fec
