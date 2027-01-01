Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831551;
	b=BTe/66CI7XE9e9osFFh+rHUYG6iXK2kqwuSkMWhzbrRhHayjV9JZRHnhG4GXGVXB6geB
	 IkyCfXydKIto+thgxKM8SXwR885kSGwQB2sPXyhuFWISSX2Or+dt2vPVdU+YMD5Z9B1rl
	 0yqjtQoN1pkd/iTXjyS6QjJhnvR+Wok1NHMXfdBvuIsbsfdxEZo0h2TznGznRZq7lDC5q
	 aaVOg+NtBPtYBDrPrR+/SvUuJJBO8krKuiUHFpMQETGqBVD1OhB81xUJQoBEgvDwJP5gy
	 sLOLhC2MzyU8EfQOm1Ve8HkNKm0bSsBxToicHR9WEOWKfb9vzJhoW5DZ/WN845PnAvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831551;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RxjEDCxOdDBk9rJIe8lQ/lHLN11IiEXLAHcGJGaD764=;
	b=GkhoNGJDgEGztPZ4Ryhp/jomZ9XdPBaMgZ7y6NGuaZh8j+Oz218OnjOCG5j+6d7Nh2rA
	 zIiq9IcsP0Ykr/6+/dquxLpH0rOlPC5eSyFirPYbSHVMkv0gg7jX4RbSq9CzJU3Khrf+1
	 B+8JSvExQt7IU5lkXnl6NUUFVOqBzNIa1rXn0Q5qhCt8WXoeGGb04BjI/vekMbFevjPvB
	 71ZiiynxVma0GK4l9XfN7LDf8B7OEWvwc4wN4Aw9DE2sSmwd6X6JvC4MqT8ZWCjK65FC3
	 Gx/jzFeWYxnWhCYRIba+cMLFIx28BSB33WJN75vN1Rg2FkqQ1N88IIwIT24jes9elIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWasAdkm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF1B606A6A4;
	Fri,  1 Jan 2027 19:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWasAdkm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831550;
	b=SfSLSYlRIL65DEBhb5V+Ns/aDkhTTjkxWW+n++nlmMwmBP63dKOn15mwFOXtXjL9bZH/
	 VO+S4isNBsf5Olwro81qmcJl1Z3EmD0t33q5tAu+IUoin+hk2tJ2XmrzJsM9YQ7E+Lyv7
	 cWLcPi3TN0S7RNMd5tY7k2vKkICuI5B5LHt25RLbxhpu5+UP9TipqAESslL8YQ2IsBY7g
	 5FnoQyJ0tOZGQmjxPr5gC28dEZ8QWiYjf4KQ0ICD098fosSUsdLktXsNkMU5CwCXy1Jw0
	 sZRUuJlNk5iaTSkLxVn2bHkXevqSSPX75AJVbPORlcCrTUi+qvf0qBLS+uSAds+FMyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RxjEDCxOdDBk9rJIe8lQ/lHLN11IiEXLAHcGJGaD764=;
	b=DuIgEveCBFWWZOxZ4MQfAt9IToqdWxgtdMX1P6mBo6erFHe0cbCz0mz58rECn8diFma3
	 FNJVtLgzcNWv76RUGjavIr39uikgMmAamGkcd9a4kbrFDryTJqt98c+7czK9ZG72aXNcw
	 sFN7J73T+jlmapzCSuePb6o2gyr2+vf8rBrwVI2vBnFWcqsN4kvF9gT8zuFr7s+fLag/i
	 Tn0ngc0qfkgpjq0Je6VSBf5RbskqUYVxVgzRTACgfafle8cCb8HhsHhcrpIMYfsYrhgit
	 oDnDxYh+SscxRE/T01ZBHPWZc1ppmnKtcyZJNy1LD+SCG7wtAxM6O3+EMdL3qK62Naw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B94B1F000D8;
	Fri,  1 Jan 2027 19:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831550;
	bh=RxjEDCxOdDBk9rJIe8lQ/lHLN11IiEXLAHcGJGaD764=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kWasAdkmt2LxVDb8OcySiN3U46pcEg+ksaOcGgWK5EPWItHwiA9DDOFIUdUctnbo5
	 fFISIBsMcYdwV+oTs7zQ55/1+h8C9PQCXiFFPpDNuS5iy69EiqQD6D5hMP9hlDhsmi
	 u6Dhl//h19H+FU2ThLPgwedw2B0GolSJgYGAp1JQ0X5kXNXkK9DzknNTqJTYbEfm1d
	 kALjtxOyk05qCwyLDWu1Qkgxfe0tmJMql9hDs0uRPMsDQSwXeR7panpUDic85UnOsO
	 9GK9EvJVrEkb/HcR1nr3FQQ9iQ1AjClWsxR7mmT1PQPFdnofeoTlRmMOTES5gtUgf0
	 NrgPf+BfjVPsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB622551AA;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:25:50 -0600
Subject: [PATCH 3/3] media: venus: handle untagged EOS FBD and queue
 V4L2_EVENT_EOS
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
Message-Id: <20270101-venus-hfi3xx-v1-3-9d1590128219@gmail.com>
References: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831547; l=4387;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=afsFlgU4tKBvRzv0W01sy3A3skQdt6BAo3l2AffQScQ=;
 b=jQkOFWzBmPxurO0qiiud9InnVvAQc7zWPZ0ol3S/mswf1cV8UHVRNVG5B++EFrNPYL/0wKTak
 SyZhcTCEphCBJd22x+CbYMjZpSb+drMURK2zDs2oTgH4qXwBGLnGrlF
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

