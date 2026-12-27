/* _ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE
 * CCarMorphingMesh::CCarMorphingMesh(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SController&, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25981
 * Address: 0x0046d03c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25981
 * Status: analysis listing
 */

0046d03c <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE>:
  46d03c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  46d040:	e24dd010 	sub	sp, sp, #16	; 0x10
  46d044:	e59f50a0 	ldr	r5, [pc, #160]	; 46d0ec <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0xb0>
  46d048:	e1a04000 	mov	r4, r0
  46d04c:	e59dc028 	ldr	ip, [sp, #40]
  46d050:	e1a06001 	mov	r6, r1
  46d054:	e08f5005 	add	r5, pc, r5
  46d058:	e1a08002 	mov	r8, r2
  46d05c:	e35c0000 	cmp	ip, #0	; 0x0
  46d060:	e1a07003 	mov	r7, r3
  46d064:	e58dc00c 	str	ip, [sp, #12]
  46d068:	0a000005 	beq	46d084 <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x48>
  46d06c:	e59c3000 	ldr	r3, [ip]
  46d070:	e3a01001 	mov	r1, #1	; 0x1
  46d074:	e513000c 	ldr	r0, [r3, #-12]
  46d078:	e2800004 	add	r0, r0, #4	; 0x4
  46d07c:	e08c0000 	add	r0, ip, r0
  46d080:	ebfc66ee 	bl	386c40 <__aeabi_uwrite8+0x610>
  46d084:	e1a03007 	mov	r3, r7
  46d088:	e1a01006 	mov	r1, r6
  46d08c:	e1a02008 	mov	r2, r8
  46d090:	e1a00004 	mov	r0, r4
  46d094:	e28dc00c 	add	ip, sp, #12	; 0xc
  46d098:	e58dc000 	str	ip, [sp]
  46d09c:	eb0ea7fc 	bl	817094 <_ZN6glitch7collada13CMorphingMeshC2ERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverERNS0_11SControllerERKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  46d0a0:	e59d300c 	ldr	r3, [sp, #12]
  46d0a4:	e3530000 	cmp	r3, #0	; 0x0
  46d0a8:	0a000003 	beq	46d0bc <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x80>
  46d0ac:	e5932000 	ldr	r2, [r3]
  46d0b0:	e512000c 	ldr	r0, [r2, #-12]
  46d0b4:	e0830000 	add	r0, r3, r0
  46d0b8:	ebfc7147 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46d0bc:	e59f302c 	ldr	r3, [pc, #44]	; 46d0f0 <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0xb4>
  46d0c0:	e3052246 	movw	r2, #21062	; 0x5246
  46d0c4:	e3442d4f 	movt	r2, #19791	; 0x4d4f
  46d0c8:	e1a00004 	mov	r0, r4
  46d0cc:	e5842054 	str	r2, [r4, #84]
  46d0d0:	e3a02001 	mov	r2, #1	; 0x1
  46d0d4:	e7953003 	ldr	r3, [r5, r3]
  46d0d8:	e5c42050 	strb	r2, [r4, #80]
  46d0dc:	e2833008 	add	r3, r3, #8	; 0x8
  46d0e0:	e5843000 	str	r3, [r4]
  46d0e4:	e28dd010 	add	sp, sp, #16	; 0x10
  46d0e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  46d0ec:	00a18450 	.word	0x00a18450
  46d0f0:	00002cd8 	.word	0x00002cd8
