Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942992;
	b=SAerTwXhpZI+emJMswSWBi6HwZRfp4Fqu6gYr3nPYYBjWubYV6p+VjgUcxxJy3VmLHs0
	 QsoyXCL4xN/xv1N6iHuoGbHYpA3ih3e95B8VmSMDg/hmu7sB7UnE5DMxACfydycwoG+bx
	 2c2kLFX3cI+3Z2nvxxTZfk0KHXXoh2unDJXIeFYQZPYzwcpgFFzxJou3EkStsZoqk7Qhq
	 NNNQYIoGhHZwi9KQnaJXXYg8R5Gvn5R4h6qXCc2mtLLgn6ip7LFSSwwtE/4uY4DHE5pbR
	 ASS3Sg2Z2EHdfePqBk5/DQiyjrrMCRvKVVJKCE9XKWbREy6M3pCj9wEb98fc4CLIBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=;
	b=3BeR+UzEq9+RSDcbXtZC29L4Ea2CvAnVWbACyIWtXKuE3rjXLzBwRM3bE1O3OQHX7A2b
	 7oCIgjswvLZpNuQrKcRVQRdsuDGtr4n2sizvwdSzV57pVRxUelK1p46973u2jZUetPoyk
	 rm57gxjMVULi8Pl79qbAV0gpdkdderVuVrGLHur6k9rGVddRbIhXwtwxp/R88n03135K0
	 rijDrocN4eFH961AsgTF0iXN0Zyv4ld48sskcgZXXZ9A6b93KxoPgUuiNJZJGOLyAw/x/
	 o0y8a2f5JvPJGaIwPrN13EnlLeDJElnq/SQF1MS63eqHHV8mLc7/xvzpaYgnmmMP2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+4IVdgL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfw7RQM9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672F4606A337
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672F4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+4IVdgL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfw7RQM9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCa0YR472422
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=; b=K+4IVdgLdD2W7cDh
	BM4tV6l8h+9Huqc8fXk5ew+l35r4ptG6GBV0FGFDAl0RzuAT/khNWrx1qAXA9XwO
	d8P6RwCjBfvJXuy1YFxHIJieNPLXVKXGTgYWr+2GBbf9OvV7H1rRDaQdLDIvHMQm
	QbM8fGg02iNreErToNQw9fupKdtualW0/S9sQg/S+4V0f+E7HxGu4cwpcZlBkCI8
	l10ugeQKVVyYp7+DwdJr2Teernxzx+shCRmRY4CoA4wRKTcSZPs4ruo9qDlvTrHp
	VZtAm3/hf8HWsDKbhEP4cEfDnF0aBGGmicSYS/re4zIQCW0mk0nWBKQYUuxoYlaw
	Uj1KaQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dr990-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso167661185a.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942990; x=1798547790; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=;
        b=gfw7RQM9xoMxI1+e1Ih4IJxjZ3UCVnxAsK5xbhTcg90RLKswCZ7J77chLwh+T/kt3f
         uVMGcdK+bdvbvHcI4aMJ3XHFuCwzj3uQAuZUM8gtJV55OhnEitXTPvCCdwB/+hKopDCH
         ZCGipev3cOcTZNuHtWRpsPrH+6gRMd3QdbRUHX5fFVb9X5agU/kX7Rc1X42NIKBBppxG
         NU40SC9HMP7tdkQ11N7u/hk1bQCm6ZvPpHTBEht1CqeiiSrmkPUcCiOElX15IAa+ojb9
         65dzKvfmLpKvgrI2t+S1x/IFV/S3m2VSM9cQtR8p7EAST1CB2GYXsXxhKM11Tu3CHVs0
         2Lcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942990; x=1798547790;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBaEoSXpRPbzPapEoJBPjXY9A/z+F/gJWvoumsqcHVg=;
        b=gFmfQ1lMO5TF2234fjTlsn8qg6Ofrc3Z+rhKOcWqTrT+8fxfpZOiGvwGld1dz8Gwx/
         FzAtmfevC7WoY9O9dKkEjZl73X5AAGkmCwGrOktbLTbN+GTJ2XIe35HmjF6pWNByYj0A
         b0XVhnZkV+m03FWrZ6OtciSXdYgkPEnFP3VI1kJvxABLiJO4Q3E/u3aHS1z1h7zPYkQ+
         4MsNmRYOZEyZ+rThCq8y6Zd028ZFbT1tl54cYe5G0sMLcVpB1gxuANDs7RzbIyyAherq
         4Dnl90zHEBpnlylBQI/2ppkEpcknzw4BHsAVi+8GCWnMnPe9YQAHErKO6g3eufJpJwcV
         sNtg==
