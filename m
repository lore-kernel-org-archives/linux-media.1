Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798866396;
	b=Tu7j7R7S0MikJ91LzDk6RAivGlBQgCWDJX5FkSUt/24PVAo6mbNSJX7aUKJwfcRSw62/
	 aqjgXcGXyMo6ZPEX5xu8lsilJ7llC+f+ddCWUMvYsFNJgNHSoRBq75+lN2Tgr2hGdSdZd
	 7FOBwB1JNB9BQw+Gea/UBEJVRSWbGBy3KJlIzj+QyZJRF0vwFKivupFOe4XyDeJVOCD5g
	 zC2BvrjDhG1bQmkwgnal22fYXCb0d5F+6b3SO3tyTIqtWYJ6caQRqyn30Ow8TP1sehmY8
	 gXzwNvVU+Tk3Scr1FMmGDL/AqtQ3RvU5PEoOWDi9neOfqxBNjgybZKcB/mJP66yCtYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YRLclTNCXdiPayhYnQSKAgZeAUx0Cg/OqDuOW4NDdmE=;
	b=XVUo9E6wvQ3k7IB+huUggjstP0C+JS7pKmwtvJlYB6o4EOp2tD5FHv9j3Z7uOKGmkGbG
	 cvtGdlPXZig9WJEZKAUkeo/wNv/1Dfv9Dt6jJ5tjLwuuoVzZMB3LnMLUk88qbQqeMgEkW
	 kEJHrrXsSkssBefcowd87j9xGRVufPfsaH6cwR+1B3tUp24XujrB+UZOmitaZu94Cw5ZP
	 63CSsuBmx4k0MY4QqTVpp2ueAJPjChAi19kb/XGTD/TGtj5Kds9hfqasPvCn7o9eNplg2
	 c3c8K1FhQpSUqftjh+AjmfJ5618VTLJCcQX51FlNGZH8MKJ9Mi0uYNKwYn3lmBU2eFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCdaPb0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5029606A690;
	Sat,  2 Jan 2027 05:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCdaPb0h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798866396;
	b=Go2dOAYz67Dj9NFnsV4tJj01zdZva8KrtucJMKmAhdO9IFZebwpQObj++CjzLnKpc3iE
	 MUktHLwqlylpt2mOGY+HeFe7x4VukIFzaLWwu840ucQYQ/2CvvfU0CY94ckH9hoIlxPzp
	 PXgjCVhdDOcbh2OTPvVxZqnJJuxRkWu1IS2rQsfVpMar2uBK3YHyAf01TrKfKsS0ZVS9v
	 6VrNl2qojZDkOq6tr5ASaWWak5uHT9DsZz1QhskP2lS1HCOj/+Eru3dcm+nvdVAZ9HUkZ
	 nsvJUiI5SN9I1jPKlqn5IjwVZppW4K+sbg4kWmAz0y2AoLYw+smZP15nRwVdfYv4A4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798866396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YRLclTNCXdiPayhYnQSKAgZeAUx0Cg/OqDuOW4NDdmE=;
	b=nFndeLS+66J/WS/vQ9eoI3cv7TVHdZu5BkqUWuVsa/tg3GCz9PKtLuVkZjXo7XrsEBqk
	 UkmYgUXRoGNedSXxRm/AGHHkc5gR6gqq0zhIH5asUhO256SswIbpsinX2HqdN216sUnsO
	 lpMnmhZ4y4ydu9B4TEYVG4QQuyjWESj5ZafUaXPX5U7BccWkCVtqvNp9+3gF/hSwcLhLe
	 cJsGgswh0SxmfshVVMhDxLmHLgkFrAYy4GNnnEyxWtQ5QdBp2qAITv1j6PYjVBfFL7uT+
	 cnHDBMIqjBFSL+pI1PhOJk/ARfwwS92gXy+c1Ptylr7L/wejOhqDf8T+kBjv0XRIDHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14AC71F000D3;
	Sat,  2 Jan 2027 05:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798866396;
	bh=YRLclTNCXdiPayhYnQSKAgZeAUx0Cg/OqDuOW4NDdmE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RCdaPb0h238pgFZp/zfF4jRbJJ9oY+ZH9Iq7YSvi3VJPLLMv/vwv73liRPegq8xkC
	 oY7jWyifakNPvDRR12ykCD7fhozpr7w2LIEYmADE/1uW+Vvz9p/MxtllL1rKfYh+j0
	 uqlfdKgM2eRSMoGVWiphge3WR8hUlnFu0GAUB2j8tjB0g5+nGWoq5nZI5u1zThQh7b
	 3s3Y0xSJSA05lVxqNLb9owgDpbBPnWwarnfvLgBMl25n+FEpElTL4fLIGwyR9/29tR
	 IX1G+b6hx+WWV9qtQfNNoNzeJXI2p+7vHH7ilOzWDpjl/0lzVsA5iXLq3k+uTVF0r3
	 HKJTsoF+gSj+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 920DB59484;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 23:06:36 -0600
