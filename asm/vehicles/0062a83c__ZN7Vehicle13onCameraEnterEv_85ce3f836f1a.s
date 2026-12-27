/* _ZN7Vehicle13onCameraEnterEv
 * Vehicle::onCameraEnter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23162
 * Address: 0x0062a83c  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 23162
 * Status: analysis listing
 */

0062a83c <_ZN7Vehicle13onCameraEnterEv>:
  62a83c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  62a840:	e59f4188 	ldr	r4, [pc, #392]	; 62a9d0 <_ZN7Vehicle13onCameraEnterEv+0x194>
  62a844:	e59f3188 	ldr	r3, [pc, #392]	; 62a9d4 <_ZN7Vehicle13onCameraEnterEv+0x198>
  62a848:	e1a05000 	mov	r5, r0
  62a84c:	e08f4004 	add	r4, pc, r4
  62a850:	e7943003 	ldr	r3, [r4, r3]
  62a854:	e5d33000 	ldrb	r3, [r3]
  62a858:	e3530000 	cmp	r3, #0	; 0x0
  62a85c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  62a860:	e5903518 	ldr	r3, [r0, #1304]
  62a864:	e3130401 	tst	r3, #16777216	; 0x1000000
  62a868:	0a00001b 	beq	62a8dc <_ZN7Vehicle13onCameraEnterEv+0xa0>
  62a86c:	e59f6164 	ldr	r6, [pc, #356]	; 62a9d8 <_ZN7Vehicle13onCameraEnterEv+0x19c>
  62a870:	ebf5992e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  62a874:	e59513a4 	ldr	r1, [r5, #932]
  62a878:	ebfc634f 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  62a87c:	e7947006 	ldr	r7, [r4, r6]
  62a880:	e5973000 	ldr	r3, [r7]
  62a884:	e3130001 	tst	r3, #1	; 0x1
  62a888:	0a00001e 	beq	62a908 <_ZN7Vehicle13onCameraEnterEv+0xcc>
  62a88c:	e59f5148 	ldr	r5, [pc, #328]	; 62a9dc <_ZN7Vehicle13onCameraEnterEv+0x1a0>
  62a890:	e7940005 	ldr	r0, [r4, r5]
  62a894:	ebf7e14f 	bl	422dd8 <_ZN11CHudManager4hideEv>
  62a898:	e59f3140 	ldr	r3, [pc, #320]	; 62a9e0 <_ZN7Vehicle13onCameraEnterEv+0x1a4>
  62a89c:	e7948003 	ldr	r8, [r4, r3]
  62a8a0:	e5983000 	ldr	r3, [r8]
  62a8a4:	e3130001 	tst	r3, #1	; 0x1
  62a8a8:	0a000027 	beq	62a94c <_ZN7Vehicle13onCameraEnterEv+0x110>
  62a8ac:	e59f7130 	ldr	r7, [pc, #304]	; 62a9e4 <_ZN7Vehicle13onCameraEnterEv+0x1a8>
  62a8b0:	e7940007 	ldr	r0, [r4, r7]
  62a8b4:	ebfcb014 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  62a8b8:	e3500000 	cmp	r0, #0	; 0x0
  62a8bc:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  62a8c0:	e7946006 	ldr	r6, [r4, r6]
  62a8c4:	e5963000 	ldr	r3, [r6]
  62a8c8:	e3130001 	tst	r3, #1	; 0x1
  62a8cc:	0a00002f 	beq	62a990 <_ZN7Vehicle13onCameraEnterEv+0x154>
  62a8d0:	e7940005 	ldr	r0, [r4, r5]
  62a8d4:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  62a8d8:	eaf7e039 	b	4229c4 <_ZN11CHudManager4showEv>
  62a8dc:	e59f60f4 	ldr	r6, [pc, #244]	; 62a9d8 <_ZN7Vehicle13onCameraEnterEv+0x19c>
  62a8e0:	ebf59912 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  62a8e4:	e59514f0 	ldr	r1, [r5, #1264]
  62a8e8:	ebfc6333 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  62a8ec:	e5953518 	ldr	r3, [r5, #1304]
  62a8f0:	e7947006 	ldr	r7, [r4, r6]
  62a8f4:	e3833401 	orr	r3, r3, #16777216	; 0x1000000
  62a8f8:	e5853518 	str	r3, [r5, #1304]
  62a8fc:	e5973000 	ldr	r3, [r7]
  62a900:	e3130001 	tst	r3, #1	; 0x1
  62a904:	1affffe0 	bne	62a88c <_ZN7Vehicle13onCameraEnterEv+0x50>
  62a908:	e1a00007 	mov	r0, r7
  62a90c:	ebf51969 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62a910:	e3500000 	cmp	r0, #0	; 0x0
  62a914:	0affffdc 	beq	62a88c <_ZN7Vehicle13onCameraEnterEv+0x50>
  62a918:	e59f50bc 	ldr	r5, [pc, #188]	; 62a9dc <_ZN7Vehicle13onCameraEnterEv+0x1a0>
  62a91c:	e7948005 	ldr	r8, [r4, r5]
  62a920:	e1a00008 	mov	r0, r8
  62a924:	ebf7d673 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62a928:	e1a00007 	mov	r0, r7
  62a92c:	ebf51a0f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62a930:	e59f30b0 	ldr	r3, [pc, #176]	; 62a9e8 <_ZN7Vehicle13onCameraEnterEv+0x1ac>
  62a934:	e1a00008 	mov	r0, r8
  62a938:	e7941003 	ldr	r1, [r4, r3]
  62a93c:	e59f30a8 	ldr	r3, [pc, #168]	; 62a9ec <_ZN7Vehicle13onCameraEnterEv+0x1b0>
  62a940:	e7942003 	ldr	r2, [r4, r3]
  62a944:	ebf51835 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62a948:	eaffffd0 	b	62a890 <_ZN7Vehicle13onCameraEnterEv+0x54>
  62a94c:	e1a00008 	mov	r0, r8
  62a950:	ebf51958 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62a954:	e3500000 	cmp	r0, #0	; 0x0
  62a958:	0affffd3 	beq	62a8ac <_ZN7Vehicle13onCameraEnterEv+0x70>
  62a95c:	e59f7080 	ldr	r7, [pc, #128]	; 62a9e4 <_ZN7Vehicle13onCameraEnterEv+0x1a8>
  62a960:	e794a007 	ldr	sl, [r4, r7]
  62a964:	e1a0000a 	mov	r0, sl
  62a968:	ebfc9a1c 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  62a96c:	e1a00008 	mov	r0, r8
  62a970:	ebf519fe 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62a974:	e59f3074 	ldr	r3, [pc, #116]	; 62a9f0 <_ZN7Vehicle13onCameraEnterEv+0x1b4>
  62a978:	e1a0000a 	mov	r0, sl
  62a97c:	e7941003 	ldr	r1, [r4, r3]
  62a980:	e59f3064 	ldr	r3, [pc, #100]	; 62a9ec <_ZN7Vehicle13onCameraEnterEv+0x1b0>
  62a984:	e7942003 	ldr	r2, [r4, r3]
  62a988:	ebf51824 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62a98c:	eaffffc7 	b	62a8b0 <_ZN7Vehicle13onCameraEnterEv+0x74>
  62a990:	e1a00006 	mov	r0, r6
  62a994:	ebf51947 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62a998:	e3500000 	cmp	r0, #0	; 0x0
  62a99c:	0affffcb 	beq	62a8d0 <_ZN7Vehicle13onCameraEnterEv+0x94>
  62a9a0:	e7947005 	ldr	r7, [r4, r5]
  62a9a4:	e1a00007 	mov	r0, r7
  62a9a8:	ebf7d652 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62a9ac:	e1a00006 	mov	r0, r6
  62a9b0:	ebf519ee 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62a9b4:	e59f302c 	ldr	r3, [pc, #44]	; 62a9e8 <_ZN7Vehicle13onCameraEnterEv+0x1ac>
  62a9b8:	e1a00007 	mov	r0, r7
  62a9bc:	e7941003 	ldr	r1, [r4, r3]
  62a9c0:	e59f3024 	ldr	r3, [pc, #36]	; 62a9ec <_ZN7Vehicle13onCameraEnterEv+0x1b0>
  62a9c4:	e7942003 	ldr	r2, [r4, r3]
  62a9c8:	ebf51814 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62a9cc:	eaffffbf 	b	62a8d0 <_ZN7Vehicle13onCameraEnterEv+0x94>
  62a9d0:	0085ac58 	.word	0x0085ac58
  62a9d4:	000005b8 	.word	0x000005b8
  62a9d8:	00002200 	.word	0x00002200
  62a9dc:	00002558 	.word	0x00002558
  62a9e0:	00001684 	.word	0x00001684
  62a9e4:	00000e9c 	.word	0x00000e9c
  62a9e8:	00002714 	.word	0x00002714
  62a9ec:	00001838 	.word	0x00001838
  62a9f0:	00004830 	.word	0x00004830
