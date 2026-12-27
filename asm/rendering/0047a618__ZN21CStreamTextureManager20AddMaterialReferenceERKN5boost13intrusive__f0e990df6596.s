/* _ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * CStreamTextureManager::AddMaterialReference(boost::intrusive_ptr<glitch::video::CMaterial> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3488
 * Address: 0x0047a618  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 3488
 * Status: analysis listing
 */

0047a618 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  47a618:	e92d4070 	push	{r4, r5, r6, lr}
  47a61c:	e1a04000 	mov	r4, r0
  47a620:	e1a05001 	mov	r5, r1
  47a624:	e5b4308c 	ldr	r3, [r4, #140]!
  47a628:	e1530004 	cmp	r3, r4
  47a62c:	0a000009 	beq	47a658 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x40>
  47a630:	e5911000 	ldr	r1, [r1]
  47a634:	e5932008 	ldr	r2, [r3, #8]
  47a638:	e1520001 	cmp	r2, r1
  47a63c:	0a000005 	beq	47a658 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x40>
  47a640:	e5933000 	ldr	r3, [r3]
  47a644:	e1540003 	cmp	r4, r3
  47a648:	0a000012 	beq	47a698 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x80>
  47a64c:	e5932008 	ldr	r2, [r3, #8]
  47a650:	e1520001 	cmp	r2, r1
  47a654:	1afffff9 	bne	47a640 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x28>
  47a658:	e1540003 	cmp	r4, r3
  47a65c:	18bd8070 	popne	{r4, r5, r6, pc}
  47a660:	e3a0000c 	mov	r0, #12	; 0xc
  47a664:	ebfc47fc 	bl	38c65c <_Znwj>
  47a668:	e3700008 	cmn	r0, #8	; 0x8
  47a66c:	e1a06000 	mov	r6, r0
  47a670:	0a000004 	beq	47a688 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x70>
  47a674:	e5950000 	ldr	r0, [r5]
  47a678:	e3500000 	cmp	r0, #0	; 0x0
  47a67c:	e5860008 	str	r0, [r6, #8]
  47a680:	0a000000 	beq	47a688 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x70>
  47a684:	ebfc3bcb 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  47a688:	e1a00006 	mov	r0, r6
  47a68c:	e1a01004 	mov	r1, r4
  47a690:	e8bd4070 	pop	{r4, r5, r6, lr}
  47a694:	ea1f0361 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  47a698:	e1a03004 	mov	r3, r4
  47a69c:	e1540003 	cmp	r4, r3
  47a6a0:	18bd8070 	popne	{r4, r5, r6, pc}
  47a6a4:	eaffffed 	b	47a660 <_ZN21CStreamTextureManager20AddMaterialReferenceERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x48>
