Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043808;
	b=Z4KscqNn2CAoelI6SsAXOBSZ5zdnFC45QVBksRAMyRi546eiAUZa3NpD/fzMLs3lZ0NC
	 enmQrj5W4wd2Ert6wl9JPIvMtscavhJ0BxK9cY5qUROkifQk8inq1T29KAkQHX9RZnel1
	 t2WKTOgG2uRZZUkTE9l3QwWeMPp0UoG0P5ntRRBCEqFQ/Vkq4bUFAbFwvQkNrXYJs35bL
	 aH/SUyh5R57/c0iHIIbaaLpuGnyZtbsqIicMdOW+rN/4GO8B6tEpJH25v+kSHQ15iWqIz
	 sZGGphES47y/NnEfT8iHFcR1Y2dKqmkvgB1yIS9P6jGOiTJRBCXJh2uTYFUGdB4H2cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043808;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yfLp5jtG8eJuN/jGPtCp6QbLF8t/r5Vbz6TnndtyXIU=;
	b=DiE7S2PY+20vzarv4wsif8Fwzwrw8IfHMwje8vgvNudRBkb3bOmghNICLwsL6qStr69F
	 9a3OsiiJOoPomWn6MGA/QKEM/eVVgDij7MAGaNFXteA1FcJsXAN1hTmj+CGvpcrSQEVQP
	 6LkD5nHbsNz3TJa5XjSaxmSqjgJoQMfbDMSXJkvSbIeszn1YOFielFkB9z9SGYhNWtX8T
	 njthiLbbN2KXNu0RtApV8rbwZctUeAC/moXdiVoSf8Qne5BGX91Wb1mwRokDFoaVEYw8p
	 Mevo//iUPNBL5bcXCPRu2j12NfHAnfiebVnDigM/aqXIJFCeagIWLwctLAysJ1V81xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayAnZ2aH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E73660A260A;
	Mon, 30 Nov 2026 13:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayAnZ2aH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043808;
	b=AXd3QZ5BjJlXnWbV2NEmgzyRo/reVSH6GQMaK9MVp5rAc6K/U3i95WiGvxakRXMQg2Ic
	 DgTS7MCd2LedRn7FoK+qbQzSS4N62uO8YEcvtG02reGshSqKFCJV8117C2YhP2/hqrKFj
	 MDlpWP1JJhpOfHcmOus3v5EFF/ZgZbJpedVBjaNYFIPNdpkkc2LeXu++MfTCEBJ58ARJx
	 iQ1fsSnd7rb5IK9o9nBn3qnHJ+TujK1bZRAzjd30X4JLJN1FaK9yxxte/ghKS/qyROsX9
	 Ky+FCfR+fIbL2Ga2cRK6YUbcscbqugfvYgzU8MXxkZry5SfHOM5y5/qTC1s8Pf20teA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043808;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yfLp5jtG8eJuN/jGPtCp6QbLF8t/r5Vbz6TnndtyXIU=;
	b=zUDbgW2Z7LRED7evqcCixRk1BwlN233MJCPXWkIzQ78P6nJ+VzS+5wFIQdJJEbcm/e6u
	 YxoTsM3Zdv+/0SHLBf6mEdzUYRW9wefdwWUnSJCXqKksnyj1ptpgNWJUgzaktyiu5deiM
	 eJRAzW+TH72+mrJNq256h/1J58nqPHsF7DdrrNoqWnkxtHn763kyxciEh+M5NsuHHmEw/
	 xGcVWquPlLqftdO7zHayqUGofks6g3Gj5T0/1mNwwvwU8KznC4aBZMNJe1NQM6qgXubXu
	 jd0PEHNhSC6AaPm+GPWpfMb2THU+r7u1IOnTw69b+8LYBVhEdQZEIaigTo1+fsFZPtw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 460941F00919;
	Mon, 30 Nov 2026 13:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043808;
	bh=yfLp5jtG8eJuN/jGPtCp6QbLF8t/r5Vbz6TnndtyXIU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ayAnZ2aHCW6o9/0c0XSf9hibIinebBntJza5S+Ilgm7ck7P/F6O+FdLkUzssRSMuY
	 r/SXVhWNlwqrDD/ZzKJ/7555tyUPhmFS/4TEC32Px8pZ5SYqP5xOIHW39N/tBD189J
	 Zy6UuHJe2Nl4uj8gPDeuJ2h1XmOkMarbcwT6aJIiDzuhF6lhEJh0gFG2d64uSltVLe
	 +Vb1+0LdnssLJZ4D3whkzprpSQzZr99v+PPj/d9WqvtvKNWAfO+9DmzRgTYwO9UZ7D
	 tXtWVEjvVNiAaG47sFuSVHP2cT83QhxsdCtaEBqcdofzPrA9QB419gy5IDI02RQsQE
	 k4Zf4JAiyLcUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EB3A4E88F;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:36 +0900
