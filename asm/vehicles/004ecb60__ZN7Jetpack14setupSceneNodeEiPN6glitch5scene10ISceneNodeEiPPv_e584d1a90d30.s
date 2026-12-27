/* _ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Jetpack::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7144
 * Address: 0x004ecb60  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 7144
 * Status: analysis listing
 */

004ecb60 <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4ecb60:	e92d4070 	push	{r4, r5, r6, lr}
  4ecb64:	e24dd018 	sub	sp, sp, #24	; 0x18
  4ecb68:	e1a05002 	mov	r5, r2
  4ecb6c:	e59d4028 	ldr	r4, [sp, #40]
  4ecb70:	e58d4000 	str	r4, [sp]
  4ecb74:	eb04c0a1 	bl	61ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4ecb78:	e59f20c8 	ldr	r2, [pc, #200]	; 4ecc48 <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xe8>
  4ecb7c:	e1a01005 	mov	r1, r5
  4ecb80:	e08f2002 	add	r2, pc, r2
  4ecb84:	e1a06000 	mov	r6, r0
  4ecb88:	e28d0014 	add	r0, sp, #20	; 0x14
  4ecb8c:	eb06af8b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4ecb90:	e59d3014 	ldr	r3, [sp, #20]
  4ecb94:	e3530000 	cmp	r3, #0	; 0x0
  4ecb98:	e5843060 	str	r3, [r4, #96]
  4ecb9c:	0a000003 	beq	4ecbb0 <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x50>
  4ecba0:	e5932000 	ldr	r2, [r3]
  4ecba4:	e512000c 	ldr	r0, [r2, #-12]
  4ecba8:	e0830000 	add	r0, r3, r0
  4ecbac:	ebfa728a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ecbb0:	e59f2094 	ldr	r2, [pc, #148]	; 4ecc4c <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xec>
  4ecbb4:	e28d0010 	add	r0, sp, #16	; 0x10
  4ecbb8:	e1a01005 	mov	r1, r5
  4ecbbc:	e08f2002 	add	r2, pc, r2
  4ecbc0:	eb06af7e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4ecbc4:	e59d3010 	ldr	r3, [sp, #16]
  4ecbc8:	e3530000 	cmp	r3, #0	; 0x0
  4ecbcc:	e5843064 	str	r3, [r4, #100]
  4ecbd0:	0a000003 	beq	4ecbe4 <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x84>
  4ecbd4:	e5932000 	ldr	r2, [r3]
  4ecbd8:	e512000c 	ldr	r0, [r2, #-12]
  4ecbdc:	e0830000 	add	r0, r3, r0
  4ecbe0:	ebfa727d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ecbe4:	e59f2064 	ldr	r2, [pc, #100]	; 4ecc50 <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xf0>
  4ecbe8:	e1a01005 	mov	r1, r5
  4ecbec:	e5845044 	str	r5, [r4, #68]
  4ecbf0:	e28d000c 	add	r0, sp, #12	; 0xc
  4ecbf4:	e08f2002 	add	r2, pc, r2
  4ecbf8:	eb06af70 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4ecbfc:	e59d300c 	ldr	r3, [sp, #12]
  4ecc00:	e3530000 	cmp	r3, #0	; 0x0
  4ecc04:	e5843068 	str	r3, [r4, #104]
  4ecc08:	0a00000b 	beq	4ecc3c <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xdc>
  4ecc0c:	e1a00003 	mov	r0, r3
  4ecc10:	e3a01000 	mov	r1, #0	; 0x0
  4ecc14:	e5933000 	ldr	r3, [r3]
  4ecc18:	e1a0e00f 	mov	lr, pc
  4ecc1c:	e593f054 	ldr	pc, [r3, #84]
  4ecc20:	e59d300c 	ldr	r3, [sp, #12]
  4ecc24:	e3530000 	cmp	r3, #0	; 0x0
  4ecc28:	0a000003 	beq	4ecc3c <_ZN7Jetpack14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xdc>
  4ecc2c:	e5932000 	ldr	r2, [r3]
  4ecc30:	e512000c 	ldr	r0, [r2, #-12]
  4ecc34:	e0830000 	add	r0, r3, r0
  4ecc38:	ebfa7267 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ecc3c:	e1a00006 	mov	r0, r6
  4ecc40:	e28dd018 	add	sp, sp, #24	; 0x18
  4ecc44:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ecc48:	00856f94 	.word	0x00856f94
  4ecc4c:	008568f0 	.word	0x008568f0
  4ecc50:	008568e4 	.word	0x008568e4
