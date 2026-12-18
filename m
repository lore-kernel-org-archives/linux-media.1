Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594985;
	b=pMCrLmEyQLzT8tCNJwW5zF4ARVNhkDT6mdpPn2Jb+xSQSe5l8Oq8d/kegL5zwm+ca1jU
	 gxyteuf9fZY8xi6+Esl4cdFKfr+W/zDZ4X0i1W/j6SkMSb9uWTOSXc5xzjohUWRBp7ZSF
	 nlvLg2HSTQYCMs34x68i+B1KNfcBJfTOgYz0cGnAemAPQRiHJ697m8TerIXiciASmpsCK
	 9jTvlqJ4BfdiZvuigFvAMVg63q9vwuNRBjmyMb9vhLGUy5KPQ6tS5kcZh+gUmhtE7wYgS
	 ADGmUESCS0EjDS+PE+Q5yxkeTWbiT1a/KgLZ43+oObHQfiJCuBiDuiy0x8K/EJjZlyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=;
	b=dqsjVx0Z95ncUJGltAT7Cm7cOAwxA2PS3PAIz+lrsIQnfsoGTVlRDTFVnANUotsSVTTv
	 AR9QFqP8yEN+3g6C5I8I0/vRTPdOAy4tYHxqqsMP4+w77ZNhs3isLITd3qDxijX1yonaM
	 1I0ZB3KvaAEW5mvpnNDG6SkMYfFKiXZnLL1uaJDVLPw6LjD47vvd4NI7lAd8SdHbYILVM
	 hUlTJAHnfqARWSSA21xaBdw5DPyIboZ9nX/gvmBoZQgutms+vnZvpHgJdypoafI3YKWEF
	 qm9Xw2p1J4BknCzGnr/6FzdM6LARKZ6bGi8Z1FM7ZlCY4lnMMoCoqwv6j3zI8K6XNkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGn9htge;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIR1PaVR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A0A60A2608
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A0A60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGn9htge;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIR1PaVR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsRH1523781
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=; b=lGn9htgeiICs8pHg
	QcjWkyqul5IZDn0mwqkUpLUVYSTZgp+FbfBwRvcjqBu+hJHFtCsEiV9qKjNbg5YG
	3jQrJ9tBEK0bIkV3DmNylaKopxV967V4xy9O0FPs4EVG1lT2VVYTC3r7gBQzYZrM
	Fqc8Bdz3M3jcqzLn5EMq068CAI+qhdaIq4u9P8MDy2Vp+Nb4Q5ei8DDJb2CnFv3i
	ZLiQfrWKAFyK8v+26AfUvFh2QfY8LVvKOTrOgup1KvcBClQEsH2rEikE7e0HuGe8
	JkYcNN+3fEXa1JPOYprAbomOhOjfkzhFmCiLHssrBFUkvVDYVQqi6S2QjyiJGRSV
	kasw7Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso298291785a.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594981; x=1798199781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=;
        b=UIR1PaVRkrDicoc27Y/inu+3sKXA0Lr64WlVGe5OFyO5z6225fix/BN5M/a5YP+M90
         +WZ7w89ky1VE/A8tVQ2fwT1fG2ZHFR9TcdRqYN6k5Y4RzagFeJSYWeFy5Tt40Of57BIm
         B8wObZ+21BMWyGybZUYlEQbqWJjKm8Hh3kpbU8ippM3wqX0JZRB8ZRNRdwh1gF5x8iYf
         SKQ4DDD+cDDJbRqpUB6glrasAmjLeQwn0re+1n6SSYECeLovdAE1lIKmFuTnxffBaLc6
         v6sNVUZ+XrVZO0zda7AUInIUWlG2Lw9ylud3dK0hScyN4Sm9TR8pnTgH35DqXfGG2hXT
         G1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594981; x=1798199781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=;
        b=qlpQBbxXZvsqpPz6/jG2JYpUM20ocwD0+QOpQbnnc74s6TP5uZyjtXbtcKd1NywKgJ
         LTWkhJutvW8z4g0T1VuiMuOtn/xYqjALfQeWeZrDWEgOMMi2aAgF5VH05MD/POOxc7/1
         mQQQ7E22zUEY7eFD8t4s30f25Qp7XFjthC/qdLH3brRzHX2Vp9A2xwMw4ycDQ3MKTN4w
         1mJYMWZyopuALwI2ZKsETTHhLDmzsqoI/CgNZfZkS7efbOwqGAg4a6NkUzP0a9fbGRh8
         U+Ais6GAu6OYdldVmOv2TAwyxw7k77PvXwX6dHpsm0Mz0pswqhgVEhQGEvzPjUZYlm9K
         fvRg==
X-Gm-Message-State: AB4q+uHvdDv/aPzWcZzTQHoMjfNV6aOt9Z+ncv15sXmrDESq5CTR3mOq
	DZhXtUNKdrn36n+YJG+86oCW81yMLfXRI2TG0uyjjzN7RqiToScStPfAx7Xg9jA5oX8Y16y/4Ue
	sYunwYBDKXM9bZfj8cyGZuKJMpqVXktvzcHr/YDrRHKyB/jygw9ZqRbBSc/jk2xX2QQ==
