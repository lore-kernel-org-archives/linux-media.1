Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462956;
	b=ObJshJI3zdtYE7oSOFvY/6Tq+PfrAULQP1lFQl9V4Y6nKrLY8TAEP2pZqocHSetvF6R5
	 p4Mei8QCziIctAUTWwPsgRbMQ3GkNnatuvJgs0JnRlA1tMe+TCBG0ISYj6TjjBPEvmN4a
	 rXMzMqRPKexTm55AnSbhSNOEMzbrE3bn1XuHPxU6dm1rLWtO2ufDX8sgP97Cgrr7wRaCF
	 D7eW/we+kj2iOh54xxRuJR0jbIqIzmYMH2kmIZKrjxUGjRE7KdLmg6H6d0jM/FkgzNz1H
	 YQumLP6esz29/pkvTZ6E2sSBGYli1iIRdVgkTAjKS4IL0gZEBSTQ42coYdBo7Eyb+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
	b=cuLFTFMjCy1Sra/Y+WaZvPfB0TOFdzRGCXAmYqOesWhUBKkQHNRBHfMdgz2CV3xogkr9
	 w8zLzqAw+ih5OcaQaOJg/R5rDriaJd2PP5RDNiCRUMFadDmTrd76o4Gu/REUdmNME5vys
	 kysHXihjxm4UHs9E+tudoJQAHeTTL9NtQQTB25Dup01cwFU/rqkRkj1Em7Kcqx/KUgZCT
	 YrZSyepPIcBUCnpuzLhsl8A1lx94gjQt/ZYL9t34kF/rwNS4kZzGXy1YWmliwLWp+wAcu
	 ziixAdcNhIQIGPTCAQpVecaeELB4wQ79jC/NRb2tZL0RzxI0iJhAAAUuz+vrMXH3hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMlvnIHm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HcbwrQYf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12F560A5BCC
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12F560A5BCC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMlvnIHm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HcbwrQYf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ZGQ854766
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=; b=pMlvnIHmhAKT86m1
	RcO2yjPS41zau6P2xdqmy51q1IYW8zBON6thrH/wWPCaK/RZHdN+tsHzrvooewbI
	/Nv04GtOtIKr8EGg2tHthbWB3legg1rDSwLj1rhCW+RJMv+IOnJkGVm4976+kRnH
	TrWb8KCGjlm3XAd6xOeSGXUMORRpFyyWTQ71pocXuCC9zpULgpGq8QHaGKG1FExK
	o/RTSDgR4ASDdPU2+l3cpu8FRM6oST/7wkr2MPL2C2DGdw5D9Mhn3BIPQ5+V8NQX
	vshUfYiOoVmy7tOTDnyJo2BNEQ6mVouTLleIzzg1uVL7mZgArrzcVx9ZS+VU6Lvw
	7uyHQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so37899685a.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462954; x=1798067754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
        b=HcbwrQYfk2/kxGnd222U5Y/0X7rzX1+K2f50/a3BI3aBurFhr+XZ9Zsb0aOrsciAGJ
         QsjuOcTD0cW+YnK1e9l/68FPFdXRyhZebrI94epP3Sjwyf4OIFocqa1QObi+kdmI5Maf
         J/8b5GACvqYYspZheqn+l7uPC7nZ2UkNh23iLIL9ekH8xytJ1n1gJzwKZG0AuwPNP3Cq
         faya6F2ykdySim8hxzWdBSy3Fydb4ZEse4xJ2wpX8C6pMl6wp2avFCfpJSQXdRYdqsJR
         QHlFRFp6rFeKGJ873mA8ToR1Yv682fS3F8GMAylR6BdmWEd4pR+SB/Si3F5m4Hh3X27H
         Bw6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462954; x=1798067754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQz34cqVPiROcbUidHirQXlGAwpV510IumRFbCMrhX0=;
        b=t7eXOgvCU/DYBGm9cF0a0Lu7Jq1+mxcuWEsxLUNUqSMt17olETs69jXUkCkjtlJHUt
         M13QbBzykChqvZRfm0Lh5MiIui/H1cigD8xdkjEThrkOaeHObjD8rFVq/c4/JI8Pz/fU
         +TEz7qOUJD0KYLIPgFDqcdKiuaRLWT/om26/KNicWN3pFpY/D/QbGdH27GFs9FE/Le5d
         4pbV+mV4usfDMMUQBnhuroCtORFtvw1Lb0RHDr7myRT1Foa3szixxnhmP/RwoM6cgzqf
         dMWwuPp0AEkQRr3tL+RmprZ1hrnsEF3Yll+BFxLLwaSWegxEIsx9dUzTzrTWFyhaFbb3
         WNfA==
