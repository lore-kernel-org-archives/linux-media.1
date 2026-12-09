Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853695;
	b=PFHWDHBZTFt7w94MW5dAR8vXPfqffx0UYUmxVzAHXuU/Phn7luTlTEhMhNDRL+AFftIE
	 uM9kwBs9HfSxXc4SQiUrAi3kKnGTd7r/2JXDnp1McDxKvu4uWAOq1W2feDiJqg/rE4++7
	 KUcYtOCme2J+uEXORLUzjkvn1eKMppiXgUSiv/58DuvMmImwIOrca4vnWBHAF27o5mk3c
	 TDgwD87nn0QvzQF9agvU752+0syhZgReV3IS4TvdvOJWGVxXUm0d6ml6oRVcKud/i2Nd8
	 JPZcQ0VzkgvepNuhF/tQh1dnngKB4hrGvd5VJtODyfDFETxXO5Z6i18a2/Z/HP6lPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853695;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=3MO43mJj+MMh+NTP5nx63octvDFrIMJKxA26zftzpNY=;
	b=BDo9Krye2PqWZ7l3jf0xiOGaLmxLQySzKYlN7zGMdSh4ryzskW72XOdYOtbehkC7FYfZ
	 GwhdOBXM2MftKlI9CKKtVSYmrrM4tLdxDKPXrRftr7qLJrDZ6d5vqHntRhgEMlJiCtMJA
	 +3dxPqyQiDgaqctPw59bbIFPgdJN3pBpdI7LqDg+Psg2Abrx+LQ15hq50Nf636AhvP9yZ
	 XoUGYhcIfgFFs+lp+g3WCzJJsRXZzdQ6DEO1DDQVGfj4KHvj3Dzumc9M5hKoTTBDsW4bS
	 ojMPdsgVHrce0OP4GGLZtNtHuBxzQBCFXgA7bx6LMpmCOtjbSDuCpdY6OpqOsl79TUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oil2YN5I;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFE6606A31A;
	Wed,  9 Dec 2026 22:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oil2YN5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796853692;
	bh=fxn2GK41e82znS2SZMRPksijok2pCd9YFwddVmYQkgQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=oil2YN5IJGan3wJKQtWoGl9q+38lFS4yapp8RJKl2v/vgb7tnxqXYfDK6K2+1JmC1
	 WQ21Q+UtZkywTwB4bhltX3C6kJyZrNsjlJ8GJUFE4XwIH59QiwaXJcBs2qyFRfIC3S
	 z01EMggAqmfl8KPyMfen41f5QdplMXYqP/cfGVtstVDu8O5V071rpIwuQK/fJaZMcX
	 WlTyGiq85BHmfeI+Gh0dH90iqXMX/dS/kE2KkSVDWhV1aUyztPh+t7RRthMe3gRQQm
	 wTkz3Ls9ysUaOaNeM7CZ1bq+KKloY1mW7iAfkesEL2QeZ3cNReLcXUZMGbB3lrtu2r
	 Xh7yGhbMp2FMg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C2DC617E021E;
	Wed, 09 Dec 2026 23:01:30 +0100 (CET)
Message-ID: <ea248c7f553dbe01406f6cec77e15190d4b92bc1.camel@collabora.com>
Subject: Re: [PATCH v2 00/27] media: add arm Mali-V76 video decoder driver
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Charvi Mehta <charvi.mehta@arm.com>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel	 <p.zabel@pengutronix.de>, Uwe
 =?ISO-8859-1?Q?Kleine-K=F6nig?=	 <u.kleine-koenig@baylibre.com>, Vincenzo
 Frascino <vincenzo.frascino@arm.com>,  Rathinavel Sankaralingam
 <rath.sankaralingam@arm.com>, Shobhit Pandey <shobhit.pandey@arm.com>
Date: Wed, 09 Dec 2026 17:01:28 -0500
In-Reply-To: <20261208175752.2626037-1-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-lO/109loKJG5F+JzyURo"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-lO/109loKJG5F+JzyURo
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Charvi,