X-Forwarded-Encrypted: i=1; AL+hErEe7uHz9XoVZ1Dw7/uZIFBLjcM0qLeYCRyUe3BbNAKeu/cm8Y5KtSb7oJlvJfBrUzaEgNKOZNLrbVKrOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKgyIo4evax6GxgjBA2W7zJHbCNfw6deoHRo3xyA7Ea3CZ0cuF
	BNRV9DiP12maVGrs30N3e//4Lb6ZkiNxjrPldaezfwpQNbx7542mj/jL6035yd/5LNZC5lSbdNT
	N5U4W6aTLLCnKuL6xpQnfWIut0+gBrR7uCnsJliR8PZ5IX4FJeMZmieU3cAb+3rMX8w==
X-Gm-Gg: AZFdTZe3trYxf5E8FT4HY993eXYF83F7OXrgGJ1z7+rfUQdXycEuaDGJ3H2jQAeOTXB
	QHRFacuCUG/4wsXC/Hjx/wtRpsM95ZoAf0MSHvIiZK4X0fIlt7SsI7560ymu2YOAy7oxJynuoNd
	M42DlfEBCX1Nzkc8EmwJ/cD5wER+OYyTl+6Y6aMS861b1WdfFmn4MnFL2WmspHj131p9/0IRbuc
	zuqHnF9sRFeRy2Qzgz0YPoqPlQWcqg8WOa85KBG7hogD9Pzk60n81Sbmoio5usU56lXtFTcgjN3
	45uW256a6dPPdWG/O4kNUnV6be2Z78hxh0mOx94b7cSVMXIZjxuxRMV0VfJHbIs1DKR7iYMDPge
	U3ietZKlivuhKIy9XiGemyQgr3eBIa1ihDIGX0O3YamCQBUgDAhiqzOsLp1pVmepm9Rvb7l7Wvs
	mzC+e6mGjdu1tXjvwyBC376HCmhdQkDsNpE3EmURAxY7OQkLT0+ADT44n0QlwmdX3P/FO0uRxL
X-Received: by 2002:a05:620a:4722:b0:953:41c1:7d2f with SMTP id af79cd13be357-9562ba344aamr272521785a.62.1797942989506;
        Tue, 22 Dec 2026 04:36:29 -0800 (PST)
X-Received: by 2002:a05:620a:4722:b0:953:41c1:7d2f with SMTP id af79cd13be357-9562ba344aamr272514685a.62.1797942988964;
        Tue, 22 Dec 2026 04:36:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:36:18 +0200