X-Gm-Message-State: AB4q+uEyjAfGnxMEa8pbsReqNGWhWxYKxK118Z5b5+sgVjdiJr+fMcCy
	ljS3yR/jAj556gXXJkvUyoqq73ZPKQZkBjCvasjbvRZi5QZjaGE28BRAw43uY5kJ+T5vocveADK
	wg7SsfnSfcfHcesD9pLRNjs9Vd6roGDUVSs2yswUYzDhbn4DxNOvewa0hw81NNb/o4w==
X-Gm-Gg: AZFdTZdkDcfKhPHZPA6ZAMSBM3LPH4M9mtHDlXglTWk8CdUzyF0DzPrRKnVOUrruqgW
	xmU2oMKjZgbyFR5LKtrJgvorge8Soeba8wn1F3t6cBmPBacV+S7w+R30npMwnni2U2ghBrMKErX
	MDdaLDeYLUj7KJbsoDNoPWb4EP8d4Rs2cr3xTuxR72atgcXf9ZIpFtuwWWKwwwZVC+oil1/zrSS
	3MTaoCTsdgcpjarjzq5zdvtrFt34kc8YAwl6C0JY1KJPJa0Fq0+8Bh9kd3oLhyRShn6tHwIgOz+
	EBn+Mhg2ea2OUY4pYv0tqMCxSolYGBJSntFiF7ohKON2Jfx6Rhk8/b24awTeixgRpqjv0gjgPat
	PIMxGh/zVtxDcqgoQ+G7OZL5i9DRVoIWvTP2raEkGvXJcWGcxnWsbYhMy/8RG7SyuDtJcrKqshh
	bDElfcR7ADp4golNH8f0vyPzAen/33sud2xRSVzUfJlYmjgCndJ9VHyYXeWlfgJGFOeTe2cwgS
