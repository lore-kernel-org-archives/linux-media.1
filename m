Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376937;
	b=pmQSc7U1Sz8E8cNUgnuJ6imhBaRqJ4WFfh77rm7IRIFwke0utmWiVvJtJpkf1NoVq72d
	 qBltTsMYCjV5r8t0rXf16wOFC4iI8wexETzYYNNzWWUZCGmhv8p2LTUE2ubXFeFE0QpoK
	 7BBVq09W3Dct8w/LV98WUPcEYVDNJMHvTEqliT7NwAwsFWZXftlpSj2/LgbJKZYLNdWHl
	 q/Vc1C1DY4PhRpfDAUlYbhjwRLLmbG3zJDvRNCHYq0I0k6ML4Cm5wS73NpSG4Om3en1Hp
	 +LmEEL6iuvC8lHHu+Dy+3FzIQlvXP8NvFim4/epTkey1FE93tntRe4ZziM2e4HKKaNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
	b=xIUvuocsNzQkyOMU9UrM8q9jy/gqAEPIdfcKMjRgFYLCiz2Ec5/d/SccZPGMDF7jIvDV
	 BLiL8Ztfxd2r9OGmDWKjGYuplT0vbzAXdhE+kSWhQawdcQtHQHmOWae0KRVMz/xkohAhR
	 chNqphrRhilUtAbicOEBps4tyW1YVbi3DNjUeyYuXln57bNMCZIbcpsXwU4ewQ+5PEdyj
	 d1rAkht4wjy4S2IGNmgWYbtc5scFavhbXUobnZYz/vxjgiMNW3yG9HIbKZeESTA7Vre0c
	 1QvboBWOIYj07VD7F/+OFrDwcVjEbmzTAolcCTphiqC4JAZ+f4NYdwpl7MTijxRhOsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCz2cmPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08D3606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08D3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCz2cmPm
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c48582654so5350391cf.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 01:35:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376935; cv=none;
        d=google.com; s=arc-20260327;
        b=KOZ5XuSXxnfCcKUox4a9v7j27/oyUCSkLI23zHT9Pb5Le/gKLDGUmbD7F9rOApe+nY
         oe6ojFcTRP4P495/q5rrmlHkKzGbOApelzoSTtfaHLnslvR+MCM1609njTTzOIrvgUIQ
         /Cg3wsP7+elpMVXxIwwVedraje40MC1CtN1O9ULbvZyYYpjxFKuXlHUVDdsIOc+n81MS
         a30snMP8bYujFIkA87xnlsHJm+2n3tz3h/s9Mtv86TZg8Cr+3dJOSSsOBu36JQAj+Duo
         m2/D43iWpFGf0L52nUEJdJEIIZD8bnrJmrCxDcu3ryHjKUKQl3NzczP21qGv7O3ruIUN
         omdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
        fh=WNnpakOhH4VMFPJwd/Hql7lPK28ookjacYLBsT0kZkw=;
        b=nlejsw1Ow5wt9Ole+l1MrO1uQis+sgPf1e7GiDk7oo5XNW/yNADETauo+QCltKj6Ne
         vd86AKdZ3KvaR2dGGQ0VxQYBNlNa1O2wEa2yYmAnv9ibW1cP/ocaCTwwFW64RVHSUnh1
         0WlHVRspzcs4bsDGI4/wFSOfvm8I6hgSM1tA/BBHjRoUeWhe4IUepgKf9gtyJRamQeHu
         L5ndWLgZB+jmgVxQaH1dVY+2HYcw7LawjG5cW+/QrCjjWfTUTEK4pPcIZjdIDSk23hpP
         wSF6xyWt6kS+UBYPU4/x/FjM0CroIkE0EepEQpzbmMZoCR4B2UBxhXxWLTDX9T6htkOB
         Vjmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376935; x=1796981735; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
        b=FCz2cmPmW4RVBA0prl/zf7yNTEeivkz+en4AiwoxLqg0z7lFUJYCxDLZBMox7c8/0w
         TNq1QGJNNUh1CV1hVHppcVFvsGFVxh8CCvF9c907Qj8Tc4frVlJtCCYUs8b1lViliM69
         v8OIftraX6C6ZqnAPgApsQu5+4gne2qfADDITaQGsFaMvKkK9qSmdHdN1Ps5ESQ2zyuv
         ltZ0Qw7kM4GsEpuL85akBnHbmeLkBM+ZZ2Hj/X+a7+xQ2htWwfIOZIsGufgDNOsF0h6O
         0Txmn2v+8dMF6bPSWY07DOjYojRKyz1OkhGU9zVWZ41/sgU/qzAVCe10FSzrMBO8E95d
         C6Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376935; x=1796981735;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
        b=dDu+iDjfRHxPaV5E8LQmlZfev4HzJZFLaZGVUxykCXRBuLXL8NpfN6ml9h02o2P9sk
         FTLlwpXXm7RAgA/zeIV5VJpCWoM35SdaklQ/xnkYtod8+jfsYG+sfswKT9zl4NLY5HiF
         rwr0J1XIT6VNLXTOUTvlN+aHz+/ALnOq1mbpK7OJKv012zPXYMr7gGEw2EU/3SMmnJJg
         O5TBfrYxotopbLvhdSmMXFFYHs/H2qarcAPao/vvTf4Wpe9bIIB0yZCU4rViGLkQByLQ
         nrUWwVREnwGJI8hwDjhCPJKYfdXhFVQ3RIKoq6+vbKXqKxlQmhhKaA4rFB6e9AmmXAUx
         4SFg==