Subject: [PATCH 3/3] media: venus: venc: hold a runtime PM reference while
 queueing buffers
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
Message-Id: <20261222-venus-venc-v1-3-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
In-Reply-To: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2661;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qNg0TCGYrmdpRy6OxmYdqEKa+gyH1Fc5anUA2u0a7M0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7Fk/57PGEbwLJ3Tq+Fi4ttXouZ/0STPB9Di
 PbFhXvmYXeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuxQAKCRCLPIo+Aiko
 1fh2B/99RCk3xIF1o3mnBr67/hiMzuF+3+lnf5BDFNtfi2yrXvI2hyb59lT2WoJDj0x0GqlLR2f
 86N9e/13qRq4gw4Q3aggG/REqrRkZtnM72vZGGyWhE+GaH4LUanx4UaQZyhTWsgLYfdvJKlOdRA
 E7wME8PMBupHEu4WUMvCtSQHp1OlRZJuKz7tWjArKPQl1kNkoKgeyx8pShrZvOV6yELnyKUPq1J
 Cw8sWwDtTknDEL9grGfj2zysifAvKrFf3Zj7IBZzZ9Q9LcRe8BTGNa8ktJuzB3a/LEHLG4pyNY0
 lA//J8fc/kH1gddbnMexZfMdmiyRxpXD58P028TRl6AsNL3E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: KCgVoVZ7AfqRA3zsLe8ddt94UHOfCsFh
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a6ece cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=r8DJsNdQXa3nwR109CoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: KCgVoVZ7AfqRA3zsLe8ddt94UHOfCsFh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfXy6v59xY7xxpV
 wEjrAhaQC3sz3xWKhYxzNAeC6uQm6Qw24janyRPdmGRqJfSzbEI68jSsGkQTcdxAP+aRsnPeBug
 4xV1SH2GMu7z2Zsbx0yFvIZStqlkLB4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX0hntlni9b+/v
 u253PQ07D3y6G7S0RMGz96gs9zQxXm958ZBg9Nu6gFG+ymGYF9q8e3skqS5j/ZSrCqtYeo7Pzpf
 t6OqPIKaKOI9Qk2BCl+iQSVXIJq5QbZEXdlhis6sdK+uzHl/lrkkDGYt7okWNHaNAK2PAO4/Isn
 o9MF85tKc5zR5J7/a6COmXGio2hOSEHfAZoH1vB4iqI4s1SeAmW8fo1FXltBr+aq5WuG0fpmFmj
 Hp/3fD4wqdLPLzc2Mkyw4/7BLe06Epu0ocbmfasiYV1fiI4viY1JY98PL0fYrHHmQ7PlIa45Doe
 N3BOR4bokJeQpJNCyC2aHu2HOq1Z2OeluF+PAT7FT48PdCQuSSZHjGnGUBKUPkc65E1sDtUySA6
 ruAS7s/b50ub7Sl5voaixmIylosm+jprntMXsIZDh+DLRdm1Q5OyPXvWtx98L/4vaN2lHC9cNYV
 FIuyF2e7cCQ4INMW+4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034

venc_vb2_buf_queue() calls venc_pm_get_put() to make sure the hardware
is powered before the buffer is handed to the firmware. The helper
resumes the device only when it is already suspended and drops the
reference right away, so it does not wait for a suspend that is in
progress and does not keep the device active while the buffer is
queued. The autosuspend can therefore gate the encoder core clock
while the firmware is processing the request.

The decoder had the same helper, and on MSM8996 that race silently
reset the SoC. Hold a runtime PM reference for the whole operation
instead. pm_runtime_resume_and_get() also waits for a suspend in
progress to complete. Drop the now unused helper.

Fixes: 3f3e877ce8ef ("media: venus: venc: Use pmruntime autosuspend")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/venc.c | 32 +++++++-------------------------
 1 file changed, 7 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index f5d49c052986..c182e90637c8 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -626,28 +626,6 @@ static int venc_pm_put(struct venus_inst *inst, bool autosuspend)
 	return ret < 0 ? ret : 0;
 }
 
-static int venc_pm_get_put(struct venus_inst *inst)
-{
-	struct venus_core *core = inst->core;
-	struct device *dev = core->dev_enc;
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
 static void venc_pm_touch(struct venus_inst *inst)
 {
 	pm_runtime_mark_last_busy(inst->core->dev_enc);
@@ -1311,8 +1289,9 @@ static void venc_vb2_buf_queue(struct vb2_buffer *vb)
 {
 	struct venus_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	int pm_ret;
 
-	venc_pm_get_put(inst);
+	pm_ret = venc_pm_get(inst);
 
 	mutex_lock(&inst->lock);
 
@@ -1321,12 +1300,15 @@ static void venc_vb2_buf_queue(struct vb2_buffer *vb)
 		vbuf->field = V4L2_FIELD_NONE;
 		vb2_set_plane_payload(vb, 0, 0);
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
-		mutex_unlock(&inst->lock);
-		return;
+		goto unlock;
 	}
 
 	venus_helper_vb2_buf_queue(vb);
+unlock:
 	mutex_unlock(&inst->lock);
+
+	if (!pm_ret)
+		venc_pm_put(inst, true);
 }
 
 static const struct vb2_ops venc_vb2_ops = {

-- 
2.47.3

