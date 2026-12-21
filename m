Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848355;
	b=om7mpBfWdUZfCvbmFV4be0Kgmns8n1BJ3+B19yoSYWIRw9fyUTL2UDu22zAHoT7hOi+I
	 Z2oCo8pdjqK9AHN5pHjpYv7cX+j9NkFyB32ySYjxy5M0sF523kuQGFi5ezaY3jXX1ChEC
	 2javSUZKJRswSJ9WXTbKwvGIHen04xH31pVYTxV+5yoVIpI6H0IPSclYqSCd3KK7fkk7r
	 EHBWwsxMw8S0nJH5FvZvnf1a3CUMjPLyb2nji/DVn2LqJL64UDkZsw0LwZOkSYIfP4Eyp
	 RRwRb1+p6NC5EkozTvrPeCy9k5V+0WhIm8h/Br8Wrjb+cbCenBCyMfkmzXeIljRFeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848355;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XBT4WjgOQsy+4S7vCa6yJI1OUcnRxyj9En/hG5Dp6oM=;
	b=inL13scSl4pIHtgPO8Nznx6UL+7T513wISsx/BCB/fxYrSHLoN6rqaHLJxvXdj3HyvPT
	 CDlOco/HB19aHk7tfCX4DRdZu789RGWRWmPFna6jaxFdGDtGiFa05YqtfVASS2ZOG3iFC
	 TBvXr+SsxrLkzbwa7RaOmscQEh65+jK2gHH0S7rVBsSMbz/KvUv4RnPcXSkOr6X0QvKgK
	 qYZPE63mnBQbE9l8TGAvjRmx3yI3zpFP1CCAhmo8GvI9m2+ySpsIC2U9++kI1KvRcxs4a
	 FMNuHEHHWsSgsKEDLjlm/9kGEt1YKF8MmR/3misjYqvePZ5lIkV24Yjvo6bf9m4XVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=G1NLGuFi;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2877F606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2877F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=G1NLGuFi
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 4260819F;
	Mon, 21 Dec 2026 11:16:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797848179;
	bh=5L53hmwqzoMAa1rjk3iuIzUlk3i/JL3fmDplFnfnK0E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=G1NLGuFiEqdJj8+o+7mHTu6v75IlJ4l7fSN+Hy77DiLRlCGs7NyOTU3IF3Pdm7Uvs
	 tHVDRPxd2ci68pqkKnAuCff31vH0+8IL9JwMhce8dyLTLZVhvh4hFzRU8zEdE8Ntvu
	 55Aq4VcXr7kd3G8DXbd5gJAnqZqQlCEtK844WYQc=
Date: Mon, 21 Dec 2026 12:19:10 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Henry Choi <henry.p.choi@gmail.com>
Cc: ribalda@chromium.org, dev@lynne.ee, hansg@kernel.org,
	linux-media@vger.kernel.org, mchehab@kernel.org
Subject: Re: [PATCH] media: uvcvideo: Add probe delay quirk for Panasonic
 DC-S1M2
Message-ID: <20261221101910.GB1862907@killaraus.ideasonboard.com>
References: <CANiDSCviMQ0MxGb1wYHewWBRCPexqnnsqRoCxrjdUJ5vFAN7Xw@mail.gmail.com>
 <20261220205638.36701-1-henry.p.choi+free@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220205638.36701-1-henry.p.choi+free@gmail.com>

