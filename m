Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462932;
	b=BdU/KhKZuIxfHQBenX1FsWUJhuurx7hwlWXSC6rGb8pXcmCK8+1UbUa1JlFINp8uX33c
	 qz1Cq2xh2gA9MCp/VzZRrMYJW/4RgB0LQDbuVqrujuGH8Dw0zUrCCg/tByOAXmsITW89J
	 h0vPz+df3gmIPlURI3lR+lQmiIwZvClu3RODSnKFk/9EdmIQRkYyZwkD9nx65CnngJXzb
	 1vxJ2zVzdbPt/0zJbUiRnK/W2FwNiHrjIvJcc9W8NXbZXEJZJ7HiubCjTBlQcDoS46xJ1
	 BVR20eVrJEjXsslf4e+sccd338a1FFomrPbcZ5tEkdG3sSZHX4RVcpIxMTxa3sc5XfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=;
	b=Tau54yHVRiImZ+e68ctFhbSs7N1flReKkpVb4uCA1FroPUr+sM+HHNGT040sjjUo+LJo
	 tMgVxgc4BAZxV2h0CQVjdKxYNF7OrSStSVNwF3JaKSx8iyoiJfkHrOEIW5ilBHKHrPBuX
	 EzwtVNXRUEyCyU3q4/yzJ3F2mHCTmbkxL4WZ5vSqMWA255n/TADG61hqtqrsH9Q2KJ4MM
	 v4riYajFtha+fc+YbMA9AL110HWEZp0KlrQoIxSfnzhIRteIh2UExBZKZLuj36FmeoY3V
	 NspZKRCrXxiUv2zaJwKMECMSYrKbtQon6pZBYbIdSknA++RCPgwpV1ydUA55O4/s27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6sWUjo+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQTD00OJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339FC606A6B7
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339FC606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6sWUjo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQTD00OJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6rUX2540708
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=; b=f6sWUjo+1JABPV6b
	DmbMQ987akaC3VhOp2JDmNeXx5MV7LZytviQbuBW7Uen7aNxHqu0dLtIZutQZnOG
	jVR2uJguK8mge2bCtGxwxwpMv2vCKdg0wy6ZUPBNiOsPOmzxDBNHI85Zpmw9LOGR
	J0Bg6P35ciEoPOvanRKGBYQDuw7jHW1eO/0WMBJH8dnhaEUq9D45b2k4Nvt50s7U
	r2fcEyRk/xcC/ab2+PtUdZ/fz3qYf0d0ri85C5kT2fIEviNgutYh0Y5BhWx7FwEH
	wab4p+Aub+5nqzhz0/QP8PCmy8RDq2RFrqi079sRVaN17Nu90tqoj3Oy1SXmYpgK
	dPMEBQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25dp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso51257285a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462930; x=1798067730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=;
        b=MQTD00OJYX/aqZL1AFN8yIIXy+v6yDo0o3YtZ3xRgq4of9TfhXQyOkUaXMOtaH4KzM
         o8f5z5EDIbusYuwEWM5RvWO1i30YV1QqF3pZ9gEcVO3E8lhzhlblfoh/6whNFIAqmpSB
         mWfYZajhIsvM/0jKWb2CYTTgOKSkVtNsuaa8dJWxfIVy2xmb0xYdyVp2cbGXgkGSO1DY
         MwWCODT9gGLmREcVii2uO3Wu/34sT5kRuzogQJj+tZgSAogw675uyKUdaDNyy9AdYRV9
         zOOhVzKdNOzQdsl0lZdcs4qrmcZa1sHVQnQ3eFLl9/Bxqpu4W+ZSw9Fa+V7/fI07+qHw
         n3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462930; x=1798067730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=;
        b=lYH9GNpMUzpKmAutVOLn8L6zHvI961AkPgJUB5YQM6ociUavbpz3WLh+uBonF3QJAg
         pC/BBYpDtr4Ke2ntlIpN4+sgEg1fSWp082m0XWPEBwsV1zoMqpIeugMPG3lTjCNJJF/e
         eMO6VEKaANV0lN6+8fS2pElwo8I2rSAFNaVhai8K/f6+8xG+gamIDAwoMgK13LhbxqrV
         CALEJaocE9vkIEzj+n1DpBR50dOireS/eGqARlUoyD8jizbW3/z4FNj20NDsnNgwI+Kw
         O5Ybc3QG4CwdahuqUpJ391HMTs0NfTI0pi4Imy0PaYaioB7bZsFWQjCcYVsoV6AK4ZRS
         W4Uw==
