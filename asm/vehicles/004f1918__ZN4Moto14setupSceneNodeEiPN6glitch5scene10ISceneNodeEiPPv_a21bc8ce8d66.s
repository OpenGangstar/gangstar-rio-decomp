/* _ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Moto::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16540
 * Address: 0x004f1918  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 16540
 * Status: analysis listing
 */

004f1918 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4f1918:	e92d4070 	push	{r4, r5, r6, lr}
  4f191c:	e24dd018 	sub	sp, sp, #24	; 0x18
  4f1920:	e1a05002 	mov	r5, r2
  4f1924:	e59d4028 	ldr	r4, [sp, #40]
  4f1928:	e58d4000 	str	r4, [sp]
  4f192c:	eb04ad33 	bl	61ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4f1930:	e59f20f4 	ldr	r2, [pc, #244]	; 4f1a2c <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x114>
  4f1934:	e1a01005 	mov	r1, r5
  4f1938:	e08f2002 	add	r2, pc, r2
  4f193c:	e1a06000 	mov	r6, r0
  4f1940:	e28d0014 	add	r0, sp, #20	; 0x14
  4f1944:	eb069c1d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f1948:	e59d3014 	ldr	r3, [sp, #20]
  4f194c:	e3530000 	cmp	r3, #0	; 0x0
  4f1950:	e5843060 	str	r3, [r4, #96]
  4f1954:	0a000003 	beq	4f1968 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x50>
  4f1958:	e5932000 	ldr	r2, [r3]
  4f195c:	e512000c 	ldr	r0, [r2, #-12]
  4f1960:	e0830000 	add	r0, r3, r0
  4f1964:	ebfa5f1c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f1968:	e59f20c0 	ldr	r2, [pc, #192]	; 4f1a30 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x118>
  4f196c:	e28d0010 	add	r0, sp, #16	; 0x10
  4f1970:	e1a01005 	mov	r1, r5
  4f1974:	e08f2002 	add	r2, pc, r2
  4f1978:	eb069c10 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f197c:	e59d3010 	ldr	r3, [sp, #16]
  4f1980:	e3530000 	cmp	r3, #0	; 0x0
  4f1984:	e5843064 	str	r3, [r4, #100]
  4f1988:	0a000003 	beq	4f199c <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x84>
  4f198c:	e5932000 	ldr	r2, [r3]
  4f1990:	e512000c 	ldr	r0, [r2, #-12]
  4f1994:	e0830000 	add	r0, r3, r0
  4f1998:	ebfa5f0f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f199c:	e59f2090 	ldr	r2, [pc, #144]	; 4f1a34 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x11c>
  4f19a0:	e28d000c 	add	r0, sp, #12	; 0xc
  4f19a4:	e1a01005 	mov	r1, r5
  4f19a8:	e08f2002 	add	r2, pc, r2
  4f19ac:	eb069c03 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f19b0:	e59d300c 	ldr	r3, [sp, #12]
  4f19b4:	e3530000 	cmp	r3, #0	; 0x0
  4f19b8:	e5843044 	str	r3, [r4, #68]
  4f19bc:	0a000003 	beq	4f19d0 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xb8>
  4f19c0:	e5932000 	ldr	r2, [r3]
  4f19c4:	e512000c 	ldr	r0, [r2, #-12]
  4f19c8:	e0830000 	add	r0, r3, r0
  4f19cc:	ebfa5f02 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f19d0:	e59f2060 	ldr	r2, [pc, #96]	; 4f1a38 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x120>
  4f19d4:	e1a01005 	mov	r1, r5
  4f19d8:	e28d0008 	add	r0, sp, #8	; 0x8
  4f19dc:	e08f2002 	add	r2, pc, r2
  4f19e0:	eb069bf6 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f19e4:	e59d3008 	ldr	r3, [sp, #8]
  4f19e8:	e3530000 	cmp	r3, #0	; 0x0
  4f19ec:	e5843068 	str	r3, [r4, #104]
  4f19f0:	0a000003 	beq	4f1a04 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xec>
  4f19f4:	e5932000 	ldr	r2, [r3]
  4f19f8:	e512000c 	ldr	r0, [r2, #-12]
  4f19fc:	e0830000 	add	r0, r3, r0
  4f1a00:	ebfa5ef5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f1a04:	ebfbcf77 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4f1a08:	e59f102c 	ldr	r1, [pc, #44]	; 4f1a3c <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x124>
  4f1a0c:	e3a02000 	mov	r2, #0	; 0x0
  4f1a10:	e08f1001 	add	r1, pc, r1
  4f1a14:	e1a03002 	mov	r3, r2
  4f1a18:	ebfbd067 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4f1a1c:	e584006c 	str	r0, [r4, #108]
  4f1a20:	e1a00006 	mov	r0, r6
  4f1a24:	e28dd018 	add	sp, sp, #24	; 0x18
  4f1a28:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f1a2c:	00851db4 	.word	0x00851db4
  4f1a30:	00851d8c 	.word	0x00851d8c
  4f1a34:	00851d68 	.word	0x00851d68
  4f1a38:	00851ac0 	.word	0x00851ac0
  4f1a3c:	00851e80 	.word	0x00851e80
