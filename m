Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421594;
	b=V9w304Bsc1OpZk+R4IAIcyS0gOmch5HBw6Ast/keFxPX2yY3+YA2AS+5uKj18dwXOBDU
	 QttX7Le4IiqYZ1Cttp4RM0yuPez3M4iMmdASE3XNz/mFPUfrpAIuLHIBw6+ZsxBVGaPRl
	 sU6gGUNJZIi7hf4B0LPZgFJFew85MgZFVsZs5QUrW3vINa7Mv2zCtwsTfYP8tX6jbyDJ9
	 pRcNTnyMPsY9wqKMxq+Mi09c6q2rmuv/xm3EQNXPQj8NnPXsh7yOALNciT7FtLNPPH/Ho
	 NAuNOuEUV+JMu3Mb4hGCKQRv/3w9g7cST5X4x1/764GmyK1o/I/Geg7nMxu3izm4MlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
	b=ONpQCWiycOVYZiGQf5J4TNyOGiTn9DOo+l9Czu042RLe//LtGjNVv+ZYdPOWAT6kanLA
	 eYn8GqPuVw/tlBsxRrQJTuUaMChbcD3Tkk3eEZhVPL8bcCujk1QSbXawx6yEdVeAsqHy+
	 jMrSxJ6w61CcWbjuXYknKOw/p1zs/sb5Ty5HoiWQRWiPhCIyYver5ckAvbJVFdWYER4mz
	 Qzi60lRCOJxp8M7AbgJAO7I2YMtRipYGnyzNFipM5qI9qAgNC8bu1Y8UdDMdO3Rlg/hY+
	 Az2mNOtHyxgH7b48HAUhf3vex0k0SYhgtJ8fjjsryn7gh7Fovrv95+n3RMzWbV7zaGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJmOBlOV;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC5F606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 01:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJmOBlOV
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f743644693so27667675ad.3
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 17:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421594; x=1799026394; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=jJmOBlOVdKQSzlr0EmUpzRuK81OMgIZvfEWWe9EuYxb1kpz8fJAHkyIxLdHwylcXZ+
         O7J3zxj9onIXdg5HoY1SrwM39zXHMxUbJS/5qTmX47xscsxZVDFTXOS2Mj3QHxTNOp8b
         CJuKS0tND44QaSHn39f4ZDWXd6jYixE5CYx8ik3aOPNDvlDK00dHKd6r5WsFJYZuuD0G
         gcVtrYQoYe/sAh2IC/rOex7XWeRBCt2T+NMB4hIaISbJmRsCxgGXK5PA3EGcOJSBLR80
         Y7S7yVO5L6vf89mm4ac6gatndlpX7qXSevnDYnoikBUugRzHRowlPmJeiTIvpoj+Q+EL
         ZZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421594; x=1799026394;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=gndVxvt6Kfu/BOWJ3sKwV5ZupLpF2qhOA88c3X8aLC5xiqfEpcflBO/4fYQxdc9z6g
         7en0qBfbPrK01Tk8Qw8Uz92RL4L50YebkbRIsdo2eBIcm4F/0SaSsgsQtoOuIJ4OFDid
         mh4IpBoJeJXzUXQ/3c5OI0FcF9G6wtTDnF1q/iN0wfhPMyFMqvP5sIgH5i0RNKE46swD
         dsedmxTJo6FPpBsr+RgovIxc5F23yT17qmg/C5BJk0Z+BVbA4zIoKDworACAOexD+Ezn
         EnszooJrJxruVoJ8IAIWkZyCudu41Xbm52Zlbk/mE6ABa1pRoO2+P5Eg+T8ZuGDWEo6q
         juRg==
X-Forwarded-Encrypted: i=1; AL+hErH1hS1Mf/K7kEV7FuXheQCVwF6IM2u4hgpmy2ckQiIjTzGuLw/sr40Pld6C5g1TEjroPRMkWD0gpSwEMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFM+kxIknC9zf4wtrX+3K5qVwsahpvRtzLcV5Pbjc+R463P2Uf3
	K6/H2NLmZhgSySDZRZLOPzXMQm+5pOy51I76p7sPTiimwqdK6lF7qLh5
