/* _ZN12StoryManagerD2Ev
 * StoryManager::~StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28601
 * Address: 0x00460b44  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 28601
 * Status: analysis listing
 */

00460b44 <_ZN12StoryManagerD2Ev>:
  460b44:	e92d4070 	push	{r4, r5, r6, lr}
  460b48:	e5903004 	ldr	r3, [r0, #4]
  460b4c:	e1a05000 	mov	r5, r0
  460b50:	e3530000 	cmp	r3, #0	; 0x0
  460b54:	0a000003 	beq	460b68 <_ZN12StoryManagerD2Ev+0x24>
  460b58:	e1a00003 	mov	r0, r3
  460b5c:	e5933000 	ldr	r3, [r3]
  460b60:	e1a0e00f 	mov	lr, pc
  460b64:	e593f004 	ldr	pc, [r3, #4]
  460b68:	e5953008 	ldr	r3, [r5, #8]
  460b6c:	e3530000 	cmp	r3, #0	; 0x0
  460b70:	0a000003 	beq	460b84 <_ZN12StoryManagerD2Ev+0x40>
  460b74:	e1a00003 	mov	r0, r3
  460b78:	e5933000 	ldr	r3, [r3]
  460b7c:	e1a0e00f 	mov	lr, pc
  460b80:	e593f004 	ldr	pc, [r3, #4]
  460b84:	e2850060 	add	r0, r5, #96	; 0x60
  460b88:	eb00af86 	bl	48c9a8 <_ZNSt6vectorIS_ISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EES2_IS6_EED1Ev>
  460b8c:	e5954054 	ldr	r4, [r5, #84]
  460b90:	e5956058 	ldr	r6, [r5, #88]
  460b94:	e1540006 	cmp	r4, r6
  460b98:	0a000008 	beq	460bc0 <_ZN12StoryManagerD2Ev+0x7c>
  460b9c:	e5943000 	ldr	r3, [r4]
  460ba0:	e3a01000 	mov	r1, #0	; 0x0
  460ba4:	e284400c 	add	r4, r4, #12	; 0xc
  460ba8:	e1530001 	cmp	r3, r1
  460bac:	e1a00003 	mov	r0, r3
  460bb0:	0a000000 	beq	460bb8 <_ZN12StoryManagerD2Ev+0x74>
  460bb4:	ebfcadf1 	bl	38c380 <_Z10CustomFreePvi>
  460bb8:	e1560004 	cmp	r6, r4
  460bbc:	1afffff6 	bne	460b9c <_ZN12StoryManagerD2Ev+0x58>
  460bc0:	e5950054 	ldr	r0, [r5, #84]
  460bc4:	e3500000 	cmp	r0, #0	; 0x0
  460bc8:	0a000001 	beq	460bd4 <_ZN12StoryManagerD2Ev+0x90>
  460bcc:	e3a01000 	mov	r1, #0	; 0x0
  460bd0:	ebfcadea 	bl	38c380 <_Z10CustomFreePvi>
  460bd4:	e5954048 	ldr	r4, [r5, #72]
  460bd8:	e595604c 	ldr	r6, [r5, #76]
  460bdc:	e1540006 	cmp	r4, r6
  460be0:	0a000008 	beq	460c08 <_ZN12StoryManagerD2Ev+0xc4>
  460be4:	e5943000 	ldr	r3, [r4]
  460be8:	e3a01000 	mov	r1, #0	; 0x0
  460bec:	e284400c 	add	r4, r4, #12	; 0xc
  460bf0:	e1530001 	cmp	r3, r1
  460bf4:	e1a00003 	mov	r0, r3
  460bf8:	0a000000 	beq	460c00 <_ZN12StoryManagerD2Ev+0xbc>
  460bfc:	ebfcaddf 	bl	38c380 <_Z10CustomFreePvi>
  460c00:	e1560004 	cmp	r6, r4
  460c04:	1afffff6 	bne	460be4 <_ZN12StoryManagerD2Ev+0xa0>
  460c08:	e5950048 	ldr	r0, [r5, #72]
  460c0c:	e3500000 	cmp	r0, #0	; 0x0
  460c10:	0a000001 	beq	460c1c <_ZN12StoryManagerD2Ev+0xd8>
  460c14:	e3a01000 	mov	r1, #0	; 0x0
  460c18:	ebfcadd8 	bl	38c380 <_Z10CustomFreePvi>
  460c1c:	e595403c 	ldr	r4, [r5, #60]
  460c20:	e5956040 	ldr	r6, [r5, #64]
  460c24:	e1540006 	cmp	r4, r6
  460c28:	0a000008 	beq	460c50 <_ZN12StoryManagerD2Ev+0x10c>
  460c2c:	e5943000 	ldr	r3, [r4]
  460c30:	e3a01000 	mov	r1, #0	; 0x0
  460c34:	e284400c 	add	r4, r4, #12	; 0xc
  460c38:	e1530001 	cmp	r3, r1
  460c3c:	e1a00003 	mov	r0, r3
  460c40:	0a000000 	beq	460c48 <_ZN12StoryManagerD2Ev+0x104>
  460c44:	ebfcadcd 	bl	38c380 <_Z10CustomFreePvi>
  460c48:	e1560004 	cmp	r6, r4
  460c4c:	1afffff6 	bne	460c2c <_ZN12StoryManagerD2Ev+0xe8>
  460c50:	e595003c 	ldr	r0, [r5, #60]
  460c54:	e3500000 	cmp	r0, #0	; 0x0
  460c58:	0a000001 	beq	460c64 <_ZN12StoryManagerD2Ev+0x120>
  460c5c:	e3a01000 	mov	r1, #0	; 0x0
  460c60:	ebfcadc6 	bl	38c380 <_Z10CustomFreePvi>
  460c64:	e5954030 	ldr	r4, [r5, #48]
  460c68:	e5956034 	ldr	r6, [r5, #52]
  460c6c:	e1540006 	cmp	r4, r6
  460c70:	0a000008 	beq	460c98 <_ZN12StoryManagerD2Ev+0x154>
  460c74:	e5943000 	ldr	r3, [r4]
  460c78:	e3a01000 	mov	r1, #0	; 0x0
  460c7c:	e284400c 	add	r4, r4, #12	; 0xc
  460c80:	e1530001 	cmp	r3, r1
  460c84:	e1a00003 	mov	r0, r3
  460c88:	0a000000 	beq	460c90 <_ZN12StoryManagerD2Ev+0x14c>
  460c8c:	ebfcadbb 	bl	38c380 <_Z10CustomFreePvi>
  460c90:	e1560004 	cmp	r6, r4
  460c94:	1afffff6 	bne	460c74 <_ZN12StoryManagerD2Ev+0x130>
  460c98:	e5950030 	ldr	r0, [r5, #48]
  460c9c:	e3500000 	cmp	r0, #0	; 0x0
  460ca0:	0a000001 	beq	460cac <_ZN12StoryManagerD2Ev+0x168>
  460ca4:	e3a01000 	mov	r1, #0	; 0x0
  460ca8:	ebfcadb4 	bl	38c380 <_Z10CustomFreePvi>
  460cac:	e5950024 	ldr	r0, [r5, #36]
  460cb0:	e3500000 	cmp	r0, #0	; 0x0
  460cb4:	0a000001 	beq	460cc0 <_ZN12StoryManagerD2Ev+0x17c>
  460cb8:	e3a01000 	mov	r1, #0	; 0x0
  460cbc:	ebfcadaf 	bl	38c380 <_Z10CustomFreePvi>
  460cc0:	e5950018 	ldr	r0, [r5, #24]
  460cc4:	e3500000 	cmp	r0, #0	; 0x0
  460cc8:	0a000001 	beq	460cd4 <_ZN12StoryManagerD2Ev+0x190>
  460ccc:	e3a01000 	mov	r1, #0	; 0x0
  460cd0:	ebfcadaa 	bl	38c380 <_Z10CustomFreePvi>
  460cd4:	e595000c 	ldr	r0, [r5, #12]
  460cd8:	e3500000 	cmp	r0, #0	; 0x0
  460cdc:	0a000001 	beq	460ce8 <_ZN12StoryManagerD2Ev+0x1a4>
  460ce0:	e3a01000 	mov	r1, #0	; 0x0
  460ce4:	ebfcada5 	bl	38c380 <_Z10CustomFreePvi>
  460ce8:	e1a00005 	mov	r0, r5
  460cec:	e8bd8070 	pop	{r4, r5, r6, pc}
