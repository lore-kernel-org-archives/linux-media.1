Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587884;
	b=QRoUYKtxIP14YgcIDb+2B2CYl252Ho7aofD1a8kqzkcImdi5fBv4N7zaFiz/X/WAb7kM
	 MU08bD7RZJ8NBtGaXFQhXXTjNdprDBYNFnkL5dkCnw43ywCtEi98BOER5zPG7OTKoKMRm
	 OuMn4dORwmPQKPbbjTApyrQnVKgF4MWoOHFOnldq0oitmhFdpRyKoPqlWCLkSP7GLSeNA
	 16nWY5w09KWbdpqa5//thxbKQ3c/TOWlP9yqgbzZNpJhNj+qMIgYWUYYNM1KtEAWnDwFC
	 XCQSfS7jeb0IA94b0s8wyam8Kxv/dRDceIOZiWafPGH/vTEeYLmRuqMqa8qwKWrlFkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=;
	b=xck9/V8w+gmNVGRShi/Qe8tIYvlebDXmZIJ60nW+YQ7K72vux3NfTKIJSIRVrqzrwOi/
	 fGR9afzK0YmcktUGwelKeO8LfsaGaOvINh2JRQN3eVK1RS5Crc55GlT/BYTh84urZ55Ds
	 O4uFRT63/ZKhkClFDlJR61HlG3Kihxkkrfl8ebvhe50gx0fZ3YoOv15umKiGi8mbWfbSm
	 Mr9aTfOkR1itxTq07bE76W6FsRWUIUR1Jyg85FUdB9p5S+tY1bm76vZwPzkstOSGC9I+I
	 dW5neG2U/nOdLBY5GiWGRG2rXuxAWQTSQFD4F+GNPDvqIFk4PfsjZnmQ8g91WcfxGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMbsNMju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeB8chHI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C33606A33B
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C33606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMbsNMju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeB8chHI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psb62852078
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=; b=cMbsNMju+3AnWPgi
	QOisxhT6WvD4qLPw68cxJDp6Fuuud9XQZ2hYc4BH0WGk02PSdZvIhoWHkfQI9xM7
	Nf5RpSxCXpJpCKtDiekCieJ57rkmQOezLguphnO+8hzK+wP09igwUnoqVTMAd8uu
	QLP4uYuYZaq2QF0RUvtSAOhfODwNYoE80pfmZal5/f+cU+QQSa9L5Y+h1VcNqn/X
	iUJLsKVvRm3fTCDHM8sBqbr+dYOohG02akz1kRGqQzZIoXMQs6UKEY7itDlFSTze
	rwjO6Pt4RjPBtBJ2+4ybvXOmnpfWOlhyMMX/hbYwJ9uAMJFutWciMuoCzheE6YU6
	JbwEKQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8ueb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1583318a91.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=;
        b=YeB8chHIGou9+t6VoQdClJGvvGtB+ZAhen47Im5bgj5cfVr+5maatC7jvGvd2F876g
         krthQtrOjSTmgqXlTL++4Km1wt6uczkgixR6tQkdzrvSxirKxaeMkj9KdQ/Mig39IWNh
         NC4qhMuZkm3NhBeeiyk9qEXzzB1NaNuHjHDiuax+WNkObE0gjgvLH/+6q04lRLtjXwCJ
         bxh6m9ldJuE6pvFQaRYbl2p5BS3Bib+Cw4pLNryxxrfKdY3XPTp75XRsmVN9nBwNx43E
         wj7TOFtm2iy4+LYefj7zr2EEFdS72E72LAXmUCFfnFM+Zt+4gl+cR5ZSu8AHGTdG/Gjz
         9/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+Uz6Vr8leB9+VkIG2qgR/x4OQJjG7znksAC/k1lOh4=;
        b=2CYYAOW3sqwgdv0Ty5bXJRgDon11UIflz9pp1S5LCcGaWQQCA5HcX5IAa+PWRAgBSB
         Co6V8ms+z0+oagXL8j7VR+cjpUATxnq+39FKtEK3llSOYt5mDpdSGr+IaLoWD3zxz3EB
         MXF9jTnBM8dTTvdrQGylnzlupSUgDNB3kph/xmd7mY82hAadcN/UtJH5oZoUH7Jp1mjx
         THTnO5VyP5okFkW4NT68WtCMZ4EB2CfnCzgO/6dyFvB7b5JLYj3qBc8xkBIJOwwCM1o4
         ErhBVDtB/XJN9c+cBUcM99PppdFC+a17q7oVw2ArcjAVCFjde4rm91CrYczfLOiJiI6F
         b4Pw==
X-Gm-Message-State: AB4q+uF+ZQuuHQWe8A+vw+iQZUhijyqAZUcTxIb55LZ8G7lePn88XAlt
	xIOoDBnicapoJdH+mAA+G7gcaHqSuI6sdumiNLHzi79YpS+23ms2YF9hYQv6SDLAHBSkyzAJsS2
	CTWMXpv1vBhxD/fIuNRoAQkq4Ho0s6bSO33/zszdoy5L8cLQb4MCmFAra4MvPI1HqZw==
