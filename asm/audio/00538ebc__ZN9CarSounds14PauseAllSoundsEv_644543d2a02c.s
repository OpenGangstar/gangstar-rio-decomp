/* _ZN9CarSounds14PauseAllSoundsEv
 * CarSounds::PauseAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29553
 * Address: 0x00538ebc  Size: 0x25c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29553
 * Status: analysis listing
 */

00538ebc <_ZN9CarSounds14PauseAllSoundsEv>:
  538ebc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  538ec0:	e5d03008 	ldrb	r3, [r0, #8]
  538ec4:	e1a04000 	mov	r4, r0
  538ec8:	e3530000 	cmp	r3, #0	; 0x0
  538ecc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  538ed0:	eb0f5e00 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  538ed4:	e59430a4 	ldr	r3, [r4, #164]
  538ed8:	e3530000 	cmp	r3, #0	; 0x0
  538edc:	e1a06000 	mov	r6, r0
  538ee0:	da000014 	ble	538f38 <_ZN9CarSounds14PauseAllSoundsEv+0x7c>
  538ee4:	e3a05000 	mov	r5, #0	; 0x0
  538ee8:	ea000002 	b	538ef8 <_ZN9CarSounds14PauseAllSoundsEv+0x3c>
  538eec:	e59430a4 	ldr	r3, [r4, #164]
  538ef0:	e1530005 	cmp	r3, r5
  538ef4:	da00000f 	ble	538f38 <_ZN9CarSounds14PauseAllSoundsEv+0x7c>
  538ef8:	e0857105 	add	r7, r5, r5, lsl #2
  538efc:	e1a00006 	mov	r0, r6
  538f00:	e2855001 	add	r5, r5, #1	; 0x1
  538f04:	e0847187 	add	r7, r4, r7, lsl #3
  538f08:	e2877f8e 	add	r7, r7, #568	; 0x238
  538f0c:	e1a01007 	mov	r1, r7
  538f10:	eb0f6130 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  538f14:	e3500000 	cmp	r0, #0	; 0x0
  538f18:	0afffff3 	beq	538eec <_ZN9CarSounds14PauseAllSoundsEv+0x30>
  538f1c:	e1a01007 	mov	r1, r7
  538f20:	e1a00006 	mov	r0, r6
  538f24:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  538f28:	eb0f60c6 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  538f2c:	e59430a4 	ldr	r3, [r4, #164]
  538f30:	e1530005 	cmp	r3, r5
  538f34:	caffffef 	bgt	538ef8 <_ZN9CarSounds14PauseAllSoundsEv+0x3c>
  538f38:	e59433e4 	ldr	r3, [r4, #996]
  538f3c:	e3530000 	cmp	r3, #0	; 0x0
  538f40:	da000016 	ble	538fa0 <_ZN9CarSounds14PauseAllSoundsEv+0xe4>
  538f44:	e3a05000 	mov	r5, #0	; 0x0
  538f48:	ea000002 	b	538f58 <_ZN9CarSounds14PauseAllSoundsEv+0x9c>
  538f4c:	e59433e4 	ldr	r3, [r4, #996]
  538f50:	e1530005 	cmp	r3, r5
  538f54:	da000011 	ble	538fa0 <_ZN9CarSounds14PauseAllSoundsEv+0xe4>
  538f58:	e0857105 	add	r7, r5, r5, lsl #2
  538f5c:	e1a00006 	mov	r0, r6
  538f60:	e2855001 	add	r5, r5, #1	; 0x1
  538f64:	e1a07187 	lsl	r7, r7, #3
  538f68:	e2877e57 	add	r7, r7, #1392	; 0x570
  538f6c:	e2877008 	add	r7, r7, #8	; 0x8
  538f70:	e0847007 	add	r7, r4, r7
  538f74:	e1a01007 	mov	r1, r7
  538f78:	eb0f6116 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  538f7c:	e3500000 	cmp	r0, #0	; 0x0
  538f80:	0afffff1 	beq	538f4c <_ZN9CarSounds14PauseAllSoundsEv+0x90>
  538f84:	e1a01007 	mov	r1, r7
  538f88:	e1a00006 	mov	r0, r6
  538f8c:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  538f90:	eb0f60ac 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  538f94:	e59433e4 	ldr	r3, [r4, #996]
  538f98:	e1530005 	cmp	r3, r5
  538f9c:	caffffed 	bgt	538f58 <_ZN9CarSounds14PauseAllSoundsEv+0x9c>
  538fa0:	e5d43794 	ldrb	r3, [r4, #1940]
  538fa4:	e3530000 	cmp	r3, #0	; 0x0
  538fa8:	1a000026 	bne	539048 <_ZN9CarSounds14PauseAllSoundsEv+0x18c>
  538fac:	e5d43724 	ldrb	r3, [r4, #1828]
  538fb0:	e3530000 	cmp	r3, #0	; 0x0
  538fb4:	1a000031 	bne	539080 <_ZN9CarSounds14PauseAllSoundsEv+0x1c4>
  538fb8:	e5d437f0 	ldrb	r3, [r4, #2032]
  538fbc:	e3530000 	cmp	r3, #0	; 0x0
  538fc0:	0a000002 	beq	538fd0 <_ZN9CarSounds14PauseAllSoundsEv+0x114>
  538fc4:	e5943848 	ldr	r3, [r4, #2120]
  538fc8:	e3530001 	cmp	r3, #1	; 0x1
  538fcc:	0a000036 	beq	5390ac <_ZN9CarSounds14PauseAllSoundsEv+0x1f0>
  538fd0:	e5d43850 	ldrb	r3, [r4, #2128]
  538fd4:	e3530000 	cmp	r3, #0	; 0x0
  538fd8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  538fdc:	e2845d22 	add	r5, r4, #2176	; 0x880
  538fe0:	e1a00006 	mov	r0, r6
  538fe4:	e2855008 	add	r5, r5, #8	; 0x8
  538fe8:	e1a01005 	mov	r1, r5
  538fec:	eb0f60f9 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  538ff0:	e3500000 	cmp	r0, #0	; 0x0
  538ff4:	1a000042 	bne	539104 <_ZN9CarSounds14PauseAllSoundsEv+0x248>
  538ff8:	e5d438c4 	ldrb	r3, [r4, #2244]
  538ffc:	e3530000 	cmp	r3, #0	; 0x0
  539000:	1a000034 	bne	5390d8 <_ZN9CarSounds14PauseAllSoundsEv+0x21c>
  539004:	e5943924 	ldr	r3, [r4, #2340]
  539008:	e3530000 	cmp	r3, #0	; 0x0
  53900c:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  539010:	e59439c8 	ldr	r3, [r4, #2504]
  539014:	e3530000 	cmp	r3, #0	; 0x0
  539018:	b8bd81f0 	poplt	{r4, r5, r6, r7, r8, pc}
  53901c:	e2844e9a 	add	r4, r4, #2464	; 0x9a0
  539020:	e1a00006 	mov	r0, r6
  539024:	e1a01004 	mov	r1, r4
  539028:	eb0f60ea 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  53902c:	e3500000 	cmp	r0, #0	; 0x0
  539030:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  539034:	e1a00006 	mov	r0, r6
  539038:	e1a01004 	mov	r1, r4
  53903c:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539040:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  539044:	ea0f607f 	b	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  539048:	e59437e8 	ldr	r3, [r4, #2024]
  53904c:	e3530001 	cmp	r3, #1	; 0x1
  539050:	1affffd5 	bne	538fac <_ZN9CarSounds14PauseAllSoundsEv+0xf0>
  539054:	e2845d1f 	add	r5, r4, #1984	; 0x7c0
  539058:	e1a00006 	mov	r0, r6
  53905c:	e1a01005 	mov	r1, r5
  539060:	eb0f60dc 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539064:	e3500000 	cmp	r0, #0	; 0x0
  539068:	0affffcf 	beq	538fac <_ZN9CarSounds14PauseAllSoundsEv+0xf0>
  53906c:	e1a01005 	mov	r1, r5
  539070:	e1a00006 	mov	r0, r6
  539074:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539078:	eb0f6072 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  53907c:	eaffffca 	b	538fac <_ZN9CarSounds14PauseAllSoundsEv+0xf0>
  539080:	e2845e75 	add	r5, r4, #1872	; 0x750
  539084:	e1a00006 	mov	r0, r6
  539088:	e1a01005 	mov	r1, r5
  53908c:	eb0f60d1 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539090:	e3500000 	cmp	r0, #0	; 0x0
  539094:	0affffc7 	beq	538fb8 <_ZN9CarSounds14PauseAllSoundsEv+0xfc>
  539098:	e1a01005 	mov	r1, r5
  53909c:	e1a00006 	mov	r0, r6
  5390a0:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  5390a4:	eb0f6067 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  5390a8:	eaffffc2 	b	538fb8 <_ZN9CarSounds14PauseAllSoundsEv+0xfc>
  5390ac:	e2845e82 	add	r5, r4, #2080	; 0x820
  5390b0:	e1a00006 	mov	r0, r6
  5390b4:	e1a01005 	mov	r1, r5
  5390b8:	eb0f60c6 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  5390bc:	e3500000 	cmp	r0, #0	; 0x0
  5390c0:	0affffc2 	beq	538fd0 <_ZN9CarSounds14PauseAllSoundsEv+0x114>
  5390c4:	e1a01005 	mov	r1, r5
  5390c8:	e1a00006 	mov	r0, r6
  5390cc:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  5390d0:	eb0f605c 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  5390d4:	eaffffbd 	b	538fd0 <_ZN9CarSounds14PauseAllSoundsEv+0x114>
  5390d8:	e2845e8f 	add	r5, r4, #2288	; 0x8f0
  5390dc:	e1a00006 	mov	r0, r6
  5390e0:	e1a01005 	mov	r1, r5
  5390e4:	eb0f60bb 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  5390e8:	e3500000 	cmp	r0, #0	; 0x0
  5390ec:	0affffc4 	beq	539004 <_ZN9CarSounds14PauseAllSoundsEv+0x148>
  5390f0:	e1a01005 	mov	r1, r5
  5390f4:	e1a00006 	mov	r0, r6
  5390f8:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  5390fc:	eb0f6051 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  539100:	eaffffbf 	b	539004 <_ZN9CarSounds14PauseAllSoundsEv+0x148>
  539104:	e1a01005 	mov	r1, r5
  539108:	e1a00006 	mov	r0, r6
  53910c:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539110:	eb0f604c 	bl	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  539114:	eaffffb7 	b	538ff8 <_ZN9CarSounds14PauseAllSoundsEv+0x13c>
