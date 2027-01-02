Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798859996;
	b=ZH3l8J/sk7QBnhTwhKR5HzdwdjnfJd0JV/GW5rKXmLay8FxkR53o5uR63JH6FKfe/2Ki
	 3NduiH45qkxX7APszQMp+kLJrFCdDboYzgdBhdsQj9oYHuYMexYxUt70dPOSGF0DWjmuG
	 tFS8VjJ8g2Uqv4HEjtGfSas1bUFrJuM/KPDNjQzpZAPafk0pRQOeBKRgcBBa9dgW3Hpqy
	 DZW3ueULmzohPpPPoe35bz3GL9uy6+1/x6uaWvwIiifzp+wNUM1ZQMCiJb4Nkpv/iidFZ
	 VuGiXjM33psOOohHq9k7px4/VAp6G1Tm3CdzvtCQspdDhtzMv9gGcdsE9uQtI3qhZ3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859996;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9YSo/rPG7RXjTQeoDVJB8sGJDWwSO8I5E6KNDslLdso=;
	b=q0ar67QdCctyTgCRVjp24VV/FPQwESxJAdV5lHv4O/4a0lQvzkvBT9Ywzd5mlfT/5nE/
	 cjIzUE360KQJHu8+HrYW3mivEq6d5UeMDPR67DEWr/P9EBuVaWi3Dw+0NDAKxAGpM+z1P
	 BIQPe23NjZNUcL8qgE4Zc9IwOYT4VHs+Xjdu4OFty/ZhvoEW9sdrOg/tpxR5dAChOuoIR
	 +T3mrVoRMaC0jG9XcW75ItRVAwjK0VXUaKldtxExEFh7j0e+CE1dzHT2X4PeaAWTc9Bb6
	 /XVopQOJ81axEW3UAyQ2qGKq1wQ0r/RIgzTb2Tg0fEcXfj7pGDo6ov8Q40jZZvyCDyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1OmF8od;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2B9606A31F;
	Sat,  2 Jan 2027 03:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1OmF8od
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798859996;
	b=xrZ6Pqv8swEiomaHpnql9Kvdihq8/SaijwnPoufwzt1am8nZ1vHBCDNixNiEBrb6OHRp
	 6EehOTVk9HX6j5f+gKQUaiP483zW1+yPvNtBEXbi2Qik+DDlp8jswZvIgla5NIiWUwkOf
	 43vlW+beBLZTHgB2XsOQT38lju/xUkTOCi5jsrCIa0XluqrnLCq5X4zWGa0A2iZFastq6
	 wKHEpXRjZ1qnBZEyeWxu5/vi7c5SvSnFZQ3FuG3710Gq1g+pMjm73xqbjT/zorceOh9yc
	 3cP+vUjJPnwJ5wqQvOTv5HcDdIJ2fYdPQ9W5UIscw5796kqSwhFXXzia17n+XKv2pFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798859996;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9YSo/rPG7RXjTQeoDVJB8sGJDWwSO8I5E6KNDslLdso=;
	b=WG/LwWKYr3nxRdpuqeR3VfontJkDiIa3RB8V6APC8hk7K194qJdIjAxPguQwV3t1vi9V
	 k2oARgutn1UZTURehQC2fmBLpcKSAJM8gHNSWJ0wH+8FwN8FrziT46A7GgvpMdjJovX7U
	 g98CwV/s+3iKHuuoPBJvEWfDsZl7+Pv/LqT7wJRo2voZvh6oggQbWXkMLd+GyYU1BUdR7
	 saWz8giDqG90flJnbQR/eTsLaFhgJiIsGLwd82T6JanlNsP2e7+snNbWwJh/brMfs8B6M
	 0kL6CZwEcUEMSk7my80Cpw4OK0+5xt6oAQHC7gW40shkntRZuqkhCewlI9QMoh+D8LA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B82FC1F000C4;
	Sat,  2 Jan 2027 03:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798859996;
	bh=9YSo/rPG7RXjTQeoDVJB8sGJDWwSO8I5E6KNDslLdso=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=J1OmF8odRjdNbUeya3odIR9PSSijzghFeMKFaQuM5SRrCMWodsRJyNQodPSpawWJ6
	 bJ3fxOgbQmb6HTG/yUtguRGdaZvLGfNaLt6f08Ws0ejR+/GJWyomxvxC/2Xl3V5yEl
	 jE4bJ74l6m4qfbondHRWAOKHXfk7tKx8OB4H8ZbGGeD+TzNpFVLNHLeYEJDQnc4d6v
	 KmskjcNwjfaU5jz0wFpo0NoWtH/7GgHtzYtej9LUBTNtFHw9rticfpPX9wzUqsgIlO
	 MRojRhCh+ut/oEVIEKcA6Ef+1vbV0lSDajQRxhP97yMPAAKK7iEyWFbM/hgbHCJ+Wy
	 6oQm5G/2bY5lA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 124F459409;
	Sat,  2 Jan 2027 03:19:55 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] media: venus: CP IOVA and HFI 1xx/3xx encoder
 buffer fixes
