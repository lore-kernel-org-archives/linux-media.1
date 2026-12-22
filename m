Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908750;
	b=H4OKwSrQ48RZouuDb+6hHyEuWYZiwBbVaIevQHr4xvpRd44eaLN9fRjWX0Wyvjj+AdJI
	 siB7YpnhkMXsQs/mwMC6HYmfWrJJhirm79LCm1iNVs3Xl5pM9Wyyaxw0MA6rdnL+9eS4L
	 PW2yLRDidxYgh5kTTlWocEFGCfg1MuQn+S/ZEhhVp05uxJBVzlGovD6u20NiF+O0MjROP
	 8aCOyqCZ+9CE2OTyWiY/Gf05vtq6RNJHlG/6tY2XTdLjyHu2SBusIO7fkRQPx5URFdzHj
	 fKVDjo1yy5zsNsx99xc58e6uVPAwEBijZenlsMFXVzQtAiKNzV7IqymT9ctmRt3+wMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=;
	b=lWpndRt4yvsypoBUwv4c1fOEeeJSH2EFGsiEL9uUWp1L6LB4eIHP/nsWJHTaFr2fL7ca
	 R4/pTA1aPq6B+m911b16ggF3h2f6ICkqD4RQ14UJQHJSu1Z2Cti1YleHUig6E+VIh/0Qn
	 2t0TziB/oXBskFQ6TcFVTenm6voEGHJI/imz4vU/aWTvGWbxr/3WpGWbPSnkOn3NFBjBA
	 vjo1FyZ3Pck/ocQ4p1+ZNBGJg/++GWdc08PN5TfyNtXspVUXS1FFR5mxk/gYpAmOsMsNz
	 +widR/VN5Cset7OSlzV518qdh0rHQQn190hbI/SxX/SOxc29C0MhH+BHcxsz6qhRc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wo8nA9hb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWSABTRt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D3A606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D3A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wo8nA9hb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWSABTRt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k9jb3663847
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=; b=Wo8nA9hbBmrPqbMn
	MeOn9ku/h+xVo7AuOdV/Mh7qX02YjNdtr4FiqxylEvYcffjrwEYx3erDGs3AIShH
	FEnQLR0Xq8Ent/hRAD8dUjdAa4B3WaITl54ZJnHM4XwDQB7NYL0QBHTioGb+Cxek
	PE06Jo8lG6n6DWqSeJzZ6Ysnw5Oj/QmM+JsYYhmeaLvRWue84ZqoYV35RZCEICvb
	BHt/zKN1+2K0KgVbmBhTDItgdSINPFebWkAWsdeGWM0MWsIO0VYIkwwhYuntkKUp
	iKq4NAEIk5dC6IBF+IGYpKE3zrSqwh4m6npCI/pEseixTKtL0/ldN98N8oO5Dykx
	zFQIrw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xkg52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso63244585a.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908748; x=1798513548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=;
        b=FWSABTRtaqDFnpROBZcIf9ZtbZG/2bQVs0xWYq8ONfGHMiTAe4rHUbTv2QrKwGZnnH
         TINpOZC+mPH5rLX37zeReQW1ZbLatxtwkm9DLhL/xHURnOiv3z9lB3rtc5O/h6w7r/7Z
         0Lj+O1Igc0tzd+DwN1BWGZWk0+dRblRG2mIi1h0UkPCMBoOYf4w4gz77fF+tTxZH41FX
         XBHvBUD5YqpZT8ig+bG9gNJEwmiSE/s0TEZjraDGpTvjwlOhwLwVwxPsQIN4RD0Okxk+
         5KrfPtyZPTUn7oqwJGeqdY9IR8FkuBubYbOOw0efe/tumNAzF5+B83ESdstW9klvgmy/
         Yl4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908748; x=1798513548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6aeJuZxRIe1Fk4mSyT2I5osgKpMTiuQDtodC0JzHzA=;
        b=ak1hPDPlIHSdEKHchRfgxVr+sHXIT6ZzihZULrU8iIh2vvGai5Z2q27KJJDVZhvab4
         33qlXN3tZaPC2TOu3ohFqspbTERyUpBuNowWRJKqBz6s+RbgK96Xnpw1sHJVh/tT6gJP
         lrBcZLhPQ4+cL/N39TdpPniyqHCVoWF0E2HZ2Ex9fZcOFjN9sT44vpkuVIHnorEpnUMG
         g/TRLF9CtLrSawtqI9jjdx3SeHo9H+fENBC2OUxY6F8Er0sfU3VUnNGftJlfr8qh2RTu
         QPSIPLyfokr9h9wIMuO3nMk8FJY1lrfRD2qfCd5AsbLg/dwsapeqjbgqJErQPwYHdBQG
         NyOA==
