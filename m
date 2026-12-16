Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462943;
	b=yR243RO86LbE8A/xTevNZZrtE83dBWc8c1h6Y4IZMQTSpjJvZDLZXLZ7QHgCXE5NaVbP
	 HfwR6oeagIWjahWHcrc/yFGhjx/ZyPMMCeYEWVkIynftTzHQo2RSWHcapdU1vkkxjuOoe
	 BfO5A3qyIB7C7GCyUcuruCLwrAEZtfS+gpr4LynFtISVDtKamuSAA8ApQELguHsbG/EAy
	 NDcyyLbgQU1/Ed3AqV577Y6OCE4w+jP+Sn6nkweD5Qldi0BwwFJI6L9V+F5l+HsKEviug
	 oSUFWp3OlSdz4MRYw2ps4LJ/Ja4haJa+BC3Gn7RrIk37cq7S/8TSal4UqFG6siJApuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=;
	b=3CWfdEnbKgkVFqubSxl/eFvOjtYlE7kSI/BgO0kUPZ2aIrZcozJEN7PCNBrZ3jL56wAE
	 koUhEfMc9SDKNOuYRpXBd/V517SAV9InNf9+QdBK4j7aV5QNc0fG2iN5kr839obP29C4v
	 lUsDGDGeSNA+PLbqCUgqQs65Ig6Ix+TDQ9DcHekYaM9VXdXk6ZGUUuI4HgH3OGc4AzW8y
	 SRoDG8DZ6zmmPZz81REQINcpn32UwzfX535cWrdPIk4jr4t3XCio9QybDXIe2sz8AYKUb
	 +p4ErU1lRrT9zN+8XHhMTeCrLcsfaA+Cw+q82Z0br+8knPe+IaYM2A1FhXE7L/SnPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dfpqwct6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feyuJyct;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A47606A691
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A47606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dfpqwct6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feyuJyct
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6rUY2540708
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=; b=dfpqwct6X9UaPHcy
	/sROvWEmgPYqABLOBzOn8F9E9YPG0Z1eYK4vPWYrhx9Fg8eiIlemo4z7Ux/lmBgw
	Gnhc9RzeuHGt2Ff6tRWV+kWSS2AX9i3Zg/BaTYMChXDNK7KSJbX3pFP0FpRgaZRH
	z1nGPxwG2FW7+SwIRFrjHELRW2d1l+QneIWEPfoBA96vidJ1JAZQjYS21aYkUx2O
	L6n/uuIwhYXyN+jDNPtgUgf1koKSFRnICAfIZ04DadQI/tp5t8+Eke0DYXkRiaVL
	+cIG8L/5nDw3PccFdmBBUCbhxMQ7un4nYEy4KDmA14la/EumhbQuy8zNzB03XQLR
	22pOmQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25ey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so22679985a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462942; x=1798067742; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=;
        b=feyuJyctaKeTJ0tUsk1UNyIqmTGw2EQ5/upTpGBs0JpZhzoykILNNMprRaNNIa5w1Q
         pgNPM7d7kjeaFbkgj0F4Jxn4un6DPkltqGZdMwU9D1w00n/Tnbso0x/WnEwLKuZBw6ZQ
         rOft6Hl/Rf66OpWA2nKAz0mQeBQIux05eHmoJ5vSTQKT45vCchbJqtkLmXha3H9/9Qre
         eQVyD2xZCBfUkqTbiSplHmxmXhVsgGivtUE+BxoR1w5lmIrp/1LMdGUhO3j+A+SNscUw
         IQ45xlEUQglvihjGck7uBCHQiw4YXyrIZfHy6pq1hY73/1S+jKPvIPZsiE7aSXK6BHko
         hqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462942; x=1798067742;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=;
        b=OjSTHRnRERAQA3eCS4YYg//FAUVl3PrrFbDrIzZoyHmn17nXRuYHK87SHqjtb2CVs0
         3rOPR6FHcNn15T1qZf4tLRcoKvjYtQerjZd4KDZVIvKZq5tzwFa9k1tRuaQLyKFlkU9l
         XtMsBvEFTBeku8eWodVNG2wmPRJteLzefL2yspBJMGFO5pZNGLtNjzrjj5WIW0uHu/kJ
         r35zSCFxDcCtpkIbWaNJMXaQWX8coHwFmJPxj6qm7mrdII4hR96J6MTsEZ3vdSa/JA+l
         ssdZll1/wPHidvjdObsCL40WVRfQTKdV3DwGgBvTMeGFSybWpN2E8QbG4TdyQ1REvXeE
         RNRA==
X-Gm-Message-State: AB4q+uG48OGQvHcEGNHr1KDF1VxN57oa1EP1xuC3yrt5YDPqy/HHe2GT
	3T76/wnxldgAzUSQDfhAbxdvWpqrdHkXoMnRJ4UkhGuHIc3eijxoGw5IrEhIgLVcZoMDcutHBlT
	ONAO5c1pBsKZyBbcosafVXl1ALZzSpMCM2QQlYqfk5BiHr6IUxRJj6Hwsd2f5AhMInQ==
