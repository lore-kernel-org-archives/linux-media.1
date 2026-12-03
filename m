Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293360;
	b=DQ6jMNfOM2UpHScqgWXfYLnPF8cGKoG3EJmFl4nucbH4Yc8X5NeioUHlSLBz4/XSQfyk
	 Zdf8qkQbMxI8qeh3hCyEUuus0rGaU/IDKgNE3XvXKKydRWb1iROWxCqs4IGavUqRJfsbW
	 YrFh8sQpt571ocSwDFhC9EI827FAuxkHJiIGwRsHhln8LkX6ajydFEwzaxjtJ6dYKa+AF
	 D5cUIKfi1RmQvsIz7XdVv0BrGorY0Ke4ldD4bCTeo2GBCKCGhm1tItXCmz4egzG3qfTv7
	 cFmcroyF/d35EqZ4AHP6dGqEnuJUYrDU84uVWUl4RWNJNKaE4II3bIENlZhkYRYtq6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
	b=BZO+onG9F27En8uYigjG4OL15BfhX9blF0hw8KUR6AWAPSjIaTlA0N3NJmHnmORfKB2i
	 hRCZqYSbKqHgWFJpHCFkdGAmqmPGTzp1kXdJsB6+I9kFPGxIPJ0yVLLIX3y3BZ6h2kKgZ
	 HYCu0YqFc4Z0LE8kJcY/d1+LUidWZ2VmIK1J/a+6oVuLLGGrtIdEPnRcQVffKShUVZ58c
	 vTT5mUVam+coR9AhtvhR0XFTal+qMpsFPAARgDu36defcs6q3pVIGHK9ti0SU4tadQ1MN
	 t11ymjsqV57/y9f1KJVImz6clt8+nqGwYq+Fd4aVv9vhNU33t1AZYGi2Sk0faQFt37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORoJGvEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn4Mxvy1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5330606A334
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5330606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORoJGvEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn4Mxvy1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGZWp3323983
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 10:22:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=; b=ORoJGvEnzu4qqO8c
	kLzVYQO2quW8MqY28py7o54UurTlUhN3n3VnU5IceCUhRC/X6jFM41S5MYUlfI1I
	oqdPiEb4ur6oHubn5corsRFzGqFHfxxUh8VD5h+Xo/lL5fJf9JzkSXTGwrbT5afc
	9tClJDSpUTXkiToeF3/ZPoom2Jh4chf5+LbcKgFKKsMT08CVl3uV7i+hfI9uBStP
	T9Cp/B8Ba0k2Y0c4aYJT2zn2PY10QMa29+xgEuXHfkuCRlLG2iaBSQ8o6bWFh3cn
	KeGjhGNSEZGDe7eW6Yxn72dZMkFEZC6m/UGaTY31GtHvW7kcLOTolfdkpJr5adok
	0I8w0A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79b38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 10:22:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so109719325ad.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293358; x=1796898158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
        b=dn4Mxvy1eKlaTGAAt0s+Liw27AmFKc6RLQQEcgHmZbwaW87egf0Ll6Uu3iMw+sXrNb
         bd3qdBxGZ3Ea/40Dzw7kXsHh61iT38BaAsas2b260ilsXmKz5HzdbGPU3NMMs+32oTl+
         nUhrOO1N0bBbMnxn5eNJB0Orw5L1onW5UGgfmh+pMxltwcB7hczb0CXlpwkPQURGUq31
         cIoPS+eKXyHRp1hCIOml7l5aqX8R9EwQ0BK9La9dWuV34IUtwCIzG2Tt7okSKOqsTQlX
         q+HW/whMXSxoaH95bVD2mjeCrLUWzmwG/QvfkgriMHvqK/vqdtW7eRPfjsAK0g3fIeS7
         JCrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293358; x=1796898158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ODPN6eQ9fNC83i+8QFTJfsyStulFsvWdZa2It0rrKZk=;
        b=teJ+8ZNa+bpGeNF0q83b0jWjMrLcMQiJItOajcLALOl6YWgznu61kJTUmC4D5o1OwI
         7+aqJqkf8dblLoajFElB4Pj3g+svaweGBKTnAjcENKnIKUJ3MdLsfZMAjqd692ckxQyy
         nk7Zvs5QewjophVFYEHbUDR3Wl6BWLsmamWqseq3miphCnP6co1wbVkXMtWa3qxjwTfv
         ivJpmY+x8DyjCDQovpSDnVlcGRrEErLgf9RfwewUAlxDM6ccV+MjLlzMKaS6Xtt7+UbI
         FpeVtJH8dTmHgyTL0aM4jayDo1U6c7ulCWONiQ8+xSvPMeVlKn83DMk+XBKz1m9jnp6I
         Aq3Q==
X-Gm-Message-State: APuU4Z95E4VE2GOMWhGfWl9vEy94Y13cp5UQnamwlkDR3dN0xznA3dDY
	drvHKfv4/oDNnHPGwuYVMOrakYh6Rpp4LZeyjsryv0W0lP5E/IlHF3dfQL2KtdIGE/iUsGjWVzJ
	kQHDJKWY06xndLrTSDTiU7qvzI6XUa8SDuC13t01gTHU/RHldxgFqvohxV7gYJY1khw==
