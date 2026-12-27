/* _ZN21CStreamTextureManager21RemoveUpdatedTexturesEv
 * CStreamTextureManager::RemoveUpdatedTextures()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21496
 * Address: 0x0047aa50  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 21496
 * Status: analysis listing
 */

0047aa50 <_ZN21CStreamTextureManager21RemoveUpdatedTexturesEv>:
  47aa50:	e92d4070 	push	{r4, r5, r6, lr}
  47aa54:	e2804054 	add	r4, r0, #84	; 0x54
  47aa58:	e1a05000 	mov	r5, r0
  47aa5c:	e1a00004 	mov	r0, r4
  47aa60:	eb1201f7 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47aa64:	e5955088 	ldr	r5, [r5, #136]
  47aa68:	e1a00005 	mov	r0, r5
  47aa6c:	eb1f0271 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47aa70:	e1a00005 	mov	r0, r5
  47aa74:	ebfc46fa 	bl	38c664 <_ZdlPv>
  47aa78:	e1a00004 	mov	r0, r4
  47aa7c:	e8bd4070 	pop	{r4, r5, r6, lr}
  47aa80:	ea1201f7 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