Le mardi 08 d=C3=A9cembre 2026 =C3=A0 17:57 +0000, Charvi Mehta a =C3=A9cri=
t=C2=A0:
> This series introduces support for the Arm Mali-V76 Video Processing Unit
> (VPU), providing H.264 video stream decoding through the V4L2 stateful
> memory-to-memory interface.
>=20
> The Mali-V76 offloads video decoding from the application processor. The
> host driver loads and manages the codec firmware, communicating with it
> through asynchronous message queues, interrupts and RPC requests. It also
> manages the firmware address space using the V76 internal MMU and control=
s
> hardware resources through the LSID and job-queue interfaces.
>=20
> The driver currently supports:
>=20
> - H.264 decoding through the V4L2 stateful memory-to-memory interface.
> - Multi-planar capture using V4L2_PIX_FMT_YUV420M, V4L2_PIX_FMT_NV12M
>   and V4L2_PIX_FMT_NV21M, with MMAP and DMA-BUF buffer support.
> - Variant-specific definitions of supported formats, frame sizes,
>   controls and hardware resources.
> - Explicit management of decoder and firmware states throughout
>   stream setup, decoding and teardown.
> - Asynchronous firmware loading and caching, with interrupt-driven
>   communication for commands, buffer completion and firmware events.
> - Separate control of OUTPUT and CAPTURE streaming, allowing CAPTURE
>   buffers to be reconfigured during dynamic resolution changes.
> - Decoder drain, end-of-stream and dynamic resolution change handling,
>   including source-change events and LAST buffer signalling.
> - Timestamp propagation and buffer metadata handling.
> - Firmware error and unsupported-stream reporting.
>=20
> The initial implementation supports a single active decoding session, wit=
h
> hardware resource management handled through the V76 LSID and job-queue
> interfaces. Support for additional codecs and concurrent sessions is
> outside the scope of this series.
>=20
> The series is based on media-committers/next.
>=20
> To simplify the testing a tree with the new patches on top has been made
> available at [1].
>=20
> [1] https://gitlab.arm.com/media/vpu/charvi/linux.git mali/v76/v2
>=20
> The driver requires arm/mali-vpu/V76/h264dec.fwb. The firmware has been
> published on linux-firmware:
> https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.g=
it/commit/?id=3D4cd12df0116763d9f852451202c7f4623c0937b9
>=20
> The current validation targets are FPGA platforms and software simulation
> models. The hardware results below are from a pre-silicon Mali-V76
> implementation on proFPGA with an Arm Juno R2 host.
>=20
> SoC integration of a related IP variant is under evaluation. This series
> provides the common driver infrastructure intended for reuse by future
> SoC integrations, with variant-specific changes where needed.
>=20
> Changes
> =3D=3D=3D=3D=3D=3D=3D
> v2:

Sashiko has been very generous on your series, I won't be able to read and
replicate all this here, so in case you didn't get these as emails here's a
link. Feel free to not wait after me for v3 here.

https://sashiko.dev/#/patchset/20261208175752.2626037-1-charvi.mehta%40arm.=
com


