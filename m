Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043798;
	b=uhPs1prwWK1Rfe2bL2Y63HGLHYsdSTCtKmxChWqecf++rvFFVo8IdxiRTpyqnJcFoR5y
	 VEGsxbA1at/EXbYZdDdL9QlqPS28FqkP7FRLPc1czAefHm0yFEri55cLwp6alsrR3QYJm
	 tiUE0ulp6mUubhihcDQNOjHIqTFiIwWlFaXlxPgigjPNnURDXDedKF9Xq3imR/TUHMm/g
	 197A10XgcCT4RMQFfHbBiCH2g4pDv9B1hOKAmXr3d0OJpYuI8j2EJiPZd1B+r8ILD/bo4
	 XuosXeJGyI6urchRdZvOOixK/fVckwQUk94/mNES3rKpOG143gpm6dWIr6MWk8p185g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043798;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gaY8c82SHJ4+l3jOz1P6rxV3ghueSx6KnXDn+RqgaBA=;
	b=RgO+ifE51Inpt4yd2bwBU8uWiQYxJiIz4LWFxY6lSYIRTsEqxeZcdXqUrftPmUUKJV8e
	 uWjuUMnCWQFrE0Ad4He4dEnCO/1ZRE61KBv8IJyUHyHgX5tSAM+O8Od+dDIJTADQAbIkL
	 UQdQTs+AlacM+3zZPZLHeIvx2JEeecPAnR4su0wyUV0rwP0clpIpPY9GgkVRnRhB7HeK4
	 pqpWbImcT7AtabYwm/oJjvce99Jcetwfw+vejxUDqYJupuEQmg+gMsWEZVr2Gm7lvJVeq
	 edMhGVMC2qtM2lpJ6nkPE6AJfrRYqP4gVsNzEpqoZeRL4QRBX8nDz8IEZEWpnrBx9GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdVddkD4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BC2606A31C;
	Mon, 30 Nov 2026 13:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdVddkD4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043797;
	b=p+ASBxcCdiGxG6kvveZQ9VEBc2Q1ZtSVggM6sKmmSN1TBhdyjTVQezkJnr7mR2U74Anx
	 IktWl2f4CRUSGICT+1LT7NeBygFn6TYwYsKimdZNm1efxEkAP70T2bNWGc5VD9ZwtTC6d
	 XlWUjD9F2hgpku2OFiVXUP2xBzDDPlpqwQgAAED62BbPjTiSP+iMPUQGDxf4Pa+ASJY4S
	 V9jSk0rYVU+LlK8gEsYuvoHDMPeb/olJqPQee5GgprCHWxu0Opg4zl//lDjEZlhNSBENy
	 /7BlCjRjd225PylKS6wWQp3aLReYeQ29l1ssd31Ze+kcxrAFncbLZK2rJCy8a/6u0iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043797;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gaY8c82SHJ4+l3jOz1P6rxV3ghueSx6KnXDn+RqgaBA=;
	b=CvMMjyGK8jMyyKQC+co0MOxMSBFB7p/ncvLweT37rXnyOna2YUav3PQWJunG96BLpg+N
	 YelyHNKDJEHFZr2AnxChb56v1MHuweeNcTCPMaMNL77FhVjhf2rk5I+/MtOykFDvLjWR7
	 EMVguUb5QwWNfzeDA+fpAj2uraaHrwyiCacg5cPQCMIwasCBGDJMbAOTrnvGqTI9AvD2y
	 RnKve6IhocT+k26mHZIO09T+lgxoExGfYj0Qo42zSJxFSNIRzm7IaPoUwiqmmXVwsV2HN
	 tVFt8Lx7Kriqw1+eNXHmreFu72Q3DewNDOyIzyufmhX30BXr99xj1LPJrirE2Y77lUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55F681F00897;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043797;
	bh=gaY8c82SHJ4+l3jOz1P6rxV3ghueSx6KnXDn+RqgaBA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gdVddkD498GvIEVC6uS/xFlPaSPgkU1/aHY+qCdbl5IY6VIcysO0/enh2eoS73kmP
	 W/hKqJtTNv1u1gjC6LUNn5o+WxzrfXrZnR2fzqVOpViQJUgbu1eciJIbm1HuqZI4Ou
	 BTPL6wZQPXEAdosEFzwVnMTtddQ04MGNcgLQiVnEYYMooadfdpQepOG7h5U3Zb0kRd
	 tF2Cik45/z+jPnlnWvyzDuPrdUnW2NamvmPOhlJLHVRW7Lr5RY5pF6+hotUNFxYR1v
	 waqjHPhuEBUeaM1gv9qa+JqMKNwjLyLD9JG/wJWlqZHCelA1IRutQSU5O4nZG6yj5q
	 9zsOdjLk75Sog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D525F4E85C;
	Mon, 30 Nov 2026 13:03:06 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Subject: [PATCH 0/7] media: s5p-mfc: fix seeking and some v4l2-compliance
 failures