X-Gm-Message-State: APuU4Z9z4K++/9r02Qi473bzH4+D4GCDdUqXQU/c+pk2jhSVvITTbAci
	WaOkR/jWA5pRL6jab6RJjW0WM1yfh4UzTxS07jjtQAJLExEQL4qcL9t2n6jT5/kvmPXjFN3IoRa
	WFVuLUmMrRBMWTGj8JAP5Np3wb2Gi9h8=
X-Gm-Gg: AZFdTZfUygKZAVU31orpSCpgXWNp6N637h6SX+K3rnw/WY9e+dqfUKEIo4ZS0MeNm0G
	5E7h5h9NfggpFPuAoQylIFI+5vJXDLU3GGYbi0vqB/Px7YKq7eW/edGrfZ2LPBD6YUxlp+w1kDT
	NE5eurDk04jREUqeewnRnUgZfMuA4pC1FuCh4WoparScoLKn0konUxd7ZhgMvXyf6GEVFODXRp+
	x/BHPPxugoGwHvmHl7jR/XG0zTMkm/S15IJoA9mmjk4eWhFUNHHh9ATzLgKxThE29I8PJDWobGQ
	un2KrDezpsPZv6Nnqtc1B0QNW28CZLa+oY06JBF1Bpqoe20s9yaB1ID0P6FOo4ZHIz/A0IaQlV+
	lKQRWlNTJKntkfWKgfeAxLpIPvGEYL2LjY8y3GYWnQ+27SrEiuhOPPeZIuJEU2fHIPcCSqLKYRb
	3UgiwrvuMEvPst5Q==
X-Received: by 2002:a05:622a:4c7:b0:55e:2d5e:b116 with SMTP id
 d75a77b69052e-55e385983d3mr19633381cf.9.1796376935548; Fri, 04 Dec 2026
 01:35:35 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com> <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
In-Reply-To: <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 4 Dec 2026 16:35:24 +0700
X-Gm-Features: Aa3M54pClD7cC3bcU43af_5mRxy9zQ6RXon3AuGm_0UlOqtBeT1qjuVzySYL_1c
Message-ID: <CADA=zOOoaJrmT6wNeVKevQpsd_gGj50bQP9urSXLrPtwpHksmg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image sensor
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, chernyav.a@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Tuan Kiet and Andrii,