Subject: [PATCH 5/7] media: s5p-mfc: support VIDIOC_TRY_DECODER_CMD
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
Message-Id: <20261130-s5p-mfc-seek-v1-5-6787e278c1d1@docomonet.jp>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2256;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=CyodjPxFG3bPsJgwbSP9HlEjayq1l1ZxQsvja3z2Qz8=;
 b=vmvqdX8OhmnnecTagE10WINV1EuYUOBOMkfAtcqjkQA1gMDrIIOrJaWrJhgeNp8wltKPgmaXZ
 RpwkRsYuhyAAw6zN8fbpx0RGtWgQ4oZzct6HhWQB7t5aEbWk4k7ih1Q
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

The stateful decoder interface lets clients check a decoder command
with VIDIOC_TRY_DECODER_CMD, but the driver only implements
VIDIOC_DECODER_CMD, so v4l2-compliance reports:

  fail: v4l2-test-codecs.cpp(119): ret == ENOTTY
  test VIDIOC_(TRY_)DECODER_CMD: FAIL

Add a try_decoder_cmd handler that accepts V4L2_DEC_CMD_STOP and
V4L2_DEC_CMD_START and clears the fields the driver does not support,
like v4l2_m2m_ioctl_try_decoder_cmd() does for mem2mem drivers. The
driver does not use the mem2mem framework, so that helper cannot be
used directly.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg and
v4l2-compliance 1.32.0 on a 7.3.4 kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 281bb733ffa8..99df8f5e36c8 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -853,6 +853,24 @@ static int vidioc_g_selection(struct file *file, void *priv,
 	return 0;
 }
 
+static int vidioc_try_decoder_cmd(struct file *file, void *priv,
+				  struct v4l2_decoder_cmd *cmd)
+{
+	switch (cmd->cmd) {
+	case V4L2_DEC_CMD_STOP:
+		cmd->stop.pts = 0;
+		break;
+	case V4L2_DEC_CMD_START:
+		cmd->start.speed = 0;
+		cmd->start.format = V4L2_DEC_START_FMT_NONE;
+		break;
+	default:
+		return -EINVAL;
+	}
+	cmd->flags = 0;
+	return 0;
+}
+
 static int vidioc_decoder_cmd(struct file *file, void *priv,
 			      struct v4l2_decoder_cmd *cmd)
 {
@@ -946,6 +964,7 @@ static const struct v4l2_ioctl_ops s5p_mfc_dec_ioctl_ops = {
 	.vidioc_streamon = vidioc_streamon,
 	.vidioc_streamoff = vidioc_streamoff,
 	.vidioc_g_selection = vidioc_g_selection,
+	.vidioc_try_decoder_cmd = vidioc_try_decoder_cmd,
 	.vidioc_decoder_cmd = vidioc_decoder_cmd,
 	.vidioc_subscribe_event = vidioc_subscribe_event,
 	.vidioc_unsubscribe_event = v4l2_event_unsubscribe,

-- 
2.43.0


