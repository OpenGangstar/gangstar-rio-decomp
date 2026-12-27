/* _ZN4Moto21loadExtraNodeElementsEv
 * Moto::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18867
 * Address: 0x004f1a5c  Size: 0x290
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 18867
 * Status: analysis listing
 */

004f1a5c <_ZN4Moto21loadExtraNodeElementsEv>:
  4f1a5c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4f1a60:	e5901024 	ldr	r1, [r0, #36]
  4f1a64:	e59fa238 	ldr	sl, [pc, #568]	; 4f1ca4 <_ZN4Moto21loadExtraNodeElementsEv+0x248>
  4f1a68:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4f1a6c:	e3510000 	cmp	r1, #0	; 0x0
  4f1a70:	e1a05000 	mov	r5, r0
  4f1a74:	e08fa00a 	add	sl, pc, sl
  4f1a78:	e59042e0 	ldr	r4, [r0, #736]
  4f1a7c:	0a000060 	beq	4f1c04 <_ZN4Moto21loadExtraNodeElementsEv+0x1a8>
  4f1a80:	e59f2220 	ldr	r2, [pc, #544]	; 4f1ca8 <_ZN4Moto21loadExtraNodeElementsEv+0x24c>
  4f1a84:	e28d0014 	add	r0, sp, #20	; 0x14
  4f1a88:	e08f2002 	add	r2, pc, r2
  4f1a8c:	eb069bcb 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f1a90:	e59d3014 	ldr	r3, [sp, #20]
  4f1a94:	e5843000 	str	r3, [r4]
  4f1a98:	e59d3014 	ldr	r3, [sp, #20]
  4f1a9c:	e3530000 	cmp	r3, #0	; 0x0
  4f1aa0:	0a000003 	beq	4f1ab4 <_ZN4Moto21loadExtraNodeElementsEv+0x58>
  4f1aa4:	e5932000 	ldr	r2, [r3]
  4f1aa8:	e512000c 	ldr	r0, [r2, #-12]
  4f1aac:	e0830000 	add	r0, r3, r0
  4f1ab0:	ebfa5ec9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f1ab4:	e5951024 	ldr	r1, [r5, #36]
  4f1ab8:	e59542e0 	ldr	r4, [r5, #736]
  4f1abc:	e3510000 	cmp	r1, #0	; 0x0
  4f1ac0:	0a000059 	beq	4f1c2c <_ZN4Moto21loadExtraNodeElementsEv+0x1d0>
  4f1ac4:	e59f21e0 	ldr	r2, [pc, #480]	; 4f1cac <_ZN4Moto21loadExtraNodeElementsEv+0x250>
  4f1ac8:	e28d0010 	add	r0, sp, #16	; 0x10
  4f1acc:	e08f2002 	add	r2, pc, r2
  4f1ad0:	eb069bba 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f1ad4:	e59d3010 	ldr	r3, [sp, #16]
  4f1ad8:	e5843050 	str	r3, [r4, #80]
  4f1adc:	e59d3010 	ldr	r3, [sp, #16]
  4f1ae0:	e3530000 	cmp	r3, #0	; 0x0
  4f1ae4:	0a000003 	beq	4f1af8 <_ZN4Moto21loadExtraNodeElementsEv+0x9c>
  4f1ae8:	e5932000 	ldr	r2, [r3]
  4f1aec:	e512000c 	ldr	r0, [r2, #-12]
  4f1af0:	e0830000 	add	r0, r3, r0
  4f1af4:	ebfa5eb8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f1af8:	e5951024 	ldr	r1, [r5, #36]
  4f1afc:	e3510000 	cmp	r1, #0	; 0x0
  4f1b00:	0a000053 	beq	4f1c54 <_ZN4Moto21loadExtraNodeElementsEv+0x1f8>
  4f1b04:	e59f21a4 	ldr	r2, [pc, #420]	; 4f1cb0 <_ZN4Moto21loadExtraNodeElementsEv+0x254>
  4f1b08:	e28d000c 	add	r0, sp, #12	; 0xc
  4f1b0c:	e08f2002 	add	r2, pc, r2
  4f1b10:	eb069baa 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f1b14:	e59d300c 	ldr	r3, [sp, #12]
  4f1b18:	e3530000 	cmp	r3, #0	; 0x0
  4f1b1c:	e58530dc 	str	r3, [r5, #220]
  4f1b20:	0a000003 	beq	4f1b34 <_ZN4Moto21loadExtraNodeElementsEv+0xd8>
  4f1b24:	e5932000 	ldr	r2, [r3]
  4f1b28:	e512000c 	ldr	r0, [r2, #-12]
  4f1b2c:	e0830000 	add	r0, r3, r0
  4f1b30:	ebfa5ea9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f1b34:	e5951024 	ldr	r1, [r5, #36]
  4f1b38:	e3510000 	cmp	r1, #0	; 0x0
  4f1b3c:	0a00004e 	beq	4f1c7c <_ZN4Moto21loadExtraNodeElementsEv+0x220>
  4f1b40:	e59f216c 	ldr	r2, [pc, #364]	; 4f1cb4 <_ZN4Moto21loadExtraNodeElementsEv+0x258>
  4f1b44:	e28d0008 	add	r0, sp, #8	; 0x8
  4f1b48:	e08f2002 	add	r2, pc, r2
  4f1b4c:	eb069b9b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f1b50:	e59d3008 	ldr	r3, [sp, #8]
  4f1b54:	e3530000 	cmp	r3, #0	; 0x0
  4f1b58:	e5853824 	str	r3, [r5, #2084]
  4f1b5c:	0a000003 	beq	4f1b70 <_ZN4Moto21loadExtraNodeElementsEv+0x114>
  4f1b60:	e5932000 	ldr	r2, [r3]
  4f1b64:	e512000c 	ldr	r0, [r2, #-12]
  4f1b68:	e0830000 	add	r0, r3, r0
  4f1b6c:	ebfa5e9a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f1b70:	e59f9140 	ldr	r9, [pc, #320]	; 4f1cb8 <_ZN4Moto21loadExtraNodeElementsEv+0x25c>
  4f1b74:	e79a3009 	ldr	r3, [sl, r9]
  4f1b78:	e5933000 	ldr	r3, [r3]
  4f1b7c:	e3530000 	cmp	r3, #0	; 0x0
  4f1b80:	ba00001d 	blt	4f1bfc <_ZN4Moto21loadExtraNodeElementsEv+0x1a0>
  4f1b84:	e59532dc 	ldr	r3, [r5, #732]
  4f1b88:	e3530000 	cmp	r3, #0	; 0x0
  4f1b8c:	da00001a 	ble	4f1bfc <_ZN4Moto21loadExtraNodeElementsEv+0x1a0>
  4f1b90:	e3a04000 	mov	r4, #0	; 0x0
  4f1b94:	e3a0b001 	mov	fp, #1	; 0x1
  4f1b98:	e1a07004 	mov	r7, r4
  4f1b9c:	e1a06004 	mov	r6, r4
  4f1ba0:	e59582e0 	ldr	r8, [r5, #736]
  4f1ba4:	ebfbcf0f 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4f1ba8:	e79a1009 	ldr	r1, [sl, r9]
  4f1bac:	e1a02006 	mov	r2, r6
  4f1bb0:	e1a03006 	mov	r3, r6
  4f1bb4:	e88d0840 	stm	sp, {r6, fp}
  4f1bb8:	e0888004 	add	r8, r8, r4
  4f1bbc:	e5911000 	ldr	r1, [r1]
  4f1bc0:	e2877001 	add	r7, r7, #1	; 0x1
  4f1bc4:	ebfbd210 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4f1bc8:	e1a01006 	mov	r1, r6
  4f1bcc:	e5880004 	str	r0, [r8, #4]
  4f1bd0:	e59532e0 	ldr	r3, [r5, #736]
  4f1bd4:	e0833004 	add	r3, r3, r4
  4f1bd8:	e2844050 	add	r4, r4, #80	; 0x50
  4f1bdc:	e5933004 	ldr	r3, [r3, #4]
  4f1be0:	e1a00003 	mov	r0, r3
  4f1be4:	e5933000 	ldr	r3, [r3]
  4f1be8:	e1a0e00f 	mov	lr, pc
  4f1bec:	e593f054 	ldr	pc, [r3, #84]
  4f1bf0:	e59532dc 	ldr	r3, [r5, #732]
  4f1bf4:	e1530007 	cmp	r3, r7
  4f1bf8:	caffffe8 	bgt	4f1ba0 <_ZN4Moto21loadExtraNodeElementsEv+0x144>
  4f1bfc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4f1c00:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4f1c04:	e59f00b0 	ldr	r0, [pc, #176]	; 4f1cbc <_ZN4Moto21loadExtraNodeElementsEv+0x260>
  4f1c08:	e3a010a6 	mov	r1, #166	; 0xa6
  4f1c0c:	e59f20ac 	ldr	r2, [pc, #172]	; 4f1cc0 <_ZN4Moto21loadExtraNodeElementsEv+0x264>
  4f1c10:	e59f30ac 	ldr	r3, [pc, #172]	; 4f1cc4 <_ZN4Moto21loadExtraNodeElementsEv+0x268>
  4f1c14:	e08f0000 	add	r0, pc, r0
  4f1c18:	e08f2002 	add	r2, pc, r2
  4f1c1c:	e08f3003 	add	r3, pc, r3
  4f1c20:	ebf9fdd6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f1c24:	e5951024 	ldr	r1, [r5, #36]
  4f1c28:	eaffff94 	b	4f1a80 <_ZN4Moto21loadExtraNodeElementsEv+0x24>
  4f1c2c:	e59f0094 	ldr	r0, [pc, #148]	; 4f1cc8 <_ZN4Moto21loadExtraNodeElementsEv+0x26c>
  4f1c30:	e3a010a6 	mov	r1, #166	; 0xa6
  4f1c34:	e59f2090 	ldr	r2, [pc, #144]	; 4f1ccc <_ZN4Moto21loadExtraNodeElementsEv+0x270>
  4f1c38:	e59f3090 	ldr	r3, [pc, #144]	; 4f1cd0 <_ZN4Moto21loadExtraNodeElementsEv+0x274>
  4f1c3c:	e08f0000 	add	r0, pc, r0
  4f1c40:	e08f2002 	add	r2, pc, r2
  4f1c44:	e08f3003 	add	r3, pc, r3
  4f1c48:	ebf9fdcc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f1c4c:	e5951024 	ldr	r1, [r5, #36]
  4f1c50:	eaffff9b 	b	4f1ac4 <_ZN4Moto21loadExtraNodeElementsEv+0x68>
  4f1c54:	e59f0078 	ldr	r0, [pc, #120]	; 4f1cd4 <_ZN4Moto21loadExtraNodeElementsEv+0x278>
  4f1c58:	e3a010a6 	mov	r1, #166	; 0xa6
  4f1c5c:	e59f2074 	ldr	r2, [pc, #116]	; 4f1cd8 <_ZN4Moto21loadExtraNodeElementsEv+0x27c>
  4f1c60:	e59f3074 	ldr	r3, [pc, #116]	; 4f1cdc <_ZN4Moto21loadExtraNodeElementsEv+0x280>
  4f1c64:	e08f0000 	add	r0, pc, r0
  4f1c68:	e08f2002 	add	r2, pc, r2
  4f1c6c:	e08f3003 	add	r3, pc, r3
  4f1c70:	ebf9fdc2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f1c74:	e5951024 	ldr	r1, [r5, #36]
  4f1c78:	eaffffa1 	b	4f1b04 <_ZN4Moto21loadExtraNodeElementsEv+0xa8>
  4f1c7c:	e59f005c 	ldr	r0, [pc, #92]	; 4f1ce0 <_ZN4Moto21loadExtraNodeElementsEv+0x284>
  4f1c80:	e3a010a6 	mov	r1, #166	; 0xa6
  4f1c84:	e59f2058 	ldr	r2, [pc, #88]	; 4f1ce4 <_ZN4Moto21loadExtraNodeElementsEv+0x288>
  4f1c88:	e59f3058 	ldr	r3, [pc, #88]	; 4f1ce8 <_ZN4Moto21loadExtraNodeElementsEv+0x28c>
  4f1c8c:	e08f0000 	add	r0, pc, r0
  4f1c90:	e08f2002 	add	r2, pc, r2
  4f1c94:	e08f3003 	add	r3, pc, r3
  4f1c98:	ebf9fdb8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f1c9c:	e5951024 	ldr	r1, [r5, #36]
  4f1ca0:	eaffffa6 	b	4f1b40 <_ZN4Moto21loadExtraNodeElementsEv+0xe4>
  4f1ca4:	00993a30 	.word	0x00993a30
  4f1ca8:	00851c64 	.word	0x00851c64
  4f1cac:	00851c34 	.word	0x00851c34
  4f1cb0:	00851c04 	.word	0x00851c04
  4f1cb4:	00851954 	.word	0x00851954
  4f1cb8:	00002fcc 	.word	0x00002fcc
  4f1cbc:	00838180 	.word	0x00838180
  4f1cc0:	00852e68 	.word	0x00852e68
  4f1cc4:	008381b4 	.word	0x008381b4
  4f1cc8:	00838158 	.word	0x00838158
  4f1ccc:	00852e40 	.word	0x00852e40
  4f1cd0:	0083818c 	.word	0x0083818c
  4f1cd4:	00838130 	.word	0x00838130
  4f1cd8:	00852e18 	.word	0x00852e18
  4f1cdc:	00838164 	.word	0x00838164
  4f1ce0:	00838108 	.word	0x00838108
  4f1ce4:	00852df0 	.word	0x00852df0
  4f1ce8:	0083813c 	.word	0x0083813c