> - Remove the private decoder controls, their UAPI header and firmware
>   option handling. Retain V4L2_CID_MIN_BUFFERS_FOR_CAPTURE.
> - Enable interlaced H.264 decoding on Mali-V76 and report the field order
>   on CAPTURE buffers.
> - Use firmware-parsed CAPTURE dimensions in TRY_FMT and S_FMT. Return
>   OUTPUT colorimetry on CAPTURE and reject OUTPUT S_FMT while CAPTURE
>   buffers are allocated.
> - Snapshot the CAPTURE format and minimum buffer count for REQBUFS, and
>   snapshot the format for CREATE_BUFS plane-size validation.
> - Keep the VB2 queue lock held across firmware-response waits while
>   releasing the session lock so the IRQ worker can process replies.
> - Preserve a pending drain across CAPTURE reconfiguration and suppress
>   EOS for the resolution-change LAST buffer during that drain.
> - Use vb2 DMA-SG cache maintenance, validate the full buffer mapping
>   against the firmware VA bounds and flush the active LSID after
>   unmapping buffers.
> - Correct L1 page-table permissions, handle absent L2 tables during
>   unmap and allocate MMU page metadata with kvzalloc().
> - Return failed deferred buffers with an error, reject missing firmware
>   buffer-ring records and destroy the in-flight XArray directly at
>   teardown without walking its buffer entries.
> - Fix the firmware-cache teardown race with asynchronous loads. Reject
>   new lookups during shutdown, wait for outstanding callbacks and
>   keep IRQ processing available until those callbacks finish.
> - Select firmware by hardware variant and load the V76 decoder firmware
>   from arm/mali-vpu/V76/h264dec.fwb.
> - Map only the 4 KiB VPU pages occupied by firmware text to avoid
>   overlapping BSS on kernels with 16 KiB or 64 KiB pages.
> - Validate firmware RPC payload sizes and allocation bounds, and
>   return the correct response size for each RPC.
> - Fix the ARM32 build warning by matching the firmware BSS bitmap
>   limit argument to its %zu format specifier.
> - Use device-based register helpers and direct bulk clock calls, rename
>   mali-vpu-vidioc to mali-vpu-v4l2 and clean up port and format naming.

Thanks for the update, I'll try and give a look and focus on what you
changed and if it matched my expectation.

regards,
Nicolas

>=20
> Cc: Mauro Carvalho Chehab <mchehab@kernel.org>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Philipp Zabel <p.zabel@pengutronix.de>
> Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> Cc: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
> Signed-off-by: Vincenzo Frascino <vincenzo.frascino@arm.com>
> Signed-off-by: Rathinavel Sankaralingam <rath.sankaralingam@arm.com>
> Signed-off-by: Shobhit Pandey <shobhit.pandey@arm.com>
>=20
> Testing
> =3D=3D=3D=3D=3D=3D=3D
> The driver has been tested on Mali-V76 pre-silicon FPGA.
>=20
> Static tools like checkpatch, smatch, dt_binding_check, sparse, checkstac=
k
> and Coccinelle run successfully with this driver.
>=20
> The driver has been tested with v4l2-ctl[2] and Gstreamer[3],
> v4l2-compliance [4] and Fluster [5].
>=20
> [2] v4l2-ctl -d /dev/video0 --verbose \
> --set-fmt-video-out=3Dwidth=3D1920,height=3D1080,pixelformat=3DH264 \
> --set-fmt-video=3Dwidth=3D1920,height=3D1080,pixelformat=3DNM12 \
> --stream-mmap=3D4 --stream-out-mmap=3D1 \
> --stream-from /media/CrowdRun_1080p.264 --stream-to decoded.yuv
>=20
> [3] gst-launch-1.0 -v filesrc location=3D/media/CrowdRun_720p.264 ! h264p=
arse \
> ! v4l2h264dec ! filesink location=3Ddecoded.yuv sync=3Dfalse
>=20
> [4] V4l2 compliance was tested using v4l2-compliance 1.33.0:
>=20
> v4l2-compliance -d /dev/video0 --stream-from /media/CrowdRun_1080p.264 -s=
 200
