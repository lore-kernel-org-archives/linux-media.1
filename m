Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462909;
	b=kVPAwmmOkkXCPvgSAc+sBdGk4iz/g4sm7gq0pvYY6yZ080vtYD6IksLQfIwOJvqmvesY
	 f9sSiIUDGKt9WBMN2XuhRL51WPTHomwYI4FS3Li00z5IufWmMTkbkY1CJrX9+iAfLUY5f
	 xcNzVgkdcnjt8KWKnjYYDBZlns+eI4DYwdgafEq1uO1KUprzEn40VK9pxT/L8nvBnbJJV
	 mlFHMWYvFc35WImgCPTFPvkT0nohP4iNLwuKKdxak0ee9gU6Jr+TI7gW7jMvc9EWY5qCK
	 c5udv5MVt/jxt+rvieSQWdCo6xLPslXi323JzBWEmdyAf4affGJSYCWmrhl+d5uexWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=;
	b=dTW+T3Y1s1XjmOMXExKOSuow9rGapCnM9jH1k/VpiRiy3/Wbj2pX/j6V6Sj0Z4qxOOih
	 /36HZaxO0jxo9wb318vHl8deb5jCwKxeY6IWNa7qFoUNrArLbSWrbZvC0obpsrixhCUlX
	 7+/cS7PXLhCXa7igC8HR8IfDa74goRw+bWL8Fa/dSyPXppCHgbVqFuynlNB9+OcaEdaDO
	 NIjJ78m/NuZW9UMj6Glc0bLhJWqtyP+kX9gZr+BmQbEi4KOuQinVxYKMZ7jmhAoEvPdzR
	 A1l2y4eH9XDDbfzy0TuFat3Ch0Y/tJXGv08aB+JoFTRXnaQpJS0fb3KJhr20p+gMxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kpzwDtzo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEfwC01C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D33606A329
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kpzwDtzo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VEfwC01C
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dNG325209
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=; b=kpzwDtzoHgQmQXtV
	cQC2B/D5u8C2c4FLcyKwuF5bU4jHnz1nFCp4GEU27IyM/OXBIo+cqceAP0J5W90L
	BQFM8N69mPhnr2TmqR3tDG5K77pmhVfzxthDDOPerJRhaotPBMGbWJ34AJ67Gqu2
	YLHKWvEleg8NVjC4wfjysgR9R+D4Pvdws+08oVf7AvdEzUoFg9pOtOu2QSDupLXK
	vzUTlcTJqPYajlvUT7vaBEtabh6xD8xKEYfj4E6H3G3JgSpFiCnbsAIC3pYrI8mx
	yOWQ12DSiSDbKWOiKhtpNF1qOSTAeil2+nxDcaWNMYggZxH0+4/SWFQkXezk1kGB
	6eWm4w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so38926985a.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462907; x=1798067707; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=;
        b=VEfwC01Cxz1z4BJlgTFN2AkLe61lO1og7ET0JWWshfSvN9hspclpVlRU96fcZYeo0t
         DkT5q2al9IGSCg6McOYnoj1nRSV3/K+QThmYCqlPTrlFdjuDXCeQ0K48T8f1Gz/FJlEN
         Akqzc8twoVHtWco0Elg0zJwrAZNEfOjGmlJDaiVXYuBM4EB1rm2QR1ZWfkRouByq4/8H
         ohhavioNN1ceqVnMQmOaCCKxp7eM3IIpqtlSaHihIoVDEH7tvxgaWYH7oJbICgWjeDQW
         YMCx26VzOqcfVcmcmJJO11jO5t+W1ep371/JlhSrQ9xzbRRemN+9vYmrKpEaUUW5NBLo
         RjEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462907; x=1798067707;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wKP3ZjIOzzoEQdNuimOK058Ke/NcKTJjyaIZwRYNdqo=;
        b=B66mtAEjAD2Rt1jIQXor9bJYElInjoMm71UJt2/79lyR7+GYWHvnOkKY9fejSPy0Ed
         G5ewis8XVqkrq9QAiiC6fQYBetnaOU6C/kzXYKo4OkUPHgcNcz53wZ1/TzQ6EoeHNPk8
         RAxvtangvqEFW03Wldm290gcsuKZp2VW/0e/SRFb/Meon0lOK9ABt7WuoUscWMKYBx1U
         i7GzcrVQX7Hi++k+VMozlw2rqY0ubtvXnX3MsxElbKfHMEWyTrGxZJ3PMbnDepdEwmeZ
         B3HLwrRpnQO2ihBafjWal86dgE3qoTxczF6gcax+ptfqBAfcpKUasTKFfcqkgXIq9pZp
         /00w==
