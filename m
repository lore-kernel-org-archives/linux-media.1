Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577612;
	b=ZIJjZTlCaYfLcb4KOKbTRjEJuc02Rv6Ol8FfLKtBGmHYIWtbehzxE6NK0dWeAPME6T/E
	 8XuTeOQWp5rqjrASBVR1UwCVlZ7xEqTLqRcQjEh8LGbcIyHIZoYUj7jfzR43bMNThL4SH
	 9wYg5SER2yN2B9vKSfEx6Svow1s7KKJczRSXAfAyEt9E4wUSn3cVHploFpWqfeYdtgJ0O
	 2hWhS5BGJXOclIZSQS91LHQZkXdFGCBcsM/MMq9w14oAdOxxq0dy3MomPpK53mL4JWak/
	 8gdk66Fa/lSyRe8B0YeJC02hmL4+tYwXGf1fcUNLsu1W42aiHDbo282pQNIgwb9BWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/eQzkaPjfJT83uO1CbgtHO87wLLOknmhBzSYkpbt8k4=;
	b=TpscuuIxfsQGKG/hbPCkuFvP2dwHEZRixtOeY4zfLIATZkNa4k1BajsfMLTEWYafo4MY
	 i/c3lsffs8R6KNPfSY/h6YkPaFnMX1HlztfDv/rseXTDfscXFjoYZ0z0rqDEVoLslDYCu
	 koODGN3DkbUwuNW1ssxvbHoMhP7BWzAPFGn6WWBCC6SejNLbjuswNVlWMe8b9xa8UBKRC
	 n/5lNj4dtMZHTWhQ9y3KmnxY0tuSlV/1xDgUiS7ZkY4YmXv7oRmPDxX0yZv9Pkvut171I
	 6SxBz5hNQu2WP5HUvBaCh7PI0KsWiV1wyut/1VXiO+SmNheRlzUJuNnlJzgG7UTOfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="nu5/UvET";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1F2606A332
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1F2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nu5/UvET
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso668103a12.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797577611; x=1798182411; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eQzkaPjfJT83uO1CbgtHO87wLLOknmhBzSYkpbt8k4=;
        b=nu5/UvETV+ua70bDGv2yuAXyDwEfMQQzLwK8NflEb5fp0vkpKCFSgr1AeJlCNbkrFa
         F89cOvMDIm31ARt1GNgQ+oK3ubF2EXv5LfLtJN81KEiMDGgrl1USOqsNqIP8Jv7OGBlT
         FKTriuc9K7YeIMMrBGJDrmj4Adr+uAvqlxfNY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577611; x=1798182411;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/eQzkaPjfJT83uO1CbgtHO87wLLOknmhBzSYkpbt8k4=;
        b=jY0s8EDr7Ad1K/ibk9tvG3JwlwXNf+IcaIVvsunP5pU4uDeLWm1sg2+/0pqbFeH9TF
         FuVhOKoqPhyhL9nzMDvCcGcN0J4kXAed8A7lqjpWuxSMBIB35Xa52LA3LN2bUx/303rc
         QfnAF4KbFbs2/nzAXtDvd/MBcFRY1F6ME/CF5eA4hRv2h38GXRlwX+Ia+MQQMILZr5oE
         9lKE/DVQbMq8JQaQsyBV1eUHN/MU6IJv88OgtkZelnvMldetGC1Wo+QFBjpyHoh/GJYg
         HuWkC5TiTQ3xCnEAwatOOtNiWy7sIq5wQQ2f4xSDWT/1v5veEk8QT/7Bu4kaH/KWRuRB
         bmTw==
X-Gm-Message-State: AB4q+uFIpMH66c7JCBTAYKXKlGWAm2mVgTwIsz2Nvxku3auudb9NCZU8
	71swD+QDkd1x2+lMTpW/OUYX4ReJ/jv6bvnp7gTBT4c2IezayM9C1a9HETp5Lev94yjdjvHsEjd
	Auh8R+g==
