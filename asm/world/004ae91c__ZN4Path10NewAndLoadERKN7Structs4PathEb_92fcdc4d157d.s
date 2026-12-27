/* _ZN4Path10NewAndLoadERKN7Structs4PathEb
 * Path::NewAndLoad(Structs::Path const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12409
 * Address: 0x004ae91c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12409
 * Status: analysis listing
 */

004ae91c <_ZN4Path10NewAndLoadERKN7Structs4PathEb>:
  4ae91c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ae920:	e1a07000 	mov	r7, r0
  4ae924:	e1a00001 	mov	r0, r1
  4ae928:	e59f4090 	ldr	r4, [pc, #144]	; 4ae9c0 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0xa4>
  4ae92c:	ebffffaf 	bl	4ae7f0 <_ZN4Path3NewEb>
  4ae930:	e59f308c 	ldr	r3, [pc, #140]	; 4ae9c4 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0xa8>
  4ae934:	e08f4004 	add	r4, pc, r4
  4ae938:	e7948003 	ldr	r8, [r4, r3]
  4ae93c:	e598a000 	ldr	sl, [r8]
  4ae940:	e21aa001 	ands	sl, sl, #1	; 0x1
  4ae944:	e1a05000 	mov	r5, r0
  4ae948:	0a00000a 	beq	4ae978 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0x5c>
  4ae94c:	e59f6074 	ldr	r6, [pc, #116]	; 4ae9c8 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0xac>
  4ae950:	e7942006 	ldr	r2, [r4, r6]
  4ae954:	e1a01007 	mov	r1, r7
  4ae958:	e1a00005 	mov	r0, r5
  4ae95c:	eb00005f 	bl	4aeae0 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE>
  4ae960:	e1a00005 	mov	r0, r5
  4ae964:	e5953000 	ldr	r3, [r5]
  4ae968:	e1a0e00f 	mov	lr, pc
  4ae96c:	e593f03c 	ldr	pc, [r3, #60]
  4ae970:	e1a00005 	mov	r0, r5
  4ae974:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ae978:	e1a00008 	mov	r0, r8
  4ae97c:	ebfb094d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4ae980:	e3500000 	cmp	r0, #0	; 0x0
  4ae984:	0afffff0 	beq	4ae94c <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0x30>
  4ae988:	e59f6038 	ldr	r6, [pc, #56]	; 4ae9c8 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0xac>
  4ae98c:	e1a0100a 	mov	r1, sl
  4ae990:	e794a006 	ldr	sl, [r4, r6]
  4ae994:	e1a0000a 	mov	r0, sl
  4ae998:	ebfef795 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4ae99c:	e1a00008 	mov	r0, r8
  4ae9a0:	ebfb09f2 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4ae9a4:	e59f3020 	ldr	r3, [pc, #32]	; 4ae9cc <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0xb0>
  4ae9a8:	e1a0000a 	mov	r0, sl
  4ae9ac:	e7941003 	ldr	r1, [r4, r3]
  4ae9b0:	e59f3018 	ldr	r3, [pc, #24]	; 4ae9d0 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0xb4>
  4ae9b4:	e7942003 	ldr	r2, [r4, r3]
  4ae9b8:	ebfb0818 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4ae9bc:	eaffffe3 	b	4ae950 <_ZN4Path10NewAndLoadERKN7Structs4PathEb+0x34>
  4ae9c0:	009d6b70 	.word	0x009d6b70
  4ae9c4:	00000f54 	.word	0x00000f54
  4ae9c8:	00004470 	.word	0x00004470
  4ae9cc:	000045e4 	.word	0x000045e4
  4ae9d0:	00001838 	.word	0x00001838
