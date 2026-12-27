/* _ZN21CStreamTextureManager3GetEv
 * CStreamTextureManager::Get()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9007
 * Address: 0x00478934  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 9007
 * Status: analysis listing
 */

00478934 <_ZN21CStreamTextureManager3GetEv>:
  478934:	e92d4070 	push	{r4, r5, r6, lr}
  478938:	e59f405c 	ldr	r4, [pc, #92]	; 47899c <_ZN21CStreamTextureManager3GetEv+0x68>
  47893c:	e08f4004 	add	r4, pc, r4
  478940:	e5943000 	ldr	r3, [r4]
  478944:	e3130001 	tst	r3, #1	; 0x1
  478948:	0a000002 	beq	478958 <_ZN21CStreamTextureManager3GetEv+0x24>
  47894c:	e59f004c 	ldr	r0, [pc, #76]	; 4789a0 <_ZN21CStreamTextureManager3GetEv+0x6c>
  478950:	e08f0000 	add	r0, pc, r0
  478954:	e8bd8070 	pop	{r4, r5, r6, pc}
  478958:	e1a00004 	mov	r0, r4
  47895c:	ebfbe155 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  478960:	e3500000 	cmp	r0, #0	; 0x0
  478964:	0afffff8 	beq	47894c <_ZN21CStreamTextureManager3GetEv+0x18>
  478968:	e59f5034 	ldr	r5, [pc, #52]	; 4789a4 <_ZN21CStreamTextureManager3GetEv+0x70>
  47896c:	e08f5005 	add	r5, pc, r5
  478970:	e1a00005 	mov	r0, r5
  478974:	eb0000fc 	bl	478d6c <_ZN21CStreamTextureManagerC1Ev>
  478978:	e1a00004 	mov	r0, r4
  47897c:	ebfbe1fb 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  478980:	e59f3020 	ldr	r3, [pc, #32]	; 4789a8 <_ZN21CStreamTextureManager3GetEv+0x74>
  478984:	e1a00005 	mov	r0, r5
  478988:	e79f1003 	ldr	r1, [pc, r3]
  47898c:	e59f3018 	ldr	r3, [pc, #24]	; 4789ac <_ZN21CStreamTextureManager3GetEv+0x78>
  478990:	e79f2003 	ldr	r2, [pc, r3]
  478994:	ebfbe021 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  478998:	eaffffeb 	b	47894c <_ZN21CStreamTextureManager3GetEv+0x18>
  47899c:	00ba7090 	.word	0x00ba7090
  4789a0:	00ba70a0 	.word	0x00ba70a0
  4789a4:	00ba7084 	.word	0x00ba7084
  4789a8:	00a0d80c 	.word	0x00a0d80c
  4789ac:	00a0e34c 	.word	0x00a0e34c