On Sun, Dec 20, 2026 at 03:56:38PM -0500, Henry Choi wrote:
> Lynne, Ricardo,
> 
> I see the same problem on a Panasonic DC-S1RM2 (S1RII), also 04da:2385.
> The delay fixes it here too, and it can be much shorter than 3 seconds.
> 
> Tested on 7.3.8 (Fedora 45), high speed, with Lynne's patch modified to
> make the delay a module parameter, replugging the camera for each test.
> I also traced Windows 11 on the same laptop. Times are from
> SET_CONFIGURATION to the first class request:
> 
>   Linux    1.6, 1.7, 2.0 ms (no delay)   times out, camera hangs
>   Windows  11.5, 11.9, 15.3, 116 ms      answered
>   Linux    12.8, 22.7, 53.4 ms           answered
>   Linux    103, 310, 804, 1535 ms        answered
>   Linux    3014, 3063 ms                 answered
> 
> Windows has no special handling that I can see. It reads a number of
> string and configuration descriptors first, and its first class request
> (also GET_INFO) happens to go out about 10 ms later than ours.
> 
> usbcore.quirks=04da:2385:n also works without the uvcvideo delay, in 3 out
> of 3 replugs (first class request at about 830 ms).

Then the uvcvideo driver isn't the right place for a quirk.

> I have not tried :g.

Why not ?

