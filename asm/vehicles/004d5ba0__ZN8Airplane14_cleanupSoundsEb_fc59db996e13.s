/* _ZN8Airplane14_cleanupSoundsEb
 * Airplane::_cleanupSounds(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19556
 * Address: 0x004d5ba0  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 19556
 * Status: analysis listing
 */

004d5ba0 <_ZN8Airplane14_cleanupSoundsEb>:
  4d5ba0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4d5ba4:	e24dd004 	sub	sp, sp, #4	; 0x4
  4d5ba8:	e1a04000 	mov	r4, r0
  4d5bac:	eb054500 	bl	626fb4 <_ZN7Vehicle14_cleanupSoundsEb>
  4d5bb0:	e59f3150 	ldr	r3, [pc, #336]	; 4d5d08 <_ZN8Airplane14_cleanupSoundsEb+0x168>
  4d5bb4:	e79f6003 	ldr	r6, [pc, r3]
  4d5bb8:	e5965000 	ldr	r5, [r6]
  4d5bbc:	e3550000 	cmp	r5, #0	; 0x0
  4d5bc0:	0a000043 	beq	4d5cd4 <_ZN8Airplane14_cleanupSoundsEb+0x134>
  4d5bc4:	e284ad21 	add	sl, r4, #2112	; 0x840
  4d5bc8:	e3002000 	movw	r2, #0	; 0x0
  4d5bcc:	e1a00005 	mov	r0, r5
  4d5bd0:	e1a0100a 	mov	r1, sl
  4d5bd4:	e2848e86 	add	r8, r4, #2144	; 0x860
  4d5bd8:	e3442080 	movt	r2, #16512	; 0x4080
  4d5bdc:	eb01ae38 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5be0:	e2888008 	add	r8, r8, #8	; 0x8
  4d5be4:	e3002000 	movw	r2, #0	; 0x0
  4d5be8:	e1a00005 	mov	r0, r5
  4d5bec:	e1a01008 	mov	r1, r8
  4d5bf0:	e3442080 	movt	r2, #16512	; 0x4080
  4d5bf4:	eb01ae32 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5bf8:	e2849e89 	add	r9, r4, #2192	; 0x890
  4d5bfc:	e3002000 	movw	r2, #0	; 0x0
  4d5c00:	e1a00005 	mov	r0, r5
  4d5c04:	e1a01009 	mov	r1, r9
  4d5c08:	e2847e8b 	add	r7, r4, #2224	; 0x8b0
  4d5c0c:	e3442080 	movt	r2, #16512	; 0x4080
  4d5c10:	e2877008 	add	r7, r7, #8	; 0x8
  4d5c14:	eb01ae2a 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5c18:	e3002000 	movw	r2, #0	; 0x0
  4d5c1c:	e1a00005 	mov	r0, r5
  4d5c20:	e1a01007 	mov	r1, r7
  4d5c24:	e3442080 	movt	r2, #16512	; 0x4080
  4d5c28:	e284be8e 	add	fp, r4, #2272	; 0x8e0
  4d5c2c:	eb01ae24 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5c30:	e3002000 	movw	r2, #0	; 0x0
  4d5c34:	e1a00005 	mov	r0, r5
  4d5c38:	e1a0100b 	mov	r1, fp
  4d5c3c:	e2846c09 	add	r6, r4, #2304	; 0x900
  4d5c40:	e3442080 	movt	r2, #16512	; 0x4080
  4d5c44:	eb01ae1e 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5c48:	e2866008 	add	r6, r6, #8	; 0x8
  4d5c4c:	e3002000 	movw	r2, #0	; 0x0
  4d5c50:	e1a00005 	mov	r0, r5
  4d5c54:	e1a01006 	mov	r1, r6
  4d5c58:	e3442080 	movt	r2, #16512	; 0x4080
  4d5c5c:	eb01ae18 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5c60:	e2844e93 	add	r4, r4, #2352	; 0x930
  4d5c64:	e3002000 	movw	r2, #0	; 0x0
  4d5c68:	e1a00005 	mov	r0, r5
  4d5c6c:	e3442080 	movt	r2, #16512	; 0x4080
  4d5c70:	e1a01004 	mov	r1, r4
  4d5c74:	eb01ae12 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5c78:	e1a00005 	mov	r0, r5
  4d5c7c:	e1a0100a 	mov	r1, sl
  4d5c80:	eb01ad72 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5c84:	e1a00005 	mov	r0, r5
  4d5c88:	e1a01008 	mov	r1, r8
  4d5c8c:	eb01ad6f 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5c90:	e1a00005 	mov	r0, r5
  4d5c94:	e1a01009 	mov	r1, r9
  4d5c98:	eb01ad6c 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5c9c:	e1a00005 	mov	r0, r5
  4d5ca0:	e1a01007 	mov	r1, r7
  4d5ca4:	eb01ad69 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5ca8:	e1a00005 	mov	r0, r5
  4d5cac:	e1a0100b 	mov	r1, fp
  4d5cb0:	eb01ad66 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5cb4:	e1a00005 	mov	r0, r5
  4d5cb8:	e1a01006 	mov	r1, r6
  4d5cbc:	eb01ad63 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5cc0:	e1a00005 	mov	r0, r5
  4d5cc4:	e1a01004 	mov	r1, r4
  4d5cc8:	e28dd004 	add	sp, sp, #4	; 0x4
  4d5ccc:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4d5cd0:	ea01ad5e 	b	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4d5cd4:	eb10ea7f 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4d5cd8:	e59f102c 	ldr	r1, [pc, #44]	; 4d5d0c <_ZN8Airplane14_cleanupSoundsEb+0x16c>
  4d5cdc:	e30021df 	movw	r2, #479	; 0x1df
  4d5ce0:	e3a03001 	mov	r3, #1	; 0x1
  4d5ce4:	e08f1001 	add	r1, pc, r1
  4d5ce8:	e1a07000 	mov	r7, r0
  4d5cec:	e3a00f56 	mov	r0, #344	; 0x158
  4d5cf0:	ebfad96d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d5cf4:	e1a01007 	mov	r1, r7
  4d5cf8:	e1a05000 	mov	r5, r0
  4d5cfc:	eb01aa43 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4d5d00:	e5865000 	str	r5, [r6]
  4d5d04:	eaffffae 	b	4d5bc4 <_ZN8Airplane14_cleanupSoundsEb+0x24>
  4d5d08:	009b13c4 	.word	0x009b13c4
  4d5d0c:	00854254 	.word	0x00854254
