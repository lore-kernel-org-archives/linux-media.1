Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579052;
	b=hNp759pq7simnUkvv9Fsyj2qtaI5eufVxZ1GKPoMbTxvXgbVBnNiTjZaGOmryymSqXqg
	 EvyUQhFVCnCWrCu4L8A0D5ou0N7WOH2EK3vJwiyqfHZsce61/a5mIX+EYTbxZ73659CUp
	 IzWjm0nlfKEs2w6sw7z7pXlISfrSD3j0CKE70RqsCD9n4KWpaJM/p8gMbtYSaFmBwg7oS
	 X3vT75qX9TJ2X9m7U1EKPBzCxpBy5gqVYTclJ/wGihAIsfLFV8IYuk7Kkq33ZE1iLmsyv
	 qOP/a6214GzYHUc1+EXpFXsk50suunMnbQoMk0ubgM5GPBthg9p2pVQrGPhs5S2WV6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
	b=UTnaXgj8JLMoY0vIzcbCxWLUZuM3FWurtqhQO3obA8TPddxOsCSoISac0bQIThw56Mbf
	 koXA4NFLtG46iSr9hJ/a5NwHlcf50TTNpyaz7q7Z3O2W16mB0lt8JdSSmIVZi1ojlOrMp
	 U/YVMYKZ4PX2G1aactDhHutXVxIshu2WW/j29U1Gur74DjNinDRV1OPpPZ8cIS5SrJZHg
	 91XfS3fyIEMDLWYZMOGZAM1iT4Ogl2Y4Z46DKMcUCmaV7RJty2tFDS5fKHHUK9arpN8+6
	 uWeCi2dpMcNHI1sOFJfI+pizG8loo/TinEnO2ttSCApg/Wzx3Z1ooRxmY2hmXrWfeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NWWs/hcP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED466606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED466606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWWs/hcP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pu3Y4064060
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZyOILbJo2jYpA4jI3Hm1Jn
	uF0kxH4zUBLFepX7P+lgI=; b=kjAJxVhjAbb4gj9Al5j/Gc4KjH1CHlaAyWfZCE
	nnSxs1/zQzDmyQXsMkdIuTHia0flVRtN2/fkbzn5useeU5HK51FJ48IkQIXMZxOU
	dylaCgN+amHdQ6q9bwtg/TJd/yVYRHm2HjoFRkAS6/XxfKuIrGz+8irM7YmELcIA
	v7NoB4hAsRlmY68FYZbjlrqVZ9Ie2vxG37QMI2ZSVdZqgFTCeCwiNLUPkcKz9tgh
	vMjTHzEYF8qynQrkUs2H47AoL4BaYyZX9fOUYjT+TbsIw5WVC5pDABhRdnXYhphJ
	7VGoMUP36a7v6CA3yopxErairNdtjeMWAY/8eZnuPIL8NPAA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8r4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:30:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so15212035ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579049; x=1798183849; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=NWWs/hcP2wmcvAJbolkfZHtOgKgi8qJRNZae5x2WrsDHsX/OdtCMqRhL5bTnbhwmBT
         XBYAa7u5C3Qw9FWW8FWlyOV6X+mHtmgV8pYGdS5Ufcy5kUVzemYV0ECa2JnZC4NkfqZ1
         fkYk6sMzO4oPIw8kVihM1ipX8N2svT+zWBLngmQQ11blimy2kvrWw5Ae2uZ9U0vVQMly
         i9Wubr9QQkQbVVmp481Il0JcFLcsIfbpQ3Ppmr9+PwIomRDUyG9DUMFIuzBdrl6m9LO/
         eopFDICwyJQNng4b9ESO6z36LUi9b716URq0lT15sUzUg0/4hk/Og98KPEv57yAMHr1m
         6PGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579049; x=1798183849;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=UPT4ka9ZY5cGzsd1UYdgVN9DwYVPipseFOk+J4rIeO8K2jMVtZvTgw+k1joV/AOBl9
         gcOG/ueQNoQYVJZFuVqmgc319xRDW5y85Ja/eAcTDKEffTrJV+OWXrKWZ/bf7rrj1Ys2
         5rJj30Uw0QjsISZLkp+XCahQs8o9rETBFI2f9sx4mz7JSViD4rQre8/nHftFVmv2N33C
         dEdZLG6UdDFbeqnvzjwKw50/MezfPlIX8f8cbeABCSg3+qfwkyaLk3H8xSEctwhYJwTJ
         SFHVc53daibPVhnXh20cOczho+/aIrdiNA4mliQ/Nvb90zviB4R6B9BTLyNmHZNpSfNH
         TYUQ==