X-Gm-Gg: AZFdTZenRdWvZrQVUtClIUOtianZ1RFUNF8NtZgJiLIRUYY/Ms6SMFxe+8GCo2vNq8t
	sSQQLE0VLeWjaJOjGGN2y3/7CE1BxuKgf1VrDla2nhfWYWK8aDnqmmjxgP9U2Yw4hFEWukXNZKD
	k5FRLNFl/M/D7DpDShiCNvGkfolYRVN4Z9JywO3W/nbpzDJ9u5nBEGJViXFbym3NVYEwcln0gJt
	2gKSgHeP8l6ObNKvAUOR3/SfZRwg7LdNeDb/iIt1fFNHUBpVnM7jNYpHbUOf6co8V2m5Z7ivZKU
	ley42FXFArfN3TMJKYZUHWTMqXNOxRS1bKpUGbE6rDYOGPKM8EX4wjagRzkZlUI6sBsq/7Dh38z
	RQ14I5nMF7qCAJTYLgDlPJ/vSiSfJft88CPhVikOKjTBVChJQFUTTZCKfWanAYPWLmNws4C83pr
	6eh4EKj+aUZVp/dsTbVt1yz+EMXQC1oVyGdnnGq8xVuIk6o0n21jNaTh5r6w9VK9ni/9hfcV/BM
	ubtyN7U7tTV3MKolbEHL9o6+mrUAOH/+aPoaKrN7ljI8Ny6MJ7V9a8VYZD1PFKaQZ1XOsDEAnFD
	DLdjycywnQ9udt7BSGW4B7d2kU3Mo1DIQw92nAXgM8TDYvpiTA==
X-Received: by 2002:a17:90b:288c:b0:3bc:453d:e2f5 with SMTP id 98e67ed59e1d1-3bc453de474mr5125090a91.30.1798421593745;
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm37917200a91.15.2026.12.27.17.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Date: Mon, 28 Dec 2026 09:32:40 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azG7gB-h3DXsCGtY@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> receiver sharing a six-lane D-PHY.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
>  1 file changed, 220 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> new file mode 100644
> index 000000000000..ad99a71934d1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> @@ -0,0 +1,220 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 MIPI CSI-2 receiver
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-csi2
> +
> +  reg:
> +    maxItems: 3
> +
> +  reg-names:
> +    items:
> +      - const: mac0
> +      - const: mac1
> +      - const: dphy


NAK on this design.

The mac and the the phy must be spilt into separated devices.

IIRC the mac can be also seperated. Using the same device abstraction
of the vendor code is discouraged. This will make the binding and
the driver unmaintainable for newer devices.

Regards,
Inochi

> +
> +  clocks:
> +    maxItems: 7
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: be
> +      - const: mac0
> +      - const: mac1
> +      - const: rx0
> +      - const: rx1
> +      - const: cfg
> +
> +  resets:
> +    maxItems: 2
> +
> +  reset-names:
> +    items:
> +      - const: vip
> +      - const: cam0
> +
> +  sophgo,vip-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      VIP system controller providing the per-MAC reset controls.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 0.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                maximum: 5
> +
> +              data-lanes:
> +                oneOf:
> +                  - minItems: 1
> +                    maxItems: 2
> +                  - minItems: 4
> +                    maxItems: 4
> +                items:
> +                  maximum: 5
> +
> +              lane-polarities:
> +                oneOf:
> +                  - minItems: 2
> +                    maxItems: 3
> +                  - minItems: 5
> +                    maxItems: 5
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 1.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                minimum: 3
> +                maximum: 5
> +
> +              data-lanes:
> +                minItems: 1
> +                maxItems: 2
> +                items:
> +                  minimum: 3
> +                  maximum: 5
> +
> +              lane-polarities:
> +                minItems: 2
> +                maxItems: 3
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@2:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 0 to ISP.
> +
> +      port@3:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 1 to ISP.
> +
> +    required:
> +      - port@2
> +      - port@3
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names
> +  - sophgo,vip-syscon
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/media/video-interfaces.h>
> +
> +    csi@a0c2000 {
> +        compatible = "sophgo,sg2000-csi2";
> +        reg = <0x0a0c2000 0x1000>,
> +              <0x0a0c4000 0x1000>,
> +              <0x0a0d0000 0x1000>;
> +        reg-names = "mac0", "mac1", "dphy";
> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> +                 <&clk CLK_CSI_BE_VIP>,
> +                 <&clk CLK_CSI_MAC0_VIP>,
> +                 <&clk CLK_CSI_MAC1_VIP>,
> +                 <&clk CLK_CSI0_RX_VIP>,
> +                 <&clk CLK_CSI1_RX_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> +        resets = <&rst 6>, <&rst 99>;
> +        reset-names = "vip", "cam0";
> +        sophgo,vip-syscon = <&vip_sys>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <2>;
> +                    data-lanes = <0 1>;
> +                    remote-endpoint = <&sensor0_out>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <5>;
> +                    data-lanes = <3 4>;
> +                    remote-endpoint = <&sensor1_out>;
> +                };
> +            };
> +
> +            port@2 {
> +                reg = <2>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in0>;
> +                };
> +            };
> +
> +            port@3 {
> +                reg = <3>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
