Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631886;
	b=4QxJFoWSTBkpuEgBH9i0mnjfaimk2TrXjq1zP4nr8kbgjalnYGjWhw48YRai+5Mz4Dtn
	 h8rAxZ4YiR7Xo7pG22COb7x36isnFPmTX+FftmyLDbjjt0I5psdBqQVL1f4dbaRoyGFnl
	 1BovizlyataZaG97eFo6PZinU+ZEU7+eknQiOB/pVWRJf8cI+UZ9sftNdD+EoBylV8zuM
	 eGo4eI0kmhJjGw8aitIuxzPw+gdOHRnrEC4aUDRCXQS84JHI7f6JUs9aoq4glWoqSyzfI
	 71f4WveI9oZxb7wI6y/To/1c23+744HBiWRCBTwzCnQL6kITr8crGVUG7lfiGCJ8WbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
	b=Kd+KVeN32t/H61d4vZ0Nb9QjnVJMXstvvbNAgQMTbD0vJNSGHxxKCibRr0itDAJ8uu74
	 KOiHRFrsWgiQ2Le1s98nuo2sq1VOI/U11bH1PKWMPioGvYatyBARH+j/QwPiaLNLlyLYd
	 65YUVPNKAk8NN4zS5zfzvFw5rfPkqaM6dPU5DY3ZcXeZ6Z8SrBx6hYWL5QIYd+GSBXINR
	 Ve+73TQpqEUs5vPyHOcHyrewlnb//7XK7jbQJa7ERiGjUga8WUiZJBXApPmKOxUfBKfsy
	 Jd8v9WSwkM4ogXsSN6Ur7qpwWRn7mecrmfbD+6Xwhj1hKdo3yf3uvnJFRBJ7qA9pduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfgzaQlC;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59055606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59055606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfgzaQlC
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3694675b3a.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631885; x=1799236685; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=AfgzaQlCRxUNXi486dZHrxb0UvX6dOsYmWy/EjPPs08RKl3/Tnx4xTtq6Ju2VSOHyL
         TbO7uTxER7R4EIBGSv573eDDUIV8BphBXZXuv1tvbhAz9JPxae4H5o2D2qePKIskYafO
         jrDZDn3WD2/3kr+dx++j8PARJdDbsZ+2dB6HnHbrcTN+IPOA0o7msdrmLsZGEP6Z8fqp
         FPOlZMpFt455BZVso1EF+F//3BGM5BNLpEDrKPSE35j2FkPNHxl0QOT6J8rrxwsbDCsh
         THz6X67ncQgRMXzPC8dksMIFXFQ5JijqHCftiGiulHubiz0QCr3nITlxjQ3QLiNwdQlP
         6jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631885; x=1799236685;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=PTz2JSowK3umJbu81N8iPrIBMpCY8xa+GuK8FhTBau17Rw+FRSj2u/Y0uPCrn54rBR
         vG6D3meFhtZQAIbiQA7WgzN0vOaRUJ/HiNFeWzCRnJU4Zt7SMm4co8pybH8mLx4evLuB
         NByIUDwK1TpWUHWHY6YcGPMB6VzYqmUSzbPeNkRcKd4foskCY7s6DwGRPEqP4ftdLzqt
         N4fZd6rJzxfjDQSa/stbSaMB+t/Ud8QwmcRbKcULieNBXLOnFAAvuXVKxbFUoD3VkfA0
         z42EXwphjg6Xk3Pkv40HxRpngyG/+uzNByTLOka3q8mjPGVKz/PzDpScC7d4JkpAKXbc
         Lvmw==
X-Forwarded-Encrypted: i=1; AL+hErEQTRelRDZR7Y1QguxPLVe6n6i/6Ztpj36aXQYBKVMPu7FUYgtfjABoAjzGk8BrYH7a3uIchQF7hE2A+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyX5RQhfxcYcBPi1jDmNhoW+qyzkityrvcR8457DpOh3l2ZHHz
	XNaVYQQtLhWOv1sQpMymRl/3m8S2f6HTGOpLXLzjMCjxBPhiYIYiltT9
X-Gm-Gg: AZFdTZe/8ncuyr58SWjxNb+G35APd1fOOtb2sYSwoQK9Oh38dqw0CpsNqh/zdkvnOCB
	kF6G0MV/MHFjJ0nFmBk1+wNRTUHRrxdCclVOS+kmRaF80JFzXhK/+hd8wIOzkfg+ENrezYJQHCn
	iWPp/j2AiDnmM9td6BakQak70WyKR1oFnWdlHRPVuOBNNrifp+F8LURegqQxfXRe0xKhXVF2wZ/
	zxcXt6rshkTyKmhMTPXS4laOPwD6NBKOzeIxrzO9m5qDu9hrJVghwXRebSXhOVsQcN2P0DWvIxT
	bwqnPY97ISqVNWsaD0XuZTQIfiyDd1Yg9m2InmbOBHxyeQQnbYe2cGzyNF97G2ZsO7tp30XyWxp
	evjv4N0ChbuFs5vJIUaeiqhjaKHaVgmTX0Au6wvhWydsG00PisFBcv2s1Am9pylpRRl1d9YkloP
	Nj21cno67nKn3+srpCWFDo7ZxNjUNeF+WeAQLR3hKkCqwFc/7c05VBbKDHgpPxxLrr1zAsheU0H
	sQM1OxlRzSUx5eTUqPTFlUvaBPKdLyPyHMTJWg6wd7oYFWR9u6c6Z687ro9d0YdlO44RouTNnKR
	0i10yK31+1QTQHM4ke8oL+qIonWFT31YpPn+zY2cyDERGBJd