X-Gm-Gg: AZFdTZfq40tIG1mn90hbSoD1wwSOh59VkQTWTekL6VsZFKahgQSXMlEr9bMIQeqty6r
	IAhVtemVf+BMSL/sWlyiyk/1y0IKiLFrNN78qWH02x5V23+9TC2yxeimiMT54q0y1l5ZCLczEEv
	hLji2DAHqEWIvgqnw+JioAnyVZ9MuWbina4BGR4Q9AixCgkHwTUFeaysSIUT32NUaTSgluKE7KY
	NxkaUj97ky6X4ZYozHYHCSVPTwtmh1w/GcNyiDU7n93Gt76Zc50BxL23cS87A8UwBQf5R8fNH+8
	8W1omgJwWyTr4VD2aqYc2pjTKtClmlbHsArGCm0sciit0jycDaXk3oKSw+ar+IDqby8UG27XRd1
	DYWuNVtWP+g4eufVYbG5zIhnG2HDA17hLlojPQZH92YBG0B4MgLBzt02v82IG/VZwV8AAV0ARNf
	4Wz+5NUJuzIMDaD3DOKAbrwP9yhpVIit6WczAZ8/QY5LL354rPeVR/lzm0Vppx3eN2ivuvEfBT
X-Received: by 2002:a05:620a:414d:b0:94c:993a:82dd with SMTP id af79cd13be357-94d7fa70151mr671635085a.16.1797462941616;
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
X-Received: by 2002:a05:620a:414d:b0:94c:993a:82dd with SMTP id af79cd13be357-94d7fa70151mr671629085a.16.1797462941070;
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:48 +0200
Subject: [PATCH 17/27] media: iris: don't signal end of stream on a
 resolution change LAST buffer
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
Message-Id: <20261217-iris-gen1-fixes-v1-17-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2239;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yS7QeKeiH3H2NKvkUx/EDj9sGx/9DhahwyIQChyKWCs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtuOdHbUq3NiX9RE9WoyuWaN2mrv+VWwzY0Q
 TlUzfEqnZeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbgAKCRCLPIo+Aiko
 1XP6B/4rpexUCvqGAcUL1FX1hMSZ2SJi9ZAK2cwbM5A0Y1JKg89RE8HXoefN2kZmNLkVpiKRcdE
 W0BUTWJmuJwIPwXSdHBp9FfY3uBKw0PONeWMckcHsbCc/kxxSZ4s2jttUcLbeBVb9YQI30ey/vb
 9VyPupRIXe/B6s2TrYGr8Ta9qqpgiYJuLlbJV8sYd3zFhYVnD9brHLQKnsOCoREsn/F48WKJ4EZ
 pWh97/bw31+WOqas8thmrdrvWnwFJ8L+4G583L+1ggf5hPOXzNDptJtBYIM7cWs/Ik04/p1L5pZ
 O1lKXOP51l4e0lPz2mB3EwyhN2LaGbdFvYVK5pn+tP9WzlGH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3ns8HWkmHEmT
 GjY1G6CT1WytkSIGLzaF9RzbUmjbrhX+DuLlymegMnTWzzU9iV48PRvxkOCTAACn+1F9+49HOLU
 3Vw45CgzJG+/rtleCc5egoheKm8bCIdpUujClnGt8sIkrqDJhk3zS4cC6Uu3X4AF9Tx4PqAB5Mn
 GgP47oAhhPhe0qjEBhIzDZ8sDoLeILjIJRguV5AIy2XxfCWjxOjFW5pXTZutiJnFA4wOYylYmxT
 iHEv4eZ1+kVNvkD8Yg5ETCdxukdsP93xHOJEXGVlwDIBwgytL9A1Y/fCsDE1ntKVFAOEH+fRSIT
 wfIAIFx324lSLy5oALTFNMf+Sei4x7hvsEpoMdDJVdr4niSEE4pIxsOzqxMuXpvZSI7ViiZSuA8
 IGX9PuhkRQzemjiD/VvB0d4vzvXJf0QHhRZjLY9p2rxpVK4jxKueh1jKyDM401SKUEtav7z7iQT
 t1rmGW6qKZxHna+QQKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4f01FrEeBrns
 jLd0foMyTGSPOC8bglKfABbcaxwA4JAJ3YhQ/e0IgI3qgQamlbldfSk35nuiIuerp8l95/FrgHl
 o/sslAGn9pQ+hOLYIPiEMyzluz6SF5w=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b9e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HCfOW19tE_2dJwMoGqoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Fpq3OeHNnElBPLpBoQb3-ESgmdonnWeF
X-Proofpoint-GUID: Fpq3OeHNnElBPLpBoQb3-ESgmdonnWeF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg stops decoding a VP9 stream at its first mid-stream resolution
change. The capture buffer that ends the old sequence carries
V4L2_BUF_FLAG_LAST, and both the firmware response path and buf_queue()
treat every LAST buffer as the end of a drain: they queue V4L2_EVENT_EOS
and mark the m2m context stopped. FFmpeg takes the EOS event as the end
of the stream.

The LAST buffer of a resolution change only ends the current sequence.
Send EOS and mark the context stopped only when the LAST buffer does not
belong to a resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 3 ++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 310a0cb89608..949b7fb7fc69 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -930,7 +930,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (vbuf->flags & V4L2_BUF_FLAG_LAST) {
-		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+		if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+		    !v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
 			v4l2_event_queue_fh(&inst->fh, &ev);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index c5b5cfee938c..1ad0826da1ec 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -343,7 +343,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vbuf->field = V4L2_FIELD_NONE;
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
-			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+			if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+			    !v4l2_m2m_has_stopped(m2m_ctx)) {
 				v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}

-- 
2.47.3

