Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798866396;
	b=KnmOYUbKxP1DkcnE73Mq88LAhCHSW5BpxiOb6rENrShLmYlo0+zfAaUcEZgGPgaTwY4G
	 llx0PHjcvqSJRSRdCAnKdrSC5IusOtLjx5YKt+sjxKPYWUnJAamwkgmv8ujGGZ5sqlYGD
	 Kfurcm6SA3glEyuUXs/BR48O1ztYlS1uG6KGzvcR+ncU42YQ0NluMywXcyfxhRG2K+ntZ
	 d3kcdkGdU8wTdcZ5w3HzLN6EXZZTxeq7ipn+vMhFjCpbkyHaqNSg+g7tlYLrQDZ08+Azj
	 bGXLvXg4u9NMakiqll1SC8bbMaMUuuzXqD6gu6acTGqNfDcjc08FTsKqXamygFSjOUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866396;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=JG1lJPfgrxywiiJfHwnl4LYDJuQQEcmnjlzpaMhxNuk=;
	b=FY4xSUQ8FzRbyrSJEwwM/4eBNRRZe8scoJSXcBQRAP16U/URazrwXFDkowXC+a4SsJeK
	 Y67uw50Mje6CVfqN2iMTKJC0AtPbWeTOYZkZFiAn4JIm/AIQp7rwshpRMHZxqaUNHJ8H4
	 M4d3PAB7llniw4sET9CaDda06SOxG71Z24y3m/CDjOB5u2XDH8ZD06AMZj5s/o2mITZrV
	 sDeF3y617+9yq9pxMjq80Vn/LI7rBkp3RQbnkDgaJyC8WRy92F4FHsHZyZnzIlWN2QEji
	 48GgUHs8M9lww4FPE92mprXFsFDZg+pnZS3DV99h2QmExU55JxUlCD6gNdo3J9bSMHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWcxMGwk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A29606A31F;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWcxMGwk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798866395;
	b=XwfS/X10qrjkgGvT4HquL2BmJV6Psm+cFif32c8NaLfp5t/iS/vl7GTGZfrhMNv7dTYb
	 q5WKF2EPDh34u0JV9k6cl2Txav68sJfGhqZ5gmM1s5EWhmX7RzP/2E6PDACivW7AkzaSD
	 5Eqh59MJGS5iKYI6ElY61cFOkvRMl0QOEyTeSmpF91UBSjfujfUbk9UUVrI3DNqTXFoHL
	 QYhur8o7e+O3+4zP3zUUgvujoiziJLWFHQ5tfJkdbOAvnqE8K/nARdnLBweWhnOPNwd5V
	 sp7kGnTz/BVLg1NyX7tMmkY/TOy1Av4UIPfNdsqr25zFulw69X8Iz1W8daSh211rQ/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798866395;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JG1lJPfgrxywiiJfHwnl4LYDJuQQEcmnjlzpaMhxNuk=;
	b=iMGLQZjWajCCe4TzeI/xlEbdhMvYag9rI0Hvkvt7kplOSIAz9lwDbNHYSkMnW13kk2M9
	 CO9fuony/JVTq0IuXUnPVwklfFF29PcCcDvAwDc8FV+hnucV0V+Zf7ivviV5SgyT0Plqa
	 B5RTgBv0IQEFtAqyk/9darKD/IP/8ZjbyWjEqUZLZ8VQWaZQgtZgB54pwvlJ8I2l1X0q1
	 FEY3u7S9F8HqN3GEifZa1HjThh4Y03GaiHJpILKAX5kCSncGeqkAWSljJcv8lg7SjRp/j
	 Lu/ladSruGF1CNjN6weI3vpdglD3Q4z18QRHgDmUdYkLOrHIJ4rNFsRIO6lvmDxBhHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 236FE1F000C4;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798866395;
	bh=JG1lJPfgrxywiiJfHwnl4LYDJuQQEcmnjlzpaMhxNuk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UWcxMGwkSITUXnk+fHh41BJ7vylqulxDlgoD9Q16aAvJlQo/B5fXw+243CghUhG/H
	 useN9O1w1aRvOcYuqWqvZNQuUdB0oxYCjiYT6hKpsB7U5zX/kRg21oT6CmZlhJy7+W
	 8hZas6ajl0of/zyCEvL1X3HumPEXjJqeW9I+HGLNFQi17xw9IUrUJ6SHf1mKJjHF/7
	 HC6XDogXrXSgTp8NcW1Hbh48eaUhOIcFxLJ2UPURT93t1vy+gb8UHtyt/VoTuCmDAO
	 aNgVo1Ov0v7Wickp/LxFxLhIHHtg/ChYVUFUgUWs0uUO3xoEkg42tIX6yGy5jpfJ5x
	 02NkzQvqCJBQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7466A5947C;
	Sat,  2 Jan 2027 05:06:34 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Subject: [PATCH v4 0/4] media: venus: CP IOVA and HFI 1xx/3xx encoder
 buffer fixes