>=20
> v4l2-compliance 1.33.0, 64 bits, 64-bit time_t
>=20
> Compliance test for mali-vpu device /dev/video0:
>=20
> Driver Info:
>         Driver name      : mali-vpu
>         Card type        : mali-vpu-decoder
>         Bus info         : platform:6f030000.video-codec
>         Driver version   : 7.4.0
>         Capabilities     : 0x84204000
>                 Video Memory-to-Memory Multiplanar
>                 Streaming
>                 Extended Pix Format
>                 Device Capabilities
>         Device Caps      : 0x04204000
>                 Video Memory-to-Memory Multiplanar
>                 Streaming
>                 Extended Pix Format
>         Detected Stateful Decoder
>=20
> Required ioctls:
>         test VIDIOC_QUERYCAP: OK
>         test invalid ioctls: OK
>=20
> Allow for multiple opens:
>         test second /dev/video0 open: OK
>         test VIDIOC_QUERYCAP: OK
>         test VIDIOC_G/S_PRIORITY: OK
>         test for unlimited opens: OK
>=20
> Debug ioctls:
>         test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
>         test VIDIOC_LOG_STATUS: OK (Not Supported)
>=20
> Input ioctls:
>         test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
>         test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
>         test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
>         test VIDIOC_ENUMAUDIO: OK (Not Supported)
>         test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
>         test VIDIOC_G/S_AUDIO: OK (Not Supported)
>         Inputs: 0 Audio Inputs: 0 Tuners: 0
>=20
> Output ioctls:
>         test VIDIOC_G/S_MODULATOR: OK (Not Supported)
>         test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
>         test VIDIOC_ENUMAUDOUT: OK (Not Supported)
>         test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
>         test VIDIOC_G/S_AUDOUT: OK (Not Supported)
>         Outputs: 0 Audio Outputs: 0 Modulators: 0
>=20
> Input/Output configuration ioctls:
>         test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
>         test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
>         test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
>         test VIDIOC_G/S_EDID: OK (Not Supported)
>=20
> Control ioctls:
>         test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
>         test VIDIOC_QUERYCTRL: OK
>         test VIDIOC_G/S_CTRL: OK
>         test VIDIOC_G/S/TRY_EXT_CTRLS: OK
>         test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
>         test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
>         Standard Controls: 2 Private Controls: 0
>=20
> Format ioctls:
>         test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
>         test VIDIOC_G/S_PARM: OK (Not Supported)
>         test VIDIOC_G_FBUF: OK (Not Supported)
>         test VIDIOC_G_FMT: OK
>         test VIDIOC_TRY_FMT: OK
>         test VIDIOC_S_FMT: OK
>         test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
>         test Cropping: OK (Not Supported)
>         test Composing: OK (Not Supported)
>         test Scaling: OK (Not Supported)
>=20
> Codec ioctls:
>         test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
>         test VIDIOC_G_ENC_INDEX: OK (Not Supported)
>         test VIDIOC_(TRY_)DECODER_CMD: OK
>=20
> Buffer ioctls:
>         test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
>         test CREATE_BUFS maximum buffers: OK
>         test VIDIOC_REMOVE_BUFS: OK
>         test VIDIOC_EXPBUF: OK
>         test Requests: OK (Not Supported)
>         test blocking wait: OK
>=20
> Test input 0:
>=20
> Streaming ioctls:
>         test read/write: OK (Not Supported)
>         Video Capture Multiplanar: Captured 826 buffers
>         test MMAP (select, REQBUFS): OK
>         Video Capture Multiplanar: Captured 826 buffers
>         test MMAP (epoll, REQBUFS): OK
>         Video Capture Multiplanar: Captured 826 buffers
>         test MMAP (select, CREATE_BUFS): OK
>         Video Capture Multiplanar: Captured 826 buffers
>         test MMAP (epoll, CREATE_BUFS): OK
>         test USERPTR (select): OK (Not Supported)
>                 warn: v4l2-test-buffers.cpp(2227): Cannot test DMABUF, sp=
ecify --expbuf-device
>         test DMABUF (select): OK (Not Supported)
>=20
> Total for mali-vpu device /dev/video0: 55, Succeeded: 55, Failed: 0, Warn=
ings: 1
>=20
> [5] Fluster was run with
>=20
> GStreamer-H.264-V4L2 decoder:
>=20
> Running test suite JVT-AVC_V1 with decoder GStreamer-H.264-V4L2
> Ran 130/135 tests successfully.
>=20
> The failing tests:
>=20
> - 2 test vectors failed because FMO is unsupported.
>   Test vectors: FM1_BT_B FM1_FT_E
> - 2 test vectors failed because SP_SLICE type is unsupported.
>   Test vectors: SP1_BT_A sp2_bt_b
> - 1 additional test vector, CVFC1_Sony_C completes decoding but fails che=
cksum
>   verification due to a stride-handling issue in GStreamer 1.28.9. GStrea=
mer
>   replaces the driver-reported 150-byte planar chroma stride with 152 byt=
es,
>   causing the decoded chroma planes to be read incorrectly.
>=20
> Running test suite JVT-FR-EXT with decoder GStreamer-H.264-V4L2
> Ran 46/69 tests successfully.
>=20
> The failing tests:
>=20
> 2 test vectors fail due to 10bit bitstream. 10 bit decoding support to be
> enabled in subequent patches.
> Test vectors: FREH10-1 FREH10-2
>=20
> 21 test vectors failed because 4:2:2 is not supported in this driver.
> Test vectors:
> - FREXT1_TANDBERG_A
> - FREXT2_TANDBERG_A
> - FREXT3_TANDBERG_A
> - Hi422FR10_SONY_A
> - Hi422FR11_SONY_A
> - Hi422FR12_SONY_A
> - Hi422FR1_SONY_A
> - Hi422FR2_SONY_A
> - Hi422FR3_SONY_A
> - Hi422FR4_SONY_A
> - Hi422FR13_SONY_A
> - Hi422FR14_SONY_A
> - Hi422FR15_SONY_A
> - Hi422FR6_SONY_A
> - Hi422FR7_SONY_A
> - Hi422FR8_SONY_A
> - Hi422FR9_SONY_A
> - Hi422FREXT16_SONY_A
> - Hi422FREXT17_SONY_A
> - Hi422FREXT18_SONY_A
> - Hi422FREXT19_SONY_A
>=20
> Charvi Mehta (20):
>   dt-bindings: media: add Arm Mali-V76 VPU
>   media: mali-vpu: add Mali VPU platform driver
>   media: mali-vpu: register V4L2 decoder device and add querycap ioctl
>   media: mali-vpu: initialize decoder format state
>   media: mali-vpu: add V4L2 mem2mem and VB2 queue support
>   media: mali-vpu: implement format query ioctls
>   media: mali-vpu: implement TRY_FMT and S_FMT ioctls
>   media: mali-vpu: register decoder minimum-buffer control
>   media: mali-vpu: add firmware cache infrastructure
>   media: mali-vpu: load firmware for decoder sessions
>   media: mali-vpu: prepare firmware address space
>   media: mali-vpu: add firmware message transport
>   media: mali-vpu: handle firmware RPC requests
>   media: mali-vpu: add LSID hardware support
>   media: mali-vpu: add single session scheduler
>   media: mali-vpu: handle firmware interrupts
>   media: mali-vpu: start decoder firmware through LSID scheduling
>   media: mali-vpu: propagate buffer metadata
>   media: mali-vpu: handle firmware event responses
>   media: MAINTAINERS: add Arm Mali-V76 VPU driver
>=20
> Rath Sankaralingam (4):
>   media: mali-vpu: add MMU software page table manager
>   media: mali-vpu: implement vb2 buffer queue handling
>   media: mali-vpu: handle firmware buffer exchange
>   media: mali-vpu: handle fatal firmware error
>=20
> Shobhit Pandey (3):
>   media: mali-vpu: add decoder EOS and DRC handling
>   media: mali-vpu: handle firmware buffer parameters
>   media: mali-vpu: add stateful decoder state machine
>=20
>  .../bindings/media/arm,mali-v76.yaml          |   70 +
>  MAINTAINERS                                   |   10 +
>  drivers/media/platform/arm/Kconfig            |    1 +
>  drivers/media/platform/arm/Makefile           |    1 +
>  drivers/media/platform/arm/mali-vpu/Kconfig   |   17 +
>  drivers/media/platform/arm/mali-vpu/Makefile  |   18 +
>  .../platform/arm/mali-vpu/mali-vpu-buffer.c   |  428 +++++
>  .../platform/arm/mali-vpu/mali-vpu-buffer.h   |  110 ++
>  .../platform/arm/mali-vpu/mali-vpu-controls.c |   67 +
>  .../platform/arm/mali-vpu/mali-vpu-controls.h |   14 +
>  .../platform/arm/mali-vpu/mali-vpu-dec.c      |  219 +++
>  .../platform/arm/mali-vpu/mali-vpu-dec.h      |   26 +
>  .../platform/arm/mali-vpu/mali-vpu-device.h   |   72 +
>  .../arm/mali-vpu/mali-vpu-firmware-cache.c    |  563 ++++++
>  .../arm/mali-vpu/mali-vpu-firmware-cache.h    |  193 +++
>  .../platform/arm/mali-vpu/mali-vpu-firmware.c | 1532 +++++++++++++++++
>  .../platform/arm/mali-vpu/mali-vpu-firmware.h |  278 +++
>  .../platform/arm/mali-vpu/mali-vpu-formats.c  |   86 +
>  .../platform/arm/mali-vpu/mali-vpu-formats.h  |   39 +
>  .../platform/arm/mali-vpu/mali-vpu-lsid.c     |  275 +++
>  .../platform/arm/mali-vpu/mali-vpu-lsid.h     |   58 +
>  .../platform/arm/mali-vpu/mali-vpu-mmu.c      |  645 +++++++
>  .../platform/arm/mali-vpu/mali-vpu-mmu.h      |  152 ++
>  .../platform/arm/mali-vpu/mali-vpu-probe.c    |  376 ++++
>  .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   |  648 +++++++
>  .../arm/mali-vpu/mali-vpu-registers.h         |   84 +
>  .../arm/mali-vpu/mali-vpu-scheduler.c         |  248 +++
>  .../arm/mali-vpu/mali-vpu-scheduler.h         |   58 +
>  .../platform/arm/mali-vpu/mali-vpu-session.c  | 1291 ++++++++++++++
>  .../platform/arm/mali-vpu/mali-vpu-session.h  |  182 ++
>  .../platform/arm/mali-vpu/mali-vpu-state.h    |  164 ++
>  .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |  420 +++++
>  .../platform/arm/mali-vpu/mali-vpu-v4l2.h     |   17 +
>  .../arm/mali-vpu/mali-vpu-variant-v76.c       |   90 +
>  .../platform/arm/mali-vpu/mali-vpu-variant.h  |   63 +
>  .../platform/arm/mali-vpu/mali-vpu-vb2.c      |  202 +++
>  .../platform/arm/mali-vpu/mali-vpu-vb2.h      |   13 +
>  37 files changed, 8730 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/arm,mali-v76.=
yaml
>  create mode 100644 drivers/media/platform/arm/mali-vpu/Kconfig
>  create mode 100644 drivers/media/platform/arm/mali-vpu/Makefile
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-controls=
.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-controls=
.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware=
-cache.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware=
-cache.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware=
.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware=
.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-formats.=
c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-formats.=
h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-lsid.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-lsid.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-mmu.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-mmu.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-protocol=
-def-v3.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-register=
s.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-schedule=
r.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-schedule=
r.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-session.=
c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-session.=
h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-state.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-variant-=
v76.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-variant.=
h
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
>  create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.h

--=-lO/109loKJG5F+JzyURo
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxnPuAAKCRDZQZRRKWBy
9Jw+AP4jqcIJFxirXJ+kvpbv/BRVDKX/F2UhgU18nKTWllZGkgD+MhfnYPrXasc8
qYMvtfN9+KqlNjh1p+oys2LUHPYjGQ8=
=BZxW
-----END PGP SIGNATURE-----

--=-lO/109loKJG5F+JzyURo--