X-Gm-Message-State: AB4q+uFb4sgSnf+JKMf6gM1HyGSt6t/Xd36qjcl3fxilglWGjL4C0upJ
	bsv0Fb9byZJHvsTghIKKO9jo6ds9pmq/uVbefrhpPOJJUkOesZA97MRkZMNCyBvQtjrlZwJo/Ol
	13/vf/ylVwN8P1jJsphTcwDvXGzFKfCcbxAJnW6QNKVvARxRIuWpwsBencRouaiwWXg==
X-Gm-Gg: AZFdTZejjynzOF8cpJVX36gKa7Cs5cXVkCKot8UgF1ccvP4lOJr67Hiza5sefANgKW4
	80cjkummPzlCXNyF3YezluIJbnr4iUB6kKVAfrjI3eMSsIBHtmxYopG5q5co4FU5CiC4aIrNL4M
	bCEmM+sRS3HWnIwlQhZmRc4n0TY1oRzGRoKK6T+ekMxqDjpUz5mZid1pV2xWm5fX1Z0Gw8ZtPl1
	gZSBdkluWNLAdBypzh0b+l6yvVXpwvTGAHaZsJgk+rvqLRHhL0pMzdZIHOiUzE1kHYLq242Tgf1
	4BHEZpE8gHZB1yZ1EQUZsz3/QFz0XE5AE/oJ5oa3vIrpv6zjaCUAmU8xeAtv0tpLUulX+Kg86Zi
	1z4bPSn8ab8j0DPc8k0sryBwYN5VXkbo1p12Jv7lzPHXlNi5t9txi6W/HktS6xM/OwRF3G7MMKX
	mvvsDQV2YJ4uRk10+1oWZzbzn7dmDadnrXCZHbmV523+TcRVI4lAuuoYmyTm9iX0dGd9ertJjo
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr391891185a.17.1797908748319;
        Mon, 21 Dec 2026 19:05:48 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr391888185a.17.1797908747797;
        Mon, 21 Dec 2026 19:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:33 +0200
Subject: [PATCH v2 1/7] media: venus: vdec: hold a runtime PM reference
 while talking to the firmware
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
Message-Id: <20261222-venus-8996-v2-1-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3626;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=axYYuuZY/F3yLN23e5HT3YX/AoOjhOe2UUctVKhTTs0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekCPAKB+Wh8ez2xPogTm26y2IID/HK1PCKrH
 tNbvTyO55qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpAgAKCRCLPIo+Aiko
 1ZWdB/wL+iI8XQQtx9rvnY6aFEt45chvOW6j9aIpJEZ3QYqB7INzHhTY+PMPVkmOt6z8x/Az6+P
 RKQiU1Zo+spUA/gvbdIZDVZHmLbo7Zt5hikqTv0TRrxZFFnk+OUgyAtl79ipCdLX8bM3gKLU6mJ
 rL3tb4MjmwfpS/x2+UqXmjdh2+kJewffOsTgexkYf7SbDyWyaDBKzwCWmChoWouNEWMZSrfL/Kz
 NhL4w2DW5x0otnOyAd5/gZcbureyR/EPPyRfaGL5U9KjjL5mBNvtDnd9SgU9ACiPlIV9xHQbx2z
 KDrihfTsmF6YBadTxPxqEa1Wa45xRekfuOkKLJUdHdLj8kCR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b29e90d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yWd_1A2k7PQyZuTM2D8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: mgtVfwIHGn_XV4XHZAX0AEVpa_ckgop-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX5mj5cUkQdGl/
 XLXeGuPRs3qVsot1jKOk6HFrp2B7eiL9gF/W28L3IA07kBuDNeWZgHQO7M0ValOkWIiqqqwwhCU
 2BrMKq5cRURKGvtJTkyM0xSrr8nO69RyHjVnV2ACCWno5HE/hNkwxvAa1SRbFNqYq3Lih8df7Jc
 Us40uLhtQXzUXkU6rlvqJZXsSV9iFpYCKfRZ9w2aVPsHzojAxerZg6NmXjNmkoCOO7iwBbx48qR
 j3Ls1tHanWQDe0Aj+CXosV2BOdaHl5JdcaNBcru4ZKeBTXUhwOUsXC1uqpudRbLoOaV6cQVmUrR
 uXPzZL3+YjWsBdWqJgafc/pQ8fX5+h+Oc4mnzX4ndhZ6gqGGm7V1Rxv03pLshyo+v02vYMSJay6
 wOtNJefRUWpiRJI0pazS7EYCs+DzSu/5hKckKosvDgYc1z96cuCWwT/wecVWehvuUqWIPGwelA5
 qDUi8lWMxSBHSQNE6Fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX2c25PTzpAfUE
 KRtwx8Lbub0UvGirInbNcJAXIfzGTAZxlrOfUCOol01qfrwsqsjIpQnApIt6YuNCdeWmuQbR/aw
 N9D5rO20ZBseLIzsOAK0RkNo8Ag5sus=
