/* _ZN21CStreamTextureManager29RemoveHighResTexturesToReloadEv
 * CStreamTextureManager::RemoveHighResTexturesToReload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20804
 * Address: 0x0047a9e0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 20804
 * Status: analysis listing
 */

0047a9e0 <_ZN21CStreamTextureManager29RemoveHighResTexturesToReloadEv>:
  47a9e0:	e92d4070 	push	{r4, r5, r6, lr}
  47a9e4:	e280400c 	add	r4, r0, #12	; 0xc
  47a9e8:	e1a05000 	mov	r5, r0
  47a9ec:	e1a00004 	mov	r0, r4
  47a9f0:	eb120213 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47a9f4:	e595504c 	ldr	r5, [r5, #76]
  47a9f8:	e1a00005 	mov	r0, r5
  47a9fc:	eb1f028d 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47aa00:	e1a00005 	mov	r0, r5
  47aa04:	ebfc4716 	bl	38c664 <_ZdlPv>
  47aa08:	e1a00004 	mov	r0, r4
  47aa0c:	e8bd4070 	pop	{r4, r5, r6, lr}
  47aa10:	ea120213 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
