Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999184;
	b=qgrcBJGCohbQxWZJ5RDKEt/7E28z7CnIkg0ytrEkDRh97VbnLnJXpjQpSlnjIP9THTLd
	 9b8lqClS9kpcxy6mBkBlmSf5nHuv7P1yiqJMTk7qAsQBDgygOJY2/jXwdvYwz+x0U9vEX
	 TP5VNEUz/K4nuqgs6K/SWF23T6sUczh5TkrWYJDjcY+lCXa81Xfit4yE4GmQu5MKQuq93
	 1w+cU62Z4sAaGqneQ5jIcI0nlzjxT+DREwFZBaP76mOslZMkfAWsKaqh0YT6LBqUcopzc
	 JpSF3Iq19BRSrdT1tbO25IuCMlxjmac9pzAxTd/jphPTYvWyeXHbcC1wJk7JOfxw7uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999184;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=f+Uoo9EGG37yV6vMQrWJzbsZQEvHMOaSqHP//EHBFyc=;
	b=5omw0KDdbttdi9pybxiw8VZPzCRguCNJDoxET8MQn0r9xYk5IZJLqo/65q/wE1tObvBJ
	 PkmN7TVieZIrkREZD1CWW9PQGG2R33S4WjlvkqUiYNuQbu6YwMU/hLYx3QNNJ/YZK0poG
	 WdSgYmAy0dgNeafDENCnpBk6a6HGnCs1PxpMtzgQowy1E887pJDNwSGDIDJagy0/Zmq9z
	 lNY/Hjo5sSIa1Hi+e7T4Y8R9sboS9EsaRmq01WZtW+ew8WBPJPR14nIPDEdcOAMPECy5m
	 vFFwqOqa3Q4j7qFatZYwKxxyJuR19DdpF11m0HQTsy81aZN3TUkR/jPNJaX+7M79huQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="ODF91BY/";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FF4606A31A;
	Fri, 11 Dec 2026 14:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ODF91BY/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796999182;
	bh=TLG9UoTpIwB4pdVcwnNGVB6kkrzLvYK+tyhsiVg/VzA=;
	h=From:Subject:Date:To:Cc:From;
	b=ODF91BY/frGwRr67u1bGd1Oa4AX/Fc349cdHYKk5Z3raG4r4eUP3l9aB00mzRwQtk
	 vjDvnuWg4G85Xo2dTq/69jrlIziASvXbnktD6jomruGph6Qga/uRSiBl+2GUPuK5Gh
	 FR7dts4/XXdBCezI+iKyApUndkD1G3/MZer0gVzQRc0mjB3cjbM6zdclyxyPMjYP4U
	 VO4YKoFUOdBRrbyMw5/L2Qm1LykFnUxFnZ7RFBnbVUXRJptN05FcmFxX9v8x78vJNF
	 2Dz7Viu6KkF1HU8KAK2amHfN7eQbze7lnlmQu2KqKOdGUEocY17yH5RXJUP7WlT/Pd
	 DGU4XM3L0oOJw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9211E17E0223;
	Fri, 11 Dec 2026 15:26:20 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v3 0/6] media: rkvdec: Enable multi-core support
Date: Fri, 11 Dec 2026 09:26:05 -0500
Message-Id: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WPy07EMAxFf6XKmqDUfSVd8R9oFq7jzATayZC0F
 WjUfyftIIHE8lr28bl3kTh6TqIv7iLy6pMP1xyqp0LQBa9nlt7mLEBBq2qlZXxfLZOclnH2FCJ
 Lo3VVWmxK1YHIZ7fIzn8eyNfTI6dleGOad87PRuSPJf+aH2tiwMSSwjT5uS+07RxnakMtODJom
 sE1jTV2gLq2pu0ANaIl8dexLw7DVoFMt0XGM1a/isiaNKFTJZt+BbFrXXyaQ/w6iufRbnEQdKn
 +d1xBqly0ddpYALL0QmEccQgRn7O2OG3b9g1QiO/7SwEAAA==
X-Change-ID: 20260408-rkvdec-multicore-98831da51072
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>
Cc: =?utf-8?q?Sven_P=C3=BCschel?= <s.pueschel@pengutronix.de>, 
 kernel@collabora.com, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Lukas Splavec <lukas.splavec@puresig.cz>, 
 Arun Iyengar <aiyengar1990@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.15.2

Since the driver is used for decoding on rk3588 and that the SoC has
2 identical decoding cores, enable support for it.

Instead of exposing 2 v4l2 devices to userspace, the driver will only
expose one and handle the 2 cores transparently.

