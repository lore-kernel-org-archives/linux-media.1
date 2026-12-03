Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316832;
	b=Qd4TSgoOow0IqOmfAAOUPwwq7u0G9oze0/aE9mr1C9VLsn3B/TWoBP71jmZUuJAxKL7M
	 kln/JPZwfIGrvx8dXeJaq6YRjYy/Tj95tF7lIltbAyxIn56TNCS/q1dgIyNhoDaF4mx/i
	 9TdLkMlWUOZxtXUcepqqMkfm8IPZ6K00F76gPuuGoc2a8HjxV1s+z8Gej//BC/YAr8s2k
	 JalKaMX1KdxkP77pWAx1AFrZ99po4VvOzul7S23Fj15uoTGWxuHJ0WsSdxdTsWh+K5NAm
	 QFpKF0EHu6ZYpU/r1etVo51D4D3ypM0eSM3gxg08J/rOgHuClMLwZg2tD8ajLqBMGxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
	b=2NMbIsdEhA+nIXSnpVaIxpZ9RXVPUo7cPafqE/5a+QuZdV6e18gEWZt3F1pdnGyohrpO
	 5x3gSX6ipy0BmBfqyedOFsTA18ChV3BBsmbC1qvgvWDYk7Z1TBVgkS3xKj05MWVWowcAQ
	 PbuYPxdp4WUMgw4gOalPt5Tcd/i6QV2Q0IphHJYPkPv9yVFVL/OXdhLI/sueJYWiMpDpR
	 WtYjiRLKmwfFYvYEJeoj+xMxBh1ftRcuI86YrJiH0dTGERrtEUtxg8n8P28w+Mdvp8Ceg
	 V7LJJDdi3LpFYa8tB5GeRxr9tWEcodoBTJ5tKUywMDKk+bYYgLFHdR6bzeBdl0k7/xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeBMoU9H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5H3WmSY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7E4606A6A6
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7E4606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeBMoU9H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5H3WmSY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmT4n3918692
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=; b=LeBMoU9HbhjVR3Pg
	lJY8CYtaTAFAW9Q1U/sL1/Nw76g9uiW2Y2oNBFTtNZVCTOuUEPFRFwHckwW7en0L
	BgppYgw10Lx2epS0lZokqd33AFjlqt2mbnLzt4m5+Vi582q+2bL7Cznc1jMepS5o
	s+C5mmZ3sbIVqaB2OHsYvJduc4Sd0P1LIeTYiwF6YEzbnpHLxddU1yHR/+cpkaCu
	z+BZzQyGAJZqeSV7UN+8RUJusOlFnz29PmyWtlGbpVtZrgBy1SUMAzm+pl+ZQ84l
	hIgew2EszDqpfpy+BJsgIDxG/xybs/0/LbxRPSNWIBN22Pq35QZezx0zUKqzJLS8
	nDkZKA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq1837-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd972129so460856d6.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316830; x=1796921630; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
        b=O5H3WmSYs8BrBT4PZv7ni7HA0ddW92rrYQPOMdNEhOe/MLf9C9lhIL4zYbnhN0Kar3
         HmA2VVjn56IIEBcLAyIZ5IgAv+6idd/jKO/bJu3yGbrvAPggecyFyp2KMhRno8hHYXwM
         dNnWXHBBf8rBuJhGhf8OcDYo9WKGfYiR/2fyqpD1wAP+QceMi4E8OopLeLLuHqCP+DhM
         5/Q9S4JIzaHYhKaM+0dZMG8e9WPGJYNroZHzPJyPI7o6NC4lpBB30l7qbxWok3MapZox
         VqVTkzoz5PJqSjkl/DTfST48NQkf6F8paVUuCOEd2t/mVnEf7v4i+T8agRnlF2fQkash
         2EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316830; x=1796921630;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
        b=tREeGmcdM28PKpZTl2C3gVveCdFfMudXNQ0rxIwsUH+YUfX/Y5ke3E4C2/KpB4IfMl
         W4FtB1mEJsuPM/XkGPlm1ZCZh2Rx8zCmn9HdfvzGHF1zGaHVSvrms6YjNpy9h+bpInCL
         b7svC/Z6pf5RY3/IAjuyESUnBlitq+r+2I0SS8BXgX15zjyYo/WLzrk4ho21wbSSsOqc
         dQbRDkwNAhVNIrk1NTovLuzY7J8RRm9WrF4HUlhBXUNNzgLDXJScmR4vXE83yt1wRKCY
         PI4WVwp5KHpp3XZOt6HLqzecZxCrap3mEEj0ReX5Su0NRWJfMZ+qLxWTKUYdadj4PAcb
         UzUg==
X-Gm-Message-State: APuU4Z9r/pBvIH1iEopFZVbGhfW0s36pQsnwae1KEFgKx+6dZesB7BoZ
	7171aK4m1uWDt/XyCzq7pX8mqH3ENbU1KTZhbVwYxtb6gx1vPs0LiT4xV+GxLC/INPdl7OCfJri
	qUl9OY49KpPqDnETIcEymv4wttj6x1Q/V1smTe26JeRX+4jKI7PK1UTQTtjly+B1GyA==
