/* _ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf
 * AnimatableType<glitch::core::vector3d<float> >::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34114
 * Address: 0x00514f0c  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatableType
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34114
 * Status: analysis listing
 */

00514f0c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf>:
  514f0c:	e5903028 	ldr	r3, [r0, #40]
  514f10:	ee071a90 	fmsr	s15, r1
  514f14:	e3530002 	cmp	r3, #2	; 0x2
  514f18:	0a000029 	beq	514fc4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xb8>
  514f1c:	e3530003 	cmp	r3, #3	; 0x3
  514f20:	0a000010 	beq	514f68 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x5c>
  514f24:	e3530001 	cmp	r3, #1	; 0x1
  514f28:	112fff1e 	bxne	lr
  514f2c:	ed907a0c 	flds	s14, [r0, #48]
  514f30:	eeb57ac0 	fcmpezs	s14
  514f34:	eef1fa10 	fmstat
  514f38:	cec76a87 	fdivsgt	s13, s15, s14
  514f3c:	cdd07a09 	fldsgt	s15, [r0, #36]
  514f40:	ddd07a09 	fldsle	s15, [r0, #36]
  514f44:	ce767aa7 	faddsgt	s15, s13, s15
  514f48:	eef76a00 	fconsts	s13, #112
  514f4c:	cdc07a09 	fstsgt	s15, [r0, #36]
  514f50:	eef47ae6 	fcmpes	s15, s13
  514f54:	eef1fa10 	fmstat
  514f58:	da00004e 	ble	515098 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x18c>
  514f5c:	eef77a00 	fconsts	s15, #112
  514f60:	edc07a09 	fsts	s15, [r0, #36]
  514f64:	ea000024 	b	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  514f68:	e5d0302c 	ldrb	r3, [r0, #44]
  514f6c:	e3530000 	cmp	r3, #0	; 0x0
  514f70:	0a000031 	beq	51503c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x130>
  514f74:	ed907a0c 	flds	s14, [r0, #48]
  514f78:	eeb57ac0 	fcmpezs	s14
  514f7c:	eef1fa10 	fmstat
  514f80:	cec76a87 	fdivsgt	s13, s15, s14
  514f84:	cdd07a09 	fldsgt	s15, [r0, #36]
  514f88:	ddd07a09 	fldsle	s15, [r0, #36]
  514f8c:	ce767aa7 	faddsgt	s15, s13, s15
  514f90:	eef76a00 	fconsts	s13, #112
  514f94:	cdc07a09 	fstsgt	s15, [r0, #36]
  514f98:	eef47ae6 	fcmpes	s15, s13
  514f9c:	eef1fa10 	fmstat
  514fa0:	ca000002 	bgt	514fb0 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xa4>
  514fa4:	eeb57ac0 	fcmpezs	s14
  514fa8:	eef1fa10 	fmstat
  514fac:	8a000012 	bhi	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  514fb0:	eef77a00 	fconsts	s15, #112
  514fb4:	e3a03000 	mov	r3, #0	; 0x0
  514fb8:	e5c0302c 	strb	r3, [r0, #44]
  514fbc:	edc07a09 	fsts	s15, [r0, #36]
  514fc0:	ea00000d 	b	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  514fc4:	ed907a0c 	flds	s14, [r0, #48]
  514fc8:	eeb57ac0 	fcmpezs	s14
  514fcc:	eef1fa10 	fmstat
  514fd0:	cec76a87 	fdivsgt	s13, s15, s14
  514fd4:	cdd07a09 	fldsgt	s15, [r0, #36]
  514fd8:	ddd07a09 	fldsle	s15, [r0, #36]
  514fdc:	ce767aa7 	faddsgt	s15, s13, s15
  514fe0:	eef76a00 	fconsts	s13, #112
  514fe4:	cdc07a09 	fstsgt	s15, [r0, #36]
  514fe8:	eef47ae6 	fcmpes	s15, s13
  514fec:	eef1fa10 	fmstat
  514ff0:	da000024 	ble	515088 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x17c>
  514ff4:	eddf7a2b 	flds	s15, [pc, #172]
  514ff8:	edc07a09 	fsts	s15, [r0, #36]
  514ffc:	edd06a00 	flds	s13, [r0]
  515000:	ed907a01 	flds	s14, [r0, #4]
  515004:	ed906a02 	flds	s12, [r0, #8]
  515008:	ed905a03 	flds	s10, [r0, #12]
  51500c:	edd05a04 	flds	s11, [r0, #16]
  515010:	ee355a66 	fsubs	s10, s10, s13
  515014:	edd04a05 	flds	s9, [r0, #20]
  515018:	ee755ac7 	fsubs	s11, s11, s14
  51501c:	ee744ac6 	fsubs	s9, s9, s12
  515020:	ee456a27 	fmacs	s13, s10, s15
  515024:	ee046aa7 	fmacs	s12, s9, s15
  515028:	edc06a06 	fsts	s13, [r0, #24]
  51502c:	ee057aa7 	fmacs	s14, s11, s15
  515030:	ed806a08 	fsts	s12, [r0, #32]
  515034:	ed807a07 	fsts	s14, [r0, #28]
  515038:	e12fff1e 	bx	lr
  51503c:	ed907a0c 	flds	s14, [r0, #48]
  515040:	eeb57ac0 	fcmpezs	s14
  515044:	eef1fa10 	fmstat
  515048:	cec77a87 	fdivsgt	s15, s15, s14
  51504c:	cdd06a09 	fldsgt	s13, [r0, #36]
  515050:	ddd07a09 	fldsle	s15, [r0, #36]
  515054:	ce767ae7 	fsubsgt	s15, s13, s15
  515058:	eef57ac0 	fcmpezs	s15
  51505c:	cdc07a09 	fstsgt	s15, [r0, #36]
  515060:	eef1fa10 	fmstat
  515064:	4a000002 	bmi	515074 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x168>
  515068:	eeb57ac0 	fcmpezs	s14
  51506c:	eef1fa10 	fmstat
  515070:	8affffe1 	bhi	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  515074:	eddf7a0b 	flds	s15, [pc, #44]
  515078:	e3a03001 	mov	r3, #1	; 0x1
  51507c:	edc07a09 	fsts	s15, [r0, #36]
  515080:	e5c0302c 	strb	r3, [r0, #44]
  515084:	eaffffdc 	b	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  515088:	eeb57ac0 	fcmpezs	s14
  51508c:	eef1fa10 	fmstat
  515090:	8affffd9 	bhi	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  515094:	eaffffd6 	b	514ff4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xe8>
  515098:	eeb57ac0 	fcmpezs	s14
  51509c:	eef1fa10 	fmstat
  5150a0:	8affffd5 	bhi	514ffc <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xf0>
  5150a4:	eaffffac 	b	514f5c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x50>
  5150a8:	00000000 	.word	0x00000000
