Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704620;
	b=1MnojmffSn+ShHptPN5ynH28vINpmNtIri2U2tH5HtN/WeBRHPwClOXr6UC03FdXjg8w
	 orZaEFFQftPZ8iPlkD3WmJFMah0FIpnbAd+YQ2VZpT7x2P/RInDyESNhY2ovKxsbXvSmo
	 4Y8uew2Oa3iff2nHL3TBIVh2/v/b/+9kSAMzQ/nb5iKScyvd4hKdTQruPw1uUBCaPMWzb
	 btoeKH1xKliUmbGK788Hl2OpgFuJNxFKdYAmpOB+kVwiPVTBYmA3xOqsc8I77qqaHFary
	 LUb52iuchND4CLlgPDOjxG0PkqlHgYMmP4vdbx7TS2oANafS2zXUehee/bolcF7eMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704620;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=RxpDRkDymeoVA3/ErkOBMA6AuEY8yah5UG1wSNjf+eE=;
	b=F7SyHWwHTNkQQJ2WuKjrkbe+5lpgYSFOUDgy7JSJhQsPRCArObZeWLAVHDMf1tWdrh6T
	 TwCNsAjuLftjY0GuO9L1LZ+MurQJenTlwIfqGs7FOv511WxxV/aau4rjvDVE/u/NIfOuB
	 KeGvaN0H6n5lZVRnJDtRkq8gxan7fzKDCTQ1OHH/GOTcYpSk5j7qKmniMEVeiv6cWqJmM
	 G6ymKZWFZwVxlgZnHhq/31JpDhGLs+r8rOB7FQ8H7ZkXU0V2ZS+2+5pt4PvZ3pNWbrHtC
	 QH5DPpRr83dlumFiCHmpPcIBOclol4Jwrth81zXWeM+Xh2SuJitVmy4jI5/uR6jCqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VtUknQ1k;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D60C606A31F;
	Thu, 31 Dec 2026 08:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D60C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VtUknQ1k
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k0KPF2BlBzKn3q;
	Thu, 31 Dec 2026 09:10:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798704609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RxpDRkDymeoVA3/ErkOBMA6AuEY8yah5UG1wSNjf+eE=;
	b=VtUknQ1k+DSbykkcLgGtkLmG6IZpev0TXIGFKvQHht5TH41ixjTsY12Xl6vAsEdB8lIR8g
	CacBEKmlKAD9N5IqGKZkiTPu63Zyj3cnsKbICwExyHuTcKhPyE2625dYyuII7bS+mXz6sP
	NOdWQxWH3lnVa/ZwLzkk4iDyzZZkXeJxkrfKX1CUyZsvwQNVPsPAJJXxbKSUcintIu7ic6
	uzr+tvJ7GCXZI47A+79/cu6bl0PjHsur521QlvtJJ84eCiN4ZXcV0rH1RLZr7tRG9Wxl9L
	ydlzUd2VBneGC6Ra/nw7S0HlEDSvp+gKpVjwYz5Nq/3WSvxw2B3y03WNynw4aA==
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 16:09:55 +0800
Message-Id: <DNYRKBM9CSE1.1ZNQ6AUM2MFF4@mailbox.org>
Cc: <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>,
 <sophgo@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Inochi Amaoto" <inochiama@gmail.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Chen Wang" <chen.wang@linux.dev>, "Mauro
 Carvalho Chehab" <mchehab@kernel.org>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>
X-Mailer: aerc 0.21.0
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork> <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
 <azTwk1M-XmHQinjb@inochi.infowork>
In-Reply-To: <azTwk1M-XmHQinjb@inochi.infowork>
X-MBO-RS-ID: 4691026b548ee0e7eed
X-MBO-RS-META: hc6ij53cbb3nzuj4gdcyygj4d1jsyoqc

Hi Inochi,

