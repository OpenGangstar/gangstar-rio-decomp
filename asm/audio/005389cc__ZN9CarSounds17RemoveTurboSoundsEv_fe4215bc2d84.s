/* _ZN9CarSounds17RemoveTurboSoundsEv
 * CarSounds::RemoveTurboSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16040
 * Address: 0x005389cc  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16040
 * Status: analysis listing
 */

005389cc <_ZN9CarSounds17RemoveTurboSoundsEv>:
  5389cc:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  5389d0:	e5d03850 	ldrb	r3, [r0, #2128]
  5389d4:	e59f414c 	ldr	r4, [pc, #332]	; 538b28 <_ZN9CarSounds17RemoveTurboSoundsEv+0x15c>
  5389d8:	e24dd080 	sub	sp, sp, #128	; 0x80
  5389dc:	e3530000 	cmp	r3, #0	; 0x0
  5389e0:	e1a06000 	mov	r6, r0
  5389e4:	e08f4004 	add	r4, pc, r4
  5389e8:	1a000001 	bne	5389f4 <_ZN9CarSounds17RemoveTurboSoundsEv+0x28>
  5389ec:	e28dd080 	add	sp, sp, #128	; 0x80
  5389f0:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  5389f4:	e59f8130 	ldr	r8, [pc, #304]	; 538b2c <_ZN9CarSounds17RemoveTurboSoundsEv+0x160>
  5389f8:	e28d7080 	add	r7, sp, #128	; 0x80
  5389fc:	e3a05000 	mov	r5, #0	; 0x0
  538a00:	e5c05850 	strb	r5, [r0, #2128]
  538a04:	e2800e86 	add	r0, r0, #2144	; 0x860
  538a08:	e3e02000 	mvn	r2, #0	; 0x0
  538a0c:	e794a008 	ldr	sl, [r4, r8]
  538a10:	e3e03000 	mvn	r3, #0	; 0x0
  538a14:	e58d5068 	str	r5, [sp, #104]
  538a18:	e28aa008 	add	sl, sl, #8	; 0x8
  538a1c:	e527a028 	str	sl, [r7, #-40]!
  538a20:	e1a01007 	mov	r1, r7
  538a24:	e1cd26f0 	strd	r2, [sp, #96]
  538a28:	e58d2004 	str	r2, [sp, #4]
  538a2c:	e58d3000 	str	r3, [sp]
  538a30:	e58d506c 	str	r5, [sp, #108]
  538a34:	e58d5070 	str	r5, [sp, #112]
  538a38:	e58d5074 	str	r5, [sp, #116]
  538a3c:	e58d5078 	str	r5, [sp, #120]
  538a40:	eb0f7eec 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  538a44:	e1a00007 	mov	r0, r7
  538a48:	eb0f7e87 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  538a4c:	e5d618c4 	ldrb	r1, [r6, #2244]
  538a50:	e59d2004 	ldr	r2, [sp, #4]
  538a54:	e1510005 	cmp	r1, r5
  538a58:	e59d3000 	ldr	r3, [sp]
  538a5c:	1a000022 	bne	538aec <_ZN9CarSounds17RemoveTurboSoundsEv+0x120>
  538a60:	e5963924 	ldr	r3, [r6, #2340]
  538a64:	e3530000 	cmp	r3, #0	; 0x0
  538a68:	daffffdf 	ble	5389ec <_ZN9CarSounds17RemoveTurboSoundsEv+0x20>
  538a6c:	e7948008 	ldr	r8, [r4, r8]
  538a70:	e3a04000 	mov	r4, #0	; 0x0
  538a74:	e28d7008 	add	r7, sp, #8	; 0x8
  538a78:	e3e0a000 	mvn	sl, #0	; 0x0
  538a7c:	e3e0b000 	mvn	fp, #0	; 0x0
  538a80:	e2888008 	add	r8, r8, #8	; 0x8
  538a84:	e1a05004 	mov	r5, r4
  538a88:	e0840104 	add	r0, r4, r4, lsl #2
  538a8c:	e1a01007 	mov	r1, r7
  538a90:	e1cda1f0 	strd	sl, [sp, #16]
  538a94:	e2844001 	add	r4, r4, #1	; 0x1
  538a98:	e1a00180 	lsl	r0, r0, #3
  538a9c:	e58d5018 	str	r5, [sp, #24]
  538aa0:	e2800e92 	add	r0, r0, #2336	; 0x920
  538aa4:	e58d501c 	str	r5, [sp, #28]
  538aa8:	e2800008 	add	r0, r0, #8	; 0x8
  538aac:	e58d5020 	str	r5, [sp, #32]
  538ab0:	e0860000 	add	r0, r6, r0
  538ab4:	e58d5024 	str	r5, [sp, #36]
  538ab8:	e58d5028 	str	r5, [sp, #40]
  538abc:	e58d8008 	str	r8, [sp, #8]
  538ac0:	eb0f7ecc 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  538ac4:	e1a00007 	mov	r0, r7
  538ac8:	eb0f7e67 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  538acc:	e5963924 	ldr	r3, [r6, #2340]
  538ad0:	e1530004 	cmp	r3, r4
  538ad4:	caffffeb 	bgt	538a88 <_ZN9CarSounds17RemoveTurboSoundsEv+0xbc>
  538ad8:	e3530000 	cmp	r3, #0	; 0x0
  538adc:	daffffc2 	ble	5389ec <_ZN9CarSounds17RemoveTurboSoundsEv+0x20>
  538ae0:	e59609cc 	ldr	r0, [r6, #2508]
  538ae4:	ebf94ebf 	bl	38c5e8 <_Z7VoxFreePv>
  538ae8:	eaffffbf 	b	5389ec <_ZN9CarSounds17RemoveTurboSoundsEv+0x20>
  538aec:	e28d7080 	add	r7, sp, #128	; 0x80
  538af0:	e2860d23 	add	r0, r6, #2240	; 0x8c0
  538af4:	e2800008 	add	r0, r0, #8	; 0x8
  538af8:	e1cd23f8 	strd	r2, [sp, #56]
  538afc:	e527a050 	str	sl, [r7, #-80]!
  538b00:	e1a01007 	mov	r1, r7
  538b04:	e58d5050 	str	r5, [sp, #80]
  538b08:	e58d5040 	str	r5, [sp, #64]
  538b0c:	e58d5044 	str	r5, [sp, #68]
  538b10:	e58d5048 	str	r5, [sp, #72]
  538b14:	e58d504c 	str	r5, [sp, #76]
  538b18:	eb0f7eb6 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  538b1c:	e1a00007 	mov	r0, r7
  538b20:	eb0f7e51 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  538b24:	eaffffcd 	b	538a60 <_ZN9CarSounds17RemoveTurboSoundsEv+0x94>
  538b28:	0094cac0 	.word	0x0094cac0
  538b2c:	00001950 	.word	0x00001950