X-Gm-Gg: AZFdTZfvpo6vkz1rzYe4ENVtu7+5Jtc3cDatMeSmdZuznRDjGzEBF9o4DLbU/l2XyX0
	0F6I+9CySfsLRSVZcGRRmLpAS8fg4d2n5217jqcoiP+kHgW77L1Lv7k8U9eggKt8jcm72TN6jGE
	bJ6c1/kqT1G5ASB/dg9NCNKfSaSHaf9Mf71IPaAoVrly9P84YubLpYPRf8rwj8sfaIKaQzt4JJJ
	uDD0pJABwZ9Fx4c+sXbCuYSAlRkDU71rXn5wLf845/gooXYuAxb2FLm5wWXqxYknIaEFGCWBflK
	LMRvA8kUkjjj1DraDF6yZOOX0hzIGUL2QNwM7nrdlwrUpazhdVCwXViboEWKRTxAVY0Qh7fcLy3
	Rk+6dDNYJm4SF0rudeeWytIaTM1KxHFikBb3kcn4r5d+UTbmLMDdKEheJs0kkTFsCe86JZ8mw9R
	iIEe9plnhcZbPPKunrcugFMxN7KD/AlflbUUCDSxXx9pHse10WB76IhZthh1M0VphR9yFVkzBfa
	07S3As1ZkbjDWPt7wn2iKKASOOiIMOxLe5m0UlX8VWCawNdHf9yDXaB8uZlje4iXwlFvRROh69O
	T0DY8aO8vlPdSNOC3WPU6C3lAjC89b4MUaoX8bhQ8CE7PXWjtT9qrd52MNT4l2LuetAQYZO3HW9
	B8O6Z/lw7QDXc9UNxqqDjITOVLrTDD/mm
X-Received: by 2002:a05:6a21:e08a:b0:3fd:15c0:6c51 with SMTP id adf61e73a8af0-429e97a8facmr4764580637.52.1797577611011;
        Thu, 17 Dec 2026 23:06:51 -0800 (PST)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com. [74.125.82.46])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8eb3dsm8381990a12.27.2026.12.17.23.06.50
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:06:50 -0800 (PST)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2122196c88.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:06:50 -0800 (PST)
X-Received: by 2002:a05:701b:464e:20b0:1b7:fa6e:d8e8 with SMTP id
 a92af1059eb24-1bbfdb93218mr4232039c88.0.1797577606490; Thu, 17 Dec 2026
 23:06:46 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261028220109.95107-1-perrygjoyce97@gmail.com> <20261217221901.48015-1-perrygjoyce97@gmail.com>
In-Reply-To: <20261217221901.48015-1-perrygjoyce97@gmail.com>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Fri, 18 Dec 2026 08:06:32 +0100
X-Gmail-Original-Message-ID: <CANiDSCsKOOuvJQ7Pk=YXqksW+D8uvWjao7SW0qq2GsELP7jo0w@mail.gmail.com>
X-Gm-Features: Aa3M54oPL_ktO-flkbOnwl8xCeAlwJ8mtF45AyjkK9-AKT6Zx2tIdzW2ngc-vvc
Message-ID: <CANiDSCsKOOuvJQ7Pk=YXqksW+D8uvWjao7SW0qq2GsELP7jo0w@mail.gmail.com>
Subject: Re: [PATCH v2] media: uvcvideo: Add PROBE_DEF quirk for Logitech Brio 500
To: Perry Joyce <perrygjoyce97@gmail.com>
Cc: linux-media@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, hansg@kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Perry

Thanks for your patch and sorry for neglecting your v1. I was trying
to get the port to USB_DEVICE_AND_INTERFACE_INFO landed before
accepting more quirks.

