Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631288;
	b=jPB3fZuE4d8eReB8yTyGU4OrllHFzEmq5B37RzMOxfulQGHNSFFLh1narT4pmXUSLlIF
	 lK2gTlPV2EVdKjYMoc4HOmoq1JtJyAxGeuFWGFEQrtxRhCGJATY8KzXS8qRzvrlRvdd0z
	 jGiUg79QcPHt60LyaQg2aEqEL+ftVMuFzY7OL+eQf2Te2N+PDgLJZMde9Qdaz4rVIsmY+
	 j8bRyUPkDj7yc7Fvp47vzl954M/vABt4w7KKFX2DphZNUAoI7IxKi/Cp7NacYR0dYanhX
	 F8yKM9pgVZP8QKiMz7cesu3j2vJU2jq3ebbxEur8CoaZ53ybbOfJijuPYckYbiXWm5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631288;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=CrKbluZTeoU4i+/3LeuKDZyj7DqDK1fdFBIfmTAXzjQ=;
	b=yVWEkEtpimEEYZ6qPbawNKsv5thjpfB5e8zJaA9Wx0wRvlsH0eyc0MiZJT0FGmITFN1m
	 b/M5SfW2cPzdSmxY4Px3+wBlxRZ9RtTGFf01D/LCkrkpcwnUP1KBlg7EJptfZhEQSYeIn
	 PcFBu5NExmMlv0uYagAgEkEi58FMM4LVA25q/ke0R6CrUxKSVhoMBuWCyOA3I78M+59Tz
	 J6gL2jHodJlexCg/4+2JBiBMi+cIJQkel/FW4IaCIbwl3GQZoj/v8i3tlRQjVCM46Y1fq
	 h+Rt8x6gxzJx0zOxHCIcrjXQhi4mJDJl0HuhE19L5hlOylW6Hggdsi6jHJCH/VqRRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sic8+ZwK;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12926606A31F;
	Wed, 30 Dec 2026 11:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12926606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sic8+ZwK
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jzpH11VNQz8v0t;
	Wed, 30 Dec 2026 12:47:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798631277;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CrKbluZTeoU4i+/3LeuKDZyj7DqDK1fdFBIfmTAXzjQ=;
	b=sic8+ZwK2DSlNWsCbLgopndS0FksbrCDl6g5pU5Szp4R/J3x1YsCWk/8h+ExlgKyoTlmSw
	c+Slgc9TJx3yIPWdWDeepqxMWrdFdVfpDxyQdy4/cWHzB3MMNnUtH3g/y9x7vOw7L5pZg2
	7JY4PlCK8eakMoGKAs1WTdufNCrI2K++u1jjwTY7Bo0rWaacIwRrEEW3BZl7vuLahogTOf
	eiRMVj2h2H79m0BuKePu4cncF99xrAL+TkA9fjrkjfhsnlXrPq0m1OlZ75SyzH0ECrmcYC
	Mv/oGyYfV5ZpEoKjSTBElaakE+I//H9weyf8kwsR4Biv4CjKfUpoqWgQ807qpg==
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 19:47:43 +0800
Message-Id: <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Inochi Amaoto" <inochiama@gmail.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Chen Wang" <chen.wang@linux.dev>, "Mauro
 Carvalho Chehab" <mchehab@kernel.org>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>
Cc: <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>,
 <sophgo@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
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
X-Mailer: aerc 0.21.0
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
In-Reply-To: <azG7gB-h3DXsCGtY@inochi.infowork>
X-MBO-RS-ID: af99cd6fe6b9a085558
X-MBO-RS-META: yycphxaqfd4kx8y7tqugkxaux7h4oxqh

Hi Inochi,

On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
>> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
>> receiver sharing a six-lane D-PHY.
>>=20
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 ++++++++++++++=
+++++++
>>  1 file changed, 220 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.=
yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
>> new file mode 100644
>> index 000000000000..ad99a71934d1
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
>> @@ -0,0 +1,220 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Sophgo SG2000 MIPI CSI-2 receiver
>> +
>> +maintainers:
>> +  - Shuwei Wu <shuwei.wu@mailbox.org>
>> +
>> +description:
>> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
>> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
>> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
>> +
>> +properties:
>> +  compatible:
>> +    const: sophgo,sg2000-csi2
>> +
>> +  reg:
>> +    maxItems: 3
>> +
>> +  reg-names:
>> +    items:
>> +      - const: mac0
>> +      - const: mac1
>> +      - const: dphy
>
>
> NAK on this design.
>
> The mac and the the phy must be spilt into separated devices.
>
> IIRC the mac can be also seperated. Using the same device abstraction
> of the vendor code is discouraged. This will make the binding and
> the driver unmaintainable for newer devices.

Thanks for pointing this out.

I will seperate them in the next version.