Date: Mon, 30 Nov 2026 22:02:31 +0900
Message-Id: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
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
X-B4-Tracking: v=1; b=H4sIAOdzDWsC/yXMQQ6CQAxG4auQrmnCjAGNVzEscPgL1YhkCoSEc
 HcGXX6L9zYyRIXRPdsoYlHT75Dg8oxC3wwdWNtk8oWvnPMVWznyRwIb8GZXSCNyDf6GC6VkjBB
 df7tH/bfNzxfCdD5o3w8N30oZcAAAAA==
X-Change-ID: 20261126-s5p-mfc-seek-10faff7c28e3
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2529;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=cKp/uPj7WK5N5MaQRZ1PbW/02mVPsCpa4GYkcxNgb2c=;
 b=hF0f50hMThNIwA7FIScKfO2v4k06hBXwesDuAB0vnXcLofVAW2QY0k7bo6Dd388dq2QJIN0NY
 5oMuTmuEApGCbC/xkUYO+iesUiHsQKSSGWrsAsV4Ta49/f2QwsrKLC0
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp

On the ODROID-XU4 (Exynos5422), MFC decoding stops after a seek in
Kodi on LibreELEC, which uses the FFmpeg v4l2m2m decoder.

Patches 1, 2 and 4 fix seeking. FFmpeg drains the decoder with
V4L2_DEC_CMD_STOP before a seek and resumes it with V4L2_DEC_CMD_START,
but the driver did not handle this sequence correctly.
(FFmpeg also needs a fix to queue the empty capture buffer again after
a drain. I will send it to FFmpeg separately.)

Patch 3 reports the supported H.264 profiles, so that applications can
use another decoder for profiles that the MFC cannot decode (e.g. High
10).
(FFmpeg does not check this control yet. I will send a patch for it to
FFmpeg separately.)

Patches 5, 6 and 7 fix failures found by v4l2-compliance.

Tested on the ODROID-XU4 (Exynos5422, MFC v8) with a 7.3.4 kernel
(LibreELEC):

- Kodi plays and seeks H.264 and MPEG-2 videos, with no errors or
  warnings in dmesg.
- fluster, JVT-AVC_V1 with FFmpeg-H.264-v4l2m2m: 122/135 passed. The
  other 13 use features that the MFC does not support (Extended
  profile, FMO), are decoded wrongly by the MFC itself, or hit a crop
  offset issue in FFmpeg.
- v4l2-compliance 1.32.0: 42/49 passed without this series, 44/49 with
  it. The remaining 5 failures come from reading controls and formats
  before the stream header is parsed, and from the limit on the number
  of instances.

The analysis, the code and the changelogs were prepared with the help
of Claude (Anthropic), an AI assistant. I wrote this cover letter
myself, and Claude checked my English. I reviewed the code and tested
it on the hardware myself.

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
Shigeaki Asai (7):
      media: s5p-mfc: clear the EOS flag when a buffer is queued
      media: s5p-mfc: support V4L2_DEC_CMD_START
      media: s5p-mfc: report the supported H.264 decoder profiles
      media: s5p-mfc: keep the remaining capture buffers queued after a drain
      media: s5p-mfc: support VIDIOC_TRY_DECODER_CMD
      media: s5p-mfc: allow subscribing to control events
      media: s5p-mfc: do not fail V4L2_DEC_CMD_STOP when not streaming

 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c   | 17 ++++--
 .../media/platform/samsung/s5p-mfc/s5p_mfc_dec.c   | 66 +++++++++++++++++++++-
 2 files changed, 76 insertions(+), 7 deletions(-)
---
base-commit: 0b19af378cd5004bdf6bfaf7b3809fbbb0711a9b
change-id: 20261126-s5p-mfc-seek-10faff7c28e3

Best regards,
--  
Shigeaki Asai <y-asai.0816@docomonet.jp>