On Wed Dec 30, 2026 at 7:57 PM CST, Inochi Amaoto wrote:
> On Wed, Dec 30, 2026 at 07:47:43PM +0800, Shuwei Wu wrote:
>> Hi Inochi,
>>=20
>> On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
>> > On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
>> >> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
>> >> receiver sharing a six-lane D-PHY.
>> >>=20
>> >> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> >> ---
>> >>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++=
++++++++++
>> >>  1 file changed, 220 insertions(+)
>> >>=20
>> >> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-cs=
i2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
>> >> new file mode 100644
>> >> index 000000000000..ad99a71934d1
>> >> --- /dev/null
>> >> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
>> >> @@ -0,0 +1,220 @@
>> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> >> +%YAML 1.2
>> >> +---
>> >> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
>> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> >> +
>> >> +title: Sophgo SG2000 MIPI CSI-2 receiver
>> >> +
>> >> +maintainers:
>> >> +  - Shuwei Wu <shuwei.wu@mailbox.org>
>> >> +
>> >> +description:
>> >> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
>> >> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 o=
r
>> >> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: sophgo,sg2000-csi2
>> >> +
>> >> +  reg:
>> >> +    maxItems: 3
>> >> +
>> >> +  reg-names:
>> >> +    items:
>> >> +      - const: mac0
>> >> +      - const: mac1
>> >> +      - const: dphy
>> >
>> >
>> > NAK on this design.
>> >
>> > The mac and the the phy must be spilt into separated devices.
>> >
>> > IIRC the mac can be also seperated. Using the same device abstraction
>> > of the vendor code is discouraged. This will make the binding and
>> > the driver unmaintainable for newer devices.
>>=20
>> Thanks for pointing this out.
>>=20
>> I will seperate them in the next version.
>>=20
>
> Before you do something further, I want to ensure whether you understand
> the vendor codew fully? or just rewrite them with LLM?=20
>
> Even for me, I  can hardly understand the vendor code because of limited
> documents. If you just do the rewrite with LLM without any document.
> Please stop doing this and try to submit the thing you can ensure.=20
>
> My LLM scan told me that there are multiple behavior can not be ensured,
> especially in the CSI device. So I am very curious about how do you
> write this driver.

I did use LLM to help read the vendor SDK and draft code, and I
understand your concern.

I did not try to port the full vendor CIF and VI stack. The series only
covers linear MIPI CSI-2 RAW capture and leaves out SubLVDS, HiSPi,
parallel BT interfaces, HDR, and the ISP pipeline.

For the CSI-2 and D-PHY driver, I checked the vendor code against
chapter 19 of the SG2000 TRM v1.02 [1] and tested the undocumented parts
on a Milk-V Duo S with an OV5647, such as the D-PHY HS settle timing.
Since I only have this single 2-lane sensor on hand, I could not verify
other modes like 4-lane or dual-camera on hardware.

I will hold off on v2 for now. Any guidance on how best to move forward
would be much appreciated.

[1] https://github.com/sophgo/sophgo-doc/releases/download/sg2000-trm-v1.02=
/sg2000_trm_en_v1.02.pdf

