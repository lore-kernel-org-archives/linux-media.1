Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797043130;
	b=KFnUGBQRSVG8yc8Su2B/3wjwCBykvQe580TkMXMoCVJsifmHUxRviAvFLvN8zWmbLDJV
	 zSfgq7993vdHdR/TJc2eIImdmF+isvylmrzesmy6/Cbkw53znoshXGOd6SDxAUsTvq0PT
	 9Jdd+LiE/zVF8JD2CL0gaEIbt7oSk1grVD2TxK1wS/OOkunqHvqjL8E9GrNlJmw4wwNUN
	 Arc47Vqo2Lj+6e1q/nyRMi7OUPPOCPgQ9UQkP+2BHvP7z7FdKlihBgPcKxp27ONQRF/tQ
	 NlcspRlHkbaMIFMXnvoSdAEBCGMhC6RGMO4lbJ76H/7ri7nC8seq0H3+A8/d+yCWaCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043130;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=70VZ0/5DHJHNLvUQ+WTeiSA5ePdPWNVYDdSumdqIHjM=;
	b=JtMhEK3kwTa0QA34IqJ6RZXrm0gkW+MsqMzMdGdbrRwwt90ZC4FMSTaf9RQ9+j9oWqxs
	 sCDq79oHb+Ej8qtAorgcLqVh1HCORYVYaLrmaOV96Yn6cPO98T07L+FGUx3gXGTlqGyiy
	 jjePNBlBKEQ0c/U7Vpcy2DsdIpOSqdzgBKGX+PBL1Dv53D6YMm22VhF14nr0x0LhtyKNF
	 DZoFAd0WKRllxVmS643wNUh1IEktWSrEFeDmayabvmz3ei4E20U0zU+FwsgC6jqOuPi/1
	 CP+EOZ8xulScxW/4qvMQ6ZYLwh/iuy/WIg2HW0S5x08nkhDkdeCrDmBPvTpdHFAtptQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df5pnRoU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1A4606A31A;
	Sat, 12 Dec 2026 02:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df5pnRoU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797043129;
	b=DOBdosYPWGlsuzJxHR9G+brchr3Mt8qPiZT8SjVJ53st9Ie+kmCrBJGelxVfRM69Tf2V
	 ljW0/DiYhZ82DA+vjzh2Asjhoaaa5wn1le2ynYD9ItxzYFmaJJkvpOCiCkS7mGXyuN7kt
	 0rJHcikpPjfp78fTy2fUpN3s83yqhad00z2BL6tRY51c0eBIwIiHvU1KpNL9rj0mipfGT
	 nkZByeBqkTdYCXsSIL2CxB/9+Ai3Ate5ENRlBjBL6S78m82ChHL4pdeqC4tLpVyZmFMlK
	 v5IEmZ5opebxHOiTsSZD60lM5AaMckpFymsMhE8PIW8bozpezJd9sxjtMjrTI1omD+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797043129;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=70VZ0/5DHJHNLvUQ+WTeiSA5ePdPWNVYDdSumdqIHjM=;
	b=sh3LdfIerCpfn31r+5JEF6ONyqDEwnoV2YGnzRlpy3SWgQuC3oan+sQr8bU0s0zbFs8/
	 +Ip89PL//u9EOtl3HLa85WYVELfok399TrtrRSWkXuOlGLl9Qn4HDXj5/7zhr87qFKcMh
	 IpbCmz5VC4wtNU8LQyAvTwRF3q5qxSzKr9NZvPSvh88f5al4vmXn0X5JvjVvsCByARKa+
	 zMG7QZZmw/he4NfFZCCkqyBOUZh3Zi30dMT7mtGM5poauwm6Pfg+N1Oam3ZfdqUiLnrpI
	 zag3B7yCwQa7CRnNvZUrFlMctQaMJVtOtueLCOy7ftYMkNaOV6rgJQ8U+TBPBF9ZHOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 048871F00936;
	Sat, 12 Dec 2026 02:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043129;
	bh=70VZ0/5DHJHNLvUQ+WTeiSA5ePdPWNVYDdSumdqIHjM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Df5pnRoUpKOCMUmSxnSq3KL34pxBfkOG8EdKYBMhOBjc9nD5EnamDnQ8L6URAGvdp
	 xS1xqTqhQHl+aN+nv14enY/mLaqQkXVocF4m3k0Uh8wbdbeW3xdGImWKfhMTBx8dKJ
	 wyA+jzofwY0mZMkjyiR/HDRSpScUB+sO7j5jh192hTlO8NjvwrD+xL1BNRCJBwnWlk
	 K8TnZuEScFGUDV8LK4VOvyCrzjcKlKLQHQVKiSSg78F7EJdi+ClcZw6ZWrr/ufeGZS
	 p6P99CtmWm7MhZkgB0Ddejx3GxJx9nvDIHmSjkGp6pnJMf442UScDCBdhsgNEIfDXc
	 K15TWc1R5CXlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5755952BE7;
	Sat, 12 Dec 2026 02:38:48 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Sat, 12 Dec 2026 11:38:45 +0900
