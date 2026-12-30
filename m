Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621338;
	b=MsLF0uJN3N3/P9W0SmascVV3u6v5eM5IEumO7Qo7gR0zkI/CrjK50bxilmrkhZZ+biRv
	 r6k7a2KAGjaYUQGlrMym7ZQgnx/2QYfivdgXNzPLT3Ep/p1QsfR/Nu0nkShDWeXY10F3t
	 cpYvEgfObwp8Rr+XRo/bj79vXdm8jTmw4W3yKtAP2nV9j5JQnJN6hP0o0O2ATlgICLSVa
	 fjR7prm0oWZLNsiMbdE6DT8axAbvdBbyXxrvUPSo9AUWVBIGXqnhT+4zXAoiaMu9FdoUx
	 cTD1FS8HgXizbySIV4Y5i4c7KdIdW8Mjrx2EQzrtpXcIPPgRwtCuN1n9HvhkoaeQ6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621338;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jS7Hg9nKkL7AYxmtjKeGnJgKNWQ+HVWeP1bAfzyQ9js=;
	b=L6T+DMm5V1ahXxi96KS4d1uCELB8E0ygmU/WEibiWZsOT5tzwefx2U2aRVpca+Wa2rwi
	 Yn7gDQZxsuSuSLizaSWRflkjzYbD0OSzCuo8IhIOBw6hsStRxOm6FdB6GveL+wKmk480m
	 UKtVEjb5uMIB726VPH+xchYpgDd0nnPAvBSJHv+VIRBqwMV9k5PUtbtZWuIBqYXlwMr7S
	 eFo2uruoTcN64BAC4JaVHE1zjlTqm6z+UUG6wxzZTZmQte8dJpbHrU+melqZ825ER4Nze
	 s+u/ExKcnYrHNWbsCKkj/lACiuvamghYkdGzKHdeghcPgq12BJgY7VRr3yjMf6MHHQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eEPPh1Ou;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE84606A31F;
	Wed, 30 Dec 2026 09:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eEPPh1Ou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=jS7Hg9nKkL7AYxmtjKeGnJgKNWQ+HVWeP1bAfzyQ9js=;
	b=eEPPh1OuqKPLfiqYF2WepswVsz6MvBXFAf6Ej/yPQ6YFMpa3M+Dl2KHTGaZ5/D
	dwf8V43y4aWRQVjRks2Dr/NhqP1EOPYyXXV/26R7Fm7RIaGLqiha8dxhD1R5cS9B
	a7G/MbuFiZqNEHKaqgcZ9fP1J2jWRUOz1sDkD39kbv+qs=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXN3t+yDRr7MkLNQ--.62633S2;
	Wed, 30 Dec 2026 17:01:51 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject: [RFC PATCH v4 0/3] media: i2c: Y700 camera sensors and VCM (RFC)
Date: Wed, 30 Dec 2026 17:01:50 +0800
Message-ID: <179862131087.2440.5250241404471846995@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PCgvCgBXN3t+yDRr7MkLNQ--.62633S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw45WrW8CFykuF48WrWkCrg_yoW8KF1xpr
	Z0gFy7Jw4DGr4IvFnFyr4UZFyS93yfJa17KFyIgw4fZ343ur1vqFZ2va4IvayUGrn3ZF12
	vwn09rW5Gwn8Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX4SrUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6x85PWs0yH8HIAAA3-

This is v4 of the Y700 camera sensor series. v3 was sent and then
sashiko-bot found issues against current linux-next:

- current v4l2_subdev_pad_ops requires the v4l2_subdev_client_info *ci
  argument for set_fmt, get_selection and set_selection; v3's callbacks
  had the older signatures and would not compile;
- the control handler lock was not bound to the sensor mutex;
- remove() disabled runtime PM without powering off an active sensor;
- set_selection rejected non-exact rectangles instead of clamping;
- the OV13B10 hblank value assumed 30 fps instead of the sensor's
  29.8 fps timing.

v4 fixes all of these: set_fmt and get_selection take the ci argument,
set_selection is dropped (the sensor has one fixed mode), ctrl_handler.lock
is bound to s->lock, remove() powers off an active sensor and marks
runtime PM suspended, and OV13B10 hblank is corrected to 227 with the
comment updated. All three patches still apply in order to current
linux-next and pass checkpatch --strict. The final driver was compile-tested
in the Y700 tree with the current linux-next v4l2-subdev.h (including the
new ci callback signatures), and y700-camera.o builds.

The driver is DT-based and board-specific for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC). The existing ov13b10 driver is ACPI-only, expects
a 19.2 MHz external clock, and does not describe this board's 24 MHz MCLK
or 528 MHz link frequency, so it cannot be used for the Y700 module as-is.
The front S5K4H7 has no existing driver. The GT9768 VCM is integrated in
the board driver rather than added as a separate generic VCM driver.

Tested on Y700 with Linux 7.3.11 and the corresponding board support:
both sensors probe (S5K4H7 ID 0x00487b, OV13B10 ID 0x560d42), preview
and JPEG capture work on both cameras, the GT9768 focus sweep produces a
sharp rear image, and libcamera's SimplePipeline enumerates the camera
with the HBLANK/VBLANK controls and selection rectangles. The runtime
tests were performed with the tested local driver; the v4 final file
differs only by the review fixes above and the corrected OV13B10 hblank
value.

River Zhou (3):
  media: i2c: add Y700 S5K4H7 and OV13B10 sensor driver
  media: i2c: y700-camera: add GT9768 VCM power and focus control
  media: i2c: y700-camera: add hblank/vblank controls and selection rectangles
---