X-Forwarded-Encrypted: i=1; AL+hErFogMsOD+HEJc7PDEX0Tn9Ir5ojAHVkTJ40pWDJ6VJx5sA0kRjf5Sk84OyI43bEqWfbrRRupxV6u9dmzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVwVGQMo4mGEMe2kpNWN0POGYm26WRtkRStLOaOO4UQma/bi0P
	orr2UhknqvfB5y6qreijGdECxaxeXN71evEIY0sLdKrF25Wm1f82KIcju8BL76rPgXthdTDopFQ
	mXTSaMHSkVdRgknUYQbyL5GEYXb3O9VpiUKvrt+f0dOf7fGIHwj3SP50NWvvPMF+D+A==
X-Gm-Gg: AZFdTZfUGEYfaKzOIHNadkqyYCAlDqamWbCGBDGTRHVGh0f70gZ3jzbFEWJ3MyQ8ULy
	IzuyqBlzdPjt1+lSpqi5OqMHhlPE5G5dOcioOlNRNt65rGixX46dfkL+fuHHFVFI3ttKkNYTfV+
	i3/v2ETiY9OJF5SbnuFBmnakAb6wGQSA2M/RAKzxn509At+RHdFTbet1ElwYsnEGW8m2CiN2Sxo
	jDZrS/GIf59LmNYd4oY7L7gFiSYf4QzJmGSQCLR219LLaBKvPY/rcgzNMDd7l2hmFYg0mXbW4UI
	XLuiQZ2GWKUadfiunvjz8wjp6hOICayxoHU0rouRBWAyR6B30PBMYoylytwPmksWlaS7853PUKZ
	77yjW3dbyULQxSI8HIbeC6hCyHSIy+RWpfLMb4ac4PT8sTOTsiGvaP/C/A2M9a1vUhp1Bonbznw
	gJ9bCLB2h/Yuxob6OV7Q==
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184845ad.54.1797579049169;
        Thu, 17 Dec 2026 23:30:49 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184565ad.54.1797579048679;
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm52949905ad.25.2026.12.17.23.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:00:33 +0530
Subject: [PATCH v3] media: iris: Fix VSP clock calculation for high bitrate
 streams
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
Message-Id: <20261218-fix-vsp-freq-calc-v3-1-6a41798f758e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABjhJGsC/22OQQ6DIBBFr2JYFyNDQeiq92i6QMVK04qCkjbGu
 xdsmm7cTPIzb96fBXntjPbolC3I6WC8sX0M9JChulP9TWPTxIygAE6KguHWvHDwA26dHnGtHjU
 mspK8rEqpOaB4Nzgdoc15uX6zn6u7rqckSkRn/GTdeysNJHE/P9/xB4IJZpRRaISkgsHZep+Pc
 9zZ5zOPA6WaAH8Rgb1HA0SRFMAUPzaghNgRrev6Ae/ScM8UAQAA
X-Change-ID: 20261005-fix-vsp-freq-calc-19b967b79e62
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579044; l=3901;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=oBgscqY1ZrR1y1OevMWEpwYmdxyHZVjYalMaNbnBtfc=;
 b=cCtBPDstzrx8uwcdmZqkDaUkNVnYN5jZMh80tiRj/7uhjOjTac7ZPZzAmvWLsyOsjn/rSpYoU
 h6vfp55K1LFB/0sTyDtYznbqGXwKcvNUEuQcuM7v8fuidA6+TigUnEB
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfXxAFBVOiozp8j
 sGCkTMpamdobNUZTviaT2LaQNVzCVRPvvomz02xP9mAtfaV/hyv7ac8NvU/v45ebY5X2in5Sorl
 LULt95UtlUcJa2Klajxjm5dqoko+4gM=
X-Proofpoint-GUID: Zom2UZRCurtJyu5MQucJF2T2m_uT6JAp
X-Proofpoint-ORIG-GUID: Zom2UZRCurtJyu5MQucJF2T2m_uT6JAp
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24e129 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=F9NpsRl77teAfgbx1k0A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX7Bt8W4489FzD
 32yDE1BldtcLUXxGGxgnZQcGOc1bzA7lTqG7bescJfaH1tseSAgzVqufrkHApNCg2UWWn4pKFf7
 yfkr5YFi+gYD2VvYWTv40k0QXXhI1AILrzXPjdrCYhmiasaeuSPMeo4JoCVp8COmMP4zjyMVJId
 zRUitURCZZutI1MCsLLH0kjZT52SzjEa7R90ivlGmMMwwKPbjKvRw/uo+7JHG8CKwfrmhCYxdfy
 YBTn/w+gJM7HmMwCnwYdLjWKWwsaQbwIa+L6whzAVb81Zn8l2V2UUvgITZ35S9zJc1FX9AspkR8
 TyPjrm4w+F2dKozRX6iZIixvSEnoZubJ4WwIDdbHOgvyOcUPDAt2SjUmzRM7seAaGmp4h2S0mXB
 30Dwf9BQltZArt65xwpzbSpmTncrEnoOeQs5qoBH7pqfzak1rpECPZsgbJAf9/RALWOjsQUIc0d
 LM8aJn3z+vff3aVDZEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180029

