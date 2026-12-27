/* _ZN21CStreamTextureManager27RemoveHighResTexturesToLoadEv
 * CStreamTextureManager::RemoveHighResTexturesToLoad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16903
 * Address: 0x0047a978  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 16903
 * Status: analysis listing
 */

0047a978 <_ZN21CStreamTextureManager27RemoveHighResTexturesToLoadEv>:
  47a978:	e92d4070 	push	{r4, r5, r6, lr}
  47a97c:	e280400c 	add	r4, r0, #12	; 0xc
  47a980:	e1a05000 	mov	r5, r0
  47a984:	e1a00004 	mov	r0, r4
  47a988:	eb12022d 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47a98c:	e595503c 	ldr	r5, [r5, #60]
  47a990:	e1a00005 	mov	r0, r5
  47a994:	eb1f02a7 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a998:	e1a00005 	mov	r0, r5
  47a99c:	ebfc4730 	bl	38c664 <_ZdlPv>
  47a9a0:	e1a00004 	mov	r0, r4
  47a9a4:	e8bd4070 	pop	{r4, r5, r6, lr}
  47a9a8:	ea12022d 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
