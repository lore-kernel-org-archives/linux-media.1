Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632402;
	b=K6YlfklK7W/DV6uZtmRqvfzchYnJdYan4vwdR2e4yECh043vw3YXhXin7xvsD8kWh/7/
	 T/6w5Z0ttXbFRkK7M5CEItRDMOoSXNFK4bz+bXSfJKPNshIODF68sosxFcQokbuE0iBEe
	 SGgTzXmt1G873B/CT2X+/XtejRCt477CllK9YU83Sulhi+oQus+ohwOID/3+qnq14oleC
	 ltOIgRIIApon4AmuYMnV+2W8pxibGum2yQLojyf0Ksvai3m1GYjQsp9pndYub3IOPx5hD
	 vG8ACugo8eXSyaR2vADIeN+51zQDmakttcYflEtxu1K02aLFYxd3ip3Gt16kXP0F5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632402;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:Date:Message-Id:Cc:
	 Subject:From:To:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=izYoWdJwefE90PTtvekB0jvIFf24sP9VyHWBzjRnYRM=;
	b=tPzhoyzp88HpP2Z9+EpkXhcOWGG4l7+vVzURNExLxE5cwFhbgb9/NK/cjE/e3Nw4Aium
	 Zvua3znM4ob5fmIkzsBk4lY/uSGjMICck3brapZ4NfcGxW1Qk1ClwwVG/Xl4LUT2rqjor
	 Mf1+If7VVMRFvT8oR8BL9j8xJE8TCtyja7oJDcWUCZx5/t6I88Ama1SZ87udI1gO5C58P
	 AUw4wKBboLdHOtxioha/LqJF26aojbzOoKnE95dz0RvTk3jSyHAHgqJSc0xT9Qfp1OHDf
	 uwJpaHR8oerJob3rEkfcw3AIFitp4GCjMNAO7yD6I1QtfRQy5HdLSWjODeBHAAPpo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=oKthSXHV;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D70606A335;
	Wed, 30 Dec 2026 12:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D70606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=oKthSXHV
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jzphR0PqJzKnDW;
	Wed, 30 Dec 2026 13:06:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798632391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=izYoWdJwefE90PTtvekB0jvIFf24sP9VyHWBzjRnYRM=;
	b=oKthSXHVgRH9gKFmFF3IGNGyTu3F8w747OxDNWnBi6039ISscR0ckIX3vnn0ELplR+fth5
	kmSpUZnIZNC7kllmTziJlbfaUHAYrDxTJoNdjwQH00Y8J532+nnaVwWyLVo6f1snO/TBAH
	Zf0fkQkpPdmu95fO30wTaY3PW091KP/UcwDqt5hwh3juwE5MESl0//4H+VHLBKW8CRSatn
	GIQfWudRsSOpc8RHhO61mHwLSqZys4AxvsLbdHRlx8C4hMgkiCip8ztnwXOqOhrd8dycJT
	6HfXkqAGb+KbHcKFXBtJXjoKLnZg2bUgx64tL/ZY6iGo8qSSVatKUT0zetRT6A==
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 20:06:08 +0800
Message-Id: <DNY1YN8T1ORV.14JGZ0YO0PLN0@mailbox.org>
Cc: <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>,
 <sophgo@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Inochi Amaoto" <inochiama@gmail.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Chen Wang" <chen.wang@linux.dev>, "Mauro
 Carvalho Chehab" <mchehab@kernel.org>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>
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
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
 <azG8XqWf0WR9D-B_@inochi.infowork>
In-Reply-To: <azG8XqWf0WR9D-B_@inochi.infowork>
X-MBO-RS-ID: a4af84a566c51b3a18d
X-MBO-RS-META: h4dh5e4zz5fodsz67mwtn9sugrjzznw1

Hi Inochi,

On Mon Dec 28, 2026 at 9:35 AM CST, Inochi Amaoto wrote:
> On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
>> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
>> streams from the two CSI-2 MACs and writes RAW frames to memory.
>>=20
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 ++++++++++++++=
+++++++
>>  1 file changed, 101 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.y=
aml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
>> new file mode 100644
>> index 000000000000..bdafd7707c88
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
>> @@ -0,0 +1,101 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Sophgo SG2000 Image Signal Processing Unit
>> +
>> +maintainers:
>> +  - Shuwei Wu <shuwei.wu@mailbox.org>
>> +
>> +description:
>> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
>> +
>> +properties:
>> +  compatible:
>> +    const: sophgo,sg2000-isp
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>
> NAK on this binding and patch 5 too, the same reason for the requirement
> to split the device into small, maintainable device. Submitting vendor
> design directly is not accepted as it can be maintained across different
> sophgo IPs.

