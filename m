Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796583334;
	b=0ZsLnifgaqvrHPQxD+CxHVLDNXGXfGBdvONO02I+iDKj2n/pzT9IAHGsQzpNrIOmXQyN
	 U1lHpA5wuk8lf1J6vIaw5DN8kOZPg0dbDKxkFLcJBUCN/ZuLM6TkxGEgqgPmJIiJMW5iI
	 yJcMp6B2pivIPzAun/DlrNHINnS16jdhpwYx7Ti48FG4Qa671IEd5mcmr/njWQWul6hGY
	 xf61G1g+KS3xJ+bzJ30OgAdsI1nx9+1TerSUnCizNewQuNLXyeXpss8il8vaVRHiGSalj
	 dzEo08+TRZde6e4cUq18NG9dR6bYlfRvYL1b21bg4ufF+6RAfBfY9gDRB6OmIwNs9Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583334;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RiTDKikg5GwlCwYGSipiF6cpkQwDgQql2q8CUgN//iM=;
	b=IfMFg13/86rrbjgUc4iem8kfHZgrP0RKl1JknOQf6atgtlVFDkOEsayN/tHluuWdlQMn
	 +MVtd3u5YNYysTn6jIGdsrtgd2VjREO1eKLh0SzDZHFwTpomcE4YWzVS3rWLTxzy/PZse
	 ttWl12XDu4hd8Ui8vOBEKpxtVSfs+msPu269pu/NU39BFnBKXt/2Ta0I0YndFklopFRac
	 M4zDEWCP+19Q1Ng7ywLtxvTf0sm0v1nzjK0JTv2gt09ToTEOgiDqJGalNYxzlwixFXquY
	 8JV44QrdBgdR5uWCgpAcB4LFCN5JEPGf2tLj4TiR4oguIPIhYGW4X9PO+KDLey4rtzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWPXbrru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56160606A330;
	Sun,  6 Dec 2026 18:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWPXbrru
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796583334;
	b=0T6NMDl7vmdMoF7kPELwhaQAzKQa6XgVuy685ZJvTTLWi1D7Wyt5U3BiVP1xgokTOSLw
	 eNTQITpCh8SqRUjBvKDwUgYNVzhRCJHUfIrPoIWjwx43YTsrS7cst5W6IITCoi7Pmb+FM
	 7VpqWJD2ntMLRqAFIiHHC5URIeNS6dQ9egzFdSJRnvaUAB3BZu7I4/yriJLfSF8F5Lf8c
	 f2zwBWGmOAc5iDIPxtWtpuAMCRJrnWWB1/dDMQ8bZ0hPwbSxijKN6fDz3f4mhcZSgYJ+K
	 HAugqtPyH/4Mc3a6xNi7ZoeJOxv1qazPb2H0WgxdjIotjs+XfSDeWFDU3Z1FoXUEShg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583334;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RiTDKikg5GwlCwYGSipiF6cpkQwDgQql2q8CUgN//iM=;
	b=MxfofYUuuCmdvFnIkWYcW0NDb9W+pWuviTDxpkuel/Aatru4lh3zM2osB8h8GhTRhEvZ
	 6Xcqjh+UvZX8UbCcJ58jioEAi0aBEjQETbEV+xsm9fiwyUMBo9DS2NeL3R0C/y0eYxaqn
	 iLz6SvxRJh+3E6ek1fllQ2GoTjDZYcueTa52EM+XeMFZSMNR6qh8YVowjpTtcgnWr6zLy
	 pFxbfzdnFCRda4TWhil1j0DZn8lQpldljaEtHAuZFZ0ge7yb9F5EVu3Nw+/PJru/5RvlY
	 PRi1Ig63q2+FFo7ZCe1/IsBRM0+Q2uwWaKVG9MGphH2i67T7W4VmEV2nQuuMBd9llFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 863BB1F00A07;
	Sun,  6 Dec 2026 18:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583334;
	bh=RiTDKikg5GwlCwYGSipiF6cpkQwDgQql2q8CUgN//iM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lWPXbrruMI5RcSb5OzyuU+WHcnKGEc443K0blSavRXcmb6e4H9PC3jB8oQRwxhc3M
	 /wThqrP4hvSo6wrtUeUnHCnVvHe4ayqzL+uiNFmoPOiV1V3l3GIlDHA2wwsWt5qgmm
	 fBzd7o6VlHXROqplN/t0QqJVa916MTA0mCDprhcX/eic43+kQNdXuIZfvy64oe+thX
	 cZ1V30zogtxmvu7w8+1tM2h+vFDq6hFKWSy0kE0FBfdLAGyjDfhUfTGxdIGcMZpjQ0
	 Dl/aWQhCkQJiBYfxjLAsDvGoOdMw3DXHeojKCRvK8RK0AhZPa7rbriMV7gowx7jgKS
	 c3XkklXt5aHBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1392C5086D;
	Sun,  6 Dec 2026 18:55:33 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 19:55:28 +0100
Subject: [PATCH 2/2] media: qcom: iris: Do not queue V4L2_EVENT_EOS during
 DRC drain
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
Message-Id: <20261206-iris-drc-fixes-v1-2-3d273c4549a6@gmail.com>
References: <20261206-iris-drc-fixes-v1-0-3d273c4549a6@gmail.com>
In-Reply-To: <20261206-iris-drc-fixes-v1-0-3d273c4549a6@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796583332; l=2181;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=8LVRgK3Wdg17GBCtg5wCWZZHC+lbxFMd+X6o1ED2DqE=;
 b=eafxEIisHyKtpx7CjiJQgwljVpyPDl3ZRZ7INHblNhkQjuurTTlmoQHn7j6YY/DqA9cLF5KNX
 e6q2MXxey32Db+WkLjbICLE4Zv2FPeGx/e1eJA/YoM0j69FbTWWaMWE
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Per the V4L2 stateful decoder specification, userspace distinguishes a
Dynamic Resolution Change from an End of Stream after dequeuing a buffer
with V4L2_BUF_FLAG_LAST by checking whether V4L2_EVENT_SOURCE_CHANGE or
V4L2_EVENT_EOS is pending. Queuing V4L2_EVENT_EOS while
IRIS_INST_SUB_DRC_LAST is set causes clients to treat a mid-stream
resolution change as EOF.

Skip queuing V4L2_EVENT_EOS when IRIS_INST_SUB_DRC_LAST is set in
iris_vb2_buffer_done() and iris_vb2_buf_queue().

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 3 ++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1..924a72430 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -916,7 +916,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
-			v4l2_event_queue_fh(&inst->fh, &ev);
+			if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST))
+				v4l2_event_queue_fh(&inst->fh, &ev);
 			v4l2_m2m_mark_stopped(m2m_ctx);
 		}
 		inst->last_buffer_dequeued = true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c2..fff84a03a 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -325,7 +325,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
-				v4l2_event_queue_fh(&inst->fh, &eos);
+				if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST))
+					v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}
 			inst->last_buffer_dequeued = true;

-- 
2.56.1


