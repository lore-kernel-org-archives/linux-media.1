Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462945;
	b=xNSM83/Yg2eyp7X/bG5NXzZiCQNoKhvMIZCcoS/FdAKS5RiAR+xEy6wejf29uNbJOZmI
	 2jbs9dhv/PV5cC3zuhIQd763ls67Yb0Jfa5Krjwfp7PzdslyityB8fAPIb1Z1/4pd5l/W
	 zEjAF6ivcF5e5bQ6E4P4TMA35k6nmM+f8KwSGkEKUaPMvpFV71PHkVGEgovg7Q2IKh3rZ
	 Bow/vFIX+wPAQVhIpY+6oE92WKseXVBb5+entDhCmymGEHhBjzMYu34ADOZFFwAyeO0Cg
	 03ZI+lzE2pjWMNjj5HaxA0y84F7NHjhu61eQurzZGBGQ4QIZEammnfe8z2Jh9uMwGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
	b=BQWeuY11Mv7a09VxVxHXFXPo4zfVMjv1FUrsDONE0yuojMEIfOpIEgv2AbRw/gvX5I6b
	 xAGG6dxuWauR/A4gNmvWqTSquLthy8VOakRoGMWI40KDSAlbAnpiCPm5objxGjWM4oaV8
	 yq/vYnRRPYG0Kd1yGCDxbsYQirdKlWYmMwr7LfLdNRPO6F559MJHLKe7ypwffHg8ar0D5
	 uck+mijMmMqmS4i+VI2JxrPm61gyo7LQ53Unz/vPzCM39qANH7vPnFUwjHHcbuti84okA
	 vjVDa/+jJuAEEJr+jBz9esMvX/rZwSDVaJ5qX1vOBAUD0qrFV/+MCNdQ1RUCusEj/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYd8Y6MP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2YUUYAR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8711606A693
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8711606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYd8Y6MP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2YUUYAR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ZEc1242315
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=; b=bYd8Y6MPaz6PJTBR
	Oll5p6iU7w/bjF9yyV4yl2dkuG+Q0cvb0VIcIcejqCOstwse313zlcVXa4vnceKd
	r7jgSon6oYO0EczHippq39C+5fEEev7Jwi9cC5y7RTDfQHIA+psITKv+oY0USpna
	wkQbF/2m1gWvrs9Yd6Ghq28fVzvKPnrtUWZ1kdlcyQ0QKcr+9Bi6YLt/MU9aQ8nx
	iwqoYIxkNiJ2dJWNSMtWnpIeqwQpHCuAK5fP3cCGQIFRWG2p4O4xRLucZg1Asv3W
	zr2BliqVCi5Lyn+JkSWktYKStnS+SfAy7Ew83GVlRkieMI2Af253e43zPBKMN8FP
	jWgJYw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsty1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so43969585a.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462943; x=1798067743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
        b=h2YUUYAR9u5dyMEfJsK39N2Bi41vfea/PQGeViBHGWmPELDySSkRPtviecp1Zj13Zd
         WoMV1tQMX0lYC4xD0H4DIMaKLAlGzdMd5rOYkdc/7dslc6R6UQXBkMTirvIE2BxIfvml
         hT0S1+f33MHNtpRd9+61Qye7msWbAYryHbTDN8GUnZe3rQsROC/Fk1JD4KhAi1m6AgwP
         1AsZKMItqqke9Si5JMzO8Wn8u99bD2k7hj33EJTldPQVPf+I/QTEBA1T82J7PWs9T/HE
         TT0/fG+tA2Nqixy6gobk0ew/95kNGvn6Ftnqg33nfGbn8Td1XCGfanZuoBog+X/MqZHH
         H0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462943; x=1798067743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
        b=OHC1/G+LgSR3CU7tvFvjZML6MXqDbwxcKmhh/dS+fIc+xW90fy8jc5I1E3zhyjsbhD
         L3O36oxM+S5rrCkCXcULpxDtP9ODvDyncUOZWi1169yn0xVD530pRGu/mk5wz6zD55yB
         IOTwiP0yR+V/13Mb+gaIveC14t3PMsLu3wcPNPZYDQqH5dYWMSjbqzKIeEelQIE5dDNA
         8SKCRD0fKZj+G1kJHI/5X9/+Hm6JcHpfMYgDoSdmtJY5pFGGdW8k9QyGAJd0Qfz9nntc
         MO1OI0+BkkPS+lK5xNBOd6LFxNHJKUpNxlV7X4NjGdWzUUIdLwZIEqp9qFvfZGDp+BnT
         aO3A==
X-Gm-Message-State: AB4q+uE0Jif7j09NKDfeQrT99SVu3/z7Tunm3M3rMW5ZTfY3xc2E1jFH
	yPKE0DD3poMk0s+t28m57gAkmdDSVIGnYBJBaHJJehoE+qGcp6ham2WSr9+fDOuB50NZpTlGvOo
	0dz9UTIZDBVVTNauORwrPQyujLlxkVnAETEeMGdgHAOTw8SvN7zaH1jZJD0mOcFP75A==
