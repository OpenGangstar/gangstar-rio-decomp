/* _ZN18TurboSoundSettingsD2Ev
 * TurboSoundSettings::~TurboSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36266
 * Address: 0x00536e2c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:TurboSoundSettings
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36266
 * Status: analysis listing
 */

00536e2c <_ZN18TurboSoundSettingsD2Ev>:
  536e2c:	e92d4070 	push	{r4, r5, r6, lr}
  536e30:	e590307c 	ldr	r3, [r0, #124]
  536e34:	e1a04000 	mov	r4, r0
  536e38:	e3530000 	cmp	r3, #0	; 0x0
  536e3c:	da000001 	ble	536e48 <_ZN18TurboSoundSettingsD2Ev+0x1c>
  536e40:	e59000f8 	ldr	r0, [r0, #248]
  536e44:	ebf955e7 	bl	38c5e8 <_Z7VoxFreePv>
  536e48:	e59430d0 	ldr	r3, [r4, #208]
  536e4c:	e28400d0 	add	r0, r4, #208	; 0xd0
  536e50:	e1a0e00f 	mov	lr, pc
  536e54:	e593f000 	ldr	pc, [r3]
  536e58:	e2845080 	add	r5, r4, #128	; 0x80
  536e5c:	e59430a8 	ldr	r3, [r4, #168]
  536e60:	e28400a8 	add	r0, r4, #168	; 0xa8
  536e64:	e1a0e00f 	mov	lr, pc
  536e68:	e593f000 	ldr	pc, [r3]
  536e6c:	e5943080 	ldr	r3, [r4, #128]
  536e70:	e1a00005 	mov	r0, r5
  536e74:	e1a0e00f 	mov	lr, pc
  536e78:	e593f000 	ldr	pc, [r3]
  536e7c:	e2840048 	add	r0, r4, #72	; 0x48
  536e80:	eb0f8579 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536e84:	e2840008 	add	r0, r4, #8	; 0x8
  536e88:	eb0f8577 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536e8c:	e1a00004 	mov	r0, r4
  536e90:	e8bd8070 	pop	{r4, r5, r6, pc}
