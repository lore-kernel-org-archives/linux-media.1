Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043807;
	b=uSHuE+WL8O9Y8cILlhI9vsEhyyrp8fbJvmjmSWWce7PtpgHgcScWnp4FyAFJEeGRvD8n
	 bxYhjySRe027H03aAw5vDogBDB6QYNoRdLQwQcc7Sgua/+ACzfZksOA7x/zHfjhsO4yQp
	 5lopiz4XWVBFLIQjf6DfMEXuwVBeGpVnIzoRKcwasHCTdaAcM1SV3Ly+/QnCN+F6Zc7JS
	 my9UcQqwEHYNxIepY8oi9j94jiM5S5s20K7E+BMJt7to5yup+sS8dLI7Fq4vboMFwol9/
	 w07ghLnPNvfoabnabmJDY/+GyMVXD44grUp4mn4zYK0PpMWPS5xsSb55vtDx5yoaa0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043807;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kqRyP/AmS/DZguIgIcq/9mRQ4+XsnuUgEuIE90/195g=;
	b=Xx+ZXUpmf/lXHKIoy8IqWRbjwdEvVrv8LerfR8C7zxh0etcx5DCZUNSMuxra5M23hyqW
	 wYDEFONeZ4IfknAKRAviPZrUATdt2o+Pjba/KPHi5GTtaC6uHCUk1SJeBBauAdaE0UKq7
	 mzWyMaULOwnPnCN2JiAqCuiHvd7gh0r0fQ8u0S/z52fJz2qUwJew47fguQ5ZtydsRauJi
	 DIO00ET1fFg6VHXBPlq8sOEk7u6gJk0/nw/FwRDkjLNwf6PzOUJOuh93C3m536eV7y9+J
	 nwSShu5imFm+nfhYInZBmHicHLhTci+V25F9gumL9W79th2VKly3z4qQX4rhpyI4lbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncosxF1f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B937B606A6B5;
	Mon, 30 Nov 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncosxF1f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043807;
	b=g8E+Jm7B8TA0JBT8uSW0qM9m/JkSPrJMTT6NTKjlYidTUcnFqr/6CV7ENO3GAnTAg0lt
	 S3V89Smm9mywv9croXIv7Q/9T7uoQ6FJiHRFJJLrMxrkRkd0X7nEAI9HswXO6o31iapZi
	 uuZ54xM/3Q7cRHo77LU3G6wgNC3+b4iHQKF/gmvq5A+bkoL+PtZk/1z5rMjE0d+OTpLrA
	 i0QiaxgJVqXd8zIR+V3Tt7BEcL5dNB9J4E7W1yPF45uN5RHITo5XKZ4O+xOqgOSkBWW4h
	 hf0YMQB4kO6SCsKgAowNrTpCbYCNVD4g87Nf0oa7Gq0d0dNdzXtENVLSEGCkRRyBaSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kqRyP/AmS/DZguIgIcq/9mRQ4+XsnuUgEuIE90/195g=;
	b=VmfA+iMZoOR7TPDELNG3qGKQKGVyAGWMuWaeK15Ti36R4DBbVtIPjLxFF3DkjqBDRYpd
	 jlvl+gTkJlV4XUdfdlWZwWV2jwe9sSuGQqPAE2WiRmk2b86SdbNwdm7Fvp+CWgx8TGy01
	 5wqagUrn/CS0nNr2Df0MRJAEg2txQP8yaJfzdxk8mJiqVbSuAMN8Nv4dmqYu/O99yTmS8
	 ZvXLyBjZsvKrYZrOxyBONiUiMdWMwSQpZq0s6/lGdp71YhyL98Qzn2ea6T8o0NZ1cemGn
	 dOPyRlS5H5RZu58yvw8g7v0QQr9lCDO4NtGuG9KnIA9TNAgyGy9CBR5CvQa2Fi66cTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48DF21F00923;
	Mon, 30 Nov 2026 13:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043807;
	bh=kqRyP/AmS/DZguIgIcq/9mRQ4+XsnuUgEuIE90/195g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ncosxF1f7q7oPmTL/HvTenNBAQJ1AbMOFX2sgl5PSaeSWsEidqpBDyH4W6cdRfnkH
	 xcGNKdLtsbcMsw1e2+XI9dUiWu78SrMoX9IEiW8nJyLi7kD20qXrJO/HKJkd8p3/c2
	 vX4bo22LJ4YKxRJHJykuVgZyaCuupV0NMqXTRXASlIae/SDnTN/kySuNVKh7hsmcRP
	 q5OVoZv/CHB0ZNWQjT8lHI0JNbf/lB4u3oyQFzwxeXxTOJKaRju5TIvxabqmbZN2mZ
	 iuq/bVNnohv8uXZgTBkXOgS4v+nUtCroDoC/7jTGBczPDfgRoHiAU5ISNGH44mXJaA
	 4OWLANuAA4mmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B115E4E893;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:37 +0900
