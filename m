Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462942;
	b=jlv23FvrvFHCrnCxVW92ox7wt3ACqNfXvjcMh5cYQ/9f9jcIU7QgiUUrz8k6T9F7r2H5
	 mtxLlxmzWWtPqKnYR4Q+/Qs4ljfXyV/VteVz4JetigB0mUnWYqeAYXKdC/fVWn/Gkx06e
	 UjOZNzMEocqsVtvDHYJgVNT5DiH1ijplLPtGrXRmFpWPGooI7YJ7+jFvrgPslnbKBBFIn
	 NZWbRLOdBTc0KWJmAmli3i9DrINLAM8LxZ1L4DNQidSTR2uTOAeIMa5j4j5jLXkcJP38K
	 oCjgZxz45V14q+gWUYO6tWmOg1J1FGTbuUi5iw50kMQDACtOk8gt1sJ5T71mAuWu17w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
	b=gHVoxKcbTPGpOI53F8z35MVyD1CuwsCNMDrG35sZn1Mnk79keILmA3DMocv3IkrONos7
	 6cn18jhkqQGrFC62+5TPco8voXwJmEebAMJYobj5a8rHBXrrs+fJI8+w2hLrAFocPKCpM
	 pjZdRF9i938a48nFxqpPupdgcX9Vb83r1Gh2QCW7XjWcdPVif+gkh0/wqtlvwb05ojT4o
	 +fwjMvOqs+ApHqfb9S2YSzfHPkG3aGZBOUUV7ezIhQYfCdc6oy4oG42EKmbRWV4Stq4El
	 5eZCQS0XwrEMKisejf+a3zbl7EeCLDMQchF9d41l7fNGpL9Mzsx9Hr+VVYnWxHAPAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b6lMTcKd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHsxCPyO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5BF606A696
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5BF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b6lMTcKd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHsxCPyO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6im92540305
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=; b=b6lMTcKdIz7EvM1p
	3FIHiA/Vs9duFo6Cc7Zm8qOy3iEQPHJD7YwRwqGcvsBNL+lDz1XBf3cwkQl6KBxj
	M+hbfvhDcBi595X5Uqs9zkN76F7UPPhNFHn4hU/ybVMs597Hs2nKA0Z8RAOcnfsR
	sT3r+Na8vbfB7t2fP9RWd7q9NUfBBQwSSGQLYT9r7ncN/MvtMgxBiHanKuyjKYlp
	+vu/sNwwVXFnU3B8xMLWh56cLEB4eUD0XMsenhBl5MD0hTy/ct1hmT0JSQGy7reA
	Vy17OUUCN/zAknOtXI/EkMwz1wwxxPKw3P/5ifQkTwJ71QSm5hhPYJ9TsTF5F9e6
	AiknWg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25ed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so43955785a.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462936; x=1798067736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
        b=cHsxCPyO79kJJdQ83rgY0H3B05+5dfC1j2fzCvNU2Ugwk85aTREN0V8ct7bhF0D6XL
         sRkx9t4K+EpA3wMNomDHskDzDRTzpk5nm/R6jS6vmUrX1LsawLHODAAt9BLPOjbFKg40
         zvQ7A8zprWUcX/yYd2NgaY+CRIR710E3yerQ2zaBCNcT3Ec60oMpHrmuar/jvMEgVh3g
         3Cyv7Sy0cppidnV3f88AlKdXLx+AHduZ6/Gn62ljUMlHB8gpSGVaixFg0fwufu1SlyHd
         8RMsR66TfBBjHJIfBrcg3sE6ta9cNB+2c7Pi4/hDbR9pQSKwRR+AKd9RCHBcISrnVZfP
         JZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462936; x=1798067736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
        b=HyaqnnA87/r7Y4usw40USdpA0zmzZA73hHa8db7eD5mDBmoXAVszi+juUDPrEId2gr
         yzyeDbLPdylxFIS7Thcy8Dize82xERYolzP+4VsyezF9/D8XERwSjYIe2DXz2PGTEdGF
         VEfsdTyk+YBv+uBiUUPdC9t/wFAxlN8e7Wb8qQBJ95M9wsvK06ljtdvMkZXO/uI0PIjT
         U5kheMwFI90AX2vFpwwVgLShhXR+opV8Z7g+TeoRAUHeKa4h4ZjaX6gmp5Z64BsfilKi
         cyFUPhWVwfF0M3rDOiSmk+7XHE6xfRbtpS7cnW/zP6vd3MRfpuj+nVoQPw18hOIr00gS
         /rUQ==
X-Gm-Message-State: AB4q+uH62zqGKkCGDA9z5Kt7JLVxOmiICH+xj1K/OBuSmMlSE8QOsN/B
	ZqCfu3POJGFQp/xtRp8IY7HymFOy4DLNObMz8lYS8zitzmFepPLTh+MfWYkwxsmJIpq8nWMRPP/
	obLHNUc6iRS8/25bp9MtGT4N81iOucOaXRMUakDNNQLXaDIPMgjEFD8Bo05mvXO1dFewdggQJ3A
	==