X-Gm-Gg: AZFdTZd09EVoyCy2K3OG1PKm0/xfAyU0l7Qg1aIRRpyUR/wgbYiT7F1IAyn7cNIOuH1
	FBSxZDN7LTdOQhqNA0i0vhM3ixajy1GceJ338dtYDjRguAl1PiOom9YDEj1LzK9UbQWMIb3HekV
	0ifJIKEGTSv11w9bbB0Aq1Z6W9bRB24CywzYBQnefjdXQEcwiHSlxL85XD13oZskhfE3QyB8Hi1
	BxnPl8nC4g59kKg2hX8IYxymjJnuO+FrkXybhtv8kOZ7jNsMrrayjFk7IgEzVnrxtvb4+1N/tJi
	5k6ajX9775QKF0KnRp+DgP7/HO9sm71yvbv1he1tlRGe3wCM4zetF31KHyobHyaB4fvGUJKKuz7
	WfnhRo9zrIPmG6oKjHnT4BLox2IN3dgx/jo51IMj0mJGsziSa84p8vZ+KC+g1bYSKcn/YrzzR2k
	Rkf6L0FcX80wg0E500mImS7cL+vRyWB1A81bLMKSZXYC9WsvfNFk5ROWRsaVIpX8pmd5M8dj8ob
	HOcNVNFjwH+B+XZDwgHysBBQYG+
X-Received: by 2002:a05:620a:2a05:b0:93e:942f:b8b1 with SMTP id af79cd13be357-949bab0eb61mr8586290785a.64.1796316829737;
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:93e:942f:b8b1 with SMTP id af79cd13be357-949bab0eb61mr8586287485a.64.1796316829238;
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:48 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:42 +0100
Subject: [PATCH v4 07/14] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4OQXAFTzkHzD
 ZEOOViC7cy7JYgwMDS1eVZSHe6yxCnAASi+ZbQfwPxNCCRVk5Ca8XS5h6ZZobaT4xXLw4hvCg1u
 Gfnl6dv0PfK0cdoz1JkaVDQFlAd+2dM=
X-Proofpoint-ORIG-GUID: a7MruFWAFZDI3My--CsE3Nu85b-kzk-K
X-Proofpoint-GUID: a7MruFWAFZDI3My--CsE3Nu85b-kzk-K
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b119e9e cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=uYcjsKY6Ai37ZVY45MYA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX8AOWx2XImP6K
 SyU5OB4sYmKiM0egayrbHfIzmjwuhOoT5BzpDqz3e7eJG4yLeez7Yb/uFLB8zb0GRtf+3oD67rm
 ENgl0+ri9BLYn2621ZvMBALvkUD5XxAU2DevVYSAsRB18JquVKLMpWzyT9fRQLTlSDC6ATjjh2E
 KflKHbKCrFuG25gSMAb0ci4Awj16AP5RRFsFe76GqY8K4h/cAGTBJwJQSibtWLUyxAb/1fCWakk
 Ju5OH7ML6Y6TqttDIjIezyTz7+PeEmLjZ1G5Z97PiJvD0hj61wa/NH26ayzXwBHOazTKXFu4Wlp
 Rx9XTUGPqdCD1wgvLHcxg8bs/ENWMhqEruwmW9u+9lbZnZIp2X1swFKLkhTkZsTkkENXqOwopas
 s/lAjwCQkiYbrb8cPKEUaoKVtDYPt9RaBSY2hVXG7yAYG2wwmvlg5v1lBHbn7uaNp+1NkTfHceq
 wNEUlub+pqs6SIw10Zw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
on every start of frame. Implement the sof_ts operation so that the
value is used for the frame sync event and the buffer timestamp, instead
of the time at which the interrupt happened to be serviced.

The register pair is latched, not free running, so the two halves belong
to the same SOF whatever the read order.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen3.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index 5dce6f722d05817f43341d22560cbe32def08cf0..5da77dcd3471033525f6fecde547892fff5965a8 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -118,6 +118,12 @@
 #define CSID_RDI_IRQ_SUBSAMPLE_PERIOD(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x34C + 0x100 * (rdi)) :\
 							(0x54C + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x394 + 0x100 * (rdi)) :\
+							(0x594 + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x398 + 0x100 * (rdi)) :\
+							(0x598 + 0x100 * (rdi)))
 #define CSI2_RX_CFG0_PHY_SEL_BASE_IDX	1
 
 static void __csid_configure_rx(struct csid_device *csid,
@@ -391,12 +397,27 @@ static void csid_subdev_init(struct csid_device *csid)
 	csid->testgen.nmodes = CSID_PAYLOAD_MODE_DISABLED;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 const struct csid_hw_ops csid_ops_gen3 = {
 	.configure_stream = csid_configure_stream,
 	.configure_testgen_pattern = csid_configure_testgen_pattern,
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 	.reg_update = csid_subdev_reg_update,

-- 
2.34.1

