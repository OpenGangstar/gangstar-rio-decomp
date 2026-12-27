/* _ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh
 * CStreamTextureManager::AddHighResTexturesToUnload(CStreamTexture&, boost::intrusive_ptr<glitch::video::CMaterial> const&, unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22828
 * Address: 0x0047a890  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 22828
 * Status: analysis listing
 */

0047a890 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>:
  47a890:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47a894:	e1a07002 	mov	r7, r2
  47a898:	e280600c 	add	r6, r0, #12	; 0xc
  47a89c:	e24dd008 	sub	sp, sp, #8	; 0x8
  47a8a0:	e1a05000 	mov	r5, r0
  47a8a4:	e1a00006 	mov	r0, r6
  47a8a8:	e1a04001 	mov	r4, r1
  47a8ac:	e1a08003 	mov	r8, r3
  47a8b0:	eb120263 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47a8b4:	e5970000 	ldr	r0, [r7]
  47a8b8:	e3500000 	cmp	r0, #0	; 0x0
  47a8bc:	e58d0004 	str	r0, [sp, #4]
  47a8c0:	0a000001 	beq	47a8cc <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x3c>
  47a8c4:	e3a01001 	mov	r1, #1	; 0x1
  47a8c8:	ebfc30dc 	bl	386c40 <__aeabi_uwrite8+0x610>
  47a8cc:	e1a00004 	mov	r0, r4
  47a8d0:	e1a02008 	mov	r2, r8
  47a8d4:	e28d1004 	add	r1, sp, #4	; 0x4
  47a8d8:	ebfff2d6 	bl	477438 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>
  47a8dc:	e59d0004 	ldr	r0, [sp, #4]
  47a8e0:	e3500000 	cmp	r0, #0	; 0x0
  47a8e4:	0a000000 	beq	47a8ec <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x5c>
  47a8e8:	ebfe910d 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  47a8ec:	e1a01007 	mov	r1, r7
  47a8f0:	e1a00005 	mov	r0, r5
  47a8f4:	ebffff6b 	bl	47a6a8 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>
  47a8f8:	e1d418b0 	ldrh	r1, [r4, #128]
  47a8fc:	e3510001 	cmp	r1, #1	; 0x1
  47a900:	0a000005 	beq	47a91c <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x8c>
  47a904:	e3510000 	cmp	r1, #0	; 0x0
  47a908:	1a00000f 	bne	47a94c <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xbc>
  47a90c:	e1a00006 	mov	r0, r6
  47a910:	eb120253 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47a914:	e28dd008 	add	sp, sp, #8	; 0x8
  47a918:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47a91c:	e5b53044 	ldr	r3, [r5, #68]!
  47a920:	e1530005 	cmp	r3, r5
  47a924:	0a000006 	beq	47a944 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xb4>
  47a928:	e5932008 	ldr	r2, [r3, #8]
  47a92c:	e1540002 	cmp	r4, r2
  47a930:	0a000003 	beq	47a944 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xb4>
  47a934:	e5933000 	ldr	r3, [r3]
  47a938:	e1550003 	cmp	r5, r3
  47a93c:	1afffff9 	bne	47a928 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x98>
  47a940:	e1a03005 	mov	r3, r5
  47a944:	e1550003 	cmp	r5, r3
  47a948:	0a000002 	beq	47a958 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xc8>
  47a94c:	e2411001 	sub	r1, r1, #1	; 0x1
  47a950:	e1c418b0 	strh	r1, [r4, #128]
  47a954:	eaffffec 	b	47a90c <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x7c>
  47a958:	e3a0000c 	mov	r0, #12	; 0xc
  47a95c:	ebfc473e 	bl	38c65c <_Znwj>
  47a960:	e1a01005 	mov	r1, r5
  47a964:	e3700008 	cmn	r0, #8	; 0x8
  47a968:	15804008 	strne	r4, [r0, #8]
  47a96c:	eb1f02ab 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  47a970:	e1d418b0 	ldrh	r1, [r4, #128]
  47a974:	eaffffe2 	b	47a904 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x74>