X-Gm-Message-State: AB4q+uGmW9IDXgAKTmRq95FF9bYjQdPkMdM+eEC4OqA5LWrLmYGhotF9
	ouC/YyT5gPIKObmFIgd31iFbk+AhRtECdK9YTtSqyOo4uW97k1kY8c8yzeEUJ5AvMIjoQC19aIa
	1HHK2xmWtMvX3K//WrF52JlEM7tjlRHjVUtZzwXBXszaeA4WngcL2YQ5ldXI+k5lg1g==
X-Gm-Gg: AZFdTZddvKPJA+XiSVm3ebkzTZFtG8pXEpMMhRwhmbUY7V/ByIcc3jXarZptCeg5sHj
	9drofB9fThZtUa1B2/SKU05o2yMV1Z9LEb/9G4dyEzxB+jtTCfPXAEADTkXAhHygpkaL2Vu0SKI
	P5Wz5LlmKYcZJvXIyuPS48EHf/0SKqiHYbRT4sw9PpOmrB/gb0feA3CVeZ0z6qWVvKKpDCRNZ6O
	YhQnIi2NpSaMVffl0AW+Jpi4hhYv/B4hAoUv/aVke+gHzuUGUk8e4kFnrF7WfE10RUZMaZofw0Q
	+fMktaxn2863T40bGaIMMvqUL8L43FD5JeC6UTuaodJl4hSerGmmWmkVGGbvsu1aDuZGyJij37W
	5fasyUP3Nm3uUX5JY70HtIb7J3gsGoeSCc6v7DIkKowYCVH+ZHsBIhsOO2urJ/4PJTKDUap7lzw
	hJXs+bKtHQ4wGSXjyZjnG6EKKU57t2l2bdAn0V2s25HfLtBh+iT4+MO/vpKuoIbR/9LtytqGiU
X-Received: by 2002:a05:620a:5405:10b0:949:7bb1:ac5a with SMTP id af79cd13be357-94d4762f932mr564297885a.16.1797462930402;
        Wed, 16 Dec 2026 15:15:30 -0800 (PST)
X-Received: by 2002:a05:620a:5405:10b0:949:7bb1:ac5a with SMTP id af79cd13be357-94d4762f932mr564293985a.16.1797462929808;
        Wed, 16 Dec 2026 15:15:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:43 +0200
