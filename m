Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864035;
	b=3Xl4zShJvlbb3x3JtkPIKM9VvkAwo3uQ9HEuIITcYM41PjyPWVYhME6dVNd6dJLaHVEH
	 0c+g/x0xz9Y07w5SbVbjCwRGfCO2r0UINhPCyv5XxxE79T6OXWKClaCu5h7pkTZ274qj5
	 5D4N9kXvpoKcms9k22rNTEtuQaZckcwoMDloUtrsZk9oNtzVmwtLQTsCxPjF1JxYul2pZ
	 k5dif2rWT4qtEmVz8PFGIonJ8bUZ9yyOKuc6x7kXtUo5coMBjqvKPnRE9gHTzdyEAEUVJ
	 MZu1XsUJhf9KDwKDryfMm4FEtJYbOnNRsm58nZivf8lRkge9HZ52PvsKhY9QK7dB9Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864035;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ct5qnxs30UVwYK9oqrVIDuIQl8m+mI1upIHfGerWnvk=;
	b=UIg68xbvq4LWWlw8I9T1eIUzaivqYz0ZHsjLhVVNcnzOmZFrXym+2EcUH3fExVVSYpzo
	 KCVJtVZl9lMNx8/fxfzRc3X6WdMWROV0bsOyV21JiVeiSw2aCq71TGJhTxtSeLXtABuCY
	 IcAUBeYZ69ZC57DtDufrdCr8/EH5E/vGWF2b/sGURuEUEGoMOmXP9/MFGYj+fwarQ9BZ6
	 v2mORf1WNeo8fhNZgca5UENkABGn5PQq3dom+4/LuxkdPCMRKfHDS7BjjuZYiFi5yLd8j
	 66dd4MbvioKmKF5pCSkPFcpr4y/i7CXaRbT7v2RtiFfhtBt/AYFoBeO+eJAqNGWlVlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSMrYJKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CD6606A31F;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSMrYJKJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864034;
	b=NYMNUs4aOdel23bmpZvb0D8qenfY60IIta7G3z5EsQUy5P8Zt70XHZ4lR+iMx2/eLtZZ
	 svoS3NAu151xxj7USR6x+5Yd2iWoOBHawxPzxXOCLkfkzGfHgYkiBnW71w9o9XaFJyumg
	 qurmFjmvrZReRatAwWJoERceYAiMCCAln9MLPvFU/14aN6qAKAoqN5Rb2A8CA5kxmFno8
	 Cl6rtVeE5RK1Mcep6L7Y2S2ZR6UUScYks7Rks+Zh0yLxbvnoTgqchrxX/X09i+9WMyRyD
	 eLEi9ErvKd4uYg3j1+2CKh8Z+YBqVb60mp7foxIUdWEMlGtqXGnUnJ+3mh/z766yRgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864034;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ct5qnxs30UVwYK9oqrVIDuIQl8m+mI1upIHfGerWnvk=;
	b=Weg5HsPH63rQR1EcppWocHt66AYXA4TGWy6ppQQYjy8Y4DZFxxmGzjfVUhHfBjZbbNqW
	 0qZedu98G6PeA0DPAPTjZdqXL9qRrX4kwD9nmXbcjuRJFY3YYwqZmZQm8n6ccHkaOLef+
	 KY9UFTv4dCmZjDSoi4u8ZTtrCyO/eWrF5imCxK7PDrC1Df/L8jnE5YK4j0PMycM+uJqNL
	 IR5qPnnhpZJ7LgytN/nTABO6bPh08p25x/1vuqh6wESXaCgkkdaPQyOApw2heJupxnusd
	 dFuYKpeGHPkr9hHZhKYsYCocinDOeRTRUh39a/IQjLSMX2tfiQxI7LGn3ZqiXwdampQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F1151F000C4;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864034;
	bh=ct5qnxs30UVwYK9oqrVIDuIQl8m+mI1upIHfGerWnvk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lSMrYJKJ4IAr5C+lspUMoPJy5SIHZ+vILaMcabpnm03aj1CV4CqMuEUZQJciTje5q
	 vh8I1SsFWd7aeppbdsjSpgk71Hn7syOM66OYAhUVmD5CU68tfC/rhpU3mNB78Y+Tq0
	 gr6LgUBB06JXl5wKi6IadhdAUJDkkjvxweedWXE8hcxlZDDUccKzA+8CrsnQfqMxuT
	 ko7m1NaszCOG7ZIrFNiZKleYTzCUXG49ytSgChoMagaNrZYOmZanmqKlP1+YmIQRCZ
	 HIZ7SS1sheUFDK/Vwp+4MMds37US1jHLeRf0x1YABHCfI2Is+1ctUQ0RgZGpcfQg9V
	 szZnlwXButgiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A8575942A;
	Sat,  2 Jan 2027 04:27:13 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] media: venus: CP IOVA and HFI 1xx/3xx encoder
 buffer fixes
Date: Fri, 01 Jan 2027 22:27:12 -0600
Message-Id: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBAFf4X0bE23jWI9+R/GQykLrBFqWmgwh
 H+3xZMHPU7yZt7CAnrCwM7FwjxGCuSGBGpXMNuZoUVOdWImhSwFCOARhynwriE1z1yX1hgDIMG
 ULClPjw3NW+56+3CYqjvaMTfyoqMwOv/a/iLk3Y90BC64ruGgBciTBH1pe0OPvXU9y+ko/8kyy
 YDHCqxQtVJf8rqub868ckr3AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864032; l=4391;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=AfMjgCMxl2PYKZpxYEOiRCDlS+mInruD2NSdFrWi1Es=;
 b=3P93voTYCjrsWFJL85wOXsB43h16DKRgRn4ct3fBAx2frKqOwlr99j0SnNMApd2mPC8LCZRmN
 Yu1yZDtGw/lByu8wjyOPYnv6zMTJ3qbT9j2yeogiSwKaTopTXlNM0bW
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
review feedback on v1 and v2; reviewed, hardware-tested, and signed off
by Edward Jessen.

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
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
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Stanimir Varbanov <stanimir.varbanov@linaro.org>
To: Hans Verkuil <hverkuil@kernel.org>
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

 drivers/media/platform/qcom/venus/core.c    | 12 ++++-
 drivers/media/platform/qcom/venus/helpers.c | 40 +++++-----------
 drivers/media/platform/qcom/venus/helpers.h |  1 -
 drivers/media/platform/qcom/venus/venc.c    | 72 +++++++++++++++++++++++++----
 4 files changed, 84 insertions(+), 41 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-venus-hfi3xx-97caaa1121a7

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


