/* _ZN18BulletTraceManagerD1Ev
 * BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35058
 * Address: 0x0048584c  Size: 0x594
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 35058
 * Status: analysis listing
 */

0048584c <_ZN18BulletTraceManagerD1Ev>:
  48584c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  485850:	e59f557c 	ldr	r5, [pc, #1404]	; 485dd4 <_ZN18BulletTraceManagerD1Ev+0x588>
  485854:	e59f357c 	ldr	r3, [pc, #1404]	; 485dd8 <_ZN18BulletTraceManagerD1Ev+0x58c>
  485858:	e2807e33 	add	r7, r0, #816	; 0x330
  48585c:	e08f5005 	add	r5, pc, r5
  485860:	e1a04000 	mov	r4, r0
  485864:	e7953003 	ldr	r3, [r5, r3]
  485868:	e2832e12 	add	r2, r3, #288	; 0x120
  48586c:	e283301c 	add	r3, r3, #28	; 0x1c
  485870:	e5802338 	str	r2, [r0, #824]
  485874:	e5803000 	str	r3, [r0]
  485878:	e5976004 	ldr	r6, [r7, #4]
  48587c:	e3560000 	cmp	r6, #0	; 0x0
  485880:	0a000007 	beq	4858a4 <_ZN18BulletTraceManagerD1Ev+0x58>
  485884:	e5963000 	ldr	r3, [r6]
  485888:	e3a01001 	mov	r1, #1	; 0x1
  48588c:	e513a00c 	ldr	sl, [r3, #-12]
  485890:	e086800a 	add	r8, r6, sl
  485894:	e2880004 	add	r0, r8, #4	; 0x4
  485898:	ebfc04f6 	bl	386c78 <__aeabi_uwrite8+0x648>
  48589c:	e3500000 	cmp	r0, #0	; 0x0
  4858a0:	0a000142 	beq	485db0 <_ZN18BulletTraceManagerD1Ev+0x564>
  4858a4:	e5946330 	ldr	r6, [r4, #816]
  4858a8:	e3560000 	cmp	r6, #0	; 0x0
  4858ac:	0a000007 	beq	4858d0 <_ZN18BulletTraceManagerD1Ev+0x84>
  4858b0:	e5963000 	ldr	r3, [r6]
  4858b4:	e3a01001 	mov	r1, #1	; 0x1
  4858b8:	e513a00c 	ldr	sl, [r3, #-12]
  4858bc:	e086800a 	add	r8, r6, sl
  4858c0:	e2880004 	add	r0, r8, #4	; 0x4
  4858c4:	ebfc04eb 	bl	386c78 <__aeabi_uwrite8+0x648>
  4858c8:	e3500000 	cmp	r0, #0	; 0x0
  4858cc:	0a00012e 	beq	485d8c <_ZN18BulletTraceManagerD1Ev+0x540>
  4858d0:	e2478008 	sub	r8, r7, #8	; 0x8
  4858d4:	e5986004 	ldr	r6, [r8, #4]
  4858d8:	e3560000 	cmp	r6, #0	; 0x0
  4858dc:	0a000007 	beq	485900 <_ZN18BulletTraceManagerD1Ev+0xb4>
  4858e0:	e5963000 	ldr	r3, [r6]
  4858e4:	e3a01001 	mov	r1, #1	; 0x1
  4858e8:	e513900c 	ldr	r9, [r3, #-12]
  4858ec:	e086a009 	add	sl, r6, r9
  4858f0:	e28a0004 	add	r0, sl, #4	; 0x4
  4858f4:	ebfc04df 	bl	386c78 <__aeabi_uwrite8+0x648>
  4858f8:	e3500000 	cmp	r0, #0	; 0x0
  4858fc:	0a000119 	beq	485d68 <_ZN18BulletTraceManagerD1Ev+0x51c>
  485900:	e5176008 	ldr	r6, [r7, #-8]
  485904:	e3560000 	cmp	r6, #0	; 0x0
  485908:	0a000007 	beq	48592c <_ZN18BulletTraceManagerD1Ev+0xe0>
  48590c:	e5963000 	ldr	r3, [r6]
  485910:	e3a01001 	mov	r1, #1	; 0x1
  485914:	e513a00c 	ldr	sl, [r3, #-12]
  485918:	e086700a 	add	r7, r6, sl
  48591c:	e2870004 	add	r0, r7, #4	; 0x4
  485920:	ebfc04d4 	bl	386c78 <__aeabi_uwrite8+0x648>
  485924:	e3500000 	cmp	r0, #0	; 0x0
  485928:	0a000105 	beq	485d44 <_ZN18BulletTraceManagerD1Ev+0x4f8>
  48592c:	e2487008 	sub	r7, r8, #8	; 0x8
  485930:	e5976004 	ldr	r6, [r7, #4]
  485934:	e3560000 	cmp	r6, #0	; 0x0
  485938:	0a000007 	beq	48595c <_ZN18BulletTraceManagerD1Ev+0x110>
  48593c:	e5963000 	ldr	r3, [r6]
  485940:	e3a01001 	mov	r1, #1	; 0x1
  485944:	e513900c 	ldr	r9, [r3, #-12]
  485948:	e086a009 	add	sl, r6, r9
  48594c:	e28a0004 	add	r0, sl, #4	; 0x4
  485950:	ebfc04c8 	bl	386c78 <__aeabi_uwrite8+0x648>
  485954:	e3500000 	cmp	r0, #0	; 0x0
  485958:	0a0000f0 	beq	485d20 <_ZN18BulletTraceManagerD1Ev+0x4d4>
  48595c:	e5186008 	ldr	r6, [r8, #-8]
  485960:	e3560000 	cmp	r6, #0	; 0x0
  485964:	0a000007 	beq	485988 <_ZN18BulletTraceManagerD1Ev+0x13c>
  485968:	e5963000 	ldr	r3, [r6]
  48596c:	e3a01001 	mov	r1, #1	; 0x1
  485970:	e513a00c 	ldr	sl, [r3, #-12]
  485974:	e086800a 	add	r8, r6, sl
  485978:	e2880004 	add	r0, r8, #4	; 0x4
  48597c:	ebfc04bd 	bl	386c78 <__aeabi_uwrite8+0x648>
  485980:	e3500000 	cmp	r0, #0	; 0x0
  485984:	0a0000dc 	beq	485cfc <_ZN18BulletTraceManagerD1Ev+0x4b0>
  485988:	e2478008 	sub	r8, r7, #8	; 0x8
  48598c:	e5986004 	ldr	r6, [r8, #4]
  485990:	e3560000 	cmp	r6, #0	; 0x0
  485994:	0a000007 	beq	4859b8 <_ZN18BulletTraceManagerD1Ev+0x16c>
  485998:	e5963000 	ldr	r3, [r6]
  48599c:	e3a01001 	mov	r1, #1	; 0x1
  4859a0:	e513900c 	ldr	r9, [r3, #-12]
  4859a4:	e086a009 	add	sl, r6, r9
  4859a8:	e28a0004 	add	r0, sl, #4	; 0x4
  4859ac:	ebfc04b1 	bl	386c78 <__aeabi_uwrite8+0x648>
  4859b0:	e3500000 	cmp	r0, #0	; 0x0
  4859b4:	0a0000c7 	beq	485cd8 <_ZN18BulletTraceManagerD1Ev+0x48c>
  4859b8:	e5176008 	ldr	r6, [r7, #-8]
  4859bc:	e3560000 	cmp	r6, #0	; 0x0
  4859c0:	0a000007 	beq	4859e4 <_ZN18BulletTraceManagerD1Ev+0x198>
  4859c4:	e5963000 	ldr	r3, [r6]
  4859c8:	e3a01001 	mov	r1, #1	; 0x1
  4859cc:	e513a00c 	ldr	sl, [r3, #-12]
  4859d0:	e086700a 	add	r7, r6, sl
  4859d4:	e2870004 	add	r0, r7, #4	; 0x4
  4859d8:	ebfc04a6 	bl	386c78 <__aeabi_uwrite8+0x648>
  4859dc:	e3500000 	cmp	r0, #0	; 0x0
  4859e0:	0a0000b3 	beq	485cb4 <_ZN18BulletTraceManagerD1Ev+0x468>
  4859e4:	e2487008 	sub	r7, r8, #8	; 0x8
  4859e8:	e5976004 	ldr	r6, [r7, #4]
  4859ec:	e3560000 	cmp	r6, #0	; 0x0
  4859f0:	0a000007 	beq	485a14 <_ZN18BulletTraceManagerD1Ev+0x1c8>
  4859f4:	e5963000 	ldr	r3, [r6]
  4859f8:	e3a01001 	mov	r1, #1	; 0x1
  4859fc:	e513900c 	ldr	r9, [r3, #-12]
  485a00:	e086a009 	add	sl, r6, r9
  485a04:	e28a0004 	add	r0, sl, #4	; 0x4
  485a08:	ebfc049a 	bl	386c78 <__aeabi_uwrite8+0x648>
  485a0c:	e3500000 	cmp	r0, #0	; 0x0
  485a10:	0a00009e 	beq	485c90 <_ZN18BulletTraceManagerD1Ev+0x444>
  485a14:	e5186008 	ldr	r6, [r8, #-8]
  485a18:	e3560000 	cmp	r6, #0	; 0x0
  485a1c:	0a000007 	beq	485a40 <_ZN18BulletTraceManagerD1Ev+0x1f4>
  485a20:	e5963000 	ldr	r3, [r6]
  485a24:	e3a01001 	mov	r1, #1	; 0x1
  485a28:	e513a00c 	ldr	sl, [r3, #-12]
  485a2c:	e086800a 	add	r8, r6, sl
  485a30:	e2880004 	add	r0, r8, #4	; 0x4
  485a34:	ebfc048f 	bl	386c78 <__aeabi_uwrite8+0x648>
  485a38:	e3500000 	cmp	r0, #0	; 0x0
  485a3c:	0a00008a 	beq	485c6c <_ZN18BulletTraceManagerD1Ev+0x420>
  485a40:	e2478008 	sub	r8, r7, #8	; 0x8
  485a44:	e5986004 	ldr	r6, [r8, #4]
  485a48:	e3560000 	cmp	r6, #0	; 0x0
  485a4c:	0a000007 	beq	485a70 <_ZN18BulletTraceManagerD1Ev+0x224>
  485a50:	e5963000 	ldr	r3, [r6]
  485a54:	e3a01001 	mov	r1, #1	; 0x1
  485a58:	e513900c 	ldr	r9, [r3, #-12]
  485a5c:	e086a009 	add	sl, r6, r9
  485a60:	e28a0004 	add	r0, sl, #4	; 0x4
  485a64:	ebfc0483 	bl	386c78 <__aeabi_uwrite8+0x648>
  485a68:	e3500000 	cmp	r0, #0	; 0x0
  485a6c:	0a000075 	beq	485c48 <_ZN18BulletTraceManagerD1Ev+0x3fc>
  485a70:	e5176008 	ldr	r6, [r7, #-8]
  485a74:	e3560000 	cmp	r6, #0	; 0x0
  485a78:	0a000007 	beq	485a9c <_ZN18BulletTraceManagerD1Ev+0x250>
  485a7c:	e5963000 	ldr	r3, [r6]
  485a80:	e3a01001 	mov	r1, #1	; 0x1
  485a84:	e513a00c 	ldr	sl, [r3, #-12]
  485a88:	e086700a 	add	r7, r6, sl
  485a8c:	e2870004 	add	r0, r7, #4	; 0x4
  485a90:	ebfc0478 	bl	386c78 <__aeabi_uwrite8+0x648>
  485a94:	e3500000 	cmp	r0, #0	; 0x0
  485a98:	0a000061 	beq	485c24 <_ZN18BulletTraceManagerD1Ev+0x3d8>
  485a9c:	e2487008 	sub	r7, r8, #8	; 0x8
  485aa0:	e5976004 	ldr	r6, [r7, #4]
  485aa4:	e3560000 	cmp	r6, #0	; 0x0
  485aa8:	0a000007 	beq	485acc <_ZN18BulletTraceManagerD1Ev+0x280>
  485aac:	e5963000 	ldr	r3, [r6]
  485ab0:	e3a01001 	mov	r1, #1	; 0x1
  485ab4:	e513900c 	ldr	r9, [r3, #-12]
  485ab8:	e086a009 	add	sl, r6, r9
  485abc:	e28a0004 	add	r0, sl, #4	; 0x4
  485ac0:	ebfc046c 	bl	386c78 <__aeabi_uwrite8+0x648>
  485ac4:	e3500000 	cmp	r0, #0	; 0x0
  485ac8:	0a00004c 	beq	485c00 <_ZN18BulletTraceManagerD1Ev+0x3b4>
  485acc:	e5186008 	ldr	r6, [r8, #-8]
  485ad0:	e3560000 	cmp	r6, #0	; 0x0
  485ad4:	0a000007 	beq	485af8 <_ZN18BulletTraceManagerD1Ev+0x2ac>
  485ad8:	e5963000 	ldr	r3, [r6]
  485adc:	e3a01001 	mov	r1, #1	; 0x1
  485ae0:	e513a00c 	ldr	sl, [r3, #-12]
  485ae4:	e086800a 	add	r8, r6, sl
  485ae8:	e2880004 	add	r0, r8, #4	; 0x4
  485aec:	ebfc0461 	bl	386c78 <__aeabi_uwrite8+0x648>
  485af0:	e3500000 	cmp	r0, #0	; 0x0
  485af4:	0a000038 	beq	485bdc <_ZN18BulletTraceManagerD1Ev+0x390>
  485af8:	e5176004 	ldr	r6, [r7, #-4]
  485afc:	e3560000 	cmp	r6, #0	; 0x0
  485b00:	0a000007 	beq	485b24 <_ZN18BulletTraceManagerD1Ev+0x2d8>
  485b04:	e5963000 	ldr	r3, [r6]
  485b08:	e3a01001 	mov	r1, #1	; 0x1
  485b0c:	e513a00c 	ldr	sl, [r3, #-12]
  485b10:	e086800a 	add	r8, r6, sl
  485b14:	e2880004 	add	r0, r8, #4	; 0x4
  485b18:	ebfc0456 	bl	386c78 <__aeabi_uwrite8+0x648>
  485b1c:	e3500000 	cmp	r0, #0	; 0x0
  485b20:	0a000024 	beq	485bb8 <_ZN18BulletTraceManagerD1Ev+0x36c>
  485b24:	e5176008 	ldr	r6, [r7, #-8]
  485b28:	e3560000 	cmp	r6, #0	; 0x0
  485b2c:	0a000007 	beq	485b50 <_ZN18BulletTraceManagerD1Ev+0x304>
  485b30:	e5963000 	ldr	r3, [r6]
  485b34:	e3a01001 	mov	r1, #1	; 0x1
  485b38:	e513800c 	ldr	r8, [r3, #-12]
  485b3c:	e0867008 	add	r7, r6, r8
  485b40:	e2870004 	add	r0, r7, #4	; 0x4
  485b44:	ebfc044b 	bl	386c78 <__aeabi_uwrite8+0x648>
  485b48:	e3500000 	cmp	r0, #0	; 0x0
  485b4c:	0a000010 	beq	485b94 <_ZN18BulletTraceManagerD1Ev+0x348>
  485b50:	e59402f4 	ldr	r0, [r4, #756]
  485b54:	e3500000 	cmp	r0, #0	; 0x0
  485b58:	0a000000 	beq	485b60 <_ZN18BulletTraceManagerD1Ev+0x314>
  485b5c:	ebfc0e9e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  485b60:	e2840e2f 	add	r0, r4, #752	; 0x2f0
  485b64:	ebfdbbd6 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  485b68:	e59402ec 	ldr	r0, [r4, #748]
  485b6c:	e3500000 	cmp	r0, #0	; 0x0
  485b70:	0a000000 	beq	485b78 <_ZN18BulletTraceManagerD1Ev+0x32c>
  485b74:	ebfe646a 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  485b78:	e59f125c 	ldr	r1, [pc, #604]	; 485ddc <_ZN18BulletTraceManagerD1Ev+0x590>
  485b7c:	e1a00004 	mov	r0, r4
  485b80:	e7951001 	ldr	r1, [r5, r1]
  485b84:	e2811004 	add	r1, r1, #4	; 0x4
  485b88:	eb08461f 	bl	69740c <_ZN6glitch5scene10ISceneNodeD2Ev>
  485b8c:	e1a00004 	mov	r0, r4
  485b90:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  485b94:	e1a00007 	mov	r0, r7
  485b98:	e7963008 	ldr	r3, [r6, r8]
  485b9c:	e1a0e00f 	mov	lr, pc
  485ba0:	e593f008 	ldr	pc, [r3, #8]
  485ba4:	e7963008 	ldr	r3, [r6, r8]
  485ba8:	e1a00007 	mov	r0, r7
  485bac:	e1a0e00f 	mov	lr, pc
  485bb0:	e593f004 	ldr	pc, [r3, #4]
  485bb4:	eaffffe5 	b	485b50 <_ZN18BulletTraceManagerD1Ev+0x304>
  485bb8:	e1a00008 	mov	r0, r8
  485bbc:	e796300a 	ldr	r3, [r6, sl]
  485bc0:	e1a0e00f 	mov	lr, pc
  485bc4:	e593f008 	ldr	pc, [r3, #8]
  485bc8:	e796300a 	ldr	r3, [r6, sl]
  485bcc:	e1a00008 	mov	r0, r8
  485bd0:	e1a0e00f 	mov	lr, pc
  485bd4:	e593f004 	ldr	pc, [r3, #4]
  485bd8:	eaffffd1 	b	485b24 <_ZN18BulletTraceManagerD1Ev+0x2d8>
  485bdc:	e1a00008 	mov	r0, r8
  485be0:	e796300a 	ldr	r3, [r6, sl]
  485be4:	e1a0e00f 	mov	lr, pc
  485be8:	e593f008 	ldr	pc, [r3, #8]
  485bec:	e796300a 	ldr	r3, [r6, sl]
  485bf0:	e1a00008 	mov	r0, r8
  485bf4:	e1a0e00f 	mov	lr, pc
  485bf8:	e593f004 	ldr	pc, [r3, #4]
  485bfc:	eaffffbd 	b	485af8 <_ZN18BulletTraceManagerD1Ev+0x2ac>
  485c00:	e1a0000a 	mov	r0, sl
  485c04:	e7963009 	ldr	r3, [r6, r9]
  485c08:	e1a0e00f 	mov	lr, pc
  485c0c:	e593f008 	ldr	pc, [r3, #8]
  485c10:	e7963009 	ldr	r3, [r6, r9]
  485c14:	e1a0000a 	mov	r0, sl
  485c18:	e1a0e00f 	mov	lr, pc
  485c1c:	e593f004 	ldr	pc, [r3, #4]
  485c20:	eaffffa9 	b	485acc <_ZN18BulletTraceManagerD1Ev+0x280>
  485c24:	e1a00007 	mov	r0, r7
  485c28:	e796300a 	ldr	r3, [r6, sl]
  485c2c:	e1a0e00f 	mov	lr, pc
  485c30:	e593f008 	ldr	pc, [r3, #8]
  485c34:	e796300a 	ldr	r3, [r6, sl]
  485c38:	e1a00007 	mov	r0, r7
  485c3c:	e1a0e00f 	mov	lr, pc
  485c40:	e593f004 	ldr	pc, [r3, #4]
  485c44:	eaffff94 	b	485a9c <_ZN18BulletTraceManagerD1Ev+0x250>
  485c48:	e1a0000a 	mov	r0, sl
  485c4c:	e7963009 	ldr	r3, [r6, r9]
  485c50:	e1a0e00f 	mov	lr, pc
  485c54:	e593f008 	ldr	pc, [r3, #8]
  485c58:	e7963009 	ldr	r3, [r6, r9]
  485c5c:	e1a0000a 	mov	r0, sl
  485c60:	e1a0e00f 	mov	lr, pc
  485c64:	e593f004 	ldr	pc, [r3, #4]
  485c68:	eaffff80 	b	485a70 <_ZN18BulletTraceManagerD1Ev+0x224>
  485c6c:	e1a00008 	mov	r0, r8
  485c70:	e796300a 	ldr	r3, [r6, sl]
  485c74:	e1a0e00f 	mov	lr, pc
  485c78:	e593f008 	ldr	pc, [r3, #8]
  485c7c:	e796300a 	ldr	r3, [r6, sl]
  485c80:	e1a00008 	mov	r0, r8
  485c84:	e1a0e00f 	mov	lr, pc
  485c88:	e593f004 	ldr	pc, [r3, #4]
  485c8c:	eaffff6b 	b	485a40 <_ZN18BulletTraceManagerD1Ev+0x1f4>
  485c90:	e1a0000a 	mov	r0, sl
  485c94:	e7963009 	ldr	r3, [r6, r9]
  485c98:	e1a0e00f 	mov	lr, pc
  485c9c:	e593f008 	ldr	pc, [r3, #8]
  485ca0:	e7963009 	ldr	r3, [r6, r9]
  485ca4:	e1a0000a 	mov	r0, sl
  485ca8:	e1a0e00f 	mov	lr, pc
  485cac:	e593f004 	ldr	pc, [r3, #4]
  485cb0:	eaffff57 	b	485a14 <_ZN18BulletTraceManagerD1Ev+0x1c8>
  485cb4:	e1a00007 	mov	r0, r7
  485cb8:	e796300a 	ldr	r3, [r6, sl]
  485cbc:	e1a0e00f 	mov	lr, pc
  485cc0:	e593f008 	ldr	pc, [r3, #8]
  485cc4:	e796300a 	ldr	r3, [r6, sl]
  485cc8:	e1a00007 	mov	r0, r7
  485ccc:	e1a0e00f 	mov	lr, pc
  485cd0:	e593f004 	ldr	pc, [r3, #4]
  485cd4:	eaffff42 	b	4859e4 <_ZN18BulletTraceManagerD1Ev+0x198>
  485cd8:	e1a0000a 	mov	r0, sl
  485cdc:	e7963009 	ldr	r3, [r6, r9]
  485ce0:	e1a0e00f 	mov	lr, pc
  485ce4:	e593f008 	ldr	pc, [r3, #8]
  485ce8:	e7963009 	ldr	r3, [r6, r9]
  485cec:	e1a0000a 	mov	r0, sl
  485cf0:	e1a0e00f 	mov	lr, pc
  485cf4:	e593f004 	ldr	pc, [r3, #4]
  485cf8:	eaffff2e 	b	4859b8 <_ZN18BulletTraceManagerD1Ev+0x16c>
  485cfc:	e1a00008 	mov	r0, r8
  485d00:	e796300a 	ldr	r3, [r6, sl]
  485d04:	e1a0e00f 	mov	lr, pc
  485d08:	e593f008 	ldr	pc, [r3, #8]
  485d0c:	e796300a 	ldr	r3, [r6, sl]
  485d10:	e1a00008 	mov	r0, r8
  485d14:	e1a0e00f 	mov	lr, pc
  485d18:	e593f004 	ldr	pc, [r3, #4]
  485d1c:	eaffff19 	b	485988 <_ZN18BulletTraceManagerD1Ev+0x13c>
  485d20:	e1a0000a 	mov	r0, sl
  485d24:	e7963009 	ldr	r3, [r6, r9]
  485d28:	e1a0e00f 	mov	lr, pc
  485d2c:	e593f008 	ldr	pc, [r3, #8]
  485d30:	e7963009 	ldr	r3, [r6, r9]
  485d34:	e1a0000a 	mov	r0, sl
  485d38:	e1a0e00f 	mov	lr, pc
  485d3c:	e593f004 	ldr	pc, [r3, #4]
  485d40:	eaffff05 	b	48595c <_ZN18BulletTraceManagerD1Ev+0x110>
  485d44:	e1a00007 	mov	r0, r7
  485d48:	e796300a 	ldr	r3, [r6, sl]
  485d4c:	e1a0e00f 	mov	lr, pc
  485d50:	e593f008 	ldr	pc, [r3, #8]
  485d54:	e796300a 	ldr	r3, [r6, sl]
  485d58:	e1a00007 	mov	r0, r7
  485d5c:	e1a0e00f 	mov	lr, pc
  485d60:	e593f004 	ldr	pc, [r3, #4]
  485d64:	eafffef0 	b	48592c <_ZN18BulletTraceManagerD1Ev+0xe0>
  485d68:	e1a0000a 	mov	r0, sl
  485d6c:	e7963009 	ldr	r3, [r6, r9]
  485d70:	e1a0e00f 	mov	lr, pc
  485d74:	e593f008 	ldr	pc, [r3, #8]
  485d78:	e7963009 	ldr	r3, [r6, r9]
  485d7c:	e1a0000a 	mov	r0, sl
  485d80:	e1a0e00f 	mov	lr, pc
  485d84:	e593f004 	ldr	pc, [r3, #4]
  485d88:	eafffedc 	b	485900 <_ZN18BulletTraceManagerD1Ev+0xb4>
  485d8c:	e1a00008 	mov	r0, r8
  485d90:	e796300a 	ldr	r3, [r6, sl]
  485d94:	e1a0e00f 	mov	lr, pc
  485d98:	e593f008 	ldr	pc, [r3, #8]
  485d9c:	e796300a 	ldr	r3, [r6, sl]
  485da0:	e1a00008 	mov	r0, r8
  485da4:	e1a0e00f 	mov	lr, pc
  485da8:	e593f004 	ldr	pc, [r3, #4]
  485dac:	eafffec7 	b	4858d0 <_ZN18BulletTraceManagerD1Ev+0x84>
  485db0:	e1a00008 	mov	r0, r8
  485db4:	e796300a 	ldr	r3, [r6, sl]
  485db8:	e1a0e00f 	mov	lr, pc
  485dbc:	e593f008 	ldr	pc, [r3, #8]
  485dc0:	e796300a 	ldr	r3, [r6, sl]
  485dc4:	e1a00008 	mov	r0, r8
  485dc8:	e1a0e00f 	mov	lr, pc
  485dcc:	e593f004 	ldr	pc, [r3, #4]
  485dd0:	eafffeb3 	b	4858a4 <_ZN18BulletTraceManagerD1Ev+0x58>
  485dd4:	009ffc48 	.word	0x009ffc48
  485dd8:	000044a4 	.word	0x000044a4
  485ddc:	00003f44 	.word	0x00003f44