Subject: [PATCH 12/27] media: iris: keep the DPBs over a resolution change
 that fits them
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
Message-Id: <20261217-iris-gen1-fixes-v1-12-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4152;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+NaRcTBlanRmcJ+zDJ14QWo99FUcOjLf2ITX6MSKx5k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtpxNt+YG1Pz/IsWOCcI0TF5DS4M2wcxUpEG
 NAboey4LnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbaQAKCRCLPIo+Aiko
 1UJXB/9TN0QLa7JHGIg1Pn10sbWTL5gEkaEx2cIOVKTRmUvLWPbV2HKAULdqJ72aEArsM9qoL5h
 0CEp+obijGaRE7uoXhYBR2Cu46Awv2UdDF+/644OXXXzXQKgQd4+0U8+JrBFkct52zdQswQhAmM
 IxDO6z4zQC1+RMI583B/Q8Jym+xfKyFHewbd3s7077JV7TsH0VrkSZqSGL+6ahVNGs65uRRve9X
 ljahsMaI6oqisJh25HehDsOgXynwhVpKM0XjFR8bADMB+Knecf2iAtPx2KB11wEo/bKNJEAGcDD
 MCIZsjr4WPv+l7jdAVdkaCTmr1AvOE8KVB6tV0qowaHs37eD
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2KiizIjJaKys
 PmLG5pZqRN2UMm2Ie7QpxucX5WvGjJsvxC1gbYa4f6ZFhITKxAMUWvyta8WJit4/GOPdtu78mpX
 3cG78XUYV+FdTFxwM/pSF8DcZKX8qJ2aK+6lf2f7LrsCxKNOEf6J4+4AeC94ZRuPHIZ9Sg3T+7h
 n4dI1lL4TY61qYKA/Whzx96YPQeb/4xvPHGJLgPTeLJe7wgFtoD9HWO4Mve91sAQ5ud16bqXHVp
 eOBgCumDwl1p7cwrquqc3bEgLQZZBYmHkUOmg7aUsMG4B5/JIPmjwgW2nI93DexIVjudv/z64sZ
 8mDZiVng+dOlZjFkHPcIby7pFHxOL6lX2xYKs/w7ozsgQu9E2DeZu7DpVNOckCs45BSkUwL2yEJ
 UJmQElYxh5o2WBAumjZByqWM1SajFz7ETw/OD8386bfIVNiZHJXuDoc27oXqSBvFRYmF7STy8+a
 KSgAgFQdPBQ0CbYcREw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX71KKXlj7g2qz
 f0a2vT8wpspwkpuwjzEqEMq2IJ4De9OhKOK//STT3uo+oGyIJse7cFijpK0fowzYRTvKUzx/x2x
 frA+Lwju3qRc0GeInbCY+9zKzCum6Pk=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b93 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=yDYeW3pEI1CGKGk8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NNkPjTt9l78dSMgKJcEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: xFD4GFMR5KlQinPqYeEHjyr3nDjjaTdF
X-Proofpoint-GUID: xFD4GFMR5KlQinPqYeEHjyr3nDjjaTdF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Every time a client restarts the capture queue after a resolution change,
iris_vdec_streamon_output() frees the DPBs the firmware returned in the
flush and allocates a new set. On QCM2290 the firmware crashes right after
the replacement DPBs are queued in every VP9 inter-frame resize vector of
the fluster suite, when decoded with GStreamer. VP9 frames after such a
resize still predict from the frames decoded before it, so the firmware
does not expect the DPBs to change under it.

When the firmware reports the change as sufficient, the DPBs it has are
still large enough, so requeue them instead of replacing them, as the
downstream driver does for this event. With that, the resize vectors no
longer crash the firmware, and three of them decode correctly. Changes
reported as insufficient still get a new set.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c    |  3 +++
 drivers/media/platform/qcom/iris/iris_instance.h         |  2 ++
 drivers/media/platform/qcom/iris/iris_vdec.c             | 16 ++++++++++------
 3 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 95b0a2bd5078..ab52b602a282 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -188,7 +188,10 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	switch (pkt->event_data1) {
 	case HFI_EVENT_DATA_SEQUENCE_CHANGED_SUFFICIENT_BUF_RESOURCES:
+		inst->drc_sufficient = true;
+		break;
 	case HFI_EVENT_DATA_SEQUENCE_CHANGED_INSUFFICIENT_BUF_RESOURCES:
+		inst->drc_sufficient = false;
 		break;
 	default:
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index a496275dab9b..c206a501e71e 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -49,6 +49,7 @@ struct iris_hfi_session_ops;
  * @defer_capture_setup: wait for the first sequence change before setting up capture
  * @first_ipsc_received: the first sequence change event has been received
  * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
+ * @drc_sufficient: the last resolution change fits in the current buffers
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -101,6 +102,7 @@ struct iris_inst {
 	bool				defer_capture_setup;
 	bool				first_ipsc_received;
 	bool				capture_setup_pending;
+	bool				drc_sufficient;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 8df7380ae115..d77e9f6e6488 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -408,13 +408,17 @@ int iris_vdec_streamon_output(struct iris_inst *inst)
 
 	iris_get_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
-	ret = iris_destroy_dequeued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
+	if (!(inst->drc_sufficient && inst->sub_state & IRIS_INST_SUB_DRC &&
+	      !list_empty(&inst->buffers[BUF_DPB].list))) {
+		ret = iris_destroy_dequeued_internal_buffers(inst,
+							     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
 
-	ret = iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
+		ret = iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+	}
 
 	ret = iris_process_streamon_output(inst);
 	if (ret)

-- 
2.47.3

