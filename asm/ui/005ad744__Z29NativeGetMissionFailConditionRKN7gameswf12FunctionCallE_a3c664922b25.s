/* _Z29NativeGetMissionFailConditionRKN7gameswf12FunctionCallE
 * NativeGetMissionFailCondition(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26836
 * Address: 0x005ad744  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26836
 * Status: analysis listing
 */

005ad744 <_Z29NativeGetMissionFailConditionRKN7gameswf12FunctionCallE>:
  5ad744:	e92d4070 	push	{r4, r5, r6, lr}
  5ad748:	e24dd018 	sub	sp, sp, #24	; 0x18
  5ad74c:	e1a05000 	mov	r5, r0
  5ad750:	ebfacdd1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ad754:	ebfad34d 	bl	462490 <_ZNK12StoryManager18getFailureStringIDEv>
  5ad758:	e3700001 	cmn	r0, #1	; 0x1
  5ad75c:	0a000019 	beq	5ad7c8 <_Z29NativeGetMissionFailConditionRKN7gameswf12FunctionCallE+0x84>
  5ad760:	e59f209c 	ldr	r2, [pc, #156]	; 5ad804 <_Z29NativeGetMissionFailConditionRKN7gameswf12FunctionCallE+0xc0>
  5ad764:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5ad768:	e3403001 	movt	r3, #1	; 0x1
  5ad76c:	e5955000 	ldr	r5, [r5]
  5ad770:	e79f2002 	ldr	r2, [pc, r2]
  5ad774:	e1a0400d 	mov	r4, sp
  5ad778:	e5922000 	ldr	r2, [r2]
  5ad77c:	e7926003 	ldr	r6, [r2, r3]
  5ad780:	ebfacdc5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ad784:	ebfad341 	bl	462490 <_ZNK12StoryManager18getFailureStringIDEv>
  5ad788:	e1a01000 	mov	r1, r0
  5ad78c:	e1a00006 	mov	r0, r6
  5ad790:	ebfddb6c 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ad794:	e3a03000 	mov	r3, #0	; 0x0
  5ad798:	e5cd3001 	strb	r3, [sp, #1]
  5ad79c:	e5cd3000 	strb	r3, [sp]
  5ad7a0:	e1a01000 	mov	r1, r0
  5ad7a4:	e1a0000d 	mov	r0, sp
  5ad7a8:	eb11aebf 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ad7ac:	e1a00005 	mov	r0, r5
  5ad7b0:	e1a0100d 	mov	r1, sp
  5ad7b4:	eb11ab68 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5ad7b8:	e1a0000d 	mov	r0, sp
  5ad7bc:	eb11ac41 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad7c0:	e28dd018 	add	sp, sp, #24	; 0x18
  5ad7c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ad7c8:	e59f1038 	ldr	r1, [pc, #56]	; 5ad808 <_Z29NativeGetMissionFailConditionRKN7gameswf12FunctionCallE+0xc4>
  5ad7cc:	e28d400c 	add	r4, sp, #12	; 0xc
  5ad7d0:	e5955000 	ldr	r5, [r5]
  5ad7d4:	e1a00004 	mov	r0, r4
  5ad7d8:	e08f1001 	add	r1, pc, r1
  5ad7dc:	e3a03000 	mov	r3, #0	; 0x0
  5ad7e0:	e5cd300d 	strb	r3, [sp, #13]
  5ad7e4:	e5cd300c 	strb	r3, [sp, #12]
  5ad7e8:	eb11aeaf 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ad7ec:	e1a00005 	mov	r0, r5
  5ad7f0:	e1a01004 	mov	r1, r4
  5ad7f4:	eb11ab58 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5ad7f8:	e1a00004 	mov	r0, r4
  5ad7fc:	eb11ac31 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad800:	eaffffee 	b	5ad7c0 <_Z29NativeGetMissionFailConditionRKN7gameswf12FunctionCallE+0x7c>
  5ad804:	008dc514 	.word	0x008dc514
  5ad808:	007c6d0c 	.word	0x007c6d0c
