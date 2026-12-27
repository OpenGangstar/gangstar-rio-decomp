/* _ZN7Vehicle9stopSirenEv
 * Vehicle::stopSiren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28302
 * Address: 0x00626d4c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 28302
 * Status: analysis listing
 */

00626d4c <_ZN7Vehicle9stopSirenEv>:
  626d4c:	e59f3084 	ldr	r3, [pc, #132]	; 626dd8 <_ZN7Vehicle9stopSirenEv+0x8c>
  626d50:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  626d54:	e79f5003 	ldr	r5, [pc, r3]
  626d58:	e1a04000 	mov	r4, r0
  626d5c:	e5957000 	ldr	r7, [r5]
  626d60:	e3570000 	cmp	r7, #0	; 0x0
  626d64:	0a00000e 	beq	626da4 <_ZN7Vehicle9stopSirenEv+0x58>
  626d68:	e2845e5f 	add	r5, r4, #1520	; 0x5f0
  626d6c:	e1a00007 	mov	r0, r7
  626d70:	e2855008 	add	r5, r5, #8	; 0x8
  626d74:	e1a01005 	mov	r1, r5
  626d78:	ebfc6d98 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  626d7c:	e3500000 	cmp	r0, #0	; 0x0
  626d80:	0a000003 	beq	626d94 <_ZN7Vehicle9stopSirenEv+0x48>
  626d84:	ebf5a7e9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  626d88:	e1a01005 	mov	r1, r5
  626d8c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  626d90:	ebfc69cb 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  626d94:	e5943518 	ldr	r3, [r4, #1304]
  626d98:	e3c33302 	bic	r3, r3, #134217728	; 0x8000000
  626d9c:	e5843518 	str	r3, [r4, #1304]
  626da0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  626da4:	eb0ba64b 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  626da8:	e59f102c 	ldr	r1, [pc, #44]	; 626ddc <_ZN7Vehicle9stopSirenEv+0x90>
  626dac:	e30021df 	movw	r2, #479	; 0x1df
  626db0:	e3a03001 	mov	r3, #1	; 0x1
  626db4:	e08f1001 	add	r1, pc, r1
  626db8:	e1a06000 	mov	r6, r0
  626dbc:	e3a00f56 	mov	r0, #344	; 0x158
  626dc0:	ebf59539 	bl	38c2ac <_Z11CustomAllocjPKcii>
  626dc4:	e1a01006 	mov	r1, r6
  626dc8:	e1a07000 	mov	r7, r0
  626dcc:	ebfc660f 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  626dd0:	e5857000 	str	r7, [r5]
  626dd4:	eaffffe3 	b	626d68 <_ZN7Vehicle9stopSirenEv+0x1c>
  626dd8:	00860224 	.word	0x00860224
  626ddc:	00703184 	.word	0x00703184