>
> Regards,
> Inochi
>
>> >
>> > Regards,
>> > Inochi
>> >
>> >> +
>> >> +  clocks:
>> >> +    maxItems: 7
>> >> +
>> >> +  clock-names:
>> >> +    items:
>> >> +      - const: sys
>> >> +      - const: be
>> >> +      - const: mac0
>> >> +      - const: mac1
>> >> +      - const: rx0
>> >> +      - const: rx1
>> >> +      - const: cfg
>> >> +
>> >> +  resets:
>> >> +    maxItems: 2
>> >> +
>> >> +  reset-names:
>> >> +    items:
>> >> +      - const: vip
>> >> +      - const: cam0
>> >> +
>> >> +  sophgo,vip-syscon:
>> >> +    $ref: /schemas/types.yaml#/definitions/phandle
>> >> +    description:
>> >> +      VIP system controller providing the per-MAC reset controls.
>> >> +
>> >> +  ports:
>> >> +    $ref: /schemas/graph.yaml#/properties/ports
>> >> +
>> >> +    properties:
>> >> +      port@0:
>> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> >> +        unevaluatedProperties: false
>> >> +        description: MIPI CSI-2 input port for MAC 0.
>> >> +
>> >> +        properties:
>> >> +          endpoint:
>> >> +            $ref: video-interfaces.yaml#
>> >> +            unevaluatedProperties: false
>> >> +
>> >> +            properties:
>> >> +              bus-type:
>> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> >> +
>> >> +              clock-lanes:
>> >> +                maximum: 5
>> >> +
>> >> +              data-lanes:
>> >> +                oneOf:
>> >> +                  - minItems: 1
>> >> +                    maxItems: 2
>> >> +                  - minItems: 4
>> >> +                    maxItems: 4
>> >> +                items:
>> >> +                  maximum: 5
>> >> +
>> >> +              lane-polarities:
>> >> +                oneOf:
>> >> +                  - minItems: 2
>> >> +                    maxItems: 3
>> >> +                  - minItems: 5
>> >> +                    maxItems: 5
>> >> +
>> >> +            required:
>> >> +              - clock-lanes
>> >> +              - data-lanes
>> >> +
>> >> +      port@1:
>> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> >> +        unevaluatedProperties: false
>> >> +        description: MIPI CSI-2 input port for MAC 1.
>> >> +
>> >> +        properties:
>> >> +          endpoint:
>> >> +            $ref: video-interfaces.yaml#
>> >> +            unevaluatedProperties: false
>> >> +
>> >> +            properties:
>> >> +              bus-type:
>> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> >> +
>> >> +              clock-lanes:
>> >> +                minimum: 3
>> >> +                maximum: 5
>> >> +
>> >> +              data-lanes:
>> >> +                minItems: 1
>> >> +                maxItems: 2
>> >> +                items:
>> >> +                  minimum: 3
>> >> +                  maximum: 5
>> >> +
>> >> +              lane-polarities:
>> >> +                minItems: 2
>> >> +                maxItems: 3
>> >> +
>> >> +            required:
>> >> +              - clock-lanes
>> >> +              - data-lanes
>> >> +
>> >> +      port@2:
>> >> +        $ref: /schemas/graph.yaml#/properties/port
>> >> +        description: Video output from MAC 0 to ISP.
>> >> +
>> >> +      port@3:
>> >> +        $ref: /schemas/graph.yaml#/properties/port
>> >> +        description: Video output from MAC 1 to ISP.
>> >> +
>> >> +    required:
>> >> +      - port@2
>> >> +      - port@3
>> >> +
>> >> +required:
>> >> +  - compatible
>> >> +  - reg
>> >> +  - reg-names
>> >> +  - clocks
>> >> +  - clock-names
>> >> +  - resets
>> >> +  - reset-names
>> >> +  - sophgo,vip-syscon
>> >> +  - ports
>> >> +
>> >> +additionalProperties: false
>> >> +
>> >> +examples:
>> >> +  - |
>> >> +    #include <dt-bindings/clock/sophgo,cv1800.h>
>> >> +    #include <dt-bindings/media/video-interfaces.h>
>> >> +
>> >> +    csi@a0c2000 {
>> >> +        compatible =3D "sophgo,sg2000-csi2";
>> >> +        reg =3D <0x0a0c2000 0x1000>,
>> >> +              <0x0a0c4000 0x1000>,
>> >> +              <0x0a0d0000 0x1000>;
>> >> +        reg-names =3D "mac0", "mac1", "dphy";
>> >> +        clocks =3D <&clk CLK_SRC_VIP_SYS_2>,
>> >> +                 <&clk CLK_CSI_BE_VIP>,
>> >> +                 <&clk CLK_CSI_MAC0_VIP>,
>> >> +                 <&clk CLK_CSI_MAC1_VIP>,
>> >> +                 <&clk CLK_CSI0_RX_VIP>,
>> >> +                 <&clk CLK_CSI1_RX_VIP>,
>> >> +                 <&clk CLK_CFG_REG_VIP>;
>> >> +        clock-names =3D "sys", "be", "mac0", "mac1", "rx0", "rx1", "=
cfg";
>> >> +        resets =3D <&rst 6>, <&rst 99>;
>> >> +        reset-names =3D "vip", "cam0";
>> >> +        sophgo,vip-syscon =3D <&vip_sys>;
>> >> +
>> >> +        ports {
>> >> +            #address-cells =3D <1>;
>> >> +            #size-cells =3D <0>;
>> >> +
>> >> +            port@0 {
>> >> +                reg =3D <0>;
>> >> +
>> >> +                endpoint {
>> >> +                    bus-type =3D <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> >> +                    clock-lanes =3D <2>;
>> >> +                    data-lanes =3D <0 1>;
>> >> +                    remote-endpoint =3D <&sensor0_out>;
>> >> +                };
>> >> +            };
>> >> +
>> >> +            port@1 {
>> >> +                reg =3D <1>;
>> >> +
>> >> +                endpoint {
>> >> +                    bus-type =3D <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> >> +                    clock-lanes =3D <5>;
>> >> +                    data-lanes =3D <3 4>;
>> >> +                    remote-endpoint =3D <&sensor1_out>;
>> >> +                };
>> >> +            };
>> >> +
>> >> +            port@2 {
>> >> +                reg =3D <2>;
>> >> +
>> >> +                endpoint {
>> >> +                    remote-endpoint =3D <&isp_in0>;
>> >> +                };
>> >> +            };
>> >> +
>> >> +            port@3 {
>> >> +                reg =3D <3>;
>> >> +
>> >> +                endpoint {
>> >> +                    remote-endpoint =3D <&isp_in1>;
>> >> +                };
>> >> +            };
>> >> +        };
>> >> +    };
>> >>=20
>> >> --=20
>> >> 2.55.0
>> >>=20
>>=20
>> --=20
>> Best regards,
>> Shuwei Wu

--=20
Best regards,
Shuwei Wu