>
> Regards,
> Inochi
>
>> +
>> +  clocks:
>> +    maxItems: 7
>> +
>> +  clock-names:
>> +    items:
>> +      - const: sys
>> +      - const: be
>> +      - const: mac0
>> +      - const: mac1
>> +      - const: rx0
>> +      - const: rx1
>> +      - const: cfg
>> +
>> +  resets:
>> +    maxItems: 2
>> +
>> +  reset-names:
>> +    items:
>> +      - const: vip
>> +      - const: cam0
>> +
>> +  sophgo,vip-syscon:
>> +    $ref: /schemas/types.yaml#/definitions/phandle
>> +    description:
>> +      VIP system controller providing the per-MAC reset controls.
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> +        unevaluatedProperties: false
>> +        description: MIPI CSI-2 input port for MAC 0.
>> +
>> +        properties:
>> +          endpoint:
>> +            $ref: video-interfaces.yaml#
>> +            unevaluatedProperties: false
>> +
>> +            properties:
>> +              bus-type:
>> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> +
>> +              clock-lanes:
>> +                maximum: 5
>> +
>> +              data-lanes:
>> +                oneOf:
>> +                  - minItems: 1
>> +                    maxItems: 2
>> +                  - minItems: 4
>> +                    maxItems: 4
>> +                items:
>> +                  maximum: 5
>> +
>> +              lane-polarities:
>> +                oneOf:
>> +                  - minItems: 2
>> +                    maxItems: 3
>> +                  - minItems: 5
>> +                    maxItems: 5
>> +
>> +            required:
>> +              - clock-lanes
>> +              - data-lanes
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> +        unevaluatedProperties: false
>> +        description: MIPI CSI-2 input port for MAC 1.
>> +
>> +        properties:
>> +          endpoint:
>> +            $ref: video-interfaces.yaml#
>> +            unevaluatedProperties: false
>> +
>> +            properties:
>> +              bus-type:
>> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> +
>> +              clock-lanes:
>> +                minimum: 3
>> +                maximum: 5
>> +
>> +              data-lanes:
>> +                minItems: 1
>> +                maxItems: 2
>> +                items:
>> +                  minimum: 3
>> +                  maximum: 5
>> +
>> +              lane-polarities:
>> +                minItems: 2
>> +                maxItems: 3
>> +
>> +            required:
>> +              - clock-lanes
>> +              - data-lanes
>> +
>> +      port@2:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Video output from MAC 0 to ISP.
>> +
>> +      port@3:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Video output from MAC 1 to ISP.
>> +
>> +    required:
>> +      - port@2
>> +      - port@3
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - reg-names
>> +  - clocks
>> +  - clock-names
>> +  - resets
>> +  - reset-names
>> +  - sophgo,vip-syscon
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/sophgo,cv1800.h>
>> +    #include <dt-bindings/media/video-interfaces.h>
>> +
>> +    csi@a0c2000 {
>> +        compatible =3D "sophgo,sg2000-csi2";
>> +        reg =3D <0x0a0c2000 0x1000>,
>> +              <0x0a0c4000 0x1000>,
>> +              <0x0a0d0000 0x1000>;
>> +        reg-names =3D "mac0", "mac1", "dphy";
>> +        clocks =3D <&clk CLK_SRC_VIP_SYS_2>,
>> +                 <&clk CLK_CSI_BE_VIP>,
>> +                 <&clk CLK_CSI_MAC0_VIP>,
>> +                 <&clk CLK_CSI_MAC1_VIP>,
>> +                 <&clk CLK_CSI0_RX_VIP>,
>> +                 <&clk CLK_CSI1_RX_VIP>,
>> +                 <&clk CLK_CFG_REG_VIP>;
>> +        clock-names =3D "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg=
";
>> +        resets =3D <&rst 6>, <&rst 99>;
>> +        reset-names =3D "vip", "cam0";
>> +        sophgo,vip-syscon =3D <&vip_sys>;
>> +
>> +        ports {
>> +            #address-cells =3D <1>;
>> +            #size-cells =3D <0>;
>> +
>> +            port@0 {
>> +                reg =3D <0>;
>> +
>> +                endpoint {
>> +                    bus-type =3D <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +                    clock-lanes =3D <2>;
>> +                    data-lanes =3D <0 1>;
>> +                    remote-endpoint =3D <&sensor0_out>;
>> +                };
>> +            };
>> +
>> +            port@1 {
>> +                reg =3D <1>;
>> +
>> +                endpoint {
>> +                    bus-type =3D <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +                    clock-lanes =3D <5>;
>> +                    data-lanes =3D <3 4>;
>> +                    remote-endpoint =3D <&sensor1_out>;
>> +                };
>> +            };
>> +
>> +            port@2 {
>> +                reg =3D <2>;
>> +
>> +                endpoint {
>> +                    remote-endpoint =3D <&isp_in0>;
>> +                };
>> +            };
>> +
>> +            port@3 {
>> +                reg =3D <3>;
>> +
>> +                endpoint {
>> +                    remote-endpoint =3D <&isp_in1>;
>> +                };
>> +            };
>> +        };
>> +    };
>>=20
>> --=20
>> 2.55.0
>>=20

--=20
Best regards,
Shuwei Wu