X-Gm-Gg: AZFdTZfW5zaftUOVxwwBzFNI+BeN8QHomqivg2CmaKPpMWIJiICJVPPvbR7zgIi2//E
	stPIsEzMvg+nLgMM2s7PrVZd5X16Ij6T2E74BkKgKGwONn7UXjGP/LxbZg+AzbHy+PsxsTlS+nD
	LyO4jehd2p7fBQzF0dPZvddK4t9Kl0lGoZEcjPWO1ntndw8SjSM/cdlv+6VnRfRNN5gRmIN+w8a
	8znNTk40hah72ghGZZF6Zlt3g1jnPNAbKGnCMXZzDNp/rMdBTnC8X+jipAt0XXzV+h6dqtvsuKE
	FQhi5VSrlr9xMGLn1vMYh5UXmn0VK8fYocBS4FW6ca7I68GGvTDOnuY6bMNM+mpZ4E6zOQeLqXX
	7yWaDz6aLjKwitHYkdapBAdwAc9YVvBXAWswL+BNtQ2ByC0R9tpCLriUr0KqT278RMnE5lxiHzv
	Md2ekUfC1mtjJg/7m83A==
X-Received: by 2002:a17:90b:4d0b:b0:3b9:48e7:ddb8 with SMTP id 98e67ed59e1d1-3b9702163cbmr3531458a91.65.1797587881854;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3b9:48e7:ddb8 with SMTP id 98e67ed59e1d1-3b9702163cbmr3531434a91.65.1797587881266;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:30 +0530
Subject: [PATCH v4 1/3] media: iris: Skip redundant decoder input config
 params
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
Message-Id: <20261218-fix_dec_seek-v4-1-e05542fc5440@oss.qualcomm.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=2936;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=rBJrWn/M443zz6IlAmwhImyAzNWOmChYI54G+tisnxU=;
 b=xDp9Ru1kjgy/mL5uvZC5RswgDO8unNW4noVhYza3ztMJknzxb8olevghKI+b30KPO/m5bPXnp
 be7t4Xxj70RAinZaunBziBJeZ3kSICMFJ9H7+4btp+G8qRWwBHHfAoV
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: Tl6KHK3u5p2oWR8YnylSKWkh6TnkeinA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXz+JSy4sry++t
 k+GFAFwKJBLeFyZWPHuufwBXw1VsXa0xVIXVYMl8bD+XWtfi5T9VsJCIEGYk7HNskiXCStsKyho
 IsvhZqxrW5jyZQAqDPjxIAT8zswjaRw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1tpmBH2lGi+5
 tBqaxMOwDI3+mgc5qfGyhYwhyit6T8nMndQBov/yfK5/+WQ/xhKnnrzqEAv9G3jQS+thmQQ2Qzc
 SrkgXUZvGOmKgI6adEl4hWzbr55DrHLriwLIKWTjuzEjkEZxvuox7Lr4/VznPqgeUwsfBWhC36d
 34x4QbTsj2TDl+VmghmMsf/8laju+X0ZCalhev579DjrksL5M7xZHXvWuk+b+Rp/CRl+5iitspU
 5esINBm/wwzk4AHzRT3+2gK55B4lIZOqrZD8PbClD8neIRqknkCip/szgvr6eSWveClekdE5zIU
 ypkfoD0uxOSVx0EzqMuevVyylIlYi93CAbYIjneT+SGJ0mMg2emaS0rmzmNazHyaXdL++D7rrHX
 7hzt576vieL+SROOMXw7+CsHfNycC70di9VoTJH3hOpfDWcdba+aZIzpfgkAKNyqzq/l8ZNqqpJ
 EnIqwVLzEV41qmOQlkw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2503aa cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=cPfzbt1C_6B9HWAkqhEA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: Tl6KHK3u5p2oWR8YnylSKWkh6TnkeinA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

When a decoder session starts, the driver sends the input configuration
to the firmware on streamon of the output plane. This includes the
aligned frame size and the default property settings. The firmware
parses the frames and raises an input port settings change (IPSC) event
if the stream properties differ from the programmed values. The capture
port is not started at this stage. The driver forwards the event to the
client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
capture port, the driver resumes the input port, starts the capture port
and decoding begins.

On a seek, the client stops and restarts the output plane. The driver
sends the same aligned input configuration and the other input
properties again on the same session, and the firmware raises another
IPSC event. No PSC last flag is sent after this, as the stream
properties are the same as the ones already running. The client keeps
waiting for the last flag and hangs.

As per the firmware, the input configuration parameters must be set only
once per session, and not on every stop and start of the input port. Skip
sending the decoder input configuration once the input port properties
have been programmed, reusing the existing ipsc_properties_set state.

Fixes: 025398e9121c ("media: iris: subscribe parameters and properties to firmware for hfi_gen2")
Cc: stable@vger.kernel.org
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..638324f5fc8a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct iris_inst *inst, u32 plane)
 static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 plane)
 {
 	const struct iris_firmware_data *fdata = inst->core->iris_firmware_data;
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	u32 config_params_size = 0, i, j;
 	const u32 *config_params = NULL;
 	int ret;
@@ -693,6 +694,10 @@ static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
 		{HFI_PROP_AV1_SUPER_BLOCK_ENABLED,    iris_hfi_gen2_set_super_block            },
 	};
 
+	if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
+	    inst_hfi_gen2->ipsc_properties_set)
+		return 0;
+
 	if (inst->domain == DECODER) {
 		if (V4L2_TYPE_IS_OUTPUT(plane)) {
 			if (inst->codec == V4L2_PIX_FMT_H264) {

-- 
2.34.1

