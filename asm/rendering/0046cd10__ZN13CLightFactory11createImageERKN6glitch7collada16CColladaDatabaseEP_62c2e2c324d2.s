/* _ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE
 * CLightFactory::createImage(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SImage*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11175
 * Address: 0x0046cd10  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11175
 * Status: analysis listing
 */

0046cd10 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE>:
  46cd10:	e92d4010 	push	{r4, lr}
  46cd14:	e24dd008 	sub	sp, sp, #8	; 0x8
  46cd18:	e1a04000 	mov	r4, r0
  46cd1c:	e59dc010 	ldr	ip, [sp, #16]
  46cd20:	e58dc000 	str	ip, [sp]
  46cd24:	eb0e86ca 	bl	80e854 <_ZN6glitch7collada15CColladaFactory11createImageERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_6SImageE>
  46cd28:	e5940000 	ldr	r0, [r4]
  46cd2c:	e3500000 	cmp	r0, #0	; 0x0
  46cd30:	0a00000f 	beq	46cd74 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x64>
  46cd34:	e5d0303b 	ldrb	r3, [r0, #59]
  46cd38:	e3530001 	cmp	r3, #1	; 0x1
  46cd3c:	9a00000c 	bls	46cd74 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x64>
  46cd40:	e3a01001 	mov	r1, #1	; 0x1
  46cd44:	eb0bc75b 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  46cd48:	e5940000 	ldr	r0, [r4]
  46cd4c:	e3500000 	cmp	r0, #0	; 0x0
  46cd50:	0a00000a 	beq	46cd80 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x70>
  46cd54:	e3a01005 	mov	r1, #5	; 0x5
  46cd58:	eb0bc744 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  46cd5c:	e5940000 	ldr	r0, [r4]
  46cd60:	e3500000 	cmp	r0, #0	; 0x0
  46cd64:	0a00000f 	beq	46cda8 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x98>
  46cd68:	e3001000 	movw	r1, #0	; 0x0
  46cd6c:	e3441080 	movt	r1, #16512	; 0x4080
  46cd70:	eb0bc7a7 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  46cd74:	e1a00004 	mov	r0, r4
  46cd78:	e28dd008 	add	sp, sp, #8	; 0x8
  46cd7c:	e8bd8010 	pop	{r4, pc}
  46cd80:	e59f0048 	ldr	r0, [pc, #72]	; 46cdd0 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xc0>
  46cd84:	e3a010a6 	mov	r1, #166	; 0xa6
  46cd88:	e59f2044 	ldr	r2, [pc, #68]	; 46cdd4 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xc4>
  46cd8c:	e59f3044 	ldr	r3, [pc, #68]	; 46cdd8 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xc8>
  46cd90:	e08f0000 	add	r0, pc, r0
  46cd94:	e08f2002 	add	r2, pc, r2
  46cd98:	e08f3003 	add	r3, pc, r3
  46cd9c:	ebfc1177 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cda0:	e5940000 	ldr	r0, [r4]
  46cda4:	eaffffea 	b	46cd54 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x44>
  46cda8:	e59f002c 	ldr	r0, [pc, #44]	; 46cddc <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xcc>
  46cdac:	e3a010a6 	mov	r1, #166	; 0xa6
  46cdb0:	e59f2028 	ldr	r2, [pc, #40]	; 46cde0 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xd0>
  46cdb4:	e59f3028 	ldr	r3, [pc, #40]	; 46cde4 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xd4>
  46cdb8:	e08f0000 	add	r0, pc, r0
  46cdbc:	e08f2002 	add	r2, pc, r2
  46cdc0:	e08f3003 	add	r3, pc, r3
  46cdc4:	ebfc116d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cdc8:	e5940000 	ldr	r0, [r4]
  46cdcc:	eaffffe5 	b	46cd68 <_ZN13CLightFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x58>
  46cdd0:	008bd004 	.word	0x008bd004
  46cdd4:	008cca6c 	.word	0x008cca6c
  46cdd8:	008bd038 	.word	0x008bd038
  46cddc:	008bcfdc 	.word	0x008bcfdc
  46cde0:	008cca44 	.word	0x008cca44
  46cde4:	008bd010 	.word	0x008bd010
