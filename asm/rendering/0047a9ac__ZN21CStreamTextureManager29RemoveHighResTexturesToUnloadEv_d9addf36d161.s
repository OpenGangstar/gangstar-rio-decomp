/* _ZN21CStreamTextureManager29RemoveHighResTexturesToUnloadEv
 * CStreamTextureManager::RemoveHighResTexturesToUnload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16655
 * Address: 0x0047a9ac  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 16655
 * Status: analysis listing
 */

0047a9ac <_ZN21CStreamTextureManager29RemoveHighResTexturesToUnloadEv>:
  47a9ac:	e92d4070 	push	{r4, r5, r6, lr}
  47a9b0:	e280400c 	add	r4, r0, #12	; 0xc
  47a9b4:	e1a05000 	mov	r5, r0
  47a9b8:	e1a00004 	mov	r0, r4
  47a9bc:	eb120220 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47a9c0:	e595503c 	ldr	r5, [r5, #60]
  47a9c4:	e1a00005 	mov	r0, r5
  47a9c8:	eb1f029a 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a9cc:	e1a00005 	mov	r0, r5
  47a9d0:	ebfc4723 	bl	38c664 <_ZdlPv>
  47a9d4:	e1a00004 	mov	r0, r4
  47a9d8:	e8bd4070 	pop	{r4, r5, r6, lr}
  47a9dc:	ea120220 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
