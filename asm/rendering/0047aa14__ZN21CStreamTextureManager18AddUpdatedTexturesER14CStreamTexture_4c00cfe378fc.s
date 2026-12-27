/* _ZN21CStreamTextureManager18AddUpdatedTexturesER14CStreamTexture
 * CStreamTextureManager::AddUpdatedTextures(CStreamTexture&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32062
 * Address: 0x0047aa14  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 32062
 * Status: analysis listing
 */

0047aa14 <_ZN21CStreamTextureManager18AddUpdatedTexturesER14CStreamTexture>:
  47aa14:	e92d4070 	push	{r4, r5, r6, lr}
  47aa18:	e2804054 	add	r4, r0, #84	; 0x54
  47aa1c:	e2805084 	add	r5, r0, #132	; 0x84
  47aa20:	e1a00004 	mov	r0, r4
  47aa24:	e1a06001 	mov	r6, r1
  47aa28:	eb120205 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47aa2c:	e3a0000c 	mov	r0, #12	; 0xc
  47aa30:	ebfc4709 	bl	38c65c <_Znwj>
  47aa34:	e1a01005 	mov	r1, r5
  47aa38:	e3700008 	cmn	r0, #8	; 0x8
  47aa3c:	15806008 	strne	r6, [r0, #8]
  47aa40:	eb1f0276 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  47aa44:	e1a00004 	mov	r0, r4
  47aa48:	e8bd4070 	pop	{r4, r5, r6, lr}
  47aa4c:	ea120204 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
