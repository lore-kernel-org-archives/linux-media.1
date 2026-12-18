Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586007;
	b=TPecWwucKxFagtasriarcTskYfoscxDOZvGCtYcwsGVEurKCKyON6f+INhTeyFU6mRmb
	 FJ/lAopt0OFvsQFtvvi1fpCEgJjyIDikKElhHn6jlKWfU5w8oT21u4cdr46GKkK5TwZ4N
	 AzBQA+LEBkKlOdv8jztoEMY+DEoJqKsGf2rrAbJ12W0WTajQaYFdGv4OaFEGfz5uQIPxH
	 YzTvWCl2cJzALBNZetOEIKVh+0RQ6jkwlGj24pxmUIWzIxyxoXQQsmUrpuWzleSgZTLvJ
	 /+DHhNYacif0MU1dJBTjvu4b8UPiPnotowgdyTDkyp8nSZanPAHWKrKrnk6itDszSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586007;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vusJZLx20DYxM+ficg5P7w9CgYKa9ANp/9Ex3x2ilUI=;
	b=ElCRMHrMpR85WfW1p+IZ7GpMbFnFqI4qBw+XhBRrTW82KzWTHnz/bpio9IuSyxwKirYh
	 pHlsiDmTawyndBfwZ2spmp26625eZIjgpl+/ErcFM2xuh+b4or1/mcFNnMWqQ71xsXW3g
	 0tuMOD7QpD+/yQ8ecpKmWiUEzxaQv5uTIzABmb1S2cIP9afMUf1bqXYssi/Mkz1A6yJGH
	 ABz4NFKR7lbLguuWk/qjrwJksLkANeob9eOoRIoKbBq66pKokcJhaCTHkfaYXTHb1c9x1
	 IKAhKe4wFCYuYCNRRuX+QFQ/89AiOn9pDHJXJR5qrFO1emukQ8UZ8ky8Iib8BQdQsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ciwnGzJp;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195CF606A32F;
	Fri, 18 Dec 2026 09:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ciwnGzJp
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 7FF1573E;
	Fri, 18 Dec 2026 10:23:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585833;
	bh=SKifWqK3fQhNk4mgkIlqcw2SK/YScw1dGylSNtsRcw0=;
	h=From:Subject:Date:To:Cc:From;
	b=ciwnGzJp8pTlK68gaJcwpsfFfToNgcgzg5xcxs+609gf7PkXJFoV5sIZf+11f/vCl
	 5NRyxAOgRhICy4PO3Yn3CMUG5S6WlpVvlEywd6unQUde+HAT3jkIGZ9zAA31GUM+9L
	 kDtquu1HYWrO/yR/+0blGZT23rPNw0pNLoySHAi0=
From: Daniel Scally <dan.scally@ideasonboard.com>
Subject: [PATCH v2 0/7] Introduce v4l2-isp reset buffers
Date: Fri, 18 Dec 2026 09:26:17 +0000
Message-Id: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADn8JGsC/2XPTW6DMBAF4KsgrzvVjDEEWPUeVRZjPG6slp/Yg
 BJF3L0u6aJSF148S/P0vYdKEoMk1RUPFWULKUxjDvqlUP2Fxw+B4HJWGnVNWCJs5ktDSDNESes
 gYMizO5XkvG5Uvpqj+HA7Gt/Pzxzluubi5fmpLCeBfhqGsHRF5aStsO2RCa0VS1KzqViYK0Gp0
 ZOzpuyt+gvKvoOjG4if2UKQ1jTL6IDz+4WdnPFl03DLNXWbVj+YS0jLFO/H2o0OzdFEaP4N2wg
 QsGaxTe91a/AtOOE0jXbi6F7zAHXe9/0bnEhzrkIBAAA=
X-Change-ID: 20261030-v4l2-isp-resume-41fad731df28
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4573;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=SKifWqK3fQhNk4mgkIlqcw2SK/YScw1dGylSNtsRcw0=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJPxDHHruWMg7/fFNKSAPcyhQcUV/+YOKn+koC
 BCo6f5LFzWJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayT8QwAKCRDISVd6bEV1
 MhJmEAChrMGhqZo8KxTSMuhJ4dTDiU4t157RjsMMc447B6d8Xt3waU+H0FRzwZlkEEtesoCsnPC
 oqasIf1uU6oGnPiDWGYKYaH99myeDAW3090gv+97AE5Tmx+unj0zQNGHjME98u5c7PrN/30BlR5
 /+KmqowVCAlJfvb88MYs1sAqNOPVW8H4CVUYHLcXusdpBTeDkSwcJHyf1xui7Q5V/CdiMD9KWLe
 +uEeTHfkIKYVwISJufBZy+cWfuS/EloTjR2FAratUMHBtbrvdG5R45bA04e4AqjhjG2App4TuWf
 wGzyzOQmugmUmeZtpzZovqpAelKjyzohXe+dGM6EF//orMdu+7DBL5B/2tSX9+Qf89rfqCIAoY5
 mqrkXrrI9vD3LEyA2uinKydV0GGUUo9TWnZI38dr9+krW6HEOBS+lQoiau0tcUYL5Wn/vkNMK0E
 BXpyUKlyUsdRlO9iiYzriZoTXTezGJyR4CBMHquWJiCBzOxYNrNFQyHngdUlf2HTHcZLWeWGpgI
 PJBjoAF+9O0HRe97pGoPkVnludKdN+fXRPJ5PTkE9F4W2REXqwPJY6+XyLvTUhfuNcT/3+ykNa/
 2TMDQSOIJ6BiMJ4eH8Z6zik8arPlUG0J1jXsHS6wkQII+AkxTg0D+3FeJNs0XVzdvZdApq20yx2
 MskAexR5JjKPyMA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