Subject: [PATCH v4 3/4] media: venus: keep registeredbufs and re-init
 encoder session on STREAMON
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
Message-Id: <20270101-venus-hfi3xx-v4-3-b5321827f598@gmail.com>
References: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798866394; l=4075;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=Gkj9y5DxlSIz9omfJ9sY7dKg6I+p4l90wmOI2mC7+fY=;
 b=e6MJsRnnx4znZA1klqXkxWbPfYTMJ1IbnyuB0RJIqLisi0+OT3k5Bf5kGhJPrBgPwxBH5B6hE
 zkIxOq2e+8CBbgl+HtlzrlxRTVogHfozN6jXsWrMZEK82MgOQwUTmRC
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

venus_helper_vb2_buf_init() adds capture buffers to inst->registeredbufs
only once when vb2 allocates them. Because venus_helper_unregister_bufs()
detaches each entry with list_del_init() and
venus_helper_vb2_stop_streaming() resets inst->registeredbufs, a
VIDIOC_STREAMON retry after hfi_session_load_res() failure or a
STREAMOFF/STREAMON restart without re-running REQBUFS registers zero
capture buffers in static buffer mode and submits unregistered buffers
to firmware.

In addition, venus_helper_vb2_stop_streaming() calls
hfi_session_deinit(), leaving inst->state in INST_UNINIT, while
venc_start_streaming() relies on venc_queue_setup() having initialized
the session. A subsequent STREAMON without REQBUFS fails in
venc_set_properties() with -EINVAL.

Leave entries on inst->registeredbufs in venus_helper_unregister_bufs(),
remove the list reset in venus_helper_vb2_stop_streaming(), call
venc_init_session() in venc_start_streaming() before
venus_pm_acquire_core() while runtime PM and inst->lock are held (a
no-op via -EALREADY when already initialized), and release the acquired
core on subsequent venc_start_streaming() errors.

Fixes: af2c3834c8ca ("[media] media: venus: adding core part and helper functions")
Fixes: bbd770aee018 ("media: venus: init registered list on streamoff")
Fixes: 5f2ca73dcca9 ("media: venus: venc: Init the session only once in queue_setup")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/helpers.c |  6 ++----
 drivers/media/platform/qcom/venus/venc.c    | 17 ++++++++++++-----
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 29eae5673d91..9245fdddda7a 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -556,17 +556,16 @@ static bool is_dynamic_bufmode(struct venus_inst *inst)
 
 int venus_helper_unregister_bufs(struct venus_inst *inst)
 {
-	struct venus_buffer *buf, *n;
 	struct hfi_buffer_desc bd;
+	struct venus_buffer *buf;
 	int ret = 0;
 
 	if (is_dynamic_bufmode(inst))
 		return 0;
 
-	list_for_each_entry_safe(buf, n, &inst->registeredbufs, reg_list) {
+	list_for_each_entry(buf, &inst->registeredbufs, reg_list) {
 		fill_buffer_desc(buf, &bd, true);
 		ret = hfi_session_unset_buffers(inst, &bd);
-		list_del_init(&buf->reg_list);
 	}
 
 	return ret;
@@ -1565,7 +1564,6 @@ void venus_helper_vb2_stop_streaming(struct vb2_queue *q)
 		venus_helper_free_dpb_bufs(inst);
 
 		venus_pm_load_scale(inst);
-		INIT_LIST_HEAD(&inst->registeredbufs);
 	}
 
 	venus_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 01e3e5ecee9d..2262559c1d64 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1271,30 +1271,34 @@ static int venc_start_streaming(struct vb2_queue *q, unsigned int count)
 	if (ret)
 		goto error;
 
+	ret = venc_init_session(inst);
+	if (ret)
+		goto put_power;
+
 	ret = venus_pm_acquire_core(inst);
 	if (ret)
 		goto put_power;
 
 	ret = venc_pm_put(inst, true);
 	if (ret)
-		goto error;
+		goto release_core;
 
 	ret = venc_set_properties(inst);
 	if (ret)
-		goto error;
+		goto release_core;
 
 	ret = venc_verify_conf(inst);
 	if (ret)
-		goto error;
+		goto release_core;
 
 	ret = venus_helper_set_num_bufs(inst, inst->num_input_bufs,
 					inst->num_output_bufs, 0);
 	if (ret)
-		goto error;
+		goto release_core;
 
 	ret = venus_helper_vb2_start_streaming(inst);
 	if (ret)
-		goto error;
+		goto release_core;
 
 	inst->enc_state = VENUS_ENC_STATE_ENCODING;
 
@@ -1316,6 +1320,9 @@ static int venc_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	return 0;
 
+release_core:
+	venus_pm_release_core(inst);
+	goto error;
 put_power:
 	venc_pm_put(inst, false);
 error:

-- 
2.53.0