X-Proofpoint-GUID: mgtVfwIHGn_XV4XHZAX0AEVpa_ckgop-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

On MSM8996 the board resets without any kernel message while decoding
VP9 streams that change resolution (vp90-2-14-resize-fp-tiles-*). The
reset hits when userspace starts reconfiguring the capture queue about
two seconds after the resolution change event, which matches the
decoder's runtime PM autosuspend delay.

vdec_stop_streaming() and vdec_vb2_buf_queue() call vdec_pm_get_put()
to make sure the hardware is powered before they send commands to the
firmware. The helper resumes the device only when it is already
suspended and drops the reference right away. It does not wait for a
suspend that is in progress and does not keep the device active while
the commands are processed, so the autosuspend can run concurrently.
On Venus 3xx vdec_power_v3() then gates the vcodec0 core clock under
the firmware's feet and the next access to it hangs the SoC.

Hold a runtime PM reference for the whole operation instead.
pm_runtime_resume_and_get() also waits for a suspend in progress to
complete. Drop the now unused helper.

Fixes: 63342afea65e ("media: venus: vdec: Use pmruntime autosuspend")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 38 ++++++++++----------------------
 1 file changed, 12 insertions(+), 26 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index fbc832cd6830..0ad2ea719f8e 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -700,28 +700,6 @@ static int vdec_pm_put(struct venus_inst *inst, bool autosuspend)
 	return ret < 0 ? ret : 0;
 }
 
-static int vdec_pm_get_put(struct venus_inst *inst)
-{
-	struct venus_core *core = inst->core;
-	struct device *dev = core->dev_dec;
-	int ret = 0;
-
-	mutex_lock(&core->pm_lock);
-
-	if (pm_runtime_suspended(dev)) {
-		ret = pm_runtime_resume_and_get(dev);
-		if (ret < 0)
-			goto error;
-
-		pm_runtime_put_autosuspend(dev);
-	}
-
-error:
-	mutex_unlock(&core->pm_lock);
-
-	return ret < 0 ? ret : 0;
-}
-
 static void vdec_pm_touch(struct venus_inst *inst)
 {
 	pm_runtime_mark_last_busy(inst->core->dev_dec);
@@ -1345,8 +1323,9 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 {
 	struct venus_inst *inst = vb2_get_drv_priv(q);
 	int ret = -EINVAL;
+	int pm_ret;
 
-	vdec_pm_get_put(inst);
+	pm_ret = vdec_pm_get(inst);
 
 	mutex_lock(&inst->lock);
 
@@ -1368,6 +1347,9 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 		dev_err(inst->core->dev_dec, "dec: failed to stop streaming: %d\n", ret);
 
 	mutex_unlock(&inst->lock);
+
+	if (!pm_ret)
+		vdec_pm_put(inst, true);
 }
 
 static void vdec_session_release(struct venus_inst *inst)
@@ -1437,8 +1419,9 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	struct venus_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
 	static const struct v4l2_event eos = { .type = V4L2_EVENT_EOS };
+	int pm_ret;
 
-	vdec_pm_get_put(inst);
+	pm_ret = vdec_pm_get(inst);
 
 	mutex_lock(&inst->lock);
 
@@ -1451,12 +1434,15 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 		v4l2_event_queue_fh(&inst->fh, &eos);
 		inst->next_buf_last = false;
-		mutex_unlock(&inst->lock);
-		return;
+		goto unlock;
 	}
 
 	venus_helper_vb2_buf_queue(vb);
+unlock:
 	mutex_unlock(&inst->lock);
+
+	if (!pm_ret)
+		vdec_pm_put(inst, true);
 }
 
 static const struct vb2_ops vdec_vb2_ops = {

-- 
2.47.3

