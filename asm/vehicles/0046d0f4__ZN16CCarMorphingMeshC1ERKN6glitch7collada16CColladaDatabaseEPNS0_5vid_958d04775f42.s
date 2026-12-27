/* _ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE
 * CCarMorphingMesh::CCarMorphingMesh(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SController&, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23793
 * Address: 0x0046d0f4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23793
 * Status: analysis listing
 */

0046d0f4 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE>:
  46d0f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  46d0f8:	e24dd010 	sub	sp, sp, #16	; 0x10
  46d0fc:	e59f50a0 	ldr	r5, [pc, #160]	; 46d1a4 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0xb0>
  46d100:	e1a04000 	mov	r4, r0
  46d104:	e59dc028 	ldr	ip, [sp, #40]
  46d108:	e1a06001 	mov	r6, r1
  46d10c:	e08f5005 	add	r5, pc, r5
  46d110:	e1a08002 	mov	r8, r2
  46d114:	e35c0000 	cmp	ip, #0	; 0x0
  46d118:	e1a07003 	mov	r7, r3
  46d11c:	e58dc00c 	str	ip, [sp, #12]
  46d120:	0a000005 	beq	46d13c <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x48>
  46d124:	e59c3000 	ldr	r3, [ip]
  46d128:	e3a01001 	mov	r1, #1	; 0x1
  46d12c:	e513000c 	ldr	r0, [r3, #-12]
  46d130:	e2800004 	add	r0, r0, #4	; 0x4
  46d134:	e08c0000 	add	r0, ip, r0
  46d138:	ebfc66c0 	bl	386c40 <__aeabi_uwrite8+0x610>
  46d13c:	e1a03007 	mov	r3, r7
  46d140:	e1a01006 	mov	r1, r6
  46d144:	e1a02008 	mov	r2, r8
  46d148:	e1a00004 	mov	r0, r4
  46d14c:	e28dc00c 	add	ip, sp, #12	; 0xc
  46d150:	e58dc000 	str	ip, [sp]
  46d154:	eb0ea7ce 	bl	817094 <_ZN6glitch7collada13CMorphingMeshC2ERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverERNS0_11SControllerERKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  46d158:	e59d300c 	ldr	r3, [sp, #12]
  46d15c:	e3530000 	cmp	r3, #0	; 0x0
  46d160:	0a000003 	beq	46d174 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x80>
  46d164:	e5932000 	ldr	r2, [r3]
  46d168:	e512000c 	ldr	r0, [r2, #-12]
  46d16c:	e0830000 	add	r0, r3, r0
  46d170:	ebfc7119 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46d174:	e59f302c 	ldr	r3, [pc, #44]	; 46d1a8 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0xb4>
  46d178:	e3052246 	movw	r2, #21062	; 0x5246
  46d17c:	e3442d4f 	movt	r2, #19791	; 0x4d4f
  46d180:	e1a00004 	mov	r0, r4
  46d184:	e5842054 	str	r2, [r4, #84]
  46d188:	e3a02001 	mov	r2, #1	; 0x1
  46d18c:	e7953003 	ldr	r3, [r5, r3]
  46d190:	e5c42050 	strb	r2, [r4, #80]
  46d194:	e2833008 	add	r3, r3, #8	; 0x8
  46d198:	e5843000 	str	r3, [r4]
  46d19c:	e28dd010 	add	sp, sp, #16	; 0x10
  46d1a0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  46d1a4:	00a18398 	.word	0x00a18398
  46d1a8:	00002cd8 	.word	0x00002cd8
