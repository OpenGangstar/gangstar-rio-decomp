/* _ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * CStreamTextureManager::RemoveMaterialReference(boost::intrusive_ptr<glitch::video::CMaterial> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12377
 * Address: 0x0047a6a8  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 12377
 * Status: analysis listing
 */

0047a6a8 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  47a6a8:	e92d4010 	push	{r4, lr}
  47a6ac:	e5b0408c 	ldr	r4, [r0, #140]!
  47a6b0:	e1540000 	cmp	r4, r0
  47a6b4:	0a000009 	beq	47a6e0 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x38>
  47a6b8:	e5912000 	ldr	r2, [r1]
  47a6bc:	e5943008 	ldr	r3, [r4, #8]
  47a6c0:	e1530002 	cmp	r3, r2
  47a6c4:	0a000005 	beq	47a6e0 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x38>
  47a6c8:	e5944000 	ldr	r4, [r4]
  47a6cc:	e1500004 	cmp	r0, r4
  47a6d0:	0a00000d 	beq	47a70c <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x64>
  47a6d4:	e5943008 	ldr	r3, [r4, #8]
  47a6d8:	e1530002 	cmp	r3, r2
  47a6dc:	1afffff9 	bne	47a6c8 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x20>
  47a6e0:	e1500004 	cmp	r0, r4
  47a6e4:	08bd8010 	popeq	{r4, pc}
  47a6e8:	e1a00004 	mov	r0, r4
  47a6ec:	eb1f0351 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a6f0:	e5940008 	ldr	r0, [r4, #8]
  47a6f4:	e3500000 	cmp	r0, #0	; 0x0
  47a6f8:	0a000000 	beq	47a700 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x58>
  47a6fc:	ebfe9188 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  47a700:	e1a00004 	mov	r0, r4
  47a704:	e8bd4010 	pop	{r4, lr}
  47a708:	eafc47d5 	b	38c664 <_ZdlPv>
  47a70c:	e1a04000 	mov	r4, r0
  47a710:	e1500004 	cmp	r0, r4
  47a714:	1afffff3 	bne	47a6e8 <_ZN21CStreamTextureManager23RemoveMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x40>
  47a718:	e8bd8010 	pop	{r4, pc}