When draining on HFI 3xx, firmware can return an EOS FBD packet with
packet_buffer = 0 and output_tag = -1. venus_helper_find_buf() returns
NULL for this packet, leaving the drain hanging and never signaling
V4L2_EVENT_EOS to userspace.

Handle untagged V4L2_BUF_FLAG_LAST FBD packets in vdec_buf_done() and
venc_buf_done() by popping an available CAPTURE buffer (or setting
next_buf_last in vdec) and queueing V4L2_EVENT_EOS. Also ensure queued
CAPTURE buffers in VENUS_ENC_STATE_STOPPED carry V4L2_BUF_FLAG_LAST and
deliver next_buf_last in VENUS_DEC_STATE_STOPPED.

Tested on Motorola Moto X4 (sdm630-motorola-payton, Venus 4.4 /
VIDEO.VE.4.4-00060).

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 18 +++++++++++++++++-
 drivers/media/platform/qcom/venus/venc.c | 25 +++++++++++++++++++++----
 2 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 6a43ea191da1..3be99c1d15ff 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -1382,7 +1382,8 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	mutex_lock(&inst->lock);
 
 	if (inst->next_buf_last && V4L2_TYPE_IS_CAPTURE(vb->vb2_queue->type) &&
-	    inst->codec_state == VENUS_DEC_STATE_DRC) {
+	    (inst->codec_state == VENUS_DEC_STATE_DRC ||
+	     inst->codec_state == VENUS_DEC_STATE_STOPPED)) {
 		vbuf->flags |= V4L2_BUF_FLAG_LAST;
 		vbuf->sequence = inst->sequence_cap++;
 		vbuf->field = V4L2_FIELD_NONE;
@@ -1425,6 +1426,21 @@ static void vdec_buf_done(struct venus_inst *inst, unsigned int buf_type,
 		type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 
 	vbuf = venus_helper_find_buf(inst, type, tag);
+	if (!vbuf && type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
+	    (flags & V4L2_BUF_FLAG_LAST)) {
+		vbuf = v4l2_m2m_dst_buf_remove(inst->m2m_ctx);
+		if (!vbuf) {
+			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
+
+			inst->next_buf_last = true;
+			if (inst->codec_state == VENUS_DEC_STATE_DRAIN) {
+				inst->drain_active = false;
+				inst->codec_state = VENUS_DEC_STATE_STOPPED;
+			}
+			v4l2_event_queue_fh(&inst->fh, &ev);
+			return;
+		}
+	}
 	if (!vbuf) {
 		venus_helper_change_dpb_owner(inst, vbuf, type, buf_type, tag);
 		return;
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 0ee76204d57e..67ada787b0ee 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1345,7 +1345,9 @@ static void venc_vb2_buf_queue(struct vb2_buffer *vb)
 
 	mutex_lock(&inst->lock);
 
-	if (inst->enc_state == VENUS_ENC_STATE_STOPPED) {
+	if (inst->enc_state == VENUS_ENC_STATE_STOPPED &&
+	    V4L2_TYPE_IS_CAPTURE(vb->vb2_queue->type)) {
+		vbuf->flags |= V4L2_BUF_FLAG_LAST;
 		vbuf->sequence = inst->sequence_cap++;
 		vbuf->field = V4L2_FIELD_NONE;
 		vb2_set_plane_payload(vb, 0, 0);
@@ -1384,6 +1386,18 @@ static void venc_buf_done(struct venus_inst *inst, unsigned int buf_type,
 		type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 
 	vbuf = venus_helper_find_buf(inst, type, tag);
+	if (!vbuf && type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
+	    (flags & V4L2_BUF_FLAG_LAST)) {
+		vbuf = v4l2_m2m_dst_buf_remove(inst->m2m_ctx);
+		if (!vbuf) {
+			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
+
+			if (inst->enc_state == VENUS_ENC_STATE_DRAIN)
+				inst->enc_state = VENUS_ENC_STATE_STOPPED;
+			v4l2_event_queue_fh(&inst->fh, &ev);
+			return;
+		}
+	}
 	if (!vbuf)
 		return;
 
@@ -1395,9 +1409,12 @@ static void venc_buf_done(struct venus_inst *inst, unsigned int buf_type,
 		vb->planes[0].data_offset = data_offset;
 		vb->timestamp = timestamp_us * NSEC_PER_USEC;
 		vbuf->sequence = inst->sequence_cap++;
-		if ((vbuf->flags & V4L2_BUF_FLAG_LAST) &&
-		    inst->enc_state == VENUS_ENC_STATE_DRAIN) {
-			inst->enc_state = VENUS_ENC_STATE_STOPPED;
+		if (vbuf->flags & V4L2_BUF_FLAG_LAST) {
+			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
+
+			if (inst->enc_state == VENUS_ENC_STATE_DRAIN)
+				inst->enc_state = VENUS_ENC_STATE_STOPPED;
+			v4l2_event_queue_fh(&inst->fh, &ev);
 		}
 	} else {
 		vbuf->sequence = inst->sequence_out++;

-- 
2.53.0


