/* _ZN18TurboSoundSettingsD1Ev
 * TurboSoundSettings::~TurboSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6354
 * Address: 0x00536e94  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:TurboSoundSettings
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6354
 * Status: analysis listing
 */

00536e94 <_ZN18TurboSoundSettingsD1Ev>:
  536e94:	e92d4070 	push	{r4, r5, r6, lr}
  536e98:	e590307c 	ldr	r3, [r0, #124]
  536e9c:	e1a04000 	mov	r4, r0
  536ea0:	e3530000 	cmp	r3, #0	; 0x0
  536ea4:	da000001 	ble	536eb0 <_ZN18TurboSoundSettingsD1Ev+0x1c>
  536ea8:	e59000f8 	ldr	r0, [r0, #248]
  536eac:	ebf955cd 	bl	38c5e8 <_Z7VoxFreePv>
  536eb0:	e59430d0 	ldr	r3, [r4, #208]
  536eb4:	e28400d0 	add	r0, r4, #208	; 0xd0
  536eb8:	e1a0e00f 	mov	lr, pc
  536ebc:	e593f000 	ldr	pc, [r3]
  536ec0:	e2845080 	add	r5, r4, #128	; 0x80
  536ec4:	e59430a8 	ldr	r3, [r4, #168]
  536ec8:	e28400a8 	add	r0, r4, #168	; 0xa8
  536ecc:	e1a0e00f 	mov	lr, pc
  536ed0:	e593f000 	ldr	pc, [r3]
  536ed4:	e5943080 	ldr	r3, [r4, #128]
  536ed8:	e1a00005 	mov	r0, r5
  536edc:	e1a0e00f 	mov	lr, pc
  536ee0:	e593f000 	ldr	pc, [r3]
  536ee4:	e2840048 	add	r0, r4, #72	; 0x48
  536ee8:	eb0f855f 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536eec:	e2840008 	add	r0, r4, #8	; 0x8
  536ef0:	eb0f855d 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536ef4:	e1a00004 	mov	r0, r4
  536ef8:	e8bd8070 	pop	{r4, r5, r6, pc}
