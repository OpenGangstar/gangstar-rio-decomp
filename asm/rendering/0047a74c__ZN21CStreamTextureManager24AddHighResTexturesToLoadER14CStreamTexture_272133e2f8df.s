/* _ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh
 * CStreamTextureManager::AddHighResTexturesToLoad(CStreamTexture&, boost::intrusive_ptr<glitch::video::CMaterial> const&, unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26753
 * Address: 0x0047a74c  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 26753
 * Status: analysis listing
 */

0047a74c <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>:
  47a74c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47a750:	e1a07002 	mov	r7, r2
  47a754:	e280600c 	add	r6, r0, #12	; 0xc
  47a758:	e24dd008 	sub	sp, sp, #8	; 0x8
  47a75c:	e1a05000 	mov	r5, r0
  47a760:	e1a00006 	mov	r0, r6
  47a764:	e1a04001 	mov	r4, r1
  47a768:	e1a08003 	mov	r8, r3
  47a76c:	eb1202b4 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47a770:	e5970000 	ldr	r0, [r7]
  47a774:	e3500000 	cmp	r0, #0	; 0x0
  47a778:	e58d0004 	str	r0, [sp, #4]
  47a77c:	0a000001 	beq	47a788 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x3c>
  47a780:	e3a01001 	mov	r1, #1	; 0x1
  47a784:	ebfc312d 	bl	386c40 <__aeabi_uwrite8+0x610>
  47a788:	e1a00004 	mov	r0, r4
  47a78c:	e1a02008 	mov	r2, r8
  47a790:	e28d1004 	add	r1, sp, #4	; 0x4
  47a794:	ebfff327 	bl	477438 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>
  47a798:	e59d0004 	ldr	r0, [sp, #4]
  47a79c:	e3500000 	cmp	r0, #0	; 0x0
  47a7a0:	0a000000 	beq	47a7a8 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x5c>
  47a7a4:	ebfe915e 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  47a7a8:	e1a08005 	mov	r8, r5
  47a7ac:	e1a01007 	mov	r1, r7
  47a7b0:	e1a00005 	mov	r0, r5
  47a7b4:	ebffff97 	bl	47a618 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>
  47a7b8:	e5b8303c 	ldr	r3, [r8, #60]!
  47a7bc:	e1530008 	cmp	r3, r8
  47a7c0:	0a000006 	beq	47a7e0 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x94>
  47a7c4:	e5932008 	ldr	r2, [r3, #8]
  47a7c8:	e1540002 	cmp	r4, r2
  47a7cc:	0a000003 	beq	47a7e0 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x94>
  47a7d0:	e5933000 	ldr	r3, [r3]
  47a7d4:	e1580003 	cmp	r8, r3
  47a7d8:	1afffff9 	bne	47a7c4 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x78>
  47a7dc:	e1a03008 	mov	r3, r8
  47a7e0:	e1580003 	cmp	r8, r3
  47a7e4:	0a000006 	beq	47a804 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xb8>
  47a7e8:	e1d438b0 	ldrh	r3, [r4, #128]
  47a7ec:	e1a00006 	mov	r0, r6
  47a7f0:	e2833001 	add	r3, r3, #1	; 0x1
  47a7f4:	e1c438b0 	strh	r3, [r4, #128]
  47a7f8:	eb120299 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47a7fc:	e28dd008 	add	sp, sp, #8	; 0x8
  47a800:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47a804:	e3a0000c 	mov	r0, #12	; 0xc
  47a808:	ebfc4793 	bl	38c65c <_Znwj>
  47a80c:	e1a01008 	mov	r1, r8
  47a810:	e3700008 	cmn	r0, #8	; 0x8
  47a814:	15804008 	strne	r4, [r0, #8]
  47a818:	eb1f0300 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  47a81c:	eafffff1 	b	47a7e8 <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x9c>