I tested the full v4 series (both patch 1/2 dt-bindings and patch 2/2
driver) on a Xiaomi Mi A1 (tissot, qcom-msm8953) running v7.4.0-rc1 with
the CAMSS pipeline.

The sensor probes cleanly via CCI/I2C and successfully captures full-resolution
frames (2584x1944) through libcamera:

$ cat /proc/device-tree/model; echo ""; uname -a
Xiaomi Mi A1
Linux maple-box 7.4.0-rc1-msm8953+ #4 SMP PREEMPT Sat Nov 28 22:42:18
WIB 2026 aarch64 GNU/Linux

$ cam -l
[0:06:17.184274101] [1688]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
[0:06:17.259942818] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
's5k5e8'
[0:06:17.260069990] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:17.265982488] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
'ov12a10'
[0:06:17.266042064] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:17.278319400] [1692]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 's5k5e8.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:17.278449904] [1692]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for s5k5e8
[0:06:17.281595974] [1692]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 'ov12a10.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:17.281699399] [1692]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for ov12a10
Available cameras:
1: Internal front camera (/base/soc@0/cci@1b0c000/i2c-bus@1/camera@2d)
2: Internal back camera (/base/soc@0/cci@1b0c000/i2c-bus@0/camera@10)

$ cam -c 1 --capture=5
[0:06:35.395518653] [1693]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
[0:06:35.474926338] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
's5k5e8'
[0:06:35.475027580] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:35.481332511] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
'ov12a10'
[0:06:35.481424170] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:35.494173709] [1696]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 's5k5e8.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:35.494338019] [1696]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for s5k5e8
[0:06:35.497772754] [1696]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 'ov12a10.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:35.497915556] [1696]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for ov12a10
Using camera /base/soc@0/cci@1b0c000/i2c-bus@1/camera@2d as cam0
[0:06:35.499929099] [1693]  INFO Camera camera.cpp:1202 configuring
streams: (0) 2584x1944-ABGR8888
[0:06:35.500690030] [1696]  WARN CameraSensor
camera_sensor_legacy.cpp:501 's5k5e8 3-002d': No sensor delays found
in static properties. Assuming unverified defaults.
[0:06:35.501002089] [1696]  INFO IPASoft soft_simple.cpp:251 IPASoft:
Exposure 4-1964, gain 0-512 (1)
cam0: Capture 5 frames
395.707603 (0.00 fps) cam0-stream0 seq: 000000 bytesused: 20093184
395.741053 (29.90 fps) cam0-stream0 seq: 000001 bytesused: 20093184
395.774507 (29.89 fps) cam0-stream0 seq: 000002 bytesused: 20093184
396.008681 (4.27 fps) cam0-stream0 seq: 000003 bytesused: 20093184
396.276308 (3.74 fps) cam0-stream0 seq: 000004 bytesused: 20093184

Note: Since libcamera does not yet include a dedicated tuning file for
s5k5e8 (falling back to uncalibrated.yaml), the sample image shows raw
uncalibrated colors/exposure, while frame capture and streaming over
MIPI CSI-2 work reliably.

Sample captured image (Xiaomi Mi A1 front camera, S5K5E8):
https://github.com/hikmahgumelar/xiaomi-tissot-mainline-notes/blob/main/7.4.0-rc1/s5k5e8-front-test.jpg

Tested-by: Hikmah Gumelar <hikmahgumelar@gmail.com>

Best regards,
Hikmah Gumelar

