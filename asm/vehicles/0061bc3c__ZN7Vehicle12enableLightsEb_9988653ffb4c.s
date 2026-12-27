/* _ZN7Vehicle12enableLightsEb
 * Vehicle::enableLights(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20745
 * Address: 0x0061bc3c  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20745
 * Status: analysis listing
 */

0061bc3c <_ZN7Vehicle12enableLightsEb>:
  61bc3c:	e92d4070 	push	{r4, r5, r6, lr}
  61bc40:	e1a05001 	mov	r5, r1
  61bc44:	e1a04000 	mov	r4, r0
  61bc48:	ebf726e6 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61bc4c:	e3550000 	cmp	r5, #0	; 0x0
  61bc50:	e1a06000 	mov	r6, r0
  61bc54:	1a000009 	bne	61bc80 <_ZN7Vehicle12enableLightsEb+0x44>
  61bc58:	e2840f7d 	add	r0, r4, #500	; 0x1f4
  61bc5c:	e1a01005 	mov	r1, r5
  61bc60:	ebfff6f3 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61bc64:	e2840f89 	add	r0, r4, #548	; 0x224
  61bc68:	e1a01005 	mov	r1, r5
  61bc6c:	ebfff6f0 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61bc70:	e2840f95 	add	r0, r4, #596	; 0x254
  61bc74:	e1a01005 	mov	r1, r5
  61bc78:	e8bd4070 	pop	{r4, r5, r6, lr}
  61bc7c:	eafff6ec 	b	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61bc80:	e59f10a8 	ldr	r1, [pc, #168]	; 61bd30 <_ZN7Vehicle12enableLightsEb+0xf4>
  61bc84:	e3a02000 	mov	r2, #0	; 0x0
  61bc88:	e1a03002 	mov	r3, r2
  61bc8c:	e79f5001 	ldr	r5, [pc, r1]
  61bc90:	e5951008 	ldr	r1, [r5, #8]
  61bc94:	e58411fc 	str	r1, [r4, #508]
  61bc98:	e595100c 	ldr	r1, [r5, #12]
  61bc9c:	e5841208 	str	r1, [r4, #520]
  61bca0:	e5951000 	ldr	r1, [r5]
  61bca4:	ebf727c4 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  61bca8:	e1a03004 	mov	r3, r4
  61bcac:	e5a301f4 	str	r0, [r3, #500]!
  61bcb0:	e1a00003 	mov	r0, r3
  61bcb4:	e5941024 	ldr	r1, [r4, #36]
  61bcb8:	ebfff6dd 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61bcbc:	e5951018 	ldr	r1, [r5, #24]
  61bcc0:	e3a02000 	mov	r2, #0	; 0x0
  61bcc4:	e1a00006 	mov	r0, r6
  61bcc8:	e1a03002 	mov	r3, r2
  61bccc:	e584122c 	str	r1, [r4, #556]
  61bcd0:	e595101c 	ldr	r1, [r5, #28]
  61bcd4:	e5841238 	str	r1, [r4, #568]
  61bcd8:	e5951010 	ldr	r1, [r5, #16]
  61bcdc:	ebf727b6 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  61bce0:	e1a03004 	mov	r3, r4
  61bce4:	e5a30224 	str	r0, [r3, #548]!
  61bce8:	e1a00003 	mov	r0, r3
  61bcec:	e5941024 	ldr	r1, [r4, #36]
  61bcf0:	ebfff6cf 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61bcf4:	e5951028 	ldr	r1, [r5, #40]
  61bcf8:	e3a02000 	mov	r2, #0	; 0x0
  61bcfc:	e1a00006 	mov	r0, r6
  61bd00:	e1a03002 	mov	r3, r2
  61bd04:	e584125c 	str	r1, [r4, #604]
  61bd08:	e595102c 	ldr	r1, [r5, #44]
  61bd0c:	e5841268 	str	r1, [r4, #616]
  61bd10:	e5951020 	ldr	r1, [r5, #32]
  61bd14:	ebf727a8 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  61bd18:	e1a03004 	mov	r3, r4
  61bd1c:	e5a30254 	str	r0, [r3, #596]!
  61bd20:	e1a00003 	mov	r0, r3
  61bd24:	e5941024 	ldr	r1, [r4, #36]
  61bd28:	e8bd4070 	pop	{r4, r5, r6, lr}
  61bd2c:	eafff6c0 	b	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61bd30:	0086b6fc 	.word	0x0086b6fc