Thanks for pointing this out.

In the public TRM [1], the 512 KB range from 0x0a000000 to 0x0a07ffff is
only listed as a single ISP block without an internal breakdown.
From checking the vendor driver and register headers [2], the internal
layout splits into these sub-blocks:

  - PRE_RAW_FE0 at +0x0000 with CSIBDG0 and DMA
  - PRE_RAW_FE1 at +0x8000 with CSIBDG1 and DMA
  - PRE_RAW_FE2 at +0x10000 for the third VI / BT input
  - PRE_RAW_BE at +0x18000, RAWTOP at +0x30000, RGBTOP at +0x50000,
    and YUVTOP at +0x60000
  - ISP_TOP at +0x70000

[1] https://github.com/sophgo/sophgo-doc/releases/download/sg2000-trm-v1.02=
/sg2000_trm_en_v1.02.pdf
[2] https://github.com/milkv-duo/duo-buildroot-sdk-v2/blob/main/osdrv/inter=
drv/include/chip/cv181x/uapi/linux/isp_reg.h

In addition, the following hardware resources are shared by all of the
above blocks:

  - A single PLIC interrupt.
  - ISP_TOP mode and routing registers:
    SCENARIOS_CTRL and CTRL_MODE_SEL0.
  - Clocks:
    CLK_RAW_VIP, CLK_ISP_TOP_VIP, CLK_CFG_REG_VIP, and CLK_SRC_VIP_SYS_0.
  - Resets.

We can improve the binding and driver in two ways:

  1. Keep one flat ISP DT node, as in qcom,glymur-camss.yaml and
     amlogic,c3-isp.yaml. Replace the single 512 KB reg range with
     per-block reg and reg-names entries such as top, fe0, and fe1.
      =20
  2. Split isp-top at 0x0a070000 into a standalone controller and irqchip
     device, and model fe0, fe1, and the other sub-blocks as separate
     platform devices.

I prefer option 1. It matches the shared IRQ, clock, and reset boundaries
and avoids a virtual irqchip just to demux one ISP interrupt, while keeping
the binding modular across SoCs.

What do you think?

>
> Regards,
> Inochi
>
>> +  clocks:
>> +    maxItems: 4
>> +
>> +  clock-names:
>> +    items:
>> +      - const: sys
>> +      - const: raw
>> +      - const: top
>> +      - const: cfg
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  resets:
>> +    maxItems: 1
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Video input from CSI-2 MAC 0.
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Video input from CSI-2 MAC 1.
>> +
>> +    required:
>> +      - port@0
>> +      - port@1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - interrupts
>> +  - resets
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/sophgo,cv1800.h>
>> +    #include <dt-bindings/interrupt-controller/irq.h>
>> +
>> +    isp@a000000 {
>> +        compatible =3D "sophgo,sg2000-isp";
>> +        reg =3D <0x0a000000 0x80000>;
>> +        clocks =3D <&clk CLK_SRC_VIP_SYS_0>,
>> +                 <&clk CLK_RAW_VIP>,
>> +                 <&clk CLK_ISP_TOP_VIP>,
>> +                 <&clk CLK_CFG_REG_VIP>;
>> +        clock-names =3D "sys", "raw", "top", "cfg";
>> +        interrupts =3D <24 IRQ_TYPE_LEVEL_HIGH>;
>> +        resets =3D <&rst 6>;
>> +
>> +        ports {
>> +            #address-cells =3D <1>;
>> +            #size-cells =3D <0>;
>> +
>> +            port@0 {
>> +                reg =3D <0>;
>> +
>> +                endpoint {
>> +                    remote-endpoint =3D <&csi2_out0>;
>> +                };
>> +            };
>> +
>> +            port@1 {
>> +                reg =3D <1>;
>> +
>> +                endpoint {
>> +                    remote-endpoint =3D <&csi2_out1>;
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