X-Gm-Gg: AZFdTZfoQDyVvg65DGtyaen/R3hn4HwyYQ4CGZe+5YTz6MKerS0YWnmLn7t1BVgSBIf
	s4K827lMW3kd5Zk/67e8RoxAI/cIQppMtOmJBSrvMcCEvBgQL9p9zCU3CPNndsggWD6cK9GtCUk
	tCnKR9HwRiMb5lENjralUIC0s7Gu+15Dmj2NmFXPjuFMT7N68u2/rdi0nNTGRQMXPikhXDUAf+E
	02PEO2CRM3m3n7GqcU0XDt2yIsFNrGXW/J5dm5usewCjuhxASo28nYhPSsDNzCV3a4nimId+Mx7
	AXYP4WNiwav59hpZYtg0fmx9T9To5NA2O1s3d6ArZkK+Gi/vKUF6+zYVoauXFLyIR7ECk0gTRsT
	IXe+/Ic8l9+TGm+Q5wYKmYAGa3AStqJwHE0TFgwHlFO9FUSVarJhCv9xnTlCnYO0yQAGJGepPk2
	Gjrmi+
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr385296165ad.50.1796293357573;
        Thu, 03 Dec 2026 02:22:37 -0800 (PST)
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr385296025ad.50.1796293357111;
        Thu, 03 Dec 2026 02:22:37 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:36 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:06 +0530
Subject: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=3226;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=01HD7BIQ/5SD/E+CTQ/GKZnLnI78GQb3oIw5c4mX7O4=;
 b=6Yb4aDOXzMEV4LXL/O+GiXCs62NmGL3wtV4k/ch402/WwfL3YA3Ly+iLXkAihQGPxiwDl969v
 fSqXJeSOnNkC5NEJXfVS25VJ1SGnS+NetGHZ0BRmCou87r9gTdqHxfB
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXxiUxTMRmM5Et
 1N0HNs627unans5k8Knn7xxbwcBKGqy2MTiknCVy+0u+CxvUbM6n7qMIu1kAf3AJlPJmjRfgJa/
 5uZ67Q1boJBwn1UU8JGEg3iD3+XPXz+drXDmX2VNkf2hM/xNuxCaiAHgi8hXzKbwcar/eh5D9F3
 Kmqpf2TvbUaaAf6ntrIxLr7NedUlaZ6YGC3aHPj304wLZbd9XsqGGXCRR/XJKO8zLtLFU7wr3I4
 OuvqH+prB2LhhRjFMMMHOHs1FqmeNipzxKLxXHvZEqhQWF+yLuOfmmGml3ZE7UKuJN+us+u8Kck
 QT5b5s1ulTENU+OtKLRNxu+HTMNfASrg3g6W82p6HF+g8yn6bldWw8BY6WgHm1JASZPnxbd3TtZ
 HULUwLAcF5gUY6djO0lABzeWsUoDSyFgg/1H9LvYHHDMhsWpXuYNcc1BE0N2TbxirPg3jvytNwd
 SxvW7jE9tkRs32CQ+RA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXwPAF54Qq+4Zv
 mz2Zr4yTXg+hEfohnzhVo0EzUiMPNbOaXUwm2w/3o9S9C6PPclHBvSe2qOKCeDlyj+QhlT+4DZG
 ZHGIPkCsjo/bY/Uk+dRbK+ql2BvYo5U=
X-Proofpoint-ORIG-GUID: tqOiGiHQIzYvIziXjgxUVpBBZ4KwaFc2
X-Proofpoint-GUID: tqOiGiHQIzYvIziXjgxUVpBBZ4KwaFc2
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1142ee cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VtKO4MR3aCKEzW1EYd0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened. The open error paths also leak
memory. If the instance init fails after the formats were allocated,
they are not freed. If adding the session fails, the control handler is
not freed.

Return -ENOMEM when an allocation fails and free the control handler
and the formats on the error paths, in reverse order of setup. As open
now frees the formats, drop the free from the encoder instance init so
they are freed only once.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122c..0be34d63ea022 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
-	if (!inst->fmt_src || !inst->fmt_dst) {
-		kfree(inst->fmt_src);
-		kfree(inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
 		return -ENOMEM;
-	}
 
 	f = inst->fmt_dst;
 	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 05aab6e3005d5..b99375d7138cf 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -221,20 +221,21 @@ int iris_open(struct file *filp)
 	else if (inst->domain == ENCODER)
 		ret = iris_venc_inst_init(inst);
 	if (ret)
-		goto fail_m2m_ctx_release;
+		goto fail_free_fmt;
 
 	ret = iris_add_session(inst);
 	if (ret)
-		goto fail_inst_deinit;
+		goto fail_free_ctrls;
 
 	inst->fh.m2m_ctx = inst->m2m_ctx;
 
 	return 0;
 
-fail_inst_deinit:
+fail_free_ctrls:
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+fail_free_fmt:
 	kfree(inst->fmt_src);
 	kfree(inst->fmt_dst);
-fail_m2m_ctx_release:
 	v4l2_m2m_ctx_release(inst->m2m_ctx);
 fail_m2m_release:
 	v4l2_m2m_release(inst->m2m_dev);

-- 
2.34.1

