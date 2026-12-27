/* _ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture
 * CStreamTextureManager::AddHighResTexturesToReload(CStreamTexture&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23732
 * Address: 0x0047a820  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 23732
 * Status: analysis listing
 */

0047a820 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture>:
  47a820:	e92d4070 	push	{r4, r5, r6, lr}
  47a824:	e1a05000 	mov	r5, r0
  47a828:	e280400c 	add	r4, r0, #12	; 0xc
  47a82c:	e1a06001 	mov	r6, r1
  47a830:	e1a00004 	mov	r0, r4
  47a834:	eb120282 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47a838:	e5b5304c 	ldr	r3, [r5, #76]!
  47a83c:	e1530005 	cmp	r3, r5
  47a840:	0a000006 	beq	47a860 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture+0x40>
  47a844:	e5932008 	ldr	r2, [r3, #8]
  47a848:	e1560002 	cmp	r6, r2
  47a84c:	0a000003 	beq	47a860 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture+0x40>
  47a850:	e5933000 	ldr	r3, [r3]
  47a854:	e1550003 	cmp	r5, r3
  47a858:	1afffff9 	bne	47a844 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture+0x24>
  47a85c:	e1a03005 	mov	r3, r5
  47a860:	e1550003 	cmp	r5, r3
  47a864:	0a000002 	beq	47a874 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture+0x54>
  47a868:	e1a00004 	mov	r0, r4
  47a86c:	e8bd4070 	pop	{r4, r5, r6, lr}
  47a870:	ea12027b 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47a874:	e3a0000c 	mov	r0, #12	; 0xc
  47a878:	ebfc4777 	bl	38c65c <_Znwj>
  47a87c:	e1a01005 	mov	r1, r5
  47a880:	e3700008 	cmn	r0, #8	; 0x8
  47a884:	15806008 	strne	r6, [r0, #8]
  47a888:	eb1f02e4 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  47a88c:	eafffff5 	b	47a868 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture+0x48>