Frame drops were observed during high-resolution streams decoded at high
bitrates, as well as concurrent decode sessions. Analysis showed that the
Video Signal Processor (VSP) clock requirement was underestimated for
these workloads, resulting in insufficient clock scaling and reduced
processing throughput.

Update the VSP frequency calculation to more accurately reflect the
processing requirements of different codecs and bitrates, ensuring that
the requested clock frequency is sufficient to sustain the workload and
prevent frame drops.

Fixes: 82b96a8d8d6e ("media: iris: Move vpu35 specific api to common to use for vpu4")
Cc: stable@vger.kernel.org
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Replaced magic numbers in the VSP frequency calculation with macros (Vikash)
- Link to v2: https://patch.msgid.link/20261125-fix-vsp-freq-calc-v2-1-9825a64d2a88@oss.qualcomm.com

Changes in v2:
- Used the configured bitrate for the encoder VSP clock calculation (Vikash)
- Link to v1: https://patch.msgid.link/20261006-fix-vsp-freq-calc-v1-1-53532d893852@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 39 ++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..f077afcbd129 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -31,6 +31,12 @@
 #define UC_REGION_ADDR				(CPU_CS_BASE_OFFS + 0x64)
 #define UC_REGION_SIZE				(CPU_CS_BASE_OFFS + 0x68)
 
+#define VSP_REF_BITRATE_DEFAULT_MBPS		150
+#define VSP_REF_BITRATE_VP9_MBPS		70
+#define VSP_REF_BITRATE_AV1_MBPS		100
+#define VSP_REF_FREQ_DEFAULT_MHZ		480
+#define VSP_REF_FREQ_AV1_MHZ			533
+
 void iris_vpu_interrupt_init(struct iris_core *core)
 {
 	u32 mask_val;
@@ -454,9 +460,24 @@ u64 iris_vpu2_calculate_frequency(struct iris_inst *inst, size_t data_size)
 	return max(vpp_freq, vsp_freq);
 }
 
+static u64 iris_get_vsp_ref_bitrate(struct iris_inst *inst)
+{
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP9:
+		return VSP_REF_BITRATE_VP9_MBPS;
+	case V4L2_PIX_FMT_AV1:
+		return VSP_REF_BITRATE_AV1_MBPS;
+	case V4L2_PIX_FMT_H264:
+	case V4L2_PIX_FMT_HEVC:
+	default:
+		return VSP_REF_BITRATE_DEFAULT_MBPS;
+	}
+}
+
 u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_size)
 {
 	struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+	u64 vsp_bitrate, vsp_ref_bitrate, vsp_ref_freq;
 	struct v4l2_format *inp_f = inst->fmt_src;
 	u32 height, width, mbs_per_second, mbpf;
 	u64 fw_cycles, fw_vpp_cycles;
@@ -484,8 +505,22 @@ u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_siz
 	if (inst->fw_caps[STAGE].value == STAGE_2)
 		vpp_cycles += div_u64(vpp_cycles * 5, 100);
 
-	vsp_cycles = fps * data_size * 8;
-	vsp_cycles = div_u64(vsp_cycles, 2);
+	if (inst->domain == DECODER) {
+		vsp_bitrate = fps * data_size * 8;
+	} else {
+		vsp_bitrate = inst->fw_caps[BITRATE].value;
+		if (inst->operating_rate > fps)
+			vsp_bitrate = div_u64(vsp_bitrate * inst->operating_rate, fps);
+	}
+
+	vsp_ref_bitrate = iris_get_vsp_ref_bitrate(inst);
+	vsp_ref_freq = inst->codec == V4L2_PIX_FMT_AV1 ?
+		       VSP_REF_FREQ_AV1_MHZ : VSP_REF_FREQ_DEFAULT_MHZ;
+	vsp_cycles = div_u64(vsp_ref_freq * vsp_bitrate, vsp_ref_bitrate);
+
+	/* Divide by 1.055 for VSP FW SW offset */
+	vsp_cycles = div_u64(vsp_cycles * 1000, 1055);
+
 	/* VSP FW overhead 1.05 */
 	vsp_cycles = div_u64(vsp_cycles * 21, 20);
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261005-fix-vsp-freq-calc-19b967b79e62

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

