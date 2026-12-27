/* _Z13GetDeviceUDIDPc
 * GetDeviceUDID(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21611
 * Address: 0x00546dbc  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GetDeviceUDID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21611
 * Status: analysis listing
 */

00546dbc <_Z13GetDeviceUDIDPc>:
  546dbc:	e59f30c8 	ldr	r3, [pc, #200]	; 546e8c <_Z13GetDeviceUDIDPc+0xd0>
  546dc0:	e3a02000 	mov	r2, #0	; 0x0
  546dc4:	e92d4030 	push	{r4, r5, lr}
  546dc8:	e79f3003 	ldr	r3, [pc, r3]
  546dcc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  546dd0:	e1a05000 	mov	r5, r0
  546dd4:	e5933000 	ldr	r3, [r3]
  546dd8:	e28d1004 	add	r1, sp, #4	; 0x4
  546ddc:	e1a00003 	mov	r0, r3
  546de0:	e5933000 	ldr	r3, [r3]
  546de4:	e1a0e00f 	mov	lr, pc
  546de8:	e593f010 	ldr	pc, [r3, #16]
  546dec:	e59d3004 	ldr	r3, [sp, #4]
  546df0:	e59f1098 	ldr	r1, [pc, #152]	; 546e90 <_Z13GetDeviceUDIDPc+0xd4>
  546df4:	e1a00003 	mov	r0, r3
  546df8:	e08f1001 	add	r1, pc, r1
  546dfc:	e5933000 	ldr	r3, [r3]
  546e00:	e1a0e00f 	mov	lr, pc
  546e04:	e593f018 	ldr	pc, [r3, #24]
  546e08:	e59d3004 	ldr	r3, [sp, #4]
  546e0c:	e1a01000 	mov	r1, r0
  546e10:	e1a00003 	mov	r0, r3
  546e14:	e5933000 	ldr	r3, [r3]
  546e18:	e1a0e00f 	mov	lr, pc
  546e1c:	e593f064 	ldr	pc, [r3, #100]
  546e20:	e59d3004 	ldr	r3, [sp, #4]
  546e24:	e59f2068 	ldr	r2, [pc, #104]	; 546e94 <_Z13GetDeviceUDIDPc+0xd8>
  546e28:	e593c000 	ldr	ip, [r3]
  546e2c:	e08f2002 	add	r2, pc, r2
  546e30:	e1a04000 	mov	r4, r0
  546e34:	e1a01000 	mov	r1, r0
  546e38:	e1a00003 	mov	r0, r3
  546e3c:	e59f3054 	ldr	r3, [pc, #84]	; 546e98 <_Z13GetDeviceUDIDPc+0xdc>
  546e40:	e08f3003 	add	r3, pc, r3
  546e44:	e1a0e00f 	mov	lr, pc
  546e48:	e59cf1c4 	ldr	pc, [ip, #452]
  546e4c:	e1a01004 	mov	r1, r4
  546e50:	e1a02000 	mov	r2, r0
  546e54:	e59d0004 	ldr	r0, [sp, #4]
  546e58:	ebf8aa3e 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  546e5c:	e59d3004 	ldr	r3, [sp, #4]
  546e60:	e3a02000 	mov	r2, #0	; 0x0
  546e64:	e1a01000 	mov	r1, r0
  546e68:	e1a00003 	mov	r0, r3
  546e6c:	e5933000 	ldr	r3, [r3]
  546e70:	e1a0e00f 	mov	lr, pc
  546e74:	e593f2a4 	ldr	pc, [r3, #676]
  546e78:	e1a01000 	mov	r1, r0
  546e7c:	e1a00005 	mov	r0, r5
  546e80:	ebf8a770 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  546e84:	e28dd00c 	add	sp, sp, #12	; 0xc
  546e88:	e8bd8030 	pop	{r4, r5, pc}
  546e8c:	009403d8 	.word	0x009403d8
  546e90:	007ffef8 	.word	0x007ffef8
  546e94:	007fff6c 	.word	0x007fff6c
  546e98:	00749490 	.word	0x00749490
