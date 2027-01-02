Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864035;
	b=mBWtefK97QHkN14OakhjYfLWUimE1+nNhMr5zACRtnJweYuDbbXfqA7ZpKvcetQ/N4zE
	 GFvTJza20jg9R7BdOjKIGOG2AV/V14xdNZdFjtLr0q6K5ZBYBp9yE6CQ/lUSKCPGV9OAL
	 eJOu1Vni19kuh/G3DIQLtVrWtiX+Du2CNv6USNshok0piafMHxNOmiUjPLqWZa39BYwq2
	 FTV2AKP67dNn3sKLouUeLV3WNWUyIBSvWlhOmux88ZxZ2r06+z2UHqfzE9xSpT4j4B3me
	 U19iGp9HyuARuPfHAxzk79N1cJdrY7GPW/IFXqNXSWcPoGZWqrhuqhP+KVOunBx4Tqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864035;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M9ziYSNqjSJKK1AHJBNLNcRYsYUCPaYOa9sY/SasImo=;
	b=4RzBsaUnp0psTbWQkMhBEWAVL8jttdhkH8seIRxG3y8n4q6dVu3ORpm//FMzDyHV/NHw
	 D19n3/Wg8VWrNXksFHwihg14NSbI+bTf32ll7fy5inv06t6G32yc/blR+SFxUvAOpqb/i
	 KZME94Dnk63oCP0PqvgkKbNvJwfINTQLGJtPNOpzFl3cP/IQ/iPRIZZQtySekIyag78sX
	 apedODuNIzUF+GFlqHy7zWtxEEtDLimCKeXsphxwOElkLSwrWc9lN7EaZYuq79+6aU1Yn
	 rVaqB8Q0WuGu78lQtVba0bncG2sRQNxkIMP3xRwYUrfBkG1CuPbb0NppbwkW2HcN9eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M80lkkGH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F8F606A690;
	Sat,  2 Jan 2027 04:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M80lkkGH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864035;
	b=nmg0slMdwsw22i/P3+hZVyQ5MF7aIeGmS7eoxOBLv2Wz5bg6MEjyrozjk9LWEIGxl8ZL
	 BNsGCPKRSWxbrT/p4nyNfTPjlO+Hz+BA5PGogIAWY1jw+G2zueoTKposjmyg3E0JEcMOg
	 nua4u12pGCKKmLJTEpu9Bd+z8lsXF8Z9/yprwaUmIxP62QPOiqzBs3nRx2/EYiRK5YH3g
	 slt4Xx3/xBDzfkl4aXAV8nzNu4tne9ZSp4pgfEH7RIh30mtzHoOa2zs/U3hNXv6U9XUwC
	 eF3PRbOeHXMuIhQjQ6VrheV8ol1evWNNYbo67GgoDksO7jLGt8vqD4VnwehCCquv6aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864035;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M9ziYSNqjSJKK1AHJBNLNcRYsYUCPaYOa9sY/SasImo=;
	b=YWXkrERJFk1/JTd90W7+AO6xbXES/DHVczql6AIjmpwFc7flCr0lVazCMWc14X+Qpbda
	 dFymrLpFGK/x2wy7cqu/hOeFmTvy+03BZExshJKdRd4OCrQCpu314/O19Se1K3WUxWHXs
	 ZtHH5BbndKWq0VHR96Y73umV7tz/bdMHZqOK0x0dzzcCSuABRn8t2MwPZKB9ZMLpXkqXf
	 /pHSGpjWb6S+Hy3q03QFl+ozx+L57u5ltqydZVr1dLnAipXBLvZTPwlzCeBXgkbo+FTGw
	 pdEtf2l5XgdRiTyjaf4lRVTO+Z1bTIvt3kWNCAJwYIefU45ys1s3M+8vmY6lOUBzmJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB10C1F000D2;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864035;
	bh=M9ziYSNqjSJKK1AHJBNLNcRYsYUCPaYOa9sY/SasImo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M80lkkGHXT26u6XsYHUSUZuOYoltyAt4TKbSUDlhx/R5Ar0/PmA6czA6sIS9lTSBt
	 pkCG41jyOw0ceofkTDneMKRo9bCS097avn5ogAJHg8Jcaj1A1c5SxKo6pMY323E0gS
	 8xc8H/24fu/3arDi1cMpUNQyAbm4a0KRMLCaj8ii4Ap4XQ0+rvZedP7MDrG8NUTvj1
	 73TK7LdqJp5d8oP5WNQUgTmO8PxutSwdf1y4m/PAzqbGCl9ClXsimxgpnGD/fvBGiI
	 9NQ8Dpy3HP5YMTFNRg0001/xHKz+2FpHO4V4be42TvprKbmzdjwG5UbvkR3DuSYZM4
	 gzhOWSFxbsl/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F3A159439;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:27:15 -0600
Subject: [PATCH v3 3/4] media: venus: keep registeredbufs and re-init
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
Message-Id: <20270101-venus-hfi3xx-v3-3-723af9df0770@gmail.com>
References: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864032; l=3076;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=6fhtgU1AmaZdkjuzIGD1hwKcCBfLi3kUvTauYmTI4PQ=;
 b=gbM7n2nRfMyMX2eNmWyWEGNhYndN2ltw4JGn9VDWSLJhmnvEFE0841YP6Bq+923mgGTO1mSgM
 UFbeFTebkQ9BppgegXm4ky5TyDUa+A0ZXI1kAx8IOa+a+lmn27vjaq7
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
remove the list reset in venus_helper_vb2_stop_streaming(), and call
venc_init_session() in venc_start_streaming() while runtime PM and
inst->lock are held (a no-op via -EALREADY when already initialized).

Fixes: af2c3834c8ca ("[media] media: venus: adding core part and helper functions")
Fixes: 5f2ca73dcca9 ("media: venus: venc: Init the session only once in queue_setup")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/helpers.c | 6 ++----
 drivers/media/platform/qcom/venus/venc.c    | 4 ++++
 2 files changed, 6 insertions(+), 4 deletions(-)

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
index 01e3e5ecee9d..a80a89c86ba8 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1275,6 +1275,10 @@ static int venc_start_streaming(struct vb2_queue *q, unsigned int count)
 	if (ret)
 		goto put_power;
 
+	ret = venc_init_session(inst);
+	if (ret)
+		goto put_power;
+
 	ret = venc_pm_put(inst, true);
 	if (ret)
 		goto error;

-- 
2.53.0