X-Received: by 2002:a05:620a:4112:b0:93f:309a:ba5 with SMTP id af79cd13be357-94edc275290mr77870685a.47.1797462953966;
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
X-Received: by 2002:a05:620a:4112:b0:93f:309a:ba5 with SMTP id af79cd13be357-94edc275290mr77862385a.47.1797462953363;
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:54 +0200
Subject: [PATCH 23/27] media: iris: release internal buffers before ending
 a Gen1 session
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
Message-Id: <20261217-iris-gen1-fixes-v1-23-8ee658176c5f@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3618;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t2sXJA44XaAE2zcx29fVU6M6JczLH7pqGMEiC10tQbY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydPEvt283F4T5hE6oma5xl0VwV3+QTPahC5nm819pz
 s5XM2HqZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE7imz/49SNX/atjNdUPHB
 ZOHbpfEHehXOn9wvsy15WX9l4L2jdtvyHy7e+Fhg80Gm9wvWKipzWFl9r0qbWy48v1X5WuulWVm
 XpvfLNTJOYGOMnpGc029t454avHvJ/wdKE2WP6WV2WGl4hAiZqC0K7ar3nTj/5e6KsNKsZiGWNw
 1/ehILve8bstw42zZ7cqPlo48TVmhIrJqwLiskbXvVl9kLsvs+SjBZSC3hTZvdLRKUHRW1rzOl+
 2DNrEt535klG1Iy5/UrdKdrTrxVsF6mpzdC43rFZ451AtY6FQF9pyNfGM9SD3eV/Sxft+bH2VVZ
 /2e8Tcpc2K+xpSrFOu/g2Tf76zWvnU/MYjiWc+Hfo5s3AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: lCHwo69lSFwICjPBOSNac7pIwTOS5Ozu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3vEcnRYpJWCM
 UHyZY6P3yiG9HRz90pwmYGdB5w01cQLewk9v/fce0ZTMfkowokH4zqoDG4GzxHl++5PddidZKeg
 7/L0KOiarDlO7FbxYGT1zBIn9ntNFuc=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231bab cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Rz0lQbsa2VGvP0_A61gA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9PVkLdfkLCIg
 S+GyQQdGXwubsX4074v2ZdPMPhnoOGfV+Ric8Raaw7Jwmlc5NrKqIqr/bUyIX3TuIuT6dkQBU4N
 EkuBd3Iv6YtVxYESijtbqyTcx0+Hwpw/2gjtZ4e9av38CeoJVoJdGtn+aqzeSgbFtjoVUemj2jP
 HCT3HLtXn2YFEkd68nRzRpe3gkXwnQ+NvhUbEDYA55HUbIkHCZkG1ejWK39LjteTfWHpCB+BE5m
 Dm1ybA8fDVh8s1te+GdXZG37rxigpNutpSu9Vt6gZ3k46A+AY6eYSTJ75XwjqcFR3bQUx+B1WLq
 /33g/76yLsYcaxtGV19yW1fSijDrdPUjXTz/kZRgsj1j19+pSFEA4J8FR2lO2n78EPD1wMb1pID
 hWi5tdTJzFJ8m9Evh+QclCDiYXZdKOdHzomzLBE03Igks2lilyLs4p2zQdb3V8oTxTD035iW5Og
 UXtQqIdTLZcZDhjzQDQ==
X-Proofpoint-ORIG-GUID: lCHwo69lSFwICjPBOSNac7pIwTOS5Ozu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When a Gen1 session is closed, the driver sends SYS_SESSION_END and then
frees the scratch and persist buffers it registered with SET_BUFFERS,
without ever releasing them to the firmware. The firmware is left with
references to memory the driver has already unmapped and reuses for the
next sessions.

Release every internal buffer the firmware still holds before ending
the session, as the venus driver does on the same firmware.

Fixes: 73702f45db81 ("media: iris: allocate, initialize and queue internal buffers")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 23 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  2 ++
 3 files changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 949b7fb7fc69..73d9212ad020 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -746,6 +746,29 @@ static int iris_release_internal_buffers(struct iris_inst *inst,
 	return 0;
 }
 
+int iris_release_queued_internal_buffers(struct iris_inst *inst)
+{
+	const u32 planes[] = { V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+			       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE };
+	const u32 *internal_buf_type;
+	u32 i, j, internal_buffer_count;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(planes); i++) {
+		iris_get_int_buf_tbl(inst, planes[i], &internal_buf_type,
+				     &internal_buffer_count);
+
+		for (j = 0; j < internal_buffer_count; j++) {
+			ret = iris_release_internal_buffers(inst, internal_buf_type[j]);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return iris_release_internal_buffers(inst, inst->domain == DECODER ?
+					     BUF_PERSIST : BUF_ARP);
+}
+
 static int iris_release_input_internal_buffers(struct iris_inst *inst)
 {
 	const u32 *internal_buf_type;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index a2e90cd05dfe..996cd38fc800 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -114,6 +114,7 @@ int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
+int iris_release_queued_internal_buffers(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f26a68973eff..a84c16fcdb6b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -143,6 +143,8 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 {
 	struct hfi_session_pkt packet;
 
+	iris_release_queued_internal_buffers(inst);
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

