/* _Z19ReleaseDestructibleP16DestructibleInfo
 * ReleaseDestructible(DestructibleInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2542
 * Address: 0x003cf930  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ReleaseDestructible
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2542
 * Status: analysis listing
 */

003cf930 <_Z19ReleaseDestructibleP16DestructibleInfo>:
  3cf930:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cf934:	e59f508c 	ldr	r5, [pc, #140]	; 3cf9c8 <_Z19ReleaseDestructibleP16DestructibleInfo+0x98>
  3cf938:	e59f608c 	ldr	r6, [pc, #140]	; 3cf9cc <_Z19ReleaseDestructibleP16DestructibleInfo+0x9c>
  3cf93c:	e1a04000 	mov	r4, r0
  3cf940:	e08f5005 	add	r5, pc, r5
  3cf944:	ebffffc1 	bl	3cf850 <_Z18SetupDestructiblesv>
  3cf948:	e7950006 	ldr	r0, [r5, r6]
  3cf94c:	eb14ae3c 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3cf950:	e59fc078 	ldr	ip, [pc, #120]	; 3cf9d0 <_Z19ReleaseDestructibleP16DestructibleInfo+0xa0>
  3cf954:	e795300c 	ldr	r3, [r5, ip]
  3cf958:	e5930000 	ldr	r0, [r3]
  3cf95c:	e3500000 	cmp	r0, #0	; 0x0
  3cf960:	0a00000d 	beq	3cf99c <_Z19ReleaseDestructibleP16DestructibleInfo+0x6c>
  3cf964:	e59f7068 	ldr	r7, [pc, #104]	; 3cf9d4 <_Z19ReleaseDestructibleP16DestructibleInfo+0xa4>
  3cf968:	e7952007 	ldr	r2, [r5, r7]
  3cf96c:	e5923000 	ldr	r3, [r2]
  3cf970:	e1530004 	cmp	r3, r4
  3cf974:	03a03000 	moveq	r3, #0	; 0x0
  3cf978:	0a00000a 	beq	3cf9a8 <_Z19ReleaseDestructibleP16DestructibleInfo+0x78>
  3cf97c:	e3a03000 	mov	r3, #0	; 0x0
  3cf980:	ea000002 	b	3cf990 <_Z19ReleaseDestructibleP16DestructibleInfo+0x60>
  3cf984:	e5b21004 	ldr	r1, [r2, #4]!
  3cf988:	e1510004 	cmp	r1, r4
  3cf98c:	0a000005 	beq	3cf9a8 <_Z19ReleaseDestructibleP16DestructibleInfo+0x78>
  3cf990:	e2833001 	add	r3, r3, #1	; 0x1
  3cf994:	e1530000 	cmp	r3, r0
  3cf998:	1afffff9 	bne	3cf984 <_Z19ReleaseDestructibleP16DestructibleInfo+0x54>
  3cf99c:	e7950006 	ldr	r0, [r5, r6]
  3cf9a0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3cf9a4:	ea14ae2e 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3cf9a8:	e7952007 	ldr	r2, [r5, r7]
  3cf9ac:	e2400001 	sub	r0, r0, #1	; 0x1
  3cf9b0:	e795c00c 	ldr	ip, [r5, ip]
  3cf9b4:	e7921100 	ldr	r1, [r2, r0, lsl #2]
  3cf9b8:	e58c0000 	str	r0, [ip]
  3cf9bc:	e7821103 	str	r1, [r2, r3, lsl #2]
  3cf9c0:	e7824100 	str	r4, [r2, r0, lsl #2]
  3cf9c4:	eafffff4 	b	3cf99c <_Z19ReleaseDestructibleP16DestructibleInfo+0x6c>
  3cf9c8:	00ab5b64 	.word	0x00ab5b64
  3cf9cc:	00000e80 	.word	0x00000e80
  3cf9d0:	00002cec 	.word	0x00002cec
  3cf9d4:	000035fc 	.word	0x000035fc