X-Gm-Message-State: AB4q+uEs+FBP2lkxR31qLo3/TmZJqd9jiNM0m1rF0fWUauYkuGSs9YxH
	NS5X7f37Zvi+LiFRjtxzbKuvw4nvlD1hYDfyxcNB1a6cJZEJqDmhOSbxOzRFr6YM+FpZl2Gx+P5
	CKO1fbUKnVmioZC1IbiSDe0IS8sLpBreD8ipBre/vR/kYzcnSM79PxtaUKcrAjqz6jg==
X-Gm-Gg: AZFdTZcs1hnfycH7sBqJkKYtoyq7pFypELrCcORNljNS6Yp28cXnGOnfRtNo8ldXgYC
	gYD+4lYKrq8nEkoF753i9BIzFmakJDpY8XTyzVxzgPjrYeLJDcJyCRR6VTOjwKd1j1CZ1/V+P61
	4jRFw+7GM33LeG42MnnW8QNy424IpliynpAR1quRZLRvz5W/M7SLpevIUruIu+8uCQsDBu5nq9a
	EFcxMCM9Ux/RotEGPuwO9UHORKTxFzuO5k21PrUzqsDGzNZv/a9YkwiVSzgA+gF17w3j8vJo9PY
	BL1P0nDvmec7Eh7QkHc56GEDXdMHJIjlZBGzT4WjXV/oXweeky+2ZGckArCRrsyq2y64QzluwkJ
	EhXP3OlRGNF9lef2HQmYicCbYhdStzCUo2ttv6sobPkH9grgIu/np1px4bLjDjI2jZZLMSEfrEu
	4r+rub7RvJ/VWXw6AgfwIKy8pVkH4xDCvXnICnUusw0dmfDXKEsydr3D8vAsDcqOUKD9ArGXUF
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617606385a.73.1797462906674;
        Wed, 16 Dec 2026 15:15:06 -0800 (PST)
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617600485a.73.1797462906086;
        Wed, 16 Dec 2026 15:15:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:32 +0200
Subject: [PATCH 01/27] media: iris: defer Gen1 decoder capture set-up until
 the first sequence change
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
Message-Id: <20261217-iris-gen1-fixes-v1-1-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6831;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4IpM0tUODUpTqlDpPDNA4LONQRP7mkporoW54i4DcSY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxteHs2cl7/lZIeubklmyvuQUbJ8+/bKeHkkJ
 YQnrBuSfdiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbXgAKCRCLPIo+Aiko
 1bvHB/0YRwtUUkfIGakWo/zUxl+p6wLeZ1NKP+133SheLBe1kDFu9JGrc5GKNuTXn+UiQxd+Lq4
 0Uj6sKLORRtIlonbq7WC3OC0i1u576/n1XgPNSO/28/1R4Xm590pMgH6mn8gwB3TrsewJ0ghlou
 FYcW6/BP56w37TaVJQXlZkc/p7kyWH9KlR1T3aX+s3X2IZaphgrOF6ADqyrs9tbNvx6cE29JgS/
 wI37+Il0v1iYkJFktVSagSYsBwYVyvsDz36qbCmzTA+Y7tnhg6KfWvNrLmCq0QYFpR1tckiX4f1
 xl9ZeRiLesXi4Nior/KUIDudPy7778JUcMOW3csVRW4NTykv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b7b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=H5NDBPxk3ZhI_NWMHYAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 4b2X5TW9S2jwS7qLwkyPuV0zwWq1oGzy
X-Proofpoint-GUID: 4b2X5TW9S2jwS7qLwkyPuV0zwWq1oGzy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxBS69JKDJnqO
 e0oVL0gVndHqvcuz48z5Wvz02JV7vzJuFj19rzcS20TrnfvWcw+a7Bd29lJsVqIyM65Xh58dcb4
 7EtT1+tOKbJvvXNpPXL4CYon6GGHsq4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7p0CrtEeBIat
 oUJ4P6xVVZfOzYotdsMXb3zO2jdr2SuOfOzXtdVKtCSRSzP+lFthdD398medAsKaL24dtd/WM/q
 13Xt2qsyl/JpHex2zjd5NqvlF5YncrI7xQkgSh1qjzGapyhAg1GH9fBSF4T6g4O8ggokYabEGCh
 xs1VohemIm+fm1kOxWyeI9IhkwN3TC721LDFeXnVczd3WSfXOnCZt9zFQC89ARtUQ3nHVxFggLo
 lAZR5eEYx972ThCFg+ZhuQHPS9wLeqzEuE3SwUG2hyFJP07vigLE4keanLGQTDUC/hMglLJ+6Vg
 32LUbNc1K8Jjmwgr+bNnxEd6MS76isCu68uLlGaCEIX9hlPOaHp2XtU93Bsn+HvAW2e4nqkAzLd
 1phr9uDPfKTO3jhUycKR81kWGuRSpH+RbEqZCR8C/8kJKLuCkrQuJF8U4b4L4U/xUzkjRyuEsxP
 hPQ5jBDbiutqxRLbD3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When a client starts streaming on the capture queue before the first
