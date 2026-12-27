/* _ZN7Mission11startSilentEi
 * Mission::startSilent(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19706
 * Address: 0x005cb868  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 19706
 * Status: analysis listing
 */

005cb868 <_ZN7Mission11startSilentEi>:
  5cb868:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5cb86c:	e3510000 	cmp	r1, #0	; 0x0
  5cb870:	e59f4150 	ldr	r4, [pc, #336]	; 5cb9c8 <_ZN7Mission11startSilentEi+0x160>
  5cb874:	e1a05000 	mov	r5, r0
  5cb878:	e08f4004 	add	r4, pc, r4
  5cb87c:	ba000002 	blt	5cb88c <_ZN7Mission11startSilentEi+0x24>
  5cb880:	e5903078 	ldr	r3, [r0, #120]
  5cb884:	e1510003 	cmp	r1, r3
  5cb888:	ba000001 	blt	5cb894 <_ZN7Mission11startSilentEi+0x2c>
  5cb88c:	e3a00000 	mov	r0, #0	; 0x0
  5cb890:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5cb894:	e59f6130 	ldr	r6, [pc, #304]	; 5cb9cc <_ZN7Mission11startSilentEi+0x164>
  5cb898:	e3a03004 	mov	r3, #4	; 0x4
  5cb89c:	e580303c 	str	r3, [r0, #60]
  5cb8a0:	e7948006 	ldr	r8, [r4, r6]
  5cb8a4:	e5983000 	ldr	r3, [r8]
  5cb8a8:	e3130001 	tst	r3, #1	; 0x1
  5cb8ac:	0a00001f 	beq	5cb930 <_ZN7Mission11startSilentEi+0xc8>
  5cb8b0:	e59f7118 	ldr	r7, [pc, #280]	; 5cb9d0 <_ZN7Mission11startSilentEi+0x168>
  5cb8b4:	e7940007 	ldr	r0, [r4, r7]
  5cb8b8:	e5901014 	ldr	r1, [r0, #20]
  5cb8bc:	ebfe32f5 	bl	558498 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  5cb8c0:	e59f310c 	ldr	r3, [pc, #268]	; 5cb9d4 <_ZN7Mission11startSilentEi+0x16c>
  5cb8c4:	e7946003 	ldr	r6, [r4, r3]
  5cb8c8:	e5c50040 	strb	r0, [r5, #64]
  5cb8cc:	e5963000 	ldr	r3, [r6]
  5cb8d0:	e3130001 	tst	r3, #1	; 0x1
  5cb8d4:	0a000004 	beq	5cb8ec <_ZN7Mission11startSilentEi+0x84>
  5cb8d8:	e59f50f8 	ldr	r5, [pc, #248]	; 5cb9d8 <_ZN7Mission11startSilentEi+0x170>
  5cb8dc:	e7940005 	ldr	r0, [r4, r5]
  5cb8e0:	ebf95bf2 	bl	4228b0 <_ZN11CHudManager12hideMinisaveEv>
  5cb8e4:	e3a00001 	mov	r0, #1	; 0x1
  5cb8e8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5cb8ec:	e1a00006 	mov	r0, r6
  5cb8f0:	ebf69570 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cb8f4:	e3500000 	cmp	r0, #0	; 0x0
  5cb8f8:	0afffff6 	beq	5cb8d8 <_ZN7Mission11startSilentEi+0x70>
  5cb8fc:	e59f50d4 	ldr	r5, [pc, #212]	; 5cb9d8 <_ZN7Mission11startSilentEi+0x170>
  5cb900:	e7947005 	ldr	r7, [r4, r5]
  5cb904:	e1a00007 	mov	r0, r7
  5cb908:	ebf9527a 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cb90c:	e1a00006 	mov	r0, r6
  5cb910:	ebf69616 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cb914:	e59f30c0 	ldr	r3, [pc, #192]	; 5cb9dc <_ZN7Mission11startSilentEi+0x174>
  5cb918:	e1a00007 	mov	r0, r7
  5cb91c:	e7941003 	ldr	r1, [r4, r3]
  5cb920:	e59f30b8 	ldr	r3, [pc, #184]	; 5cb9e0 <_ZN7Mission11startSilentEi+0x178>
  5cb924:	e7942003 	ldr	r2, [r4, r3]
  5cb928:	ebf6943c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cb92c:	eaffffea 	b	5cb8dc <_ZN7Mission11startSilentEi+0x74>
  5cb930:	e1a00008 	mov	r0, r8
  5cb934:	ebf6955f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cb938:	e3500000 	cmp	r0, #0	; 0x0
  5cb93c:	1a000014 	bne	5cb994 <_ZN7Mission11startSilentEi+0x12c>
  5cb940:	e59f7088 	ldr	r7, [pc, #136]	; 5cb9d0 <_ZN7Mission11startSilentEi+0x168>
  5cb944:	e7946006 	ldr	r6, [r4, r6]
  5cb948:	e5963000 	ldr	r3, [r6]
  5cb94c:	e3130001 	tst	r3, #1	; 0x1
  5cb950:	1affffd7 	bne	5cb8b4 <_ZN7Mission11startSilentEi+0x4c>
  5cb954:	e1a00006 	mov	r0, r6
  5cb958:	ebf69556 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cb95c:	e3500000 	cmp	r0, #0	; 0x0
  5cb960:	0affffd3 	beq	5cb8b4 <_ZN7Mission11startSilentEi+0x4c>
  5cb964:	e7948007 	ldr	r8, [r4, r7]
  5cb968:	e1a00008 	mov	r0, r8
  5cb96c:	ebfe161b 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5cb970:	e1a00006 	mov	r0, r6
  5cb974:	ebf695fd 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cb978:	e59f3064 	ldr	r3, [pc, #100]	; 5cb9e4 <_ZN7Mission11startSilentEi+0x17c>
  5cb97c:	e1a00008 	mov	r0, r8
  5cb980:	e7941003 	ldr	r1, [r4, r3]
  5cb984:	e59f3054 	ldr	r3, [pc, #84]	; 5cb9e0 <_ZN7Mission11startSilentEi+0x178>
  5cb988:	e7942003 	ldr	r2, [r4, r3]
  5cb98c:	ebf69423 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cb990:	eaffffc7 	b	5cb8b4 <_ZN7Mission11startSilentEi+0x4c>
  5cb994:	e59f7034 	ldr	r7, [pc, #52]	; 5cb9d0 <_ZN7Mission11startSilentEi+0x168>
  5cb998:	e794a007 	ldr	sl, [r4, r7]
  5cb99c:	e1a0000a 	mov	r0, sl
  5cb9a0:	ebfe160e 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5cb9a4:	e1a00008 	mov	r0, r8
  5cb9a8:	ebf695f0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cb9ac:	e59f3030 	ldr	r3, [pc, #48]	; 5cb9e4 <_ZN7Mission11startSilentEi+0x17c>
  5cb9b0:	e1a0000a 	mov	r0, sl
  5cb9b4:	e7941003 	ldr	r1, [r4, r3]
  5cb9b8:	e59f3020 	ldr	r3, [pc, #32]	; 5cb9e0 <_ZN7Mission11startSilentEi+0x178>
  5cb9bc:	e7942003 	ldr	r2, [r4, r3]
  5cb9c0:	ebf69416 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cb9c4:	eaffffde 	b	5cb944 <_ZN7Mission11startSilentEi+0xdc>
  5cb9c8:	008b9c2c 	.word	0x008b9c2c
  5cb9cc:	00001684 	.word	0x00001684
  5cb9d0:	00000e9c 	.word	0x00000e9c
  5cb9d4:	00002200 	.word	0x00002200
  5cb9d8:	00002558 	.word	0x00002558
  5cb9dc:	00002714 	.word	0x00002714
  5cb9e0:	00001838 	.word	0x00001838
  5cb9e4:	00004830 	.word	0x00004830