Date: Fri, 01 Jan 2027 21:19:54 -0600
Message-Id: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU2nxmBdeQ/DopYBxkhrWmhqC
 He34NrlS95/f4FIgSnCtVogUOLI3hVQhwrsYFxPgtvCoKSqJUoUidwcxdDxKWeha2uMQVRoaii
 Td6CO8567Nz+O8+NJdtoamzFwnHz47H8JN+9POqGQQrd41hLVRaG+9aPh19H6EZp1Xb9h01qru
 gAAAA==
X-Change-ID: 20270101-venus-hfi3xx-97caaa1121a7
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.varbanov@linaro.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798859994; l=2641;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=ZDzKnA31aC0F0IhHJwTPoBakqfIlAxuIQj2asmEgutE=;
 b=GvyXZuQ2tgG/+Eqg5SyiCW1j7Vsgkuf/aoM3N6W55SX5oyrl/0iafyphsUuLDCBaYmKMzuBRT
 92jSLMFXKu8DhaxHpC02d5jJsQ2pgS9oWuzLAHuBgxVdk9JgvjD/L4s
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com

This series fixes CP IOVA reservation and HFI 1xx/3xx encoder buffer
handling uncovered during Venus 4.4 bring-up on SDM630 (Motorola Moto X4,
sdm630-motorola-payton).

Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
VIDEO.VE.4.4-00060): verified REQBUFS restricts capture to VB2_MMAP with
dynamic HFI_BUFFER_OUTPUT sizing (4 buffers), VIDIOC_CREATE_BUFS returns
-ENOTTY, and GStreamer v4l2h264enc encodes 720p30 H.264 cleanly with
zero dmesg errors.

Tool-Generated Content Disclosure: Patches and commit messages were
reworked with assistance from Google Antigravity addressing Sashiko AI
review feedback on v1; reviewed, hardware-tested, and signed off by
Edward Jessen.

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Changes in v2:
- Patch 1 (core): Dropped the IS_V3() guard so HFI 4xx platforms with
  cp_size > VENUS_NP_RESERVE_IOVA_SIZE are also covered, and added the
  Fixes tag (953439251b59).
- Patch 2 (venc): Split out the m2m double-submit fix, set
  inst->enc_state = VENUS_ENC_STATE_ENCODING before submitting initial
  buffers, signal venus_helper_vb2_queue_error() and return 0 on initial
  submit failure so stop_streaming() tears down HFI cleanly, removed the
  now-unused venus_helper_m2m_device_run() helper, and added the Fixes
  tag (aaaa93eda64b).
- Patch 3 (venc): Split out static capture mode on HFI 1xx/3xx,
  restricted dst_vq->io_modes to VB2_MMAP on IS_V1() || IS_V3(), disabled
  VIDIOC_CREATE_BUFS cleanly via v4l2_disable_ioctl() in venc_probe()
  (verified with GStreamer v4l2bufferpool), queried HFI_BUFFER_OUTPUT
  dynamically via venc_cap_num_buffers(), and added the Fixes tag
  (f03835204f70).
- Dropped v1 Patch 3/3 (untagged EOS FBD) to redesign separately after
  Sashiko review identified locking, DPB, and startup-state issues.
- Link to v1: https://patch.msgid.link/20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com

---
Edward Jessen (3):
      media: venus: core: reserve full CP IOVA region
      media: venus: venc: avoid double-submitting buffers in m2m device_run
      media: venus: venc: use static capture buffer mode on HFI 1xx/3xx

 drivers/media/platform/qcom/venus/core.c    |  3 +-
 drivers/media/platform/qcom/venus/helpers.c | 34 ++++++---------------
 drivers/media/platform/qcom/venus/helpers.h |  1 -
 drivers/media/platform/qcom/venus/venc.c    | 46 +++++++++++++++++++++++++++--
 4 files changed, 55 insertions(+), 29 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-venus-hfi3xx-97caaa1121a7

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