sequence change event, as FFmpeg does, the driver programs the output
port and queues output buffers before the firmware has parsed the stream
headers. Gen1 firmware then crashes right after reporting the sequence
change (Err_Fatal in video_decoder_utils.c), and the client waits forever.
On SC7280 this turns most FFmpeg H.264 decodes into timeouts.

Venus never sends the output configuration before the first event, and
the same firmware is fine with it. Do the same for Gen1: keep the
capture queue streaming but hold its buffers until the event. The client
then either restarts the capture queue, which takes the normal path, or
resumes with V4L2_DEC_CMD_START, which now performs the deferred set-up.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../media/platform/qcom/iris/iris_hfi_gen1_command.c   |  1 +
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c  |  2 ++
 drivers/media/platform/qcom/iris/iris_instance.h       |  6 ++++++
 drivers/media/platform/qcom/iris/iris_state.c          |  3 +++
 drivers/media/platform/qcom/iris/iris_vb2.c            | 15 +++++++++++++++
 drivers/media/platform/qcom/iris/iris_vdec.c           | 18 +++++++++++++++++-
 6 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..0dc2951dab69 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1172,6 +1172,7 @@ static struct iris_inst *iris_hfi_gen1_get_instance(void)
 		return NULL;
 
 	out->hfi_session_ops = &iris_hfi_gen1_session_ops;
+	out->defer_capture_setup = true;
 
 	return out;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..66992c1a212b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -179,6 +179,8 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	u32 num_properties_changed;
 	int ret;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return;
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..92c05dc6a152 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -45,6 +45,9 @@ struct iris_hfi_session_ops;
  * @state: instance state
  * @sub_state: instance sub state
  * @once_per_session_set: boolean to set once per session property
+ * @defer_capture_setup: wait for the first sequence change before setting up capture
+ * @first_ipsc_received: the first sequence change event has been received
+ * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -93,6 +96,9 @@ struct iris_inst {
 	enum iris_inst_state		state;
 	enum iris_inst_sub_state	sub_state;
 	bool				once_per_session_set;
+	bool				defer_capture_setup;
+	bool				first_ipsc_received;
+	bool				capture_setup_pending;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index 5552725c614e..d768ac5eba02 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -264,6 +264,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
+		if (inst->capture_setup_pending &&
+		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+			return true;
 		if (vb2_is_streaming(src_q) || vb2_is_streaming(dst_q))
 			if (iris_drc_pending(inst) || iris_drain_pending(inst))
 				return true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..be45e7ea7a9c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -186,6 +186,13 @@ int iris_vb2_start_streaming(struct vb2_queue *q, unsigned int count)
 		else
 			ret = iris_venc_streamon_input(inst);
 	} else if (V4L2_TYPE_IS_CAPTURE(q->type)) {
+		if (inst->domain == DECODER && inst->defer_capture_setup &&
+		    !inst->first_ipsc_received) {
+			inst->capture_setup_pending = true;
+			mutex_unlock(&inst->lock);
+			return 0;
+		}
+
 		if (inst->domain == DECODER)
 			ret = iris_vdec_streamon_output(inst);
 		else
@@ -235,6 +242,14 @@ void iris_vb2_stop_streaming(struct vb2_queue *q)
 
 	inst = vb2_get_drv_priv(q);
 
+	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->capture_setup_pending) {
+		mutex_lock(&inst->lock);
+		inst->capture_setup_pending = false;
+		iris_helper_buffers_done(inst, q->type, VB2_BUF_STATE_ERROR);
+		mutex_unlock(&inst->lock);
+		return;
+	}
+
 	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state == IRIS_INST_INIT)
 		return;
 
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb..71304fceb146 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -448,7 +448,8 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 		iris_set_ts_metadata(inst, vbuf);
 
 	q = v4l2_m2m_get_vq(inst->m2m_ctx, vb2->type);
-	if (!vb2_is_streaming(q)) {
+	if (!vb2_is_streaming(q) ||
+	    (buf->type == BUF_OUTPUT && inst->capture_setup_pending)) {
 		buf->attr |= BUF_ATTR_DEFERRED;
 		return 0;
 	}
@@ -483,6 +484,21 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->capture_setup_pending &&
+	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC) {
+		inst->capture_setup_pending = false;
+
+		ret = iris_vdec_streamon_output(inst);
+		if (ret)
+			return ret;
+
+		ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
+		if (ret)
+			return ret;
+
+		return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+	}
+
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
 		vb2_clear_last_buffer_dequeued(dst_vq);

-- 
2.47.3