On Thu, 17 Dec 2026 at 23:19, Perry Joyce <perrygjoyce97@gmail.com> wrote:
>
> The Logitech Brio 500 fails to set the probe control during
> initialisation:
>
>   uvcvideo 1-3:1.1: Failed to set UVC probe control : -32 (exp. 26).
>
> Loading uvcvideo with quirks=0x100 (UVC_QUIRK_PROBE_DEF) makes the
> error go away, including across reboots, and 1920x1080 MJPEG capture
> at 30 fps keeps working.
>
> Add the device to the quirk list.
>
>  Bus 001 Device 002: ID 046d:0943 Logitech, Inc. Brio 500
>  Negotiated speed: High Speed (480Mbps)
>  Device Descriptor:
>    bLength                18
>    bDescriptorType         1
>    bcdUSB               2.10
>    bDeviceClass          239 Miscellaneous Device
>    bDeviceSubClass         2 [unknown]
>    bDeviceProtocol         1 Interface Association
>    bMaxPacketSize0        64
>    idVendor           0x046d Logitech, Inc.
>    idProduct          0x0943 Brio 500
>    bcdDevice            0.21
>    iManufacturer           0
>    iProduct                2 Brio 500
>    iSerial                 3 2419LZ50AFL8
>    bNumConfigurations      1
>    Configuration Descriptor:
>      bLength                 9
>      bDescriptorType         2
>      wTotalLength       0x0a22
>      bNumInterfaces          6
>      bConfigurationValue     1
>      iConfiguration          0
>      bmAttributes         0x80
>        (Bus Powered)
>      MaxPower              500mA
>      Interface Association:
>        bLength                 8
>        bDescriptorType        11
>        bFirstInterface         0
>        bInterfaceCount         2
>        bFunctionClass         14 Video
>        bFunctionSubClass       3 Video Interface Collection
>        bFunctionProtocol       0
>        iFunction               0
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        0
>        bAlternateSetting       0
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      1 Video Control
>        bInterfaceProtocol      0
>        iInterface              0
>        VideoControl Interface Descriptor:
>          bLength                13
>          bDescriptorType        36
>          bDescriptorSubtype      1 (HEADER)
>          bcdUVC               1.00
>          wTotalLength       0x0126
>          dwClockFrequency       30.000000MHz
>          bInCollection           1
>          baInterfaceNr( 0)       1
>        VideoControl Interface Descriptor:
>          bLength                18
>          bDescriptorType        36
>          bDescriptorSubtype      2 (INPUT_TERMINAL)
>          bTerminalID             1
>          wTerminalType      0x0201 Camera Sensor
>          bAssocTerminal          0
>          iTerminal               0
>          wObjectiveFocalLengthMin      0
>          wObjectiveFocalLengthMax      0
>          wOcularFocalLength            0
>          bControlSize                  3
>          bmControls           0x00020a2e
>            Auto-Exposure Mode
>            Auto-Exposure Priority
>            Exposure Time (Absolute)
>            Focus (Absolute)
>            Zoom (Absolute)
>            PanTilt (Absolute)
>            Focus, Auto
>        VideoControl Interface Descriptor:
>          bLength                11
>          bDescriptorType        36
>          bDescriptorSubtype      5 (PROCESSING_UNIT)
>        Warning: Descriptor too short
>          bUnitID                 3
>          bSourceID               1
>          wMaxMultiplier      16384
>          bControlSize            2
>          bmControls     0x0000175b
>            Brightness
>            Contrast
>            Saturation
>            Sharpness
>            White Balance Temperature
>            Backlight Compensation
>            Gain
>            Power Line Frequency
>            White Balance Temperature, Auto
>          iProcessing             0
>          bmVideoStandards     0x1b
>            None
>            NTSC - 525/60
>            SECAM - 625/50
>            NTSC - 625/50
>        VideoControl Interface Descriptor:
>          bLength                27
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                 2
>          guidExtensionCode         {2c49d16a-32b8-4485-3ea8-643a152362f2}
>          bNumControls            6
>          bNrInPins               1
>          baSourceID( 0)          6
>          bControlSize            2
>          bmControls( 0)       0x3f
>          bmControls( 1)       0x00
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                27
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                 6
>          guidExtensionCode         {23e49ed0-1178-4f31-ae52-d2fb8a8d3b48}
>          bNumControls           10
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            2
>          bmControls( 0)       0xff
>          bmControls( 1)       0x6f
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                27
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                 8
>          guidExtensionCode         {69678ee4-410f-40db-a850-7420d7d8240e}
>          bNumControls           14
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            2
>          bmControls( 0)       0xfb
>          bmControls( 1)       0x3f
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                28
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                 9
>          guidExtensionCode         {1f5d4ca9-de11-4487-840d-50933c8ec8d1}
>          bNumControls           19
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            3
>          bmControls( 0)       0xf3
>          bmControls( 1)       0xff
>          bmControls( 2)       0xff
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                27
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                10
>          guidExtensionCode         {49e40215-f434-47fe-b158-0e885023e51b}
>          bNumControls           13
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            2
>          bmControls( 0)       0xba
>          bmControls( 1)       0x1f
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                28
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                11
>          guidExtensionCode         {ffe52d21-8030-4e2c-82d9-f587d00540bd}
>          bNumControls            8
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            3
>          bmControls( 0)       0x24
>          bmControls( 1)       0xc9
>          bmControls( 2)       0x81
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                27
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                20
>          guidExtensionCode         {a8bd5df2-1a98-474e-8dd0-d92672d194fa}
>          bNumControls            2
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            2
>          bmControls( 0)       0x00
>          bmControls( 1)       0x80
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                26
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                21
>          guidExtensionCode         {5a6d654c-7e35-4d4e-810d-069d15e0f79b}
>          bNumControls            2
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            1
>          bmControls( 0)       0x03
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                26
>          bDescriptorType        36
>          bDescriptorSubtype      6 (EXTENSION_UNIT)
>          bUnitID                22
>          guidExtensionCode         {29144c1f-658d-4f47-a40f-0ed339428bf0}
>          bNumControls            1
>          bNrInPins               1
>          baSourceID( 0)          3
>          bControlSize            1
>          bmControls( 0)       0x01
>          iExtension              0
>        VideoControl Interface Descriptor:
>          bLength                 9
>          bDescriptorType        36
>          bDescriptorSubtype      3 (OUTPUT_TERMINAL)
>          bTerminalID             4
>          wTerminalType      0x0101 USB Streaming
>          bAssocTerminal          0
>          bSourceID               3
>          iTerminal               0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x86  EP 6 IN
>          bmAttributes            3
>            Transfer Type            Interrupt
>            Synch Type               None
>            Usage Type               Data
>          wMaxPacketSize     0x0040  1x 64 bytes
>          bInterval               8
>          VideoControl Endpoint Descriptor:
>            bLength                 5
>            bDescriptorType        37
>            bDescriptorSubtype      3 (EP_INTERRUPT)
>            wMaxTransferSize       64
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       0
>        bNumEndpoints           0
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        VideoStreaming Interface Descriptor:
>          bLength                            15
>          bDescriptorType                    36
>          bDescriptorSubtype                  1 (INPUT_HEADER)
>          bNumFormats                         2
>          wTotalLength                   0x0733
>          bEndpointAddress                 0x81  EP 1 IN
>          bmInfo                              0
>          bTerminalLink                       4
>          bStillCaptureMethod                 0
>          bTriggerSupport                     0
>          bTriggerUsage                       0
>          bControlSize                        1
>          bmaControls( 0)                     0
>          bmaControls( 1)                     4
>        VideoStreaming Interface Descriptor:
>          bLength                            27
>          bDescriptorType                    36
>          bDescriptorSubtype                  4 (FORMAT_UNCOMPRESSED)
>          bFormatIndex                        1
>          bNumFrameDescriptors               18
>          guidFormat                            {32595559-0000-0010-8000-00aa00389b71}
>          bBitsPerPixel                      16
>          bDefaultFrameIndex                  1
>          bAspectRatioX                       0
>          bAspectRatioY                       0
>          bmInterlaceFlags                 0x00
>            Interlaced stream or variable: No
>            Fields per frame: 2 fields
>            Field 1 first: No
>            Field pattern: Field 1 only
>          bCopyProtect                        0
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         1
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            640
>          wHeight                           480
>          dwMinBitRate                 24576000
>          dwMaxBitRate                147456000
>          dwMaxVideoFrameBufferSize      614400
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         2
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            160
>          wHeight                            90
>          dwMinBitRate                  1152000
>          dwMaxBitRate                  6912000
>          dwMaxVideoFrameBufferSize       28800
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         3
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            160
>          wHeight                           120
>          dwMinBitRate                  1536000
>          dwMaxBitRate                  9216000
>          dwMaxVideoFrameBufferSize       38400
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         4
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            176
>          wHeight                           144
>          dwMinBitRate                  2027520
>          dwMaxBitRate                 12165120
>          dwMaxVideoFrameBufferSize       50688
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         5
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            320
>          wHeight                           180
>          dwMinBitRate                  4608000
>          dwMaxBitRate                 27648000
>          dwMaxVideoFrameBufferSize      115200
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         6
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            320
>          wHeight                           240
>          dwMinBitRate                  6144000
>          dwMaxBitRate                 36864000
>          dwMaxVideoFrameBufferSize      153600
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         7
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            352
>          wHeight                           288
>          dwMinBitRate                  8110080
>          dwMaxBitRate                 48660480
>          dwMaxVideoFrameBufferSize      202752
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         8
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            432
>          wHeight                           240
>          dwMinBitRate                  8294400
>          dwMaxBitRate                 49766400
>          dwMaxVideoFrameBufferSize      207360
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                         9
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            640
>          wHeight                           360
>          dwMinBitRate                 18432000
>          dwMaxBitRate                110592000
>          dwMaxVideoFrameBufferSize      460800
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        10
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            800
>          wHeight                           448
>          dwMinBitRate                 28672000
>          dwMaxBitRate                172032000
>          dwMaxVideoFrameBufferSize      716800
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            50
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        11
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            800
>          wHeight                           600
>          dwMinBitRate                 38400000
>          dwMaxBitRate                184320000
>          dwMaxVideoFrameBufferSize      960000
>          dwDefaultFrameInterval         416666
>          bFrameIntervalType                  6
>          dwFrameInterval( 0)            416666
>          dwFrameInterval( 1)            500000
>          dwFrameInterval( 2)            666666
>          dwFrameInterval( 3)           1000000
>          dwFrameInterval( 4)           1333333
>          dwFrameInterval( 5)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            50
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        12
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            864
>          wHeight                           480
>          dwMinBitRate                 33177600
>          dwMaxBitRate                159252480
>          dwMaxVideoFrameBufferSize      829440
>          dwDefaultFrameInterval         416666
>          bFrameIntervalType                  6
>          dwFrameInterval( 0)            416666
>          dwFrameInterval( 1)            500000
>          dwFrameInterval( 2)            666666
>          dwFrameInterval( 3)           1000000
>          dwFrameInterval( 4)           1333333
>          dwFrameInterval( 5)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            42
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        13
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            960
>          wHeight                           720
>          dwMinBitRate                 55296000
>          dwMaxBitRate                165888000
>          dwMaxVideoFrameBufferSize     1382400
>          dwDefaultFrameInterval         666666
>          bFrameIntervalType                  4
>          dwFrameInterval( 0)            666666
>          dwFrameInterval( 1)           1000000
>          dwFrameInterval( 2)           1333333
>          dwFrameInterval( 3)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            42
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        14
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1024
>          wHeight                           576
>          dwMinBitRate                 47185920
>          dwMaxBitRate                141557760
>          dwMaxVideoFrameBufferSize     1179648
>          dwDefaultFrameInterval         666666
>          bFrameIntervalType                  4
>          dwFrameInterval( 0)            666666
>          dwFrameInterval( 1)           1000000
>          dwFrameInterval( 2)           1333333
>          dwFrameInterval( 3)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            38
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        15
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1280
>          wHeight                           720
>          dwMinBitRate                 73728000
>          dwMaxBitRate                147456000
>          dwMaxVideoFrameBufferSize     1843200
>          dwDefaultFrameInterval        1000000
>          bFrameIntervalType                  3
>          dwFrameInterval( 0)           1000000
>          dwFrameInterval( 1)           1333333
>          dwFrameInterval( 2)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            34
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        16
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1600
>          wHeight                           896
>          dwMinBitRate                114688000
>          dwMaxBitRate                172032000
>          dwMaxVideoFrameBufferSize     2867200
>          dwDefaultFrameInterval        1333333
>          bFrameIntervalType                  2
>          dwFrameInterval( 0)           1333333
>          dwFrameInterval( 1)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            30
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        17
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1920
>          wHeight                          1080
>          dwMinBitRate                165888000
>          dwMaxBitRate                165888000
>          dwMaxVideoFrameBufferSize     4147200
>          dwDefaultFrameInterval        2000000
>          bFrameIntervalType                  1
>          dwFrameInterval( 0)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            30
>          bDescriptorType                    36
>          bDescriptorSubtype                  5 (FRAME_UNCOMPRESSED)
>          bFrameIndex                        18
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           2560
>          wHeight                          1440
>          dwMinBitRate                294912000
>          dwMaxBitRate                294912000
>          dwMaxVideoFrameBufferSize     7372800
>          dwDefaultFrameInterval        4999998
>          bFrameIntervalType                  1
>          dwFrameInterval( 0)           4999998
>        VideoStreaming Interface Descriptor:
>          bLength                             6
>          bDescriptorType                    36
>          bDescriptorSubtype                 13 (COLORFORMAT)
>          bColorPrimaries                     1 (BT.709,sRGB)
>          bTransferCharacteristics            1 (BT.709)
>          bMatrixCoefficients                 4 (SMPTE 170M (BT.601))
>        VideoStreaming Interface Descriptor:
>          bLength                            11
>          bDescriptorType                    36
>          bDescriptorSubtype                  6 (FORMAT_MJPEG)
>          bFormatIndex                        2
>          bNumFrameDescriptors               17
>          bFlags                              1
>            Fixed-size samples: Yes
>          bDefaultFrameIndex                  1
>          bAspectRatioX                       0
>          bAspectRatioY                       0
>          bmInterlaceFlags                 0x00
>            Interlaced stream or variable: No
>            Fields per frame: 1 fields
>            Field 1 first: No
>            Field pattern: Field 1 only
>          bCopyProtect                        0
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         1
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            640
>          wHeight                           480
>          dwMinBitRate                 24576000
>          dwMaxBitRate                147456000
>          dwMaxVideoFrameBufferSize      614400
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         2
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            160
>          wHeight                            90
>          dwMinBitRate                  1152000
>          dwMaxBitRate                  6912000
>          dwMaxVideoFrameBufferSize       28800
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         3
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            160
>          wHeight                           120
>          dwMinBitRate                  1536000
>          dwMaxBitRate                  9216000
>          dwMaxVideoFrameBufferSize       38400
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         4
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            176
>          wHeight                           144
>          dwMinBitRate                  2027520
>          dwMaxBitRate                 12165120
>          dwMaxVideoFrameBufferSize       50688
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         5
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            320
>          wHeight                           180
>          dwMinBitRate                  4608000
>          dwMaxBitRate                 27648000
>          dwMaxVideoFrameBufferSize      115200
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         6
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            320
>          wHeight                           240
>          dwMinBitRate                  6144000
>          dwMaxBitRate                 36864000
>          dwMaxVideoFrameBufferSize      153600
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         7
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            352
>          wHeight                           288
>          dwMinBitRate                  8110080
>          dwMaxBitRate                 48660480
>          dwMaxVideoFrameBufferSize      202752
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         8
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            432
>          wHeight                           240
>          dwMinBitRate                  8294400
>          dwMaxBitRate                 49766400
>          dwMaxVideoFrameBufferSize      207360
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                         9
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            640
>          wHeight                           360
>          dwMinBitRate                 18432000
>          dwMaxBitRate                110592000
>          dwMaxVideoFrameBufferSize      460800
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        10
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            800
>          wHeight                           448
>          dwMinBitRate                 28672000
>          dwMaxBitRate                172032000
>          dwMaxVideoFrameBufferSize      716800
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        11
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            800
>          wHeight                           600
>          dwMinBitRate                 38400000
>          dwMaxBitRate                230400000
>          dwMaxVideoFrameBufferSize      960000
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        12
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            864
>          wHeight                           480
>          dwMinBitRate                 33177600
>          dwMaxBitRate                199065600
>          dwMaxVideoFrameBufferSize      829440
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        13
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                            960
>          wHeight                           720
>          dwMinBitRate                 55296000
>          dwMaxBitRate                331776000
>          dwMaxVideoFrameBufferSize     1382400
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        14
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1024
>          wHeight                           576
>          dwMinBitRate                 47185920
>          dwMaxBitRate                283115520
>          dwMaxVideoFrameBufferSize     1179648
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            58
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        15
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1280
>          wHeight                           720
>          dwMinBitRate                 73728000
>          dwMaxBitRate                884736000
>          dwMaxVideoFrameBufferSize     1843200
>          dwDefaultFrameInterval         166666
>          bFrameIntervalType                  8
>          dwFrameInterval( 0)            166666
>          dwFrameInterval( 1)            333333
>          dwFrameInterval( 2)            416666
>          dwFrameInterval( 3)            500000
>          dwFrameInterval( 4)            666666
>          dwFrameInterval( 5)           1000000
>          dwFrameInterval( 6)           1333333
>          dwFrameInterval( 7)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        16
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1600
>          wHeight                           896
>          dwMinBitRate                114688000
>          dwMaxBitRate                688128000
>          dwMaxVideoFrameBufferSize     2867200
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                            54
>          bDescriptorType                    36
>          bDescriptorSubtype                  7 (FRAME_MJPEG)
>          bFrameIndex                        17
>          bmCapabilities                   0x00
>            Still image unsupported
>          wWidth                           1920
>          wHeight                          1080
>          dwMinBitRate                165888000
>          dwMaxBitRate                995328000
>          dwMaxVideoFrameBufferSize     4147200
>          dwDefaultFrameInterval         333333
>          bFrameIntervalType                  7
>          dwFrameInterval( 0)            333333
>          dwFrameInterval( 1)            416666
>          dwFrameInterval( 2)            500000
>          dwFrameInterval( 3)            666666
>          dwFrameInterval( 4)           1000000
>          dwFrameInterval( 5)           1333333
>          dwFrameInterval( 6)           2000000
>        VideoStreaming Interface Descriptor:
>          bLength                             6
>          bDescriptorType                    36
>          bDescriptorSubtype                 13 (COLORFORMAT)
>          bColorPrimaries                     1 (BT.709,sRGB)
>          bTransferCharacteristics            1 (BT.709)
>          bMatrixCoefficients                 4 (SMPTE 170M (BT.601))
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       1
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x00c0  1x 192 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       2
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0180  1x 384 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       3
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0200  1x 512 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       4
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0280  1x 640 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       5
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0320  1x 800 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       6
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x03b0  1x 944 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       7
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0a80  2x 640 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       8
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0b20  2x 800 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting       9
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0be0  2x 992 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting      10
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x1380  3x 896 bytes
>          bInterval               1
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        1
>        bAlternateSetting      11
>        bNumEndpoints           1
>        bInterfaceClass        14 Video
>        bInterfaceSubClass      2 Video Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x81  EP 1 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x1400  3x 1024 bytes
>          bInterval               1
>      Interface Association:
>        bLength                 8
>        bDescriptorType        11
>        bFirstInterface         2
>        bInterfaceCount         2
>        bFunctionClass          1 Audio
>        bFunctionSubClass       2 Streaming
>        bFunctionProtocol       0
>        iFunction               0
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        2
>        bAlternateSetting       0
>        bNumEndpoints           0
>        bInterfaceClass         1 Audio
>        bInterfaceSubClass      1 Control Device
>        bInterfaceProtocol      0
>        iInterface              0
>        AudioControl Interface Descriptor:
>          bLength                 9
>          bDescriptorType        36
>          bDescriptorSubtype      1 (HEADER)
>          bcdADC               1.00
>          wTotalLength       0x0026
>          bInCollection           1
>          baInterfaceNr(0)        3
>        AudioControl Interface Descriptor:
>          bLength                12
>          bDescriptorType        36
>          bDescriptorSubtype      2 (INPUT_TERMINAL)
>          bTerminalID             1
>          wTerminalType      0x0403 Speakerphone, no echo reduction
>          bAssocTerminal          0
>          bNrChannels             1
>          wChannelConfig     0x0003
>            Left Front (L)
>            Right Front (R)
>          iChannelNames           0
>          iTerminal               0
>        AudioControl Interface Descriptor:
>          bLength                 9
>          bDescriptorType        36
>          bDescriptorSubtype      3 (OUTPUT_TERMINAL)
>          bTerminalID             3
>          wTerminalType      0x0101 USB Streaming
>          bAssocTerminal          0
>          bSourceID               5
>          iTerminal               0
>        AudioControl Interface Descriptor:
>          bLength                 8
>          bDescriptorType        36
>          bDescriptorSubtype      6 (FEATURE_UNIT)
>          bUnitID                 5
>          bSourceID               1
>          bControlSize            1
>          bmaControls(0)       0x03
>            Mute Control
>            Volume Control
>          iFeature                0
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        3
>        bAlternateSetting       0
>        bNumEndpoints           0
>        bInterfaceClass         1 Audio
>        bInterfaceSubClass      2 Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        3
>        bAlternateSetting       1
>        bNumEndpoints           1
>        bInterfaceClass         1 Audio
>        bInterfaceSubClass      2 Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        AudioStreaming Interface Descriptor:
>          bLength                 7
>          bDescriptorType        36
>          bDescriptorSubtype      1 (AS_GENERAL)
>          bTerminalLink           3
>          bDelay                  1 frames
>          wFormatTag         0x0001 PCM
>        AudioStreaming Interface Descriptor:
>          bLength                11
>          bDescriptorType        36
>          bDescriptorSubtype      2 (FORMAT_TYPE)
>          bFormatType             1 (FORMAT_TYPE_I)
>          bNrChannels             2
>          bSubframeSize           2
>          bBitResolution         16
>          bSamFreqType            1 Discrete
>          tSamFreq[ 0]        16000
>        Endpoint Descriptor:
>          bLength                 9
>          bDescriptorType         5
>          bEndpointAddress     0x83  EP 3 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0044  1x 68 bytes
>          bInterval               4
>          bRefresh                0
>          bSynchAddress           0
>          AudioStreaming Endpoint Descriptor:
>            bLength                 7
>            bDescriptorType        37
>            bDescriptorSubtype      1 (EP_GENERAL)
>            bmAttributes         0x01
>              Sampling Frequency
>            bLockDelayUnits         0 Undefined
>            wLockDelay         0x0000
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        3
>        bAlternateSetting       2
>        bNumEndpoints           1
>        bInterfaceClass         1 Audio
>        bInterfaceSubClass      2 Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        AudioStreaming Interface Descriptor:
>          bLength                 7
>          bDescriptorType        36
>          bDescriptorSubtype      1 (AS_GENERAL)
>          bTerminalLink           3
>          bDelay                  1 frames
>          wFormatTag         0x0001 PCM
>        AudioStreaming Interface Descriptor:
>          bLength                11
>          bDescriptorType        36
>          bDescriptorSubtype      2 (FORMAT_TYPE)
>          bFormatType             1 (FORMAT_TYPE_I)
>          bNrChannels             2
>          bSubframeSize           2
>          bBitResolution         16
>          bSamFreqType            1 Discrete
>          tSamFreq[ 0]        32000
>        Endpoint Descriptor:
>          bLength                 9
>          bDescriptorType         5
>          bEndpointAddress     0x83  EP 3 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x0084  1x 132 bytes
>          bInterval               4
>          bRefresh                0
>          bSynchAddress           0
>          AudioStreaming Endpoint Descriptor:
>            bLength                 7
>            bDescriptorType        37
>            bDescriptorSubtype      1 (EP_GENERAL)
>            bmAttributes         0x01
>              Sampling Frequency
>            bLockDelayUnits         0 Undefined
>            wLockDelay         0x0000
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        3
>        bAlternateSetting       3
>        bNumEndpoints           1
>        bInterfaceClass         1 Audio
>        bInterfaceSubClass      2 Streaming
>        bInterfaceProtocol      0
>        iInterface              0
>        AudioStreaming Interface Descriptor:
>          bLength                 7
>          bDescriptorType        36
>          bDescriptorSubtype      1 (AS_GENERAL)
>          bTerminalLink           3
>          bDelay                  1 frames
>          wFormatTag         0x0001 PCM
>        AudioStreaming Interface Descriptor:
>          bLength                11
>          bDescriptorType        36
>          bDescriptorSubtype      2 (FORMAT_TYPE)
>          bFormatType             1 (FORMAT_TYPE_I)
>          bNrChannels             2
>          bSubframeSize           2
>          bBitResolution         16
>          bSamFreqType            1 Discrete
>          tSamFreq[ 0]        48000
>        Endpoint Descriptor:
>          bLength                 9
>          bDescriptorType         5
>          bEndpointAddress     0x83  EP 3 IN
>          bmAttributes            5
>            Transfer Type            Isochronous
>            Synch Type               Asynchronous
>            Usage Type               Data
>          wMaxPacketSize     0x00c4  1x 196 bytes
>          bInterval               4
>          bRefresh                0
>          bSynchAddress           0
>          AudioStreaming Endpoint Descriptor:
>            bLength                 7
>            bDescriptorType        37
>            bDescriptorSubtype      1 (EP_GENERAL)
>            bmAttributes         0x01
>              Sampling Frequency
>            bLockDelayUnits         0 Undefined
>            wLockDelay         0x0000
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        4
>        bAlternateSetting       0
>        bNumEndpoints           1
>        bInterfaceClass         3 Human Interface Device
>        bInterfaceSubClass      0 [unknown]
>        bInterfaceProtocol      0
>        iInterface              0
>          HID Device Descriptor:
>            bLength                 9
>            bDescriptorType        33
>            bcdHID               1.11
>            bCountryCode            0 Not supported
>            bNumDescriptors         1
>            bDescriptorType        34 Report
>            wDescriptorLength     246
>            Report Descriptors:
>              ** UNAVAILABLE **
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x84  EP 4 IN
>          bmAttributes            3
>            Transfer Type            Interrupt
>            Synch Type               None
>            Usage Type               Data
>          wMaxPacketSize     0x0020  1x 32 bytes
>          bInterval               2
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        5
>        bAlternateSetting       0
>        bNumEndpoints           1
>        bInterfaceClass       255 Vendor Specific Class
>        bInterfaceSubClass    255 Vendor Specific Subclass
>        bInterfaceProtocol      0
>        iInterface              0
>        Endpoint Descriptor:
>          bLength                 7
>          bDescriptorType         5
>          bEndpointAddress     0x82  EP 2 IN
>          bmAttributes            2
>            Transfer Type            Bulk
>            Synch Type               None
>            Usage Type               Data
>          wMaxPacketSize     0x0200  1x 512 bytes
>          bInterval               0
>  Binary Object Store Descriptor:
>    bLength                 5
>    bDescriptorType        15
>    wTotalLength       0x0016
>    bNumDeviceCaps          2
>    USB 2.0 Extension Device Capability:
>      bLength                 7
>      bDescriptorType        16
>      bDevCapabilityType      2
>      bmAttributes   0x00000006
>        BESL Link Power Management (LPM) Supported
>    SuperSpeed USB Device Capability:
>      bLength                10
>      bDescriptorType        16
>      bDevCapabilityType      3
>      bmAttributes         0x00
>      wSpeedsSupported   0x000e
>        Device can operate at Full Speed (12Mbps)
>        Device can operate at High Speed (480Mbps)
>        Device can operate at SuperSpeed (5Gbps)
>      bFunctionalitySupport   2
>        Lowest fully-functional device speed is High Speed (480Mbps)
>      bU1DevExitLat          10 micro seconds
>      bU2DevExitLat         256 micro seconds
>  Device Status:     0x0000
>    (Bus Powered)
>
Reviewed-by: Ricardo Ribalda <ribalda@chromium.org>
> Signed-off-by: Perry Joyce <perrygjoyce97@gmail.com>
> ---
> Changes in v2:
> - Rebased onto media-committers next, after the uvc_ids table was sorted
>   and converted to USB_DEVICE_AND_INTERFACE_INFO(); the entry now sits at
>   its sorted position.
> - Use the shared uvc_quirk_probe_def, like the other PROBE_DEF-only entries.
> - No functional change from v1.
>
> v1: https://lore.kernel.org/all/20261028220109.95107-1-perrygjoyce97@gmail.com/
>
>  drivers/media/usb/uvc/uvc_driver.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index 9aac7e8..69b5fa2 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2624,6 +2624,9 @@ static const struct usb_device_id uvc_ids[] = {
>         /* Logitech Rally Bar Mini */
>         { USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
>           .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> +       /* Logitech Brio 500 */
> +       { USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0943, USB_CLASS_VIDEO, 1, 0),
> +         .driver_info          = (kernel_ulong_t)&uvc_quirk_probe_def },
>         /* Chicony CNF7129 (Asus EEE 100HE) */
>         { USB_DEVICE_AND_INTERFACE_INFO(0x04f2, 0xb071, USB_CLASS_VIDEO, 1, 0),
>           .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_RESTRICT_FRAME_RATE) },

> --
> 2.56.1
>


--
Ricardo Ribalda
