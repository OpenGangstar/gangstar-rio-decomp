/* _ZN12StoryManagerD1Ev
 * StoryManager::~StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8291
 * Address: 0x00460cf0  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 8291
 * Status: analysis listing
 */

00460cf0 <_ZN12StoryManagerD1Ev>:
  460cf0:	e92d4070 	push	{r4, r5, r6, lr}
  460cf4:	e5903004 	ldr	r3, [r0, #4]
  460cf8:	e1a05000 	mov	r5, r0
  460cfc:	e3530000 	cmp	r3, #0	; 0x0
  460d00:	0a000003 	beq	460d14 <_ZN12StoryManagerD1Ev+0x24>
  460d04:	e1a00003 	mov	r0, r3
  460d08:	e5933000 	ldr	r3, [r3]
  460d0c:	e1a0e00f 	mov	lr, pc
  460d10:	e593f004 	ldr	pc, [r3, #4]
  460d14:	e5953008 	ldr	r3, [r5, #8]
  460d18:	e3530000 	cmp	r3, #0	; 0x0
  460d1c:	0a000003 	beq	460d30 <_ZN12StoryManagerD1Ev+0x40>
  460d20:	e1a00003 	mov	r0, r3
  460d24:	e5933000 	ldr	r3, [r3]
  460d28:	e1a0e00f 	mov	lr, pc
  460d2c:	e593f004 	ldr	pc, [r3, #4]
  460d30:	e2850060 	add	r0, r5, #96	; 0x60
  460d34:	eb00af1b 	bl	48c9a8 <_ZNSt6vectorIS_ISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EES2_IS6_EED1Ev>
  460d38:	e5954054 	ldr	r4, [r5, #84]
  460d3c:	e5956058 	ldr	r6, [r5, #88]
  460d40:	e1540006 	cmp	r4, r6
  460d44:	0a000008 	beq	460d6c <_ZN12StoryManagerD1Ev+0x7c>
  460d48:	e5943000 	ldr	r3, [r4]
  460d4c:	e3a01000 	mov	r1, #0	; 0x0
  460d50:	e284400c 	add	r4, r4, #12	; 0xc
  460d54:	e1530001 	cmp	r3, r1
  460d58:	e1a00003 	mov	r0, r3
  460d5c:	0a000000 	beq	460d64 <_ZN12StoryManagerD1Ev+0x74>
  460d60:	ebfcad86 	bl	38c380 <_Z10CustomFreePvi>
  460d64:	e1560004 	cmp	r6, r4
  460d68:	1afffff6 	bne	460d48 <_ZN12StoryManagerD1Ev+0x58>
  460d6c:	e5950054 	ldr	r0, [r5, #84]
  460d70:	e3500000 	cmp	r0, #0	; 0x0
  460d74:	0a000001 	beq	460d80 <_ZN12StoryManagerD1Ev+0x90>
  460d78:	e3a01000 	mov	r1, #0	; 0x0
  460d7c:	ebfcad7f 	bl	38c380 <_Z10CustomFreePvi>
  460d80:	e5954048 	ldr	r4, [r5, #72]
  460d84:	e595604c 	ldr	r6, [r5, #76]
  460d88:	e1540006 	cmp	r4, r6
  460d8c:	0a000008 	beq	460db4 <_ZN12StoryManagerD1Ev+0xc4>
  460d90:	e5943000 	ldr	r3, [r4]
  460d94:	e3a01000 	mov	r1, #0	; 0x0
  460d98:	e284400c 	add	r4, r4, #12	; 0xc
  460d9c:	e1530001 	cmp	r3, r1
  460da0:	e1a00003 	mov	r0, r3
  460da4:	0a000000 	beq	460dac <_ZN12StoryManagerD1Ev+0xbc>
  460da8:	ebfcad74 	bl	38c380 <_Z10CustomFreePvi>
  460dac:	e1560004 	cmp	r6, r4
  460db0:	1afffff6 	bne	460d90 <_ZN12StoryManagerD1Ev+0xa0>
  460db4:	e5950048 	ldr	r0, [r5, #72]
  460db8:	e3500000 	cmp	r0, #0	; 0x0
  460dbc:	0a000001 	beq	460dc8 <_ZN12StoryManagerD1Ev+0xd8>
  460dc0:	e3a01000 	mov	r1, #0	; 0x0
  460dc4:	ebfcad6d 	bl	38c380 <_Z10CustomFreePvi>
  460dc8:	e595403c 	ldr	r4, [r5, #60]
  460dcc:	e5956040 	ldr	r6, [r5, #64]
  460dd0:	e1540006 	cmp	r4, r6
  460dd4:	0a000008 	beq	460dfc <_ZN12StoryManagerD1Ev+0x10c>
  460dd8:	e5943000 	ldr	r3, [r4]
  460ddc:	e3a01000 	mov	r1, #0	; 0x0
  460de0:	e284400c 	add	r4, r4, #12	; 0xc
  460de4:	e1530001 	cmp	r3, r1
  460de8:	e1a00003 	mov	r0, r3
  460dec:	0a000000 	beq	460df4 <_ZN12StoryManagerD1Ev+0x104>
  460df0:	ebfcad62 	bl	38c380 <_Z10CustomFreePvi>
  460df4:	e1560004 	cmp	r6, r4
  460df8:	1afffff6 	bne	460dd8 <_ZN12StoryManagerD1Ev+0xe8>
  460dfc:	e595003c 	ldr	r0, [r5, #60]
  460e00:	e3500000 	cmp	r0, #0	; 0x0
  460e04:	0a000001 	beq	460e10 <_ZN12StoryManagerD1Ev+0x120>
  460e08:	e3a01000 	mov	r1, #0	; 0x0
  460e0c:	ebfcad5b 	bl	38c380 <_Z10CustomFreePvi>
  460e10:	e5954030 	ldr	r4, [r5, #48]
  460e14:	e5956034 	ldr	r6, [r5, #52]
  460e18:	e1540006 	cmp	r4, r6
  460e1c:	0a000008 	beq	460e44 <_ZN12StoryManagerD1Ev+0x154>
  460e20:	e5943000 	ldr	r3, [r4]
  460e24:	e3a01000 	mov	r1, #0	; 0x0
  460e28:	e284400c 	add	r4, r4, #12	; 0xc
  460e2c:	e1530001 	cmp	r3, r1
  460e30:	e1a00003 	mov	r0, r3
  460e34:	0a000000 	beq	460e3c <_ZN12StoryManagerD1Ev+0x14c>
  460e38:	ebfcad50 	bl	38c380 <_Z10CustomFreePvi>
  460e3c:	e1560004 	cmp	r6, r4
  460e40:	1afffff6 	bne	460e20 <_ZN12StoryManagerD1Ev+0x130>
  460e44:	e5950030 	ldr	r0, [r5, #48]
  460e48:	e3500000 	cmp	r0, #0	; 0x0
  460e4c:	0a000001 	beq	460e58 <_ZN12StoryManagerD1Ev+0x168>
  460e50:	e3a01000 	mov	r1, #0	; 0x0
  460e54:	ebfcad49 	bl	38c380 <_Z10CustomFreePvi>
  460e58:	e5950024 	ldr	r0, [r5, #36]
  460e5c:	e3500000 	cmp	r0, #0	; 0x0
  460e60:	0a000001 	beq	460e6c <_ZN12StoryManagerD1Ev+0x17c>
  460e64:	e3a01000 	mov	r1, #0	; 0x0
  460e68:	ebfcad44 	bl	38c380 <_Z10CustomFreePvi>
  460e6c:	e5950018 	ldr	r0, [r5, #24]
  460e70:	e3500000 	cmp	r0, #0	; 0x0
  460e74:	0a000001 	beq	460e80 <_ZN12StoryManagerD1Ev+0x190>
  460e78:	e3a01000 	mov	r1, #0	; 0x0
  460e7c:	ebfcad3f 	bl	38c380 <_Z10CustomFreePvi>
  460e80:	e595000c 	ldr	r0, [r5, #12]
  460e84:	e3500000 	cmp	r0, #0	; 0x0
  460e88:	0a000001 	beq	460e94 <_ZN12StoryManagerD1Ev+0x1a4>
  460e8c:	e3a01000 	mov	r1, #0	; 0x0
  460e90:	ebfcad3a 	bl	38c380 <_Z10CustomFreePvi>
  460e94:	e1a00005 	mov	r0, r5
  460e98:	e8bd8070 	pop	{r4, r5, r6, pc}