X-Gm-Gg: AZFdTZc8AOsdCSd2NjMLEeYKpYym/Hs3jyNJUisFJi1+3dvjbrqVFuU4N6xys/jSxJm
	3gh0hj0XEXxYS65FCE8WNAOmAb+8ZmgnE/U8+vCjGFALkrvIA//jHYNs97W+plYr2zqPMufpyFl
	9c1lKgKIcCHbYr/szaDQmSMVYFLg/ekdRu4V3PIj3+mFq6TCAs1YMg0KuJdEBv7M1mRKkOaQXib
	zZ5MYC5hTd8ruaDLhWPkGrJmaEUti5GB5xRjwMIsPm6QlZwuYWbyRiluZoOYKDeaLd+Rh6qKNxU
	I5fwdDsShz8AZ00BlS1lMH4Zsnp9Cz9ZHA6n/xZAImap5gdyFH8e4DMDbShF5GQJq2grhESEidZ
	QugOSRf4F0Ph71G+hy+FAir+b+2dkcSrvSPRSsRNxXSs4iQ3hmMbov/GeHroKY/uNa3k/SK/W2z
	dQ7olU3kekyUvA5OOu7nVboZXUlIEdC2t5jsnmW/5R5zDU9s3U49YgRgjtcE3nnegp3gR5m/LV
X-Received: by 2002:a05:620a:4407:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94f12b9f7b5mr874976585a.73.1797594980915;
        Fri, 18 Dec 2026 03:56:20 -0800 (PST)
X-Received: by 2002:a05:620a:4407:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94f12b9f7b5mr874973285a.73.1797594980447;
        Fri, 18 Dec 2026 03:56:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:39 +0200
Subject: [PATCH v2 16/26] media: iris: don't complete buffers queued before
 streaming starts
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
Message-Id: <20261218-iris-gen1-fixes-v2-16-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3dOg4xGmDz5Sq8Wq1BL1g30/xtfsE9FYh2gPCSkxmpk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR85sklkyGRXlhldIM2GImN052/Vnj+v4ysgx
 uY9MmIt0Z+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOQAKCRCLPIo+Aiko
 1dqyB/44625YOSmqFlr/TTXYb1ilDOmUub5qGLA1ZqbY/IupEwKtBawUZOAIX0ZdzrgDF/2oe1x
 TiTYxCjlbP4eNoreE49ZPm+beJBZZe0BTecFhNbSB7DOV3j3V/W8CW+uURWM7liJ56bW9rISO09
 DsccP+OY2vbBlEjzeSHpCKRWn+B3vIU/oYhUP1iNMknnyvHryfNKv16dUxGzGnWDsfr4Mhi1X1C
 +niSKNwdLnKz9bk2+0VeL5PidAwdLDj0iEmN/WK3YxxXkhVi1ZMpoI5r7yRbWfhrh7eTYFZXkhx
 Uli0IufhICQYmQHNyhzmZDttxb0UP5nnTLly26eYZryEKfx1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f68 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Nl7hDzQt6YNVkS3qEvkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: otB_KA79LsgSuGBBBSFXsGdR7P1pgSs1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXw9R0lzJbU2K/
 /xmHHlCP/pnLp7i1E7P4ScQEYwJYCpoO+xQjg2eBcIGbGoOtU4NlSaCT2C4q6PlIiuMelD+FQfy
 HrQXO3kgCuCZJrsKamInmfhniOLMrDv/Li/oMIiuH0NiXwiD65xOjRv2pbGqANclL7MaVt86wsf
 8A+tBiP3zrfAfWGqdqIgqj9rAsvtj9nJmE+L8aVza83B9N5+OeHFZriwRv+V2caZumWa2IHYDmp
 vnesI7fg5Sd0frXs2wldsOl2ItdcWRY8P36BuZSWXbHYP2nmSF4vDh3O/x+wc8DRjDQZyOp5bp5
 uRnLp15nDVp8UVR72qy6YPsfJI7uzRUT7AVCrp2P2J+u+VQG86FqIh0h+Y6nsf4b8l3qbgzFCvm
 /uVu+wHbbFImCnHRtHHAXSKnYJtGxNuBs14JFgiFy+fgbH4h3lBqMIBbTivZMdsfbsVZPSWxLsO
 fO0yB6XLqADyIueYa5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1SsyqSfJRuyC
 cjan0N5kj2V4O7RwXPNpvHLwiWsLWje1G3MjVsG0Kl9EYffOeHzVB932YGCJaDnqPr7Fn13DuOA
 u4FtfOGrhP5u0tnFube43j19UJYIdzU=
X-Proofpoint-GUID: otB_KA79LsgSuGBBBSFXsGdR7P1pgSs1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Starting the capture queue of an interlaced H.264 stream on Gen1
firmware triggers the vb2 warning about a non-empty done list after a
failed start_streaming(). The sequence change has already put the
instance into the error state for the unsupported content, and vb2
hands the buffers queued before STREAMON to buf_queue() just before
calling start_streaming(). buf_queue() completes them with
VB2_BUF_STATE_ERROR, which drivers must not do before streaming has
started: start_streaming() is expected to give them back as QUEUED.

Keep such buffers in the m2m queue, start_streaming() then fails on the
error state and returns them as QUEUED.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 2e37d10899b8..e9daa3a765ce 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -320,7 +320,10 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 
 	mutex_lock(&inst->lock);
 	if (inst->state == IRIS_INST_ERROR) {
-		ret = -EBUSY;
+		if (vb2_start_streaming_called(vb2->vb2_queue))
+			ret = -EBUSY;
+		else
+			v4l2_m2m_buf_queue(inst->m2m_ctx, vbuf);
 		goto exit;
 	}
 

-- 
2.47.3

