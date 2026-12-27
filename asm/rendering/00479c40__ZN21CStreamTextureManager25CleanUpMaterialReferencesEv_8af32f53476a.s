/* _ZN21CStreamTextureManager25CleanUpMaterialReferencesEv
 * CStreamTextureManager::CleanUpMaterialReferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5028
 * Address: 0x00479c40  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 5028
 * Status: analysis listing
 */

00479c40 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv>:
  479c40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  479c44:	e280300c 	add	r3, r0, #12	; 0xc
  479c48:	e24dd014 	sub	sp, sp, #20	; 0x14
  479c4c:	e1a04000 	mov	r4, r0
  479c50:	e1a06000 	mov	r6, r0
  479c54:	e1a00003 	mov	r0, r3
  479c58:	e58d3000 	str	r3, [sp]
  479c5c:	eb120578 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  479c60:	e59f3148 	ldr	r3, [pc, #328]	; 479db0 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x170>
  479c64:	e08f3003 	add	r3, pc, r3
  479c68:	e58d3004 	str	r3, [sp, #4]
  479c6c:	e59f3140 	ldr	r3, [pc, #320]	; 479db4 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x174>
  479c70:	e08f3003 	add	r3, pc, r3
  479c74:	e58d3008 	str	r3, [sp, #8]
  479c78:	e59f3138 	ldr	r3, [pc, #312]	; 479db8 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x178>
  479c7c:	e5b4508c 	ldr	r5, [r4, #140]!
  479c80:	e08f3003 	add	r3, pc, r3
  479c84:	e58d300c 	str	r3, [sp, #12]
  479c88:	e1540005 	cmp	r4, r5
  479c8c:	0a00003a 	beq	479d7c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x13c>
  479c90:	e5953008 	ldr	r3, [r5, #8]
  479c94:	e3530000 	cmp	r3, #0	; 0x0
  479c98:	0a00003b 	beq	479d8c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x14c>
  479c9c:	e593a000 	ldr	sl, [r3]
  479ca0:	e35a0001 	cmp	sl, #1	; 0x1
  479ca4:	01a0a005 	moveq	sl, r5
  479ca8:	11a0a004 	movne	sl, r4
  479cac:	e154000a 	cmp	r4, sl
  479cb0:	e5955000 	ldr	r5, [r5]
  479cb4:	0afffff3 	beq	479c88 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x48>
  479cb8:	e596708c 	ldr	r7, [r6, #140]
  479cbc:	e1570004 	cmp	r7, r4
  479cc0:	0afffff0 	beq	479c88 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x48>
  479cc4:	e1a0b004 	mov	fp, r4
  479cc8:	ea000002 	b	479cd8 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x98>
  479ccc:	e1580004 	cmp	r8, r4
  479cd0:	0a00001d 	beq	479d4c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x10c>
  479cd4:	e1a07008 	mov	r7, r8
  479cd8:	e5972008 	ldr	r2, [r7, #8]
  479cdc:	e59a3008 	ldr	r3, [sl, #8]
  479ce0:	e5978000 	ldr	r8, [r7]
  479ce4:	e1520003 	cmp	r2, r3
  479ce8:	1afffff7 	bne	479ccc <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x8c>
  479cec:	e15a0007 	cmp	sl, r7
  479cf0:	01a0b00a 	moveq	fp, sl
  479cf4:	0afffff4 	beq	479ccc <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x8c>
  479cf8:	e1a00007 	mov	r0, r7
  479cfc:	eb1f05cd 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  479d00:	e5979008 	ldr	r9, [r7, #8]
  479d04:	e3590000 	cmp	r9, #0	; 0x0
  479d08:	0a00000b 	beq	479d3c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0xfc>
  479d0c:	e5993000 	ldr	r3, [r9]
  479d10:	e3530002 	cmp	r3, #2	; 0x2
  479d14:	0a000022 	beq	479da4 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x164>
  479d18:	e1a00009 	mov	r0, r9
  479d1c:	e3a01001 	mov	r1, #1	; 0x1
  479d20:	ebfc33d4 	bl	386c78 <__aeabi_uwrite8+0x648>
  479d24:	e3500000 	cmp	r0, #0	; 0x0
  479d28:	1a000003 	bne	479d3c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0xfc>
  479d2c:	e1a00009 	mov	r0, r9
  479d30:	eb0b45a3 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  479d34:	e1a00009 	mov	r0, r9
  479d38:	ebfc4a49 	bl	38c664 <_ZdlPv>
  479d3c:	e1a00007 	mov	r0, r7
  479d40:	ebfc4a47 	bl	38c664 <_ZdlPv>
  479d44:	e1580004 	cmp	r8, r4
  479d48:	1affffe1 	bne	479cd4 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x94>
  479d4c:	e15b0004 	cmp	fp, r4
  479d50:	0affffcc 	beq	479c88 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x48>
  479d54:	e1a0000b 	mov	r0, fp
  479d58:	eb1f05b6 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  479d5c:	e59b0008 	ldr	r0, [fp, #8]
  479d60:	e3500000 	cmp	r0, #0	; 0x0
  479d64:	0a000000 	beq	479d6c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x12c>
  479d68:	ebfe93ed 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  479d6c:	e1a0000b 	mov	r0, fp
  479d70:	ebfc4a3b 	bl	38c664 <_ZdlPv>
  479d74:	e1540005 	cmp	r4, r5
  479d78:	1affffc4 	bne	479c90 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x50>
  479d7c:	e59d0000 	ldr	r0, [sp]
  479d80:	e28dd014 	add	sp, sp, #20	; 0x14
  479d84:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  479d88:	ea120535 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  479d8c:	e59d300c 	ldr	r3, [sp, #12]
  479d90:	e3a010a6 	mov	r1, #166	; 0xa6
  479d94:	e99d0005 	ldmib	sp, {r0, r2}
  479d98:	ebfbdd78 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479d9c:	e5953008 	ldr	r3, [r5, #8]
  479da0:	eaffffbd 	b	479c9c <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0x5c>
  479da4:	e1a00009 	mov	r0, r9
  479da8:	eb0b4c10 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  479dac:	eaffffd9 	b	479d18 <_ZN21CStreamTextureManager25CleanUpMaterialReferencesEv+0xd8>
  479db0:	008b0130 	.word	0x008b0130
  479db4:	008bfac4 	.word	0x008bfac4
  479db8:	008b0150 	.word	0x008b0150
