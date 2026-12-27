/* _ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE
 * CStreamTextureManager::HasMaterialReference(glitch::video::CMaterial*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3944
 * Address: 0x0047a71c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 3944
 * Status: analysis listing
 */

0047a71c <_ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE>:
  47a71c:	e5b0308c 	ldr	r3, [r0, #140]!
  47a720:	ea000003 	b	47a734 <_ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE+0x18>
  47a724:	e5932008 	ldr	r2, [r3, #8]
  47a728:	e1510002 	cmp	r1, r2
  47a72c:	0a000004 	beq	47a744 <_ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE+0x28>
  47a730:	e5933000 	ldr	r3, [r3]
  47a734:	e1500003 	cmp	r0, r3
  47a738:	1afffff9 	bne	47a724 <_ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE+0x8>
  47a73c:	e3a00000 	mov	r0, #0	; 0x0
  47a740:	e12fff1e 	bx	lr
  47a744:	e3a00001 	mov	r0, #1	; 0x1
  47a748:	e12fff1e 	bx	lr