Date: Fri, 01 Jan 2027 23:06:33 -0600
Message-Id: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQ7CIBCF4as0rMUwoCKuvIdxQYG2Y7Q10JKap
 ncX6sbE2OVL5vtnIsF5dIGciol4FzFg16ax2xTENLqtHUWbNuGMSwYMaHTtEGhToRhHqqTRWgN
 w0JIk8vSuwnHJXa6fHYby5kyfG/miwdB3/rX8i5Dv/qQjUEaVhb1iwI8c1Ll+aLxvTfcgOR35G
 uYJgzuUYJiwQvxgsYZFwpILXSlbMSnZN57n+Q0F6Yq1NAEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798866394; l=4925;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=MUt586y8S2+qRtUzsbai2Ec6qB0RnWS2fXwSdNi8Hj8=;
 b=S+VqHGVbNKgCqMnQ4K5ZV6vuwVgdMKga2Hp6MH9rtEZ0cqxS65Ebhs8YF50GBP3g08hFTije2
 dm0kAPyHIp1DygMtsFQRMOaDX5QASmgpB2VaXDe/MYTilDz6Oi2B2CA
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
dynamic HFI_BUFFER_OUTPUT sizing (4 buffers) even with
autosuspend_delay_ms=0, VIDIOC_CREATE_BUFS returns -ENOTTY,
STREAMOFF/STREAMON reuse without re-running REQBUFS encodes cleanly on
the reused static capture buffers, and back-to-back GStreamer
v4l2h264enc 720p30 H.264 encodes validate cleanly in ffmpeg with zero
dmesg errors.

Tool-Generated Content Disclosure: Patches and commit messages were
reworked with assistance from Google Antigravity addressing Sashiko AI
review feedback on v1, v2, and v3; reviewed, hardware-tested, and signed
off by Edward Jessen.

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Changes in v4:
- Patch 3 (venc): Call venc_init_session() before
  venus_pm_acquire_core() in venc_start_streaming(), release the
  acquired core on subsequent venc_start_streaming() errors, and add
  the Fixes tag (bbd770aee018).
- Patch 4 (venc): In venc_queue_setup() error cleanup, only call
  hfi_session_abort() when hfi_session_deinit() fails, reset
  inst->state to INST_UNINIT after abort, and clear
  inst->session_error.
- Link to v3: https://patch.msgid.link/20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com

Changes in v3:
- Patch 1 (core): Only expand the IOVA reservation to core->res->cp_size
  when no video-firmware child DT node is present, preserving usable
  IOVA space on non-TZ platforms such as sc7180-trogdor.
- Patch 3 (helpers/venc): New patch keeping capture buffers on
  inst->registeredbufs across venus_helper_unregister_bufs() /
  venus_helper_vb2_stop_streaming() and re-initializing the encoder HFI
  session in venc_start_streaming() so STREAMON retries and
  STREAMOFF/STREAMON reuse work in static buffer mode.
- Patch 4 (venc): Account for hfi_bufreq_get_count_min() in
  venc_cap_num_buffers(), keep runtime PM held across buffer-requirement
  queries in venc_queue_setup(), and deinit/abort the HFI session on
  error when no buffers are allocated yet.
- Link to v2: https://patch.msgid.link/20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com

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

To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
To: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>
To: Stanimir Varbanov <stanimir.varbanov@linaro.org>
To: Tomasz Figa <tfiga@chromium.org>
To: Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>

---
Edward Jessen (4):
      media: venus: core: reserve full CP IOVA region
      media: venus: venc: avoid double-submitting buffers in m2m device_run
      media: venus: keep registeredbufs and re-init encoder session on STREAMON
      media: venus: venc: use static capture buffer mode on HFI 1xx/3xx

 drivers/media/platform/qcom/venus/core.c    | 12 +++-
 drivers/media/platform/qcom/venus/helpers.c | 40 ++++---------
 drivers/media/platform/qcom/venus/helpers.h |  1 -
 drivers/media/platform/qcom/venus/venc.c    | 88 ++++++++++++++++++++++++-----
 4 files changed, 95 insertions(+), 46 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-venus-hfi3xx-97caaa1121a7

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