Subject: [PATCH 6/7] media: s5p-mfc: allow subscribing to control events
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
Message-Id: <20261130-s5p-mfc-seek-v1-6-6787e278c1d1@docomonet.jp>
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2777;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=RC+cS2cTY8rL1uY5/fx0QAFsFCV3EPdEC0gbRC8YdMo=;
 b=emxRjAhn66AD5YGmblecrKaptVOFn9C/0B0qdYYvmpN1utdv3B1JoX2tqdAeC+QB9pDJ7uxjv
 omFfq3LaH3HCD3xnUjSCFCfrlmyMVKLvuvFdnwZuiqghmbTjBBJphdf
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

The decoder has controls, but vidioc_subscribe_event() only accepts
V4L2_EVENT_EOS and V4L2_EVENT_SOURCE_CHANGE, so subscribing to control
events fails with -EINVAL. v4l2-compliance reports:

  fail: v4l2-test-controls.cpp(1128): subscribe event for control 'User Controls' failed
  test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: FAIL
  fail: v4l2-test-time32-64.cpp(141): doioctl(node, VIDIOC_SUBSCRIBE_EVENT, &sub)
  test TIME32/64: FAIL

Handle V4L2_EVENT_CTRL with v4l2_ctrl_subscribe_event(). The file
handle already points to the control handler of the context.

Control events are removed in v4l2_fh_exit(), which looks up the
controls in the handler, so free the control handler after
v4l2_fh_exit() in s5p_mfc_release(). Otherwise closing the device after
subscribing to a control event uses the freed handler:

  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xba8/0x1088
  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
   v4l2_ctrl_find [videodev] from v4l2_ctrl_del_event+0x1c/0x78 [videodev]
   ...
   v4l2_fh_exit [videodev] from s5p_mfc_release+0xfc/0x25c [s5p_mfc]

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg and
v4l2-compliance 1.32.0 on a 7.3.4 kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c     | 2 +-
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
index ea0fbf970340..0450c762e5ac 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -1018,11 +1018,11 @@ static int s5p_mfc_release(struct file *file)
 	}
 	if (dev)
 		dev->ctx[ctx->num] = NULL;
-	s5p_mfc_dec_ctrls_delete(ctx);
 	v4l2_fh_del(&ctx->fh, file);
 	/* vdev is gone if dev is null */
 	if (dev)
 		v4l2_fh_exit(&ctx->fh);
+	s5p_mfc_dec_ctrls_delete(ctx);
 	kfree(ctx);
 	mfc_debug_leave();
 	if (dev)
diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 99df8f5e36c8..6b52617254d9 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -939,6 +939,8 @@ static int vidioc_subscribe_event(struct v4l2_fh *fh,
 		return v4l2_event_subscribe(fh, sub, 2, NULL);
 	case V4L2_EVENT_SOURCE_CHANGE:
 		return v4l2_src_change_event_subscribe(fh, sub);
+	case V4L2_EVENT_CTRL:
+		return v4l2_ctrl_subscribe_event(fh, sub);
 	default:
 		return -EINVAL;
 	}

-- 
2.43.0