Pada Sel, 1 Des 2026 pukul 18.02 Tuan Kiet Huynh
<huynhtuankiet33@gmail.com> menulis:
>
> From: Andrii Cherniavskyi <chernyav.a@gmail.com>
>
> Add Device Tree bindings for the Samsung S5K5E8 5MP RAW10 CMOS image
> sensor, including required regulators, optional reset/powerdown GPIOs,
> and 2-lane MIPI CSI-2 endpoint properties.
>
> Signed-off-by: Andrii Cherniavskyi <chernyav.a@gmail.com>
> Co-developed-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> Signed-off-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> ---
>  .../bindings/media/i2c/samsung,s5k5e8.yaml    | 109 ++++++++++++++++++
>  MAINTAINERS                                   |   8 ++
>  2 files changed, 117 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
>
> diff --git a/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> new file mode 100644
> index 000000000..3aa50bd58
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> @@ -0,0 +1,109 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/i2c/samsung,s5k5e8.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Samsung S5K5E8 Image Sensor
> +
> +description:
> +  Samsung S5K5E8 is a 5MP CMOS image sensor controlled over an I2C-compatible
> +  serial interface, outputting RAW10 image data over a 2-lane MIPI D-PHY
> +  interface.
> +
> +maintainers:
> +  - Andrii Cherniavskyi <chernyav.a@gmail.com>
> +  - Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> +
> +allOf:
> +  - $ref: /schemas/media/video-interface-devices.yaml#
> +
> +properties:
> +  compatible:
> +    const: samsung,s5k5e8
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    description: MCLK supply clock.
> +    maxItems: 1
> +
> +  reset-gpios:
> +    description: Active low GPIO connected to RESET pad of the sensor.
> +    maxItems: 1
> +
> +  powerdown-gpios:
> +    description:
> +      Active low GPIO connected to the XSHUTDN (powerdown) pad of the sensor.
> +    maxItems: 1
> +
> +  vdda-supply:
> +    description: Analogue voltage supply, 2.8 volts.
> +
> +  vddd-supply:
> +    description: Digital core voltage supply, 1.2 volts.
> +
> +  vddio-supply:
> +    description: Digital I/O voltage supply, 1.8 or 2.8 volts.
> +
> +  port:
> +    $ref: /schemas/graph.yaml#/$defs/port-base
> +    additionalProperties: false
> +
> +    properties:
> +      endpoint:
> +        $ref: /schemas/media/video-interfaces.yaml#
> +        unevaluatedProperties: false
> +
> +        properties:
> +          data-lanes:
> +            items:
> +              - const: 1
> +              - const: 2
> +
> +        required:
> +          - data-lanes
> +          - link-frequencies
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - vdda-supply
> +  - vddd-supply
> +  - vddio-supply
> +  - port
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +      #include <dt-bindings/gpio/gpio.h>
> +
> +      i2c {
> +          #address-cells = <1>;
> +          #size-cells = <0>;
> +
> +          camera@2d {
> +              compatible = "samsung,s5k5e8";
> +              reg = <0x2d>;
> +              clocks = <&camera_mclk 0>;
> +              assigned-clocks = <&camera_mclk 0>;
> +              assigned-clock-rates = <24000000>;
> +              reset-gpios = <&gpio1 10 GPIO_ACTIVE_LOW>;
> +              powerdown-gpios = <&gpio1 11 GPIO_ACTIVE_LOW>;
> +              vdda-supply = <&vreg_2p8>;
> +              vddd-supply = <&vreg_1p2>;
> +              vddio-supply = <&vreg_1p8>;
> +
> +              port {
> +                  endpoint {
> +                      data-lanes = <1 2>;
> +                      link-frequencies = /bits/ 64 <420000000>;
> +                      remote-endpoint = <&mipi_csi2_ep>;
> +                  };
> +              };
> +          };
> +      };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f72ce07a4..10b7bf57a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25013,6 +25013,14 @@ M:     Andrzej Hajda <andrzej.hajda@intel.com>
>  S:     Supported
>  F:     drivers/media/i2c/s5k5baf.c
>
> +SAMSUNG S5K5E8 CAMERA DRIVER
> +M:     Andrii Cherniavskyi <chernyav.a@gmail.com>
> +M:     Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> +L:     linux-media@vger.kernel.org
> +S:     Maintained
> +T:     git git://linuxtv.org/media_tree.git
> +F:     Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> +
>  SAMSUNG S5KJN1 CAMERA DRIVER
>  M:     Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>  S:     Maintained
>
> base-commit: ccf78740d63813c452c035b57d17a650492562fa
> --
> 2.43.0
>


-- 
Best regards,
Hikmah Gumelar