The V4L2 generic ISP parameters buffers described in
Documentation/driver-api/media/v4l2-isp.rst has a problem in that if
a driver using the parameters format is running a stream and the
device is suspended to RAM and later resumed, userspace will not tend
to reconfigure it with _all_ of the possible parameter blocks. The
format allows only a subset to be populated into the buffer queued to
the driver and this is the common practice in libcamera. The effect
will be that a resumed device will have lost any configuration that
tends to be sent only a single time at the start of a stream, for
example lens shading table settings.

This series performs some preliminary cleanup and then adds the "reset
buffer" concept to v4l2-isp. This is a mechanism through which the
v4l2-isp framework will store the "last seen" version of each block
into a buffer allocated for the purpose when it validates the block. 

The last patch in the series updates the rkisp1 driver to use the
v4l2-isp reset buffer to reapply that saved configuration on resume.

The series originally allowed userspace to flag blocks as needing to
be stored and reapplied. An alternative approach was to have the
driver make that decision instead, but in this version all blocks are
stored and reapplied unconditionally.

Please note that the changes for the C3 and Dreamchip are only compile
tested.

Thanks
Dan

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:
- After discussion with Laurent, dropped the idea of flagging blocks
  as needing to be re-applied and simply stored them unconditionally
  in the v4l2-isp validation stage.
- Otherwise the only changes are minor tidying and re-organisation
- Link to v1: https://lore.kernel.org/r/20261104-v4l2-isp-resume-v1-0-06aeb8cf2940@ideasonboard.com

---
Daniel Scally (7):
      media: rppx1: Drop max_size param from rppx1_params()
      media: v4l2-isp: Hold v4l2-isp data in central struct
      media: v4l2-isp: Update users to initialise and validate new struct
      media: v4l2-isp: Use centrally-held data in framework
      media: v4l2-isp: Add v4l2_isp_params_for_each_block()
      media: v4l2-isp: Introduce "reset buffer" concept
      media: rkisp1: Re-apply v4l2-isp reset buffer on resume

 Documentation/userspace-api/media/v4l/v4l2-isp.rst |  19 ++++
 .../media/platform/amlogic/c3/isp/c3-isp-common.h  |   2 +
 .../media/platform/amlogic/c3/isp/c3-isp-params.c  |  28 +++--
 .../media/platform/arm/mali-c55/mali-c55-common.h  |   1 +
 .../media/platform/arm/mali-c55/mali-c55-params.c  |  28 ++---
 .../media/platform/dreamchip/rppx1/rpp_params.c    |  30 +++--
 drivers/media/platform/dreamchip/rppx1/rppx1.c     |   8 ++
 drivers/media/platform/dreamchip/rppx1/rppx1.h     |   5 +
 drivers/media/platform/renesas/rcar-isp/core-io.c  |   3 +-
 .../media/platform/rockchip/rkisp1/rkisp1-common.h |   3 +
 .../media/platform/rockchip/rkisp1/rkisp1-params.c |  61 ++++++----
 drivers/media/v4l2-core/v4l2-isp.c                 | 125 +++++++++++++++++++--
 include/media/rppx1.h                              |   2 +-
 include/media/v4l2-isp.h                           | 109 ++++++++++++++----
 14 files changed, 328 insertions(+), 96 deletions(-)
---
base-commit: 5de9509c0a10bbeb1e6a45aeaa5e0e60f1db43cb
change-id: 20261030-v4l2-isp-resume-41fad731df28
prerequisite-change-id: 20261028-rkisp1-suspend-and-resume-7d4f388a9a61:v2
prerequisite-patch-id: 8f6b499ef7898229c5b02e987822dd676a0cfd74
prerequisite-patch-id: 5903cefc6f7f5b956c03477e2005939fa8646d2a
prerequisite-patch-id: fa31561f1f5f198a8c489a47161c103a25e3cac2
prerequisite-patch-id: 3b9425028cd62b60b3dc3dbd2fc3b5a8912a1fb4
prerequisite-patch-id: 771f986e2754383e7b5a920b25bf1609dc96f0b4
prerequisite-patch-id: 79c95d6375d662a4f75cccd8650b3fab05e4e66c
prerequisite-patch-id: e2ff2463db4934e707afbf0a239270d26dbf8189
prerequisite-patch-id: 5a923b7606f7cc60fd6b75be2d73231470043bcb
prerequisite-patch-id: fb80748a1a24316cdd77481b60936f716fd0aa71
prerequisite-patch-id: 1450f7d1f4b1a41e7ce65ea6d2fbd450d3a198ad
prerequisite-patch-id: d1d2ba9927536b110f7fbc0c68698d08afb74c27
prerequisite-patch-id: c2ae6f91cb9662307f90070523945ee03a79c4c3
prerequisite-patch-id: 87b425bde44fe889367a93302629dc011a3ec88a
prerequisite-patch-id: 25e4c9ee767dc61406adcf1e1463796a79832795
prerequisite-patch-id: 82388f762700dbcf39fdc43e6ba56c1feb55733a
prerequisite-patch-id: 03b3fb16d99b95d0d2397c56a4a46024a2dd5559

Best regards,
-- 
Daniel Scally <dan.scally@ideasonboard.com>