> Windows trace excerpt and lsusb descriptor below.
> Note, I had AI help me with these findings.
> 
> Henry
> 
> ----------------------------------------------------------------------
> Windows 11 (10.0.22621.2283), usbvideo.sys, same laptop, port and camera as
> the Linux traces. Captured with ETW (USB-UCX provider), control requests to
> 04da:2385 only. t = 0 is the submission of SET_CONFIGURATION.
> 
>    SET_CONFIGURATION to first class request: 11.5 ms
> 
>    t (ms)  request                                        took ms  result
>    -107.0  std GET_DESC value=0100 index=0000 len=64          0.3  ok
>     -96.3  std GET_DESC value=0100 index=0000 len=18          0.3  ok
>     -85.7  std GET_DESC value=0200 index=0000 len=255         0.2  ok
>     -85.5  std GET_DESC value=0200 index=0000 len=275         0.1  ok
>     -85.3  std GET_DESC value=0f00 index=0000 len=255         0.1  ok
>     -85.2  std GET_DESC value=0303 index=0409 len=255         0.1  ok
>     -85.1  std GET_DESC value=0300 index=0000 len=255         0.1  ok
>     -84.9  std GET_DESC value=0302 index=0409 len=255         0.2  ok
>       0.0  std SET_CONFIG value=0001 index=0000 len=0         1.0  ok
>       1.0  std SET_INTF value=0000 index=0001 len=0           0.1  ok
>       1.1  std SET_INTF value=0000 index=0003 len=0           0.1  ok
>       2.2  std GET_DESC value=0305 index=0409 len=4           0.6  ok
>       2.8  std GET_DESC value=0305 index=0409 len=22          0.1  ok
>       5.5  std GET_DESC value=0201 index=0000 len=9           0.6  ok
>       6.4  std GET_DESC value=0201 index=0000 len=275         0.1  ok
>       6.7  std GET_DESC value=0300 index=0000 len=255         0.1  ok
>       6.9  std GET_DESC value=0301 index=0409 len=255         0.1  ok
>       7.0  std GET_DESC value=0302 index=0409 len=255         0.1  ok
>       8.0  std GET_DESC value=0308 index=0409 len=4           0.6  ok
>       8.6  std GET_DESC value=0308 index=0409 len=22          0.1  ok
>      10.9  std SET_INTF value=0000 index=0001 len=0           0.5  ok
>      11.5  class GET_INFO cs=4 if=0 unit=1 len=1              0.5  STALL
>      12.0  class GET_CUR cs=2 if=0 unit=0 len=1               0.2  STALL
>      12.2  class GET_INFO cs=9 if=0 unit=1 len=1              0.4  STALL
>      12.6  class GET_CUR cs=2 if=0 unit=0 len=1               0.2  STALL
>      12.8  class GET_INFO cs=2 if=0 unit=2 len=1              0.2  STALL
>      13.0  class GET_CUR cs=2 if=0 unit=0 len=1               0.2  STALL
>      18.6  std GET_DESC value=0308 index=0409 len=4           0.6  ok
>      19.2  std GET_DESC value=0308 index=0409 len=22          0.1  ok
>      19.4  std GET_DESC value=030c index=0409 len=4           0.1  ok
>      19.6  std GET_DESC value=030c index=0409 len=46          0.2  ok
>      19.8  std GET_DESC value=030e index=0409 len=4           0.1  ok
>      19.9  std GET_DESC value=030e index=0409 len=48          0.1  ok
>      20.0  std SET_INTF value=0000 index=0003 len=0           0.1  ok
>    3502.4  class GET_CUR cs=1 if=1 unit=0 len=34              0.8  ok
>    3503.2  class SET_CUR cs=1 if=1 unit=0 len=34              0.2  ok
>    3503.3  class GET_CUR cs=1 if=1 unit=0 len=34              0.1  ok
>    3503.5  class GET_MAX cs=1 if=1 unit=0 len=34              0.1  ok
>    3503.6  class GET_MIN cs=1 if=1 unit=0 len=34              0.1  ok
>    3504.8  class SET_CUR cs=1 if=1 unit=0 len=34              0.6  ok
>    3505.3  class GET_CUR cs=1 if=1 unit=0 len=34              0.1  ok
>    3505.5  class SET_CUR cs=2 if=1 unit=0 len=34              0.2  ok
>    3506.0  std SET_INTF value=0001 index=0001 len=0           2.7  ok
> 
> 
> ----------------------------------------------------------------------
> lsusb -v -d 04da:2385
> 
> Bus 002 Device 002: ID 04da:2385 Panasonic (Matsushita) DC-S1RM2
> Negotiated speed: SuperSpeed+ (10Gbps)
> Device Descriptor:
>   bLength                18
>   bDescriptorType         1
>   bcdUSB               3.20
>   bDeviceClass          239 Miscellaneous Device
>   bDeviceSubClass         2 [unknown]
>   bDeviceProtocol         1 Interface Association
>   bMaxPacketSize0         9
>   idVendor           0x04da Panasonic (Matsushita)
>   idProduct          0x2385 DC-S1RM2
>   bcdDevice            1.00
>   iManufacturer           1 Panasonic
>   iProduct                2 DC-S1RM2
>   iSerial                 3 00000WJ5BA004538
>   bNumConfigurations      2
>   Configuration Descriptor:
>     bLength                 9
>     bDescriptorType         2
>     wTotalLength       0x0125
>     bNumInterfaces          4
>     bConfigurationValue     1
>     iConfiguration          4 UVC/UAC Config
>     bmAttributes         0x80
>       (Bus Powered)
>     MaxPower              896mA
>     Interface Association:
>       bLength                 8
>       bDescriptorType        11
>       bFirstInterface         0
>       bInterfaceCount         2
>       bFunctionClass         14 Video
>       bFunctionSubClass       3 Video Interface Collection
>       bFunctionProtocol       0
>       iFunction               5 UVC Camera
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        0
>       bAlternateSetting       0
>       bNumEndpoints           1
>       bInterfaceClass        14 Video
>       bInterfaceSubClass      1 Video Control
>       bInterfaceProtocol      0
>       iInterface              5 UVC Camera
>       VideoControl Interface Descriptor:
>         bLength                13
>         bDescriptorType        36
>         bDescriptorSubtype      1 (HEADER)
>         bcdUVC               1.10
>         wTotalLength       0x0034
>         dwClockFrequency       48.000000MHz
>         bInCollection           1
>         baInterfaceNr( 0)       1
>       VideoControl Interface Descriptor:
>         bLength                18
>         bDescriptorType        36
>         bDescriptorSubtype      2 (INPUT_TERMINAL)
>         bTerminalID             1
>         wTerminalType      0x0201 Camera Sensor
>         bAssocTerminal          0
>         iTerminal               0
>         wObjectiveFocalLengthMin      0
>         wObjectiveFocalLengthMax      0
>         wOcularFocalLength            0
>         bControlSize                  3
>         bmControls           0x00000002
>           Auto-Exposure Mode
>       VideoControl Interface Descriptor:
>         bLength                12
>         bDescriptorType        36
>         bDescriptorSubtype      5 (PROCESSING_UNIT)
>         bUnitID                 2
>         bSourceID               1
>         wMaxMultiplier      16384
>         bControlSize            2
>         bmControls     0x00000001
>           Brightness
>         iProcessing             0
>         bmVideoStandards     0x00
>       VideoControl Interface Descriptor:
>         bLength                 9
>         bDescriptorType        36
>         bDescriptorSubtype      3 (OUTPUT_TERMINAL)
>         bTerminalID             3
>         wTerminalType      0x0101 USB Streaming
>         bAssocTerminal          0
>         bSourceID               2
>         iTerminal               0
>       Endpoint Descriptor:
>         bLength                 7
>         bDescriptorType         5
>         bEndpointAddress     0x81  EP 1 IN
>         bmAttributes            3
>           Transfer Type            Interrupt
>           Synch Type               None
>           Usage Type               Data
>         wMaxPacketSize     0x0010  1x 16 bytes
>         bInterval               8
>         bMaxBurst               0
>         wBytesPerInterval      16
>         VideoControl Endpoint Descriptor:
>           bLength                 5
>           bDescriptorType        37
>           bDescriptorSubtype      3 (EP_INTERRUPT)
>           wMaxTransferSize       16
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        1
>       bAlternateSetting       0
>       bNumEndpoints           0
>       bInterfaceClass        14 Video
>       bInterfaceSubClass      2 Video Streaming
>       bInterfaceProtocol      0
>       iInterface              6 Video Streaming
>       VideoStreaming Interface Descriptor:
>         bLength                            14
>         bDescriptorType                    36
>         bDescriptorSubtype                  1 (INPUT_HEADER)
>         bNumFormats                         1
>         wTotalLength                   0x003d
>         bEndpointAddress                 0x82  EP 2 IN
>         bmInfo                              0
>         bTerminalLink                       3
>         bStillCaptureMethod                 0
>         bTriggerSupport                     0
>         bTriggerUsage                       0
>         bControlSize                        1
>         bmaControls( 0)                     0
>       VideoStreaming Interface Descriptor:
>         bLength                            11
>         bDescriptorType                    36
>         bDescriptorSubtype                  6 (FORMAT_MJPEG)
>         bFormatIndex                        1
>         bNumFrameDescriptors                1
>         bFlags                              0
>           Fixed-size samples: No
>         bDefaultFrameIndex                  1
>         bAspectRatioX                       0
>         bAspectRatioY                       0
>         bmInterlaceFlags                 0x00
>           Interlaced stream or variable: No
>           Fields per frame: 1 fields
>           Field 1 first: No
>           Field pattern: Field 1 only
>         bCopyProtect                        0
>       VideoStreaming Interface Descriptor:
>         bLength                            30
>         bDescriptorType                    36
>         bDescriptorSubtype                  7 (FRAME_MJPEG)
>         bFrameIndex                         1
>         bmCapabilities                   0x00
>           Still image unsupported
>         wWidth                           1920
>         wHeight                          1080
>         dwMinBitRate                117964800
>         dwMaxBitRate                117964800
>         dwMaxVideoFrameBufferSize      245760
>         dwDefaultFrameInterval         166666
>         bFrameIntervalType                  1
>         dwFrameInterval( 0)            166666
>       VideoStreaming Interface Descriptor:
>         bLength                             6
>         bDescriptorType                    36
>         bDescriptorSubtype                 13 (COLORFORMAT)
>         bColorPrimaries                     1 (BT.709,sRGB)
>         bTransferCharacteristics            1 (BT.709)
>         bMatrixCoefficients                 4 (SMPTE 170M (BT.601))
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        1
>       bAlternateSetting       1
>       bNumEndpoints           1
>       bInterfaceClass        14 Video
>       bInterfaceSubClass      2 Video Streaming
>       bInterfaceProtocol      0
>       iInterface              6 Video Streaming
>       Endpoint Descriptor:
>         bLength                 7
>         bDescriptorType         5
>         bEndpointAddress     0x82  EP 2 IN
>         bmAttributes            5
>           Transfer Type            Isochronous
>           Synch Type               Asynchronous
>           Usage Type               Data
>         wMaxPacketSize     0x0400  1x 1024 bytes
>         bInterval               1
>         bMaxBurst              10
>         Mult                    2
>         wBytesPerInterval   33792
>     Interface Association:
>       bLength                 8
>       bDescriptorType        11
>       bFirstInterface         2
>       bInterfaceCount         2
>       bFunctionClass          1 Audio
>       bFunctionSubClass       2 Streaming
>       bFunctionProtocol       0
>       iFunction               8 UAC Webcam
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        2
>       bAlternateSetting       0
>       bNumEndpoints           0
>       bInterfaceClass         1 Audio
>       bInterfaceSubClass      1 Control Device
>       bInterfaceProtocol      0
>       iInterface              8 UAC Webcam
>       AudioControl Interface Descriptor:
>         bLength                 9
>         bDescriptorType        36
>         bDescriptorSubtype      1 (HEADER)
>         bcdADC               1.00
>         wTotalLength       0x001e
>         bInCollection           1
>         baInterfaceNr(0)        3
>       AudioControl Interface Descriptor:
>         bLength                12
>         bDescriptorType        36
>         bDescriptorSubtype      2 (INPUT_TERMINAL)
>         bTerminalID             1
>         wTerminalType      0x0201 Microphone
>         bAssocTerminal          0
>         bNrChannels             2
>         wChannelConfig     0x0003
>           Left Front (L)
>           Right Front (R)
>         iChannelNames          13 Capture Channels
>         iTerminal              12 Capture Input terminal
>       AudioControl Interface Descriptor:
>         bLength                 9
>         bDescriptorType        36
>         bDescriptorSubtype      3 (OUTPUT_TERMINAL)
>         bTerminalID             2
>         wTerminalType      0x0101 USB Streaming
>         bAssocTerminal          0
>         bSourceID               1
>         iTerminal              14 Capture Output terminal
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        3
>       bAlternateSetting       0
>       bNumEndpoints           0
>       bInterfaceClass         1 Audio
>       bInterfaceSubClass      2 Streaming
>       bInterfaceProtocol      0
>       iInterface             17 Capture Inactive
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        3
>       bAlternateSetting       1
>       bNumEndpoints           1
>       bInterfaceClass         1 Audio
>       bInterfaceSubClass      2 Streaming
>       bInterfaceProtocol      0
>       iInterface             18 Capture Active
>       AudioStreaming Interface Descriptor:
>         bLength                 7
>         bDescriptorType        36
>         bDescriptorSubtype      1 (AS_GENERAL)
>         bTerminalLink           2
>         bDelay                  1 frames
>         wFormatTag         0x0001 PCM
>       AudioStreaming Interface Descriptor:
>         bLength                11
>         bDescriptorType        36
>         bDescriptorSubtype      2 (FORMAT_TYPE)
>         bFormatType             1 (FORMAT_TYPE_I)
>         bNrChannels             2
>         bSubframeSize           2
>         bBitResolution         16
>         bSamFreqType            1 Discrete
>         tSamFreq[ 0]        48000
>       Endpoint Descriptor:
>         bLength                 9
>         bDescriptorType         5
>         bEndpointAddress     0x83  EP 3 IN
>         bmAttributes            5
>           Transfer Type            Isochronous
>           Synch Type               Asynchronous
>           Usage Type               Data
>         wMaxPacketSize     0x0400  1x 1024 bytes
>         bInterval               4
>         bRefresh                0
>         bSynchAddress           0
>         bMaxBurst               0
>         wBytesPerInterval     192
>         AudioStreaming Endpoint Descriptor:
>           bLength                 7
>           bDescriptorType        37
>           bDescriptorSubtype      1 (EP_GENERAL)
>           bmAttributes         0x01
>             Sampling Frequency
>           bLockDelayUnits         0 Undefined
>           wLockDelay         0x0000
>   Configuration Descriptor:
>     bLength                 9
>     bDescriptorType         2
>     wTotalLength       0x0125
>     bNumInterfaces          4
>     bConfigurationValue     2
>     iConfiguration         20 UVC/UAC Config
>     bmAttributes         0xc0
>       Self Powered
>     MaxPower                0mA
>     Interface Association:
>       bLength                 8
>       bDescriptorType        11
>       bFirstInterface         0
>       bInterfaceCount         2
>       bFunctionClass         14 Video
>       bFunctionSubClass       3 Video Interface Collection
>       bFunctionProtocol       0
>       iFunction              21 UVC Camera
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        0
>       bAlternateSetting       0
>       bNumEndpoints           1
>       bInterfaceClass        14 Video
>       bInterfaceSubClass      1 Video Control
>       bInterfaceProtocol      0
>       iInterface             21 UVC Camera
>       VideoControl Interface Descriptor:
>         bLength                13
>         bDescriptorType        36
>         bDescriptorSubtype      1 (HEADER)
>         bcdUVC               1.10
>         wTotalLength       0x0034
>         dwClockFrequency       48.000000MHz
>         bInCollection           1
>         baInterfaceNr( 0)       1
>       VideoControl Interface Descriptor:
>         bLength                18
>         bDescriptorType        36
>         bDescriptorSubtype      2 (INPUT_TERMINAL)
>         bTerminalID             1
>         wTerminalType      0x0201 Camera Sensor
>         bAssocTerminal          0
>         iTerminal               0
>         wObjectiveFocalLengthMin      0
>         wObjectiveFocalLengthMax      0
>         wOcularFocalLength            0
>         bControlSize                  3
>         bmControls           0x00000002
>           Auto-Exposure Mode
>       VideoControl Interface Descriptor:
>         bLength                12
>         bDescriptorType        36
>         bDescriptorSubtype      5 (PROCESSING_UNIT)
>         bUnitID                 2
>         bSourceID               1
>         wMaxMultiplier      16384
>         bControlSize            2
>         bmControls     0x00000001
>           Brightness
>         iProcessing             0
>         bmVideoStandards     0x00
>       VideoControl Interface Descriptor:
>         bLength                 9
>         bDescriptorType        36
>         bDescriptorSubtype      3 (OUTPUT_TERMINAL)
>         bTerminalID             3
>         wTerminalType      0x0101 USB Streaming
>         bAssocTerminal          0
>         bSourceID               2
>         iTerminal               0
>       Endpoint Descriptor:
>         bLength                 7
>         bDescriptorType         5
>         bEndpointAddress     0x81  EP 1 IN
>         bmAttributes            3
>           Transfer Type            Interrupt
>           Synch Type               None
>           Usage Type               Data
>         wMaxPacketSize     0x0010  1x 16 bytes
>         bInterval               8
>         bMaxBurst               0
>         wBytesPerInterval      16
>         VideoControl Endpoint Descriptor:
>           bLength                 5
>           bDescriptorType        37
>           bDescriptorSubtype      3 (EP_INTERRUPT)
>           wMaxTransferSize       16
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        1
>       bAlternateSetting       0
>       bNumEndpoints           0
>       bInterfaceClass        14 Video
>       bInterfaceSubClass      2 Video Streaming
>       bInterfaceProtocol      0
>       iInterface             22 Video Streaming
>       VideoStreaming Interface Descriptor:
>         bLength                            14
>         bDescriptorType                    36
>         bDescriptorSubtype                  1 (INPUT_HEADER)
>         bNumFormats                         1
>         wTotalLength                   0x003d
>         bEndpointAddress                 0x82  EP 2 IN
>         bmInfo                              0
>         bTerminalLink                       3
>         bStillCaptureMethod                 0
>         bTriggerSupport                     0
>         bTriggerUsage                       0
>         bControlSize                        1
>         bmaControls( 0)                     0
>       VideoStreaming Interface Descriptor:
>         bLength                            11
>         bDescriptorType                    36
>         bDescriptorSubtype                  6 (FORMAT_MJPEG)
>         bFormatIndex                        1
>         bNumFrameDescriptors                1
>         bFlags                              0
>           Fixed-size samples: No
>         bDefaultFrameIndex                  1
>         bAspectRatioX                       0
>         bAspectRatioY                       0
>         bmInterlaceFlags                 0x00
>           Interlaced stream or variable: No
>           Fields per frame: 1 fields
>           Field 1 first: No
>           Field pattern: Field 1 only
>         bCopyProtect                        0
>       VideoStreaming Interface Descriptor:
>         bLength                            30
>         bDescriptorType                    36
>         bDescriptorSubtype                  7 (FRAME_MJPEG)
>         bFrameIndex                         1
>         bmCapabilities                   0x00
>           Still image unsupported
>         wWidth                           1920
>         wHeight                          1080
>         dwMinBitRate                117964800
>         dwMaxBitRate                117964800
>         dwMaxVideoFrameBufferSize      245760
>         dwDefaultFrameInterval         166666
>         bFrameIntervalType                  1
>         dwFrameInterval( 0)            166666
>       VideoStreaming Interface Descriptor:
>         bLength                             6
>         bDescriptorType                    36
>         bDescriptorSubtype                 13 (COLORFORMAT)
>         bColorPrimaries                     1 (BT.709,sRGB)
>         bTransferCharacteristics            1 (BT.709)
>         bMatrixCoefficients                 4 (SMPTE 170M (BT.601))
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        1
>       bAlternateSetting       1
>       bNumEndpoints           1
>       bInterfaceClass        14 Video
>       bInterfaceSubClass      2 Video Streaming
>       bInterfaceProtocol      0
>       iInterface             22 Video Streaming
>       Endpoint Descriptor:
>         bLength                 7
>         bDescriptorType         5
>         bEndpointAddress     0x82  EP 2 IN
>         bmAttributes            5
>           Transfer Type            Isochronous
>           Synch Type               Asynchronous
>           Usage Type               Data
>         wMaxPacketSize     0x0400  1x 1024 bytes
>         bInterval               1
>         bMaxBurst              10
>         Mult                    2
>         wBytesPerInterval   33792
>     Interface Association:
>       bLength                 8
>       bDescriptorType        11
>       bFirstInterface         2
>       bInterfaceCount         2
>       bFunctionClass          1 Audio
>       bFunctionSubClass       2 Streaming
>       bFunctionProtocol       0
>       iFunction              24 UAC Webcam
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        2
>       bAlternateSetting       0
>       bNumEndpoints           0
>       bInterfaceClass         1 Audio
>       bInterfaceSubClass      1 Control Device
>       bInterfaceProtocol      0
>       iInterface             24 UAC Webcam
>       AudioControl Interface Descriptor:
>         bLength                 9
>         bDescriptorType        36
>         bDescriptorSubtype      1 (HEADER)
>         bcdADC               1.00
>         wTotalLength       0x001e
>         bInCollection           1
>         baInterfaceNr(0)        3
>       AudioControl Interface Descriptor:
>         bLength                12
>         bDescriptorType        36
>         bDescriptorSubtype      2 (INPUT_TERMINAL)
>         bTerminalID             1
>         wTerminalType      0x0201 Microphone
>         bAssocTerminal          0
>         bNrChannels             2
>         wChannelConfig     0x0003
>           Left Front (L)
>           Right Front (R)
>         iChannelNames          29 Capture Channels
>         iTerminal              28 Capture Input terminal
>       AudioControl Interface Descriptor:
>         bLength                 9
>         bDescriptorType        36
>         bDescriptorSubtype      3 (OUTPUT_TERMINAL)
>         bTerminalID             2
>         wTerminalType      0x0101 USB Streaming
>         bAssocTerminal          0
>         bSourceID               1
>         iTerminal              30 Capture Output terminal
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        3
>       bAlternateSetting       0
>       bNumEndpoints           0
>       bInterfaceClass         1 Audio
>       bInterfaceSubClass      2 Streaming
>       bInterfaceProtocol      0
>       iInterface             33 Capture Inactive
>     Interface Descriptor:
>       bLength                 9
>       bDescriptorType         4
>       bInterfaceNumber        3
>       bAlternateSetting       1
>       bNumEndpoints           1
>       bInterfaceClass         1 Audio
>       bInterfaceSubClass      2 Streaming
>       bInterfaceProtocol      0
>       iInterface             34 Capture Active
>       AudioStreaming Interface Descriptor:
>         bLength                 7
>         bDescriptorType        36
>         bDescriptorSubtype      1 (AS_GENERAL)
>         bTerminalLink           2
>         bDelay                  1 frames
>         wFormatTag         0x0001 PCM
>       AudioStreaming Interface Descriptor:
>         bLength                11
>         bDescriptorType        36
>         bDescriptorSubtype      2 (FORMAT_TYPE)
>         bFormatType             1 (FORMAT_TYPE_I)
>         bNrChannels             2
>         bSubframeSize           2
>         bBitResolution         16
>         bSamFreqType            1 Discrete
>         tSamFreq[ 0]        48000
>       Endpoint Descriptor:
>         bLength                 9
>         bDescriptorType         5
>         bEndpointAddress     0x83  EP 3 IN
>         bmAttributes            5
>           Transfer Type            Isochronous
>           Synch Type               Asynchronous
>           Usage Type               Data
>         wMaxPacketSize     0x0400  1x 1024 bytes
>         bInterval               4
>         bRefresh                0
>         bSynchAddress           0
>         bMaxBurst               0
>         wBytesPerInterval     192
>         AudioStreaming Endpoint Descriptor:
>           bLength                 7
>           bDescriptorType        37
>           bDescriptorSubtype      1 (EP_GENERAL)
>           bmAttributes         0x01
>             Sampling Frequency
>           bLockDelayUnits         0 Undefined
>           wLockDelay         0x0000
> Binary Object Store Descriptor:
>   bLength                 5
>   bDescriptorType        15
>   wTotalLength       0x002a
>   bNumDeviceCaps          3
>   USB 2.0 Extension Device Capability:
>     bLength                 7
>     bDescriptorType        16
>     bDevCapabilityType      2
>     bmAttributes   0x00000006
>       BESL Link Power Management (LPM) Supported
>   SuperSpeed USB Device Capability:
>     bLength                10
>     bDescriptorType        16
>     bDevCapabilityType      3
>     bmAttributes         0x00
>     wSpeedsSupported   0x000f
>       Device can operate at Low Speed (1Mbps)
>       Device can operate at Full Speed (12Mbps)
>       Device can operate at High Speed (480Mbps)
>       Device can operate at SuperSpeed (5Gbps)
>     bFunctionalitySupport   1
>       Lowest fully-functional device speed is Full Speed (12Mbps)
>     bU1DevExitLat           1 micro seconds
>     bU2DevExitLat         500 micro seconds
>   SuperSpeedPlus USB Device Capability:
>     bLength                20
>     bDescriptorType        16
>     bDevCapabilityType     10
>     bmAttributes         0x00000001
>       Sublink Speed Attribute count 2
>       Sublink Speed ID count 1
>     wFunctionalitySupport   0x1100
>       Min functional Speed Attribute ID: 0
>       Min functional RX lanes: 1
>       Min functional TX lanes: 1
>     bmSublinkSpeedAttr[0]   0x000a4030
>       Speed Attribute ID: 0 10Gb/s Symmetric RX SuperSpeedPlus
>     bmSublinkSpeedAttr[1]   0x000a40b0
>       Speed Attribute ID: 0 10Gb/s Symmetric TX SuperSpeedPlus
> Device Status:     0x000c
>   (Bus Powered)
>   U1 Enabled
>   U2 Enabled

-- 
Regards,

Laurent Pinchart
