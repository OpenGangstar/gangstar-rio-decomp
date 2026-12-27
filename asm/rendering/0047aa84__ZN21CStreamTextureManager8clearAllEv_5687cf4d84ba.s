/* _ZN21CStreamTextureManager8clearAllEv
 * CStreamTextureManager::clearAll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24824
 * Address: 0x0047aa84  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 24824
 * Status: analysis listing
 */

0047aa84 <_ZN21CStreamTextureManager8clearAllEv>:
  47aa84:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47aa88:	e280a00c 	add	sl, r0, #12	; 0xc
  47aa8c:	e24dd004 	sub	sp, sp, #4	; 0x4
  47aa90:	e1a07000 	mov	r7, r0
  47aa94:	e2809054 	add	r9, r0, #84	; 0x54
  47aa98:	e1a0000a 	mov	r0, sl
  47aa9c:	eb1201e8 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47aaa0:	e1a05007 	mov	r5, r7
  47aaa4:	e1a00009 	mov	r0, r9
  47aaa8:	e287b094 	add	fp, r7, #148	; 0x94
  47aaac:	eb1201e4 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47aab0:	e1a0000b 	mov	r0, fp
  47aab4:	eb1201e2 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  47aab8:	e5b5003c 	ldr	r0, [r5, #60]!
  47aabc:	e1500005 	cmp	r0, r5
  47aac0:	0a000005 	beq	47aadc <_ZN21CStreamTextureManager8clearAllEv+0x58>
  47aac4:	e5904000 	ldr	r4, [r0]
  47aac8:	ebfc46e5 	bl	38c664 <_ZdlPv>
  47aacc:	e1540005 	cmp	r4, r5
  47aad0:	e1a00004 	mov	r0, r4
  47aad4:	1afffffa 	bne	47aac4 <_ZN21CStreamTextureManager8clearAllEv+0x40>
  47aad8:	e1a00005 	mov	r0, r5
  47aadc:	e1a05007 	mov	r5, r7
  47aae0:	e5870040 	str	r0, [r7, #64]
  47aae4:	e587003c 	str	r0, [r7, #60]
  47aae8:	e5b50044 	ldr	r0, [r5, #68]!
  47aaec:	e1550000 	cmp	r5, r0
  47aaf0:	0a000004 	beq	47ab08 <_ZN21CStreamTextureManager8clearAllEv+0x84>
  47aaf4:	e5904000 	ldr	r4, [r0]
  47aaf8:	ebfc46d9 	bl	38c664 <_ZdlPv>
  47aafc:	e1550004 	cmp	r5, r4
  47ab00:	e1a00004 	mov	r0, r4
  47ab04:	1afffffa 	bne	47aaf4 <_ZN21CStreamTextureManager8clearAllEv+0x70>
  47ab08:	e1a06007 	mov	r6, r7
  47ab0c:	e5875048 	str	r5, [r7, #72]
  47ab10:	e5875044 	str	r5, [r7, #68]
  47ab14:	e5b6004c 	ldr	r0, [r6, #76]!
  47ab18:	e1500006 	cmp	r0, r6
  47ab1c:	0a000005 	beq	47ab38 <_ZN21CStreamTextureManager8clearAllEv+0xb4>
  47ab20:	e5904000 	ldr	r4, [r0]
  47ab24:	ebfc46ce 	bl	38c664 <_ZdlPv>
  47ab28:	e1540006 	cmp	r4, r6
  47ab2c:	e1a00004 	mov	r0, r4
  47ab30:	1afffffa 	bne	47ab20 <_ZN21CStreamTextureManager8clearAllEv+0x9c>
  47ab34:	e1a00006 	mov	r0, r6
  47ab38:	e1a05007 	mov	r5, r7
  47ab3c:	e5870050 	str	r0, [r7, #80]
  47ab40:	e587004c 	str	r0, [r7, #76]
  47ab44:	e5b50084 	ldr	r0, [r5, #132]!
  47ab48:	e1500005 	cmp	r0, r5
  47ab4c:	0a000005 	beq	47ab68 <_ZN21CStreamTextureManager8clearAllEv+0xe4>
  47ab50:	e5904000 	ldr	r4, [r0]
  47ab54:	ebfc46c2 	bl	38c664 <_ZdlPv>
  47ab58:	e1540005 	cmp	r4, r5
  47ab5c:	e1a00004 	mov	r0, r4
  47ab60:	1afffffa 	bne	47ab50 <_ZN21CStreamTextureManager8clearAllEv+0xcc>
  47ab64:	e1a00005 	mov	r0, r5
  47ab68:	e1a08007 	mov	r8, r7
  47ab6c:	e5870088 	str	r0, [r7, #136]
  47ab70:	e5870084 	str	r0, [r7, #132]
  47ab74:	e5b8408c 	ldr	r4, [r8, #140]!
  47ab78:	e1540008 	cmp	r4, r8
  47ab7c:	1a00000e 	bne	47abbc <_ZN21CStreamTextureManager8clearAllEv+0x138>
  47ab80:	ea000017 	b	47abe4 <_ZN21CStreamTextureManager8clearAllEv+0x160>
  47ab84:	e3a01001 	mov	r1, #1	; 0x1
  47ab88:	e1a00005 	mov	r0, r5
  47ab8c:	ebfc3039 	bl	386c78 <__aeabi_uwrite8+0x648>
  47ab90:	e3500000 	cmp	r0, #0	; 0x0
  47ab94:	1a000003 	bne	47aba8 <_ZN21CStreamTextureManager8clearAllEv+0x124>
  47ab98:	e1a00005 	mov	r0, r5
  47ab9c:	eb0b4208 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  47aba0:	e1a00005 	mov	r0, r5
  47aba4:	ebfc46ae 	bl	38c664 <_ZdlPv>
  47aba8:	e1a00004 	mov	r0, r4
  47abac:	e1a04006 	mov	r4, r6
  47abb0:	ebfc46ab 	bl	38c664 <_ZdlPv>
  47abb4:	e1560008 	cmp	r6, r8
  47abb8:	0a000009 	beq	47abe4 <_ZN21CStreamTextureManager8clearAllEv+0x160>
  47abbc:	e5945008 	ldr	r5, [r4, #8]
  47abc0:	e5946000 	ldr	r6, [r4]
  47abc4:	e3550000 	cmp	r5, #0	; 0x0
  47abc8:	0afffff6 	beq	47aba8 <_ZN21CStreamTextureManager8clearAllEv+0x124>
  47abcc:	e5953000 	ldr	r3, [r5]
  47abd0:	e3530002 	cmp	r3, #2	; 0x2
  47abd4:	1affffea 	bne	47ab84 <_ZN21CStreamTextureManager8clearAllEv+0x100>
  47abd8:	e1a00005 	mov	r0, r5
  47abdc:	eb0b4883 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  47abe0:	eaffffe7 	b	47ab84 <_ZN21CStreamTextureManager8clearAllEv+0x100>
  47abe4:	e59730c4 	ldr	r3, [r7, #196]
  47abe8:	e1a0000b 	mov	r0, fp
  47abec:	e5874090 	str	r4, [r7, #144]
  47abf0:	e587408c 	str	r4, [r7, #140]
  47abf4:	e58730c8 	str	r3, [r7, #200]
  47abf8:	eb120199 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47abfc:	e1a00009 	mov	r0, r9
  47ac00:	eb120197 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47ac04:	e1a0000a 	mov	r0, sl
  47ac08:	e28dd004 	add	sp, sp, #4	; 0x4
  47ac0c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47ac10:	ea120193 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