X-Gm-Gg: AZFdTZdHhGui8f22pqvI1oV8mZ9gVIWrLdcdoEUa5b/p3Hu3GhaBETYE2oqm1D9eNdI
	Za78NTSGEYVs80bmWLMhbsZlKIHXBqfuFa4/AzLT5GnsdzCjUyrP3sj8XkPFVF3K2ZpolGeB0R5
	6CEap/cgULKTcv1oW1Z21KJHHWmdUkjWH5Zumpw2Wb2QEbW6P8yP0chZdZA4qEDaqKHtSslK15S
	sjuSOXT1BlnUYwPFAanApFa8avEMkpTKmgxL7lTs0qWGzym0mgf9czuh6zJaLuMisaJ6Ld9OkWO
	D1AeyztfVAkA/mwonNiazeHth9iLzP8RMADZlX+ml0oF10f13BaJFC98abMuiuLj6UeTr42bVkl
	pfyimuY64nB2ugMPF/6KyE7jp7iQh4so6BcD7Do5/r4ZQtXQ3sKf+0hJJz4arkhFZRy9O9ACbff
	gve7PNQ6ODe5j4GeeMWfP1WR+2aaeF2Z9AsxNIOG960Z2A9wQl+BL/EhxEdYXrZPmKIMG8x+2T
X-Received: by 2002:a05:620a:2801:b0:94a:7c04:631f with SMTP id af79cd13be357-94d8071d66cmr653837585a.58.1797462935922;
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:2801:b0:94a:7c04:631f with SMTP id af79cd13be357-94d8071d66cmr653832185a.58.1797462935420;
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:46 +0200
Subject: [PATCH 15/27] media: iris: fail the queues on content the decoder
 can't handle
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
Message-Id: <20261217-iris-gen1-fixes-v1-15-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=cBHlQoTL7QfKtBX+RSgFfmT7Du1gK+JZzhL+Bmh7tBY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtsGqiiTB65T1HGZdbVmAGg2+0U9yTGlEFZe
 mLB5NRfDZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbAAKCRCLPIo+Aiko
 1eLDB/4ueEvkt0x2t8cXGyMIEq8huznGlcT++zftPmIYeoYSvo4M7TEu0v0ru0vSpIjLgh6K0rv
 JknpFRKa2LRs3bY/T8l9gkOxnEmX3X3Gcds/5X0VPAF6UivS5ArRqAZnMr3C2pe+mDBDvzejOgT
 bLjQgrzzeAN86n3yN2CdGPhtk6LXE1Cr5yLpgPr+s0iwLTaMJdX0EXJTya7ApReVdGkAi4/SzkS
 6CqcNYfbDEu3gXyws2rqcNyhEIyudA0iHu8aWiraFVeR5LNgrKRXYv4jBjbX1bsBOzBo4RgzoFD
 964SZOZc+BMCypTrygkLdI8VJQJ1ovUmEdbMCgievsCehCAj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyZ1b4TEFknWa
 LXTUERoahQruH65ubAKqoyxfFOE4XeNhxUDhQi99YFWl/AGX1Ta5r7VoidKB0I260SWitjEioQ0
 +N51lOWfi3kzB9MujHZndI6HfEgnUV4CvUQ30eOPVRq9/Vf/8Fqj0YaMKmI72yCmWts9cgl2oCg
 VveswPwzODfCEx7u4YxA5Sxc4g5s7wjdOO2TXFbDM7htpdMxAvZ/tT0gsoNNZI6y/aKh3A6wmny
 kA2s+57LLwPiJFcMSDFwKlkt9GKdotjfh8LdQgwYffLfeeYeVtFn2AZ+TE7nxWB/fAVK+xBtdHB
 QTKq6Ac5jP2/xaVjnp2J3o2Hpad+i+hrHJM4KABmIb51N6rdEOma00tarG8/wCu+oKYGkKv2XoF
 DN6RmGs5exQOSk0onrAYyC1LJoHU1I9BQ6J26C6LfjCFeudKq120fvZ4CTnJ9jOn6FGHlgN4d0X
 vP40vVvUfILEHYCqNfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8ZADes6kNCVx
 6mo4mkoAQhMhhdxVP0qxdqooCLhII5z38VI79+hKxtcWnzkinwdIuEOrQeWecp8sG1yX5LV3Qfl
 tTbFC2krw8wK+mIMvS2pY2zwvkTBgAI=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b99 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=V_pYxTdN2Q6acdh5KlkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 4KfvGdWc2Wk3q9UXVmNfeIQlft74n0g1
X-Proofpoint-GUID: 4KfvGdWc2Wk3q9UXVmNfeIQlft74n0g1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

A stream iris refuses at the sequence change, 4:2:2, 4:4:4 or 12-bit
HEVC, or interlaced H.264, can leave the client waiting for frames that
never come. The firmware reports the stream properties, the driver logs
"unsupported content" and moves the instance to the error state, but
nothing of that reaches userspace: the source change event is sent as
usual and the queues keep working. FFmpeg then waits until it times
out, on RB1 for interlaced H.264 and on RB3 Gen2 with Gen1 firmware for
the HEVC RExt streams.

Mark both vb2 queues as failed, like the session error handler does,
so that the client gets -EIO and EPOLLERR right away. A player can then
fall back to another decoder instead of stalling.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 7d034d71faed..f3a1efeb29d4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,6 +170,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index fc02e1368860..30a73be9e2de 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -657,6 +657,7 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			subsc_params.bit_depth, subsc_params.coded_frames);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 
 	if (inst->codec == V4L2_PIX_FMT_AV1) {

-- 
2.47.3

