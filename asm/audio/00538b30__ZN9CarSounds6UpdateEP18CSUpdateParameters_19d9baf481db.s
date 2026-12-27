/* _ZN9CarSounds6UpdateEP18CSUpdateParameters
 * CarSounds::Update(CSUpdateParameters*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3818
 * Address: 0x00538b30  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3818
 * Status: analysis listing
 */

00538b30 <_ZN9CarSounds6UpdateEP18CSUpdateParameters>:
  538b30:	e92d4070 	push	{r4, r5, r6, lr}
  538b34:	e1a05001 	mov	r5, r1
  538b38:	e5911000 	ldr	r1, [r1]
  538b3c:	e1a04000 	mov	r4, r0
  538b40:	e3510002 	cmp	r1, #2	; 0x2
  538b44:	e5801000 	str	r1, [r0]
  538b48:	0a00000e 	beq	538b88 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x58>
  538b4c:	e3510000 	cmp	r1, #0	; 0x0
  538b50:	1a000004 	bne	538b68 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x38>
  538b54:	e5903004 	ldr	r3, [r0, #4]
  538b58:	e3530000 	cmp	r3, #0	; 0x0
  538b5c:	1a000060 	bne	538ce4 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x1b4>
  538b60:	e5841004 	str	r1, [r4, #4]
  538b64:	e8bd8070 	pop	{r4, r5, r6, pc}
  538b68:	e3510001 	cmp	r1, #1	; 0x1
  538b6c:	1afffffb 	bne	538b60 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x30>
  538b70:	e5903004 	ldr	r3, [r0, #4]
  538b74:	e3530002 	cmp	r3, #2	; 0x2
  538b78:	1afffff8 	bne	538b60 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x30>
  538b7c:	eb0000ce 	bl	538ebc <_ZN9CarSounds14PauseAllSoundsEv>
  538b80:	e5941000 	ldr	r1, [r4]
  538b84:	eafffff5 	b	538b60 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x30>
  538b88:	edd57a04 	flds	s15, [r5, #16]
  538b8c:	e5902094 	ldr	r2, [r0, #148]
  538b90:	edc07a03 	fsts	s15, [r0, #12]
  538b94:	e595300c 	ldr	r3, [r5, #12]
  538b98:	e3a01000 	mov	r1, #0	; 0x0
  538b9c:	e5c010a0 	strb	r1, [r0, #160]
  538ba0:	e1530002 	cmp	r3, r2
  538ba4:	e5803090 	str	r3, [r0, #144]
  538ba8:	0a00000a 	beq	538bd8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xa8>
  538bac:	e5901098 	ldr	r1, [r0, #152]
  538bb0:	e1530001 	cmp	r3, r1
  538bb4:	0a000007 	beq	538bd8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xa8>
  538bb8:	e590009c 	ldr	r0, [r0, #156]
  538bbc:	e1530000 	cmp	r3, r0
  538bc0:	0a000004 	beq	538bd8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xa8>
  538bc4:	e1520001 	cmp	r2, r1
  538bc8:	0a000002 	beq	538bd8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xa8>
  538bcc:	e1520000 	cmp	r2, r0
  538bd0:	13a03001 	movne	r3, #1	; 0x1
  538bd4:	15c430a0 	strbne	r3, [r4, #160]
  538bd8:	e5d4307c 	ldrb	r3, [r4, #124]
  538bdc:	e5951008 	ldr	r1, [r5, #8]
  538be0:	e3530000 	cmp	r3, #0	; 0x0
  538be4:	e5841048 	str	r1, [r4, #72]
  538be8:	1a000035 	bne	538cc4 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x194>
  538bec:	e5943040 	ldr	r3, [r4, #64]
  538bf0:	e1530001 	cmp	r3, r1
  538bf4:	da000022 	ble	538c84 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x154>
  538bf8:	e5843048 	str	r3, [r4, #72]
  538bfc:	e1a01005 	mov	r1, r5
  538c00:	e1a00004 	mov	r0, r4
  538c04:	eb00053e 	bl	53a104 <_ZN9CarSounds29UpdateOnOffCrossFadeParameterEP18CSUpdateParameters>
  538c08:	e1a00004 	mov	r0, r4
  538c0c:	eb00033f 	bl	539910 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv>
  538c10:	e1a00004 	mov	r0, r4
  538c14:	eb000439 	bl	539d00 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv>
  538c18:	e5d43724 	ldrb	r3, [r4, #1828]
  538c1c:	e3530000 	cmp	r3, #0	; 0x0
  538c20:	1a000024 	bne	538cb8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x188>
  538c24:	e5d42794 	ldrb	r2, [r4, #1940]
  538c28:	e5d53004 	ldrb	r3, [r5, #4]
  538c2c:	e3520000 	cmp	r2, #0	; 0x0
  538c30:	e5c43795 	strb	r3, [r4, #1941]
  538c34:	1a00001c 	bne	538cac <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x17c>
  538c38:	e5d437f0 	ldrb	r3, [r4, #2032]
  538c3c:	e3530000 	cmp	r3, #0	; 0x0
  538c40:	1a000024 	bne	538cd8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x1a8>
  538c44:	e5d43850 	ldrb	r3, [r4, #2128]
  538c48:	e3530000 	cmp	r3, #0	; 0x0
  538c4c:	1a000010 	bne	538c94 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x164>
  538c50:	e5941054 	ldr	r1, [r4, #84]
  538c54:	edd47a17 	flds	s15, [r4, #92]
  538c58:	e5943074 	ldr	r3, [r4, #116]
  538c5c:	edc47a18 	fsts	s15, [r4, #96]
  538c60:	e5942048 	ldr	r2, [r4, #72]
  538c64:	e5841058 	str	r1, [r4, #88]
  538c68:	e5843078 	str	r3, [r4, #120]
  538c6c:	e5941000 	ldr	r1, [r4]
  538c70:	e595300c 	ldr	r3, [r5, #12]
  538c74:	e584204c 	str	r2, [r4, #76]
  538c78:	e5841004 	str	r1, [r4, #4]
  538c7c:	e5843094 	str	r3, [r4, #148]
  538c80:	e8bd8070 	pop	{r4, r5, r6, pc}
  538c84:	e5943044 	ldr	r3, [r4, #68]
  538c88:	e1510003 	cmp	r1, r3
  538c8c:	daffffda 	ble	538bfc <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xcc>
  538c90:	eaffffd8 	b	538bf8 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xc8>
  538c94:	e5943048 	ldr	r3, [r4, #72]
  538c98:	e1a00004 	mov	r0, r4
  538c9c:	e5843858 	str	r3, [r4, #2136]
  538ca0:	e5843854 	str	r3, [r4, #2132]
  538ca4:	eb00064c 	bl	53a5dc <_ZN9CarSounds17UpdateTurboSoundsEv>
  538ca8:	eaffffe8 	b	538c50 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x120>
  538cac:	e1a00004 	mov	r0, r4
  538cb0:	eb0005ea 	bl	53a460 <_ZN9CarSounds18UpdateStartupSoundEv>
  538cb4:	eaffffdf 	b	538c38 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x108>
  538cb8:	e1a00004 	mov	r0, r4
  538cbc:	eb000530 	bl	53a184 <_ZN9CarSounds17UpdateRumbleSoundEv>
  538cc0:	eaffffd7 	b	538c24 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xf4>
  538cc4:	e1a00004 	mov	r0, r4
  538cc8:	ebfffd27 	bl	53816c <_ZN9CarSounds15FilterRPMValuesEi>
  538ccc:	e1a01000 	mov	r1, r0
  538cd0:	e5840048 	str	r0, [r4, #72]
  538cd4:	eaffffc4 	b	538bec <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0xbc>
  538cd8:	e1a00004 	mov	r0, r4
  538cdc:	eb0002ac 	bl	539794 <_ZN9CarSounds17UpdateClutchSoundEv>
  538ce0:	eaffffd7 	b	538c44 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x114>
  538ce4:	eb00012f 	bl	5391a8 <_ZN9CarSounds13StopAllSoundsEb>
  538ce8:	e5941000 	ldr	r1, [r4]
  538cec:	eaffff9b 	b	538b60 <_ZN9CarSounds6UpdateEP18CSUpdateParameters+0x30>