X-Gm-Gg: AZFdTZca8OvLNygzoGaBy7CVi7jABXdWN6F5ydplIe2K21MfcSAQz2B7Bx3VkvWrYqn
	+LEByKVAAdGi/nt+P8j7U3fjLF1t7NG++4sTgec827odIBgryHxo35e2N+WZu6B+cVNRfxaVsjR
	gSpzMjSRPONLH4cfmjd5gV7mRqGL5N10H1+vTV+mfPJ6pQfKK07kAgfS7wr3AqwN60nNkhu9TME
	+mAqISSc/dlRAxNZt9id2reL054RS/Qmv/fpxuQk5flVCUu8m8YDBa32d1bqVZtL4mENaddvokB
	h7IEOA0B+Da/DW1WyNoGm+XNJPwvP7rj3A7aUnRPhlIYl9+Eo4TW44d2vY7OLTsIgC/T7t8t3Yt
	0qrKtoryEyfE2xpqtdx/Z0pruGNEdr5CfzAYZs9RJl04W3KyJZDebejKHYtTXRrwU37YU8Vcnpc
	/FmyaxPxYcRToIygZwZ89wvdIxo5cxlsV9Jr8Vk+2bfs8eBZnNy47krm4TkLMQ2XwCmiI6ajju
X-Received: by 2002:a05:620a:1709:b0:949:698f:8bea with SMTP id af79cd13be357-94d8013a3dbmr713180485a.34.1797462943215;
        Wed, 16 Dec 2026 15:15:43 -0800 (PST)
X-Received: by 2002:a05:620a:1709:b0:949:698f:8bea with SMTP id af79cd13be357-94d8013a3dbmr713174785a.34.1797462942594;
        Wed, 16 Dec 2026 15:15:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:49 +0200
Subject: [PATCH 18/27] media: iris: don't return a LAST buffer while the
 capture queue starts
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
Message-Id: <20261217-iris-gen1-fixes-v1-18-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=q6GqbHJpsz6An/RMEu0pER7Sd4+zQ2ZN059UVXp/lZ4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtuj2ZqE2ATiP8ohAare+9ZTH+fCr5zo8rNp
 4PPKNO4KFeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbgAKCRCLPIo+Aiko
 1UfnB/4zgAp+dchxvcH4pAjZm7RpxO6nYSQGPWnc62r25SCk3oqGfTxlNJq/Qt5gruR8bb7a/EI
 vU/o55Ib6+lHCE2DRo/drqFMHoATSrcAQJxru1zbcXXE7HNb9OUg0bStnsJLxjXrEhsgcw7aFI1
 u4PoLHBYlIVZ5S49VDBVcneihoyw6Vj0ccSUYOlv5yNKXSC3oly7ZTP+JxYl41viW+GT4eUnYWO
 Wyl3cbi3d+o0gbKB4DqTtgAIBvle12/Z7zcahnR9ASr/8ixpfgUB1VAV9xiZ6NwC5d01u3DF3BL
 tonQQVYJsXWIl0FLmAhNffmyLxbe57y2TcLbbO7gtXQVpyMZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231ba0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlkS5Wjw0XufI0C43dAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 83Y8MgwY6Ckl135QqKzAGuKAzOwSzT9Q
X-Proofpoint-ORIG-GUID: 83Y8MgwY6Ckl135QqKzAGuKAzOwSzT9Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX87FBBz6foZy0
 qSJfjwjvdG8M+BqJhYr1K9zvgHgS0P2qWXjtZULIE9BC4KGWCL+xSYqEngojj//OLiInhqdQKcp
 n2ICaTwCNuSdi5rfFaTg/KenDwmWuKrCKTvPqreELgXnfppUNV/fap1cPVpfxmVAdQUICsD/mhl
 +M0iytEUIOCaRd4dGE7vFyjd8/Z96eZXB5Y0LlM2w3oekcSXgPggu15W6Hk1UpoXYtzPVTKMipR
 fYczr86StwonIdu2F2sO57O4/LhbF9HWOD1i2wcPR0sfgl7nsDcpCXI8qK7ppZv+PZQ5KX7wW7f
 B7tP3SFnmAF3RGereR2p8S6YYQTtapYR4ZxoFktsNiP9QN8GhvHWc0PcOp5HpnoX+J3eq+XuK0a
 ydU4pwi4okR5WI0+f4MpM3t4VhjcwA/sds/TLsA4X9enanm7qVDtVxYOarzY1MwEHzfhPbirN6V
 KFZ6Yui54+I2vGBUk6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXw9z1ge3bWVs5
 4ciGEC40zuBfftrMB5tjqxRgdc4dZMaE1sVbgNyp1KQVweLOTZ0YiNigxTFee/n8MKL5TdiG4gj
 IHYPsBvTXGCy1JAy2ve5oUrmVv+AgMo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg ends a VP9 stream early after a resolution change on Gen2
firmware. FFmpeg stops the capture queue as soon as it gets the source
change event, so it never dequeues the LAST buffer of the old sequence
and last_buffer_dequeued stays false. When it then restarts the capture
queue, vb2 hands the queued buffers to buf_queue() before calling
start_streaming(). The resolution change is still marked as pending at
that point, so buf_queue() completes the first buffer as an empty LAST
buffer, and FFmpeg reads it as the end of the stream.

A LAST buffer only makes sense while the queue is streaming:
start_streaming() finishes the resolution change. Return the LAST buffer
from buf_queue() only once the capture queue is streaming.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 1ad0826da1ec..6e0a09bc756b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -333,7 +333,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		goto exit;
 	}
 
-	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type)) {
+	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type) &&
+	    vb2_is_streaming(vb2->vb2_queue)) {
 		if ((inst->sub_state & IRIS_INST_SUB_DRC &&
 		     inst->sub_state & IRIS_INST_SUB_DRC_LAST) ||
 		    (inst->sub_state & IRIS_INST_SUB_DRAIN &&

-- 
2.47.3