X-Received: by 2002:a05:6a00:94f2:b0:8f2:2bc5:3ec9 with SMTP id d2e1a72fcca58-8f274c64f74mr21946645b3a.15.1798631884527;
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm24789645b3a.8.2026.12.30.03.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Date: Wed, 30 Dec 2026 19:57:27 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azTwk1M-XmHQinjb@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
 <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>

On Wed, Dec 30, 2026 at 07:47:43PM +0800, Shuwei Wu wrote:
> Hi Inochi,
> 
> On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> > On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> >> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> >> receiver sharing a six-lane D-PHY.
> >> 
> >> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> >> ---
> >>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
> >>  1 file changed, 220 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> new file mode 100644
> >> index 000000000000..ad99a71934d1
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> @@ -0,0 +1,220 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Sophgo SG2000 MIPI CSI-2 receiver
> >> +
> >> +maintainers:
> >> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> >> +
> >> +description:
> >> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> >> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> >> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: sophgo,sg2000-csi2
> >> +
> >> +  reg:
> >> +    maxItems: 3
> >> +
> >> +  reg-names:
> >> +    items:
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: dphy
> >
> >
> > NAK on this design.
> >
> > The mac and the the phy must be spilt into separated devices.
> >
> > IIRC the mac can be also seperated. Using the same device abstraction
> > of the vendor code is discouraged. This will make the binding and
> > the driver unmaintainable for newer devices.
> 
> Thanks for pointing this out.
> 
> I will seperate them in the next version.
> 

Before you do something further, I want to ensure whether you understand
the vendor codew fully? or just rewrite them with LLM? 

Even for me, I  can hardly understand the vendor code because of limited
documents. If you just do the rewrite with LLM without any document.
Please stop doing this and try to submit the thing you can ensure. 

My LLM scan told me that there are multiple behavior can not be ensured,
especially in the CSI device. So I am very curious about how do you
write this driver.

Regards,
Inochi

> >
> > Regards,
> > Inochi
> >
> >> +
> >> +  clocks:
> >> +    maxItems: 7
> >> +
> >> +  clock-names:
> >> +    items:
> >> +      - const: sys
> >> +      - const: be
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: rx0
> >> +      - const: rx1
> >> +      - const: cfg
> >> +
> >> +  resets:
> >> +    maxItems: 2
> >> +
> >> +  reset-names:
> >> +    items:
> >> +      - const: vip
> >> +      - const: cam0
> >> +
> >> +  sophgo,vip-syscon:
> >> +    $ref: /schemas/types.yaml#/definitions/phandle
> >> +    description:
> >> +      VIP system controller providing the per-MAC reset controls.
> >> +
> >> +  ports:
> >> +    $ref: /schemas/graph.yaml#/properties/ports
> >> +
> >> +    properties:
> >> +      port@0:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 0.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                oneOf:
> >> +                  - minItems: 1
> >> +                    maxItems: 2
> >> +                  - minItems: 4
> >> +                    maxItems: 4
> >> +                items:
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                oneOf:
> >> +                  - minItems: 2
> >> +                    maxItems: 3
> >> +                  - minItems: 5
> >> +                    maxItems: 5
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@1:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 1.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                minimum: 3
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                minItems: 1
> >> +                maxItems: 2
> >> +                items:
> >> +                  minimum: 3
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                minItems: 2
> >> +                maxItems: 3
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@2:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 0 to ISP.
> >> +
> >> +      port@3:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 1 to ISP.
> >> +
> >> +    required:
> >> +      - port@2
> >> +      - port@3
> >> +
> >> +required:
> >> +  - compatible
> >> +  - reg
> >> +  - reg-names
> >> +  - clocks
> >> +  - clock-names
> >> +  - resets
> >> +  - reset-names
> >> +  - sophgo,vip-syscon
> >> +  - ports
> >> +
> >> +additionalProperties: false
> >> +
> >> +examples:
> >> +  - |
> >> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> >> +    #include <dt-bindings/media/video-interfaces.h>
> >> +
> >> +    csi@a0c2000 {
> >> +        compatible = "sophgo,sg2000-csi2";
> >> +        reg = <0x0a0c2000 0x1000>,
> >> +              <0x0a0c4000 0x1000>,
> >> +              <0x0a0d0000 0x1000>;
> >> +        reg-names = "mac0", "mac1", "dphy";
> >> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> >> +                 <&clk CLK_CSI_BE_VIP>,
> >> +                 <&clk CLK_CSI_MAC0_VIP>,
> >> +                 <&clk CLK_CSI_MAC1_VIP>,
> >> +                 <&clk CLK_CSI0_RX_VIP>,
> >> +                 <&clk CLK_CSI1_RX_VIP>,
> >> +                 <&clk CLK_CFG_REG_VIP>;
> >> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> >> +        resets = <&rst 6>, <&rst 99>;
> >> +        reset-names = "vip", "cam0";
> >> +        sophgo,vip-syscon = <&vip_sys>;
> >> +
> >> +        ports {
> >> +            #address-cells = <1>;
> >> +            #size-cells = <0>;
> >> +
> >> +            port@0 {
> >> +                reg = <0>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <2>;
> >> +                    data-lanes = <0 1>;
> >> +                    remote-endpoint = <&sensor0_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@1 {
> >> +                reg = <1>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <5>;
> >> +                    data-lanes = <3 4>;
> >> +                    remote-endpoint = <&sensor1_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@2 {
> >> +                reg = <2>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in0>;
> >> +                };
> >> +            };
> >> +
> >> +            port@3 {
> >> +                reg = <3>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in1>;
> >> +                };
> >> +            };
> >> +        };
> >> +    };
> >> 
> >> -- 
> >> 2.55.0
> >> 
> 
> -- 
> Best regards,
> Shuwei Wu
