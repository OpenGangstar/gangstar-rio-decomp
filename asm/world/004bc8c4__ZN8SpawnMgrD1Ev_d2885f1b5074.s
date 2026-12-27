/* _ZN8SpawnMgrD1Ev
 * SpawnMgr::~SpawnMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25877
 * Address: 0x004bc8c4  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25877
 * Status: analysis listing
 */

004bc8c4 <_ZN8SpawnMgrD1Ev>:
  4bc8c4:	e30e30f4 	movw	r3, #57588	; 0xe0f4
  4bc8c8:	e92d4070 	push	{r4, r5, r6, lr}
  4bc8cc:	e1a05000 	mov	r5, r0
  4bc8d0:	e7900003 	ldr	r0, [r0, r3]
  4bc8d4:	e3500000 	cmp	r0, #0	; 0x0
  4bc8d8:	0a000001 	beq	4bc8e4 <_ZN8SpawnMgrD1Ev+0x20>
  4bc8dc:	e3a01000 	mov	r1, #0	; 0x0
  4bc8e0:	ebfb3ea6 	bl	38c380 <_Z10CustomFreePvi>
  4bc8e4:	e30e30e8 	movw	r3, #57576	; 0xe0e8
  4bc8e8:	e7950003 	ldr	r0, [r5, r3]
  4bc8ec:	e3500000 	cmp	r0, #0	; 0x0
  4bc8f0:	0a000001 	beq	4bc8fc <_ZN8SpawnMgrD1Ev+0x38>
  4bc8f4:	e3a01000 	mov	r1, #0	; 0x0
  4bc8f8:	ebfb3ea0 	bl	38c380 <_Z10CustomFreePvi>
  4bc8fc:	e30e30dc 	movw	r3, #57564	; 0xe0dc
  4bc900:	e7950003 	ldr	r0, [r5, r3]
  4bc904:	e3500000 	cmp	r0, #0	; 0x0
  4bc908:	0a000001 	beq	4bc914 <_ZN8SpawnMgrD1Ev+0x50>
  4bc90c:	e3a01000 	mov	r1, #0	; 0x0
  4bc910:	ebfb3e9a 	bl	38c380 <_Z10CustomFreePvi>
  4bc914:	e30e30d0 	movw	r3, #57552	; 0xe0d0
  4bc918:	e7950003 	ldr	r0, [r5, r3]
  4bc91c:	e3500000 	cmp	r0, #0	; 0x0
  4bc920:	0a000001 	beq	4bc92c <_ZN8SpawnMgrD1Ev+0x68>
  4bc924:	e3a01000 	mov	r1, #0	; 0x0
  4bc928:	ebfb3e94 	bl	38c380 <_Z10CustomFreePvi>
  4bc92c:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4bc930:	e7950003 	ldr	r0, [r5, r3]
  4bc934:	e3500000 	cmp	r0, #0	; 0x0
  4bc938:	0a000001 	beq	4bc944 <_ZN8SpawnMgrD1Ev+0x80>
  4bc93c:	e3a01000 	mov	r1, #0	; 0x0
  4bc940:	ebfb3e8e 	bl	38c380 <_Z10CustomFreePvi>
  4bc944:	e30e30b8 	movw	r3, #57528	; 0xe0b8
  4bc948:	e7950003 	ldr	r0, [r5, r3]
  4bc94c:	e3500000 	cmp	r0, #0	; 0x0
  4bc950:	0a000001 	beq	4bc95c <_ZN8SpawnMgrD1Ev+0x98>
  4bc954:	e3a01000 	mov	r1, #0	; 0x0
  4bc958:	ebfb3e88 	bl	38c380 <_Z10CustomFreePvi>
  4bc95c:	e30e30ac 	movw	r3, #57516	; 0xe0ac
  4bc960:	e7950003 	ldr	r0, [r5, r3]
  4bc964:	e3500000 	cmp	r0, #0	; 0x0
  4bc968:	0a000001 	beq	4bc974 <_ZN8SpawnMgrD1Ev+0xb0>
  4bc96c:	e3a01000 	mov	r1, #0	; 0x0
  4bc970:	ebfb3e82 	bl	38c380 <_Z10CustomFreePvi>
  4bc974:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bc978:	e7950003 	ldr	r0, [r5, r3]
  4bc97c:	e3500000 	cmp	r0, #0	; 0x0
  4bc980:	0a000001 	beq	4bc98c <_ZN8SpawnMgrD1Ev+0xc8>
  4bc984:	e3a01000 	mov	r1, #0	; 0x0
  4bc988:	ebfb3e7c 	bl	38c380 <_Z10CustomFreePvi>
  4bc98c:	e28560a0 	add	r6, r5, #160	; 0xa0
  4bc990:	e2864a0e 	add	r4, r6, #57344	; 0xe000
  4bc994:	e2444038 	sub	r4, r4, #56	; 0x38
  4bc998:	e3a01000 	mov	r1, #0	; 0x0
  4bc99c:	e5943014 	ldr	r3, [r4, #20]
  4bc9a0:	e1530001 	cmp	r3, r1
  4bc9a4:	e1a00003 	mov	r0, r3
  4bc9a8:	0a000000 	beq	4bc9b0 <_ZN8SpawnMgrD1Ev+0xec>
  4bc9ac:	ebfb3e73 	bl	38c380 <_Z10CustomFreePvi>
  4bc9b0:	e5943008 	ldr	r3, [r4, #8]
  4bc9b4:	e3a01000 	mov	r1, #0	; 0x0
  4bc9b8:	e1530001 	cmp	r3, r1
  4bc9bc:	e1a00003 	mov	r0, r3
  4bc9c0:	0a000000 	beq	4bc9c8 <_ZN8SpawnMgrD1Ev+0x104>
  4bc9c4:	ebfb3e6d 	bl	38c380 <_Z10CustomFreePvi>
  4bc9c8:	e1540006 	cmp	r4, r6
  4bc9cc:	1afffff0 	bne	4bc994 <_ZN8SpawnMgrD1Ev+0xd0>
  4bc9d0:	e5950084 	ldr	r0, [r5, #132]
  4bc9d4:	e2854084 	add	r4, r5, #132	; 0x84
  4bc9d8:	e3500000 	cmp	r0, #0	; 0x0
  4bc9dc:	0a000001 	beq	4bc9e8 <_ZN8SpawnMgrD1Ev+0x124>
  4bc9e0:	e3a01000 	mov	r1, #0	; 0x0
  4bc9e4:	ebfb3e65 	bl	38c380 <_Z10CustomFreePvi>
  4bc9e8:	e514000c 	ldr	r0, [r4, #-12]
  4bc9ec:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc9f0:	e3500000 	cmp	r0, #0	; 0x0
  4bc9f4:	0a000001 	beq	4bca00 <_ZN8SpawnMgrD1Ev+0x13c>
  4bc9f8:	e3a01000 	mov	r1, #0	; 0x0
  4bc9fc:	ebfb3e5f 	bl	38c380 <_Z10CustomFreePvi>
  4bca00:	e514000c 	ldr	r0, [r4, #-12]
  4bca04:	e244400c 	sub	r4, r4, #12	; 0xc
  4bca08:	e3500000 	cmp	r0, #0	; 0x0
  4bca0c:	0a000001 	beq	4bca18 <_ZN8SpawnMgrD1Ev+0x154>
  4bca10:	e3a01000 	mov	r1, #0	; 0x0
  4bca14:	ebfb3e59 	bl	38c380 <_Z10CustomFreePvi>
  4bca18:	e514000c 	ldr	r0, [r4, #-12]
  4bca1c:	e244400c 	sub	r4, r4, #12	; 0xc
  4bca20:	e3500000 	cmp	r0, #0	; 0x0
  4bca24:	0a000001 	beq	4bca30 <_ZN8SpawnMgrD1Ev+0x16c>
  4bca28:	e3a01000 	mov	r1, #0	; 0x0
  4bca2c:	ebfb3e53 	bl	38c380 <_Z10CustomFreePvi>
  4bca30:	e514000c 	ldr	r0, [r4, #-12]
  4bca34:	e244400c 	sub	r4, r4, #12	; 0xc
  4bca38:	e3500000 	cmp	r0, #0	; 0x0
  4bca3c:	0a000001 	beq	4bca48 <_ZN8SpawnMgrD1Ev+0x184>
  4bca40:	e3a01000 	mov	r1, #0	; 0x0
  4bca44:	ebfb3e4d 	bl	38c380 <_Z10CustomFreePvi>
  4bca48:	e514000c 	ldr	r0, [r4, #-12]
  4bca4c:	e3500000 	cmp	r0, #0	; 0x0
  4bca50:	0a000001 	beq	4bca5c <_ZN8SpawnMgrD1Ev+0x198>
  4bca54:	e3a01000 	mov	r1, #0	; 0x0
  4bca58:	ebfb3e48 	bl	38c380 <_Z10CustomFreePvi>
  4bca5c:	e595003c 	ldr	r0, [r5, #60]
  4bca60:	e285403c 	add	r4, r5, #60	; 0x3c
  4bca64:	e3500000 	cmp	r0, #0	; 0x0
  4bca68:	0a000001 	beq	4bca74 <_ZN8SpawnMgrD1Ev+0x1b0>
  4bca6c:	e3a01000 	mov	r1, #0	; 0x0
  4bca70:	ebfb3e42 	bl	38c380 <_Z10CustomFreePvi>
  4bca74:	e514000c 	ldr	r0, [r4, #-12]
  4bca78:	e244400c 	sub	r4, r4, #12	; 0xc
  4bca7c:	e3500000 	cmp	r0, #0	; 0x0
  4bca80:	0a000001 	beq	4bca8c <_ZN8SpawnMgrD1Ev+0x1c8>
  4bca84:	e3a01000 	mov	r1, #0	; 0x0
  4bca88:	ebfb3e3c 	bl	38c380 <_Z10CustomFreePvi>
  4bca8c:	e514000c 	ldr	r0, [r4, #-12]
  4bca90:	e244400c 	sub	r4, r4, #12	; 0xc
  4bca94:	e3500000 	cmp	r0, #0	; 0x0
  4bca98:	0a000001 	beq	4bcaa4 <_ZN8SpawnMgrD1Ev+0x1e0>
  4bca9c:	e3a01000 	mov	r1, #0	; 0x0
  4bcaa0:	ebfb3e36 	bl	38c380 <_Z10CustomFreePvi>
  4bcaa4:	e514000c 	ldr	r0, [r4, #-12]
  4bcaa8:	e244400c 	sub	r4, r4, #12	; 0xc
  4bcaac:	e3500000 	cmp	r0, #0	; 0x0
  4bcab0:	0a000001 	beq	4bcabc <_ZN8SpawnMgrD1Ev+0x1f8>
  4bcab4:	e3a01000 	mov	r1, #0	; 0x0
  4bcab8:	ebfb3e30 	bl	38c380 <_Z10CustomFreePvi>
  4bcabc:	e514000c 	ldr	r0, [r4, #-12]
  4bcac0:	e244400c 	sub	r4, r4, #12	; 0xc
  4bcac4:	e3500000 	cmp	r0, #0	; 0x0
  4bcac8:	0a000001 	beq	4bcad4 <_ZN8SpawnMgrD1Ev+0x210>
  4bcacc:	e3a01000 	mov	r1, #0	; 0x0
  4bcad0:	ebfb3e2a 	bl	38c380 <_Z10CustomFreePvi>
  4bcad4:	e514000c 	ldr	r0, [r4, #-12]
  4bcad8:	e3500000 	cmp	r0, #0	; 0x0
  4bcadc:	0a000001 	beq	4bcae8 <_ZN8SpawnMgrD1Ev+0x224>
  4bcae0:	e3a01000 	mov	r1, #0	; 0x0
  4bcae4:	ebfb3e25 	bl	38c380 <_Z10CustomFreePvi>
  4bcae8:	e1a00005 	mov	r0, r5
  4bcaec:	e8bd8070 	pop	{r4, r5, r6, pc}