The 2 cores are able to work in parallel, but only contexts are
parallelized: 1 stream, that uses 1 context, will only be able to use
1 core as it usually needs previous frames already decoded to use as
reference frames.
To avoid complex scheduling, only different streams can use cores at the
same time.

The implementation is based on Sven Püschel's RGA multi-core support[1]
(and this patch set depends on it).
It uses the maximum parallel jobs implementation in v4l2-core and also
uses the same components mechanism to handle core probing.

A fix for the RCB (Row and Cols Buffer) size computation is also provided
as it was causing issues with some fluster tests.

The v4l2 commit is not signed as it should be part of Sven's patch set
v2.

Performance-wise, fluster doesn't seem to run much faster, but I tested
with an HEVC test video from Jellyfin and observed that frames start
dropping with 6 concurrent gstreamer instances, instead of 4 without
multi-core enabled.

[1]: https://lore.kernel.org/all/20260606-spu-rga3multicore-v1-0-3ec2b15675f7@pengutronix.de/

Changes in v3:
- Rebase on 007722b8211f7b34fdf21b1e6a9c32497633ea29
- Split multi-core/IOMMU commits
- Reorder RCB NULL pointers check
- Fix commit typos
- Remove max_parallel_jobs export commit and depend on RGA's
  multi-core series
- Use dma api to map RCB sram buffers
- Fix IS_ERR() mismatch on domain failure
- Link to v2: https://patch.msgid.link/20260810-rkvdec-multicore-v2-0-986f89d22cdc@collabora.com

Changes in v2:
 - Remove job_finish/buf_done dance and use Sven's max parallel
   implementation instead.
 - Rework history to have a working driver at each commit.
 - Remove the 2 cores limitation, any number of cores can be used now.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
Detlev Casanova (6):
      media: rkvdec: Keep RCB to the correct size
      media: rkvdec: Remove unused need_reset
      media: rkvdec: Use the DMA API to map SRAM RCB buffers
      media: rkvdec: Split into core and master platform drivers
      media: rkvdec: Use a global IOMMU domain for all cores
      media: rkvdec: Add multicore support

 .../media/platform/rockchip/rkvdec/rkvdec-h264.c   |  17 +-
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   |  16 +-
 .../media/platform/rockchip/rkvdec/rkvdec-rcb.c    | 101 ++--
 .../media/platform/rockchip/rkvdec/rkvdec-rcb.h    |   8 +-
 .../platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c |  24 +-
 .../platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c |  24 +-
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c |  24 +-
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c |  26 +-
 .../media/platform/rockchip/rkvdec/rkvdec-vp9.c    |  27 +-
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    | 615 +++++++++++++++------
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |  31 +-
 11 files changed, 596 insertions(+), 317 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20260408-rkvdec-multicore-98831da51072
prerequisite-change-id: 20260602-spu-rga3multicore-ae8c8caf01e9:v2
prerequisite-patch-id: 57496def46f4b8bf13d70a6f73dd9005b59d9ede
prerequisite-patch-id: e89e8a899373aaaa8cd1242d30f86a957b4d7e27
prerequisite-patch-id: d1f2bfc2a3ca3aef12a9678fe15bb93f346caf95
prerequisite-patch-id: f46ff26bb00afaf45122256d30f68464589d9943
prerequisite-patch-id: d516078719d7dbbdf632cfeed74e564d99777374
prerequisite-patch-id: 6ad9550f96aeed8429737800e4afc6e35be2c3ed
prerequisite-patch-id: 42252ba52d9c65ea011f6971395e709cc4bff684
prerequisite-patch-id: ee88c845c3497ef96c88fe48aa0899c904ebbab7
prerequisite-patch-id: cb6a14d144c4efa77ad6396b005fa1f97d3a834e
prerequisite-patch-id: cb8e03525a4fb77166ebc86c91901a0b9e344ff0
prerequisite-patch-id: d41bbe4976cbf9069ce20777787256ef53fbbd18
prerequisite-patch-id: 73b60ff255c037c7dc36fa9bea857c7247719dc5
prerequisite-patch-id: 280c6a3a05a9af2c9b42be2eed228c39d9fb2416
prerequisite-patch-id: 34556969b465b8df2b44ef80db280a11f32d899d
prerequisite-patch-id: 4d2909fb4317ff7197fbbe28952abc1b0c5889ee
prerequisite-patch-id: 6a42180cc207a929265c148fd7518850967f5e84
prerequisite-patch-id: 90922c8d70ee3f5d2b99109c29678d6128fefa39

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>