Subject: [PATCH] media: venus: vdec: clear the last buffer flag on START
 after a seek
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
Message-Id: <20261212-venus-start-after-seek-v1-1-c41166fb89a5@docomonet.jp>
X-B4-Tracking: v=1; b=H4sIALSzHGsC/yXMQQrCQAxG4auUrA04kanoVcTF2P7VKIySTEuh9
 O6Odvkt3lvIYQqnc7OQYVLXd64Iu4a6R8p3sPbVJHtpgwThCXl09pKscBoKjB14cYzhGPt4Okg
 rVOOPYdD5P75cN/t4e6Irvxut6xc+YVfMegAAAA==
X-Change-ID: 20261212-venus-start-after-seek-55175d593262
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 =?utf-8?q?Micha=C5=82_Krawczyk?= <mk@semihalf.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797043127; l=3782;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=btHspP6bSdPrrcufqOnS+RRzVprmaGWinxWX8FA+k8k=;
 b=KpMCD1l6sq2JOd2UcKD3y9FxmHKQiaWTEDhNjA+0C68rnzpqBNod//wQmk1YbJ+y8Z2H5m4sG
 b5FKP6rdBfaA9STyzd29fMS2fFxamMh/Aa1kaBrpJ/lk704lSNXF3cF
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

If you perform a full drain (receiving the "LAST" buffer) via a STOP
command, followed by a STREAMOFF/STREAMON cycle on the input (OUTPUT)
side, and then issue a START command, the CAPTURE queue's DQBUF operation
will continuously return -EPIPE, resulting in no video frames being
output.

When the "LAST" buffer is received, a last_buffer_dequeued flag is set.
While it is the responsibility of the START command to clear this flag,
the driver only accepts a START command when its state is STOPPED. Since
the STREAMOFF/STREAMON sequence on the OUTPUT side causes the state to
transition from STOPPED to SEEK and then to DECODING, the START command
is ignored, leaving the flag set.

Ensure that the flag is cleared by the START command, provided the system
is not currently in the middle of a drain (DRAIN state). The state
transition logic remains unchanged - it only occurs when the system is in
the STOPPED state.

Affected software is Kodi (which performs a full drain upon seeking,
restarts only the OUTPUT side, and then resumes via a START command).
This issue is not expected to occur with standalone FFmpeg or mpv, as
they do not perform a full drain; GStreamer should follow a different
path, as it stops both queues.

Tested on a Radxa Dragon Q6A (QCS6490) with Kodi on a 7.4-rc6 kernel
with David Heidelberg's following two commits (LibreELEC), playing H.264
and HEVC Main10 content, including seeking and playback to the end.
  commit 0cafce97b45d ("media: venus: vdec: signal EOS with a real buffer")
  commit 0fe422727266 ("media: venus: vdec: Start capture after a seek that streams CAPTURE first")

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Fixes: 50248ad9f190 ("media: venus: dec: Fix handling of the start cmd")
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
This fix addresses a different issue than the two patches from David
Heidelberg (0cafce97b45d and 0fe422727266) that were merged into
media/next.
While it involves the same function as 0cafce97b45d
(vdec_decoder_cmd()), it modifies a different part of it; as for
0fe422727266, it affects a completely different function.
This fix applies cleanly on top of the media/next branch that
already includes both of those patches.
---
 drivers/media/platform/qcom/venus/vdec.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 4b8bd5cda2db..b645e51de5a3 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -608,12 +608,20 @@ vdec_decoder_cmd(struct file *file, void *fh, struct v4l2_decoder_cmd *cmd)
 			inst->drain_active = true;
 		}
 	} else if (cmd->cmd == V4L2_DEC_CMD_START &&
-		   inst->codec_state == VENUS_DEC_STATE_STOPPED) {
+		   inst->codec_state != VENUS_DEC_STATE_DRAIN) {
+		/*
+		 * A completed drain leaves last_buffer_dequeued set on the
+		 * CAPTURE queue. If OUTPUT was streamed off and on in the
+		 * meantime (a seek), the state is no longer STOPPED, but the
+		 * flag still has to be cleared, or every later DQBUF on
+		 * CAPTURE fails with -EPIPE and no frame is ever returned.
+		 */
 		dst_vq = v4l2_m2m_get_vq(inst->fh.m2m_ctx,
 					 V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 		vb2_clear_last_buffer_dequeued(dst_vq);
 
-		inst->codec_state = VENUS_DEC_STATE_DECODING;
+		if (inst->codec_state == VENUS_DEC_STATE_STOPPED)
+			inst->codec_state = VENUS_DEC_STATE_DECODING;
 	}
 
 unlock:

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261212-venus-start-after-seek-55175d593262

Best regards,
--  
Shigeaki Asai <y-asai.0816@docomonet.jp>


