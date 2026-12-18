Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602732;
	b=Fj9j+SjjEKHSMULgIvZdCCbU9uGkywCkeAw1SkZf/JAKgna869C482J/vW0I6VqYl0BB
	 eVuhy057GcTqqYWuzhvKvukqqr2NSrCV/fLskPRiS/Lek47ijLcmnMw7fjWwtoQz5zlf7
	 JeScPUhHf8ycHUyK/2yOBwaoJ7NM/YxMfkBduShGGy5ZieQDY6xpvlHNfCkittqTwrtRA
	 Ca4Q2aVESprm0aLVrsXgLHJp7Wy8PIBjP/WMYs0PinzGxKM4vjBLimDpXabd8RT+lvKV/
	 6l4MwJJUJ08fhM3W/25BdOI/lQSFJPPaarlZMyf3yj9p9yK47PZFS2B1cQQwIhsLdCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TmAwZnXqZyZgmvW7obVTGOZo4oO3+aJLowwthDmsUFg=;
	b=mvmPbgaQwZq8zK4rCiZScMWRiBRP9EijrotKDh1e+BrU5mh2KzZj1KORATjG9d3BrhfQ
	 v2u+jcjw4kBen/X+/c+KsgJnUNDhsoElE/4B3DuDM9FFbqV1hswg9sVD8NaaJ8Rs2mU7D
	 dGxmozFOLmzdfQNvLy/21nAWod+5PnlQ17s/Uf9FXTPaFLTG7XjoR2rbVDOHGMgeyFmgN
	 /AUdAWytcWe1Sl39xeD2UoHR4X4j1c3tFCPuMcUMGMyORFPNzWo2rK5cET5OtTHmRoWHG
	 O+sUiBwUduZZs4wKYPJuAP3vqvYTvu68BVPs8FhpTzzTBhXgAuNpCeLoMq84YYbTn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GHaS7Tde;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFkr5sBP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B20606A686
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B20606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GHaS7Tde;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFkr5sBP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1kg1084122
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TmAwZnXqZyZgmvW7obVTGOZo4oO3+aJLowwthDmsUFg=; b=GHaS7Tdeb/z/I2ab
	r4+6m6R5KLJm82gpuiWjCXNoRCJtpy/aeVoxCLieHg7afj1Vs26iUamqqIPk172S
	r0N2ZmTVEmTDVzOwYuRvSB2uMrvj+KPWfTfFzOQGn35KN1FDWoiLNRaow/rDhIn5
	Wx314/MzMWnACnoFssqQRGbbLHMxxZMXGKWLDzqOEMBMEkjygLHB/M7WGJZKNniM
	0Dr1GyhmX2Z/jHt9OMLjSEtkypKsr+eTnEbDce6vFvUiQQAMXF0yGaid62lz2Vvk
	vVs0fMVTUoC/bj/VD+526qBZViHsKFGW4Yz2dlH4czicmka5OofSct99QvTXYOuH
	S93EkQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc22j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:29 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd82dad7c9so70299137.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602729; x=1798207529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmAwZnXqZyZgmvW7obVTGOZo4oO3+aJLowwthDmsUFg=;
        b=KFkr5sBPeOZB8JFRdeGYUU9oK47hnkKPzIne+hoOIV/kK/pckVukhXwJ8MTY0quKfk
         IxYeFheiPrljxy13TsS5KecUFfSghunerrD6PywS8aAD0k/go1/uuwPLYdLCSbNqGwsh
         Iolc3edS3UeGQs/OlXO9leg3RkXy5ge37y/2fPKir7k/D6+r+5SVBgiFMDpbJdiTonwn
         r9Soq1dV8IKI0yIDKBTaNYhSdOHxDqBAt9zDAOdVwy04Gb1dTb5t33pODGkIM8fkeclq
         Rk7XteS0pnm5C4gWPQoJUxI4PH/+03d9WQz4kY5VRxQn95tg/FsPx3kSiKg9C0GUuZqQ
         MX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602729; x=1798207529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmAwZnXqZyZgmvW7obVTGOZo4oO3+aJLowwthDmsUFg=;
        b=o4FpbR5t84s7uRheiFU4QQHE20vEp0d+C9q3T9ekVEQSgS5eWG7PoFc159r5oNLqql
         nnzG0RgXsaDykXuQ9W0l73Z7S8iKkAqmm2Va685neKjWSf7TqxJRxrGkG3CTO18YGHVr
         aN8HTBW5pLtmjAjXH9AEWzWERaMtBqzc2gj3eGQDwqv6Oir+yV7zHwN6S7YLV+ytjq/A
         XHTm/0mKDhFH2rgFOBzF06Mb7f7DgReaM97DoIZt9zEO7QQqqlgtTh857j26hQplhfba
         JBXvpGks8TM/KIukiKgYCWMkx2/74gIfrtkm0GUddabJ56yhK/pFeZxEL6nx5/0f5bYd
         B/7w==
X-Forwarded-Encrypted: i=1; AL+hErHd69WoBY4ySTBNrQ3OUIO2D3bYPJJS9VhoHxsIMBwVRbgf9yu7IZBRAVyTjojyjmLIjqxzG3lyaibl7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHw7/IYoq2wothBClwYUH8b2mXyWlXSqaYcM6coNI2zzAIN0lq+
	xI9h9dm34UuV9gqZ4EuTIq90+neGl5b7YYkPUTUt/DRdkv3q/1xqeZZalSkxjAaFYgu+Sb9gSWY
	yVyIL1V3DVvaKnC8RcxSQzvz3vkh5DJRBYf9UB8Do6dBvmFUEO3siDULj0bmaRKWVJA==
X-Gm-Gg: AZFdTZcVJIdF+j+YJjl9f7Ue+JwKbhXtCPvvosmN1A2JYoobC2RUPreWc1fA0udHUdd
	AxTQkppHGTNNNBOw7I4yuiJnBrkxVYGmanQoZcRaOk4qZecXspzcKaGxuX4p3Y2ZO4Xj8aTaTNr
	D5rToahHVvJW8AF83aSxyzYkkCCOZ39ojyrxvHYGAUnWZB5FXB4LlqT8lpgxQEHMsgmgLyxlmFv
	1+kEcMJa0rPN9cep7GYqRK4vOoeGuRi+BhT7ZBLH7nA5FPYeIr6Q0O3IO+GafkWLz9ArrQaRHKD
	4vzCqVcGWZuxUjBA0pH5vMFK/5cjYC4ITHF4Eb1/OQ1zu76doVvktb9GfQer/cIej6PZ3L8eYGT
	XE3yh2w2/19c+2u0PKsz2/pNVhDDy35OCrQequsR3n284vctB4XBRToYd71B+xYDKB12dvEdOzd
	gZaVGzdR5AwTrASNhJMzql5Q7ujWPWbXH2znQ+dND6mDVpmC0kJ0bxbZMQ2wxSr8oP5zpcVOMW
X-Received: by 2002:a05:6102:2d0e:b0:7db:f18:732f with SMTP id ada2fe7eead31-7dd6c3467bfmr2486034137.35.1797602728260;
        Fri, 18 Dec 2026 06:05:28 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7db:f18:732f with SMTP id ada2fe7eead31-7dd6c3467bfmr2485896137.35.1797602727245;
        Fri, 18 Dec 2026 06:05:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:51 +0200
Subject: [PATCH 4/8] media: ci: test iris on sm8650-hdk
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
Message-Id: <20261218-media-ci-base-v1-4-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=31078;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1/30yjjlxbfJhTBjFK5emVy65/0V9N3MSllwxXFQJ+U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2WbqACdLblgeoJ32tnN54WFW/Npn8iA+ytp
 w/5xHHBLcqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lgAKCRCLPIo+Aiko
 1c8rB/4nXF0/e75hRjcwf3SXRfQ15dRZ/W0xuO0Weu7kky5Wi7wuq31aVA8V9AgmNP1uUMRR3Kc
 NiImbJ9Sge4Gn2ugB1xLYmSjzsCvS8ZDRBhfVzBAjAMpCk59VnLvHmU+7xw0HsQMi8Gf88ii0fm
 O92ltT3huunahJc9054p7RZMU6Du3KGPUkWrrhdvLfWfgZseR+z3L4OMJOSogzTml15W9ueXqAz
 ESw0w7skwJVpoBzRrj1rO3dDUTzhFBSikTSJ6Rt1wr7l9IKFRZk38BXSMK6EASGympA30XLbHhJ
 XYImn9b5jvlFruRH5v+O+pQgoRV6V6JSioZXaQkWLY1mmUkR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX2kpnI8rUK3px
 MOOlmh8SuhvU7tlCTpGDzFxWJyLk+/CTn8W+Vf/hYymYSRVa3CpNUHs53LEzv+yZtgJmGDLfxvI
 dl/7QC5qoBaswwEdPqZqpPOYxPuYp6xi1vQIur3Ivkt1/XOz3dm4XyJbb9fmfD5jpxYOramtANv
 JFceTiHXRW/qpjvfNiVIhA/P3/A8QbuqpF4kG4pkCZtcYhxeVZILhPwj+DxhRxw7+GQal38Cfb0
 2O5vFR4BbiatqJp2ptTM2GJWVm3fLMNEYqG5RR05OauUoNSaM9XZkMBZLOt4e5oqT9xrp+Mk1RB
 fs8DRhUhnClkryGTiiJcd0kpMMIPADCtrUvmiHoVJfVs/YQES/ZtPvdgb20TI0qbSg7vgIvxNJi
 V/h1tXmmnAlatK02llaMRtEF1WeHqDT5fdIwWYV9qTh5G9Ngfw0lMjOFeZIT/9VS9MtQYKGlmv4
 y4wsJfR8B+debtG+jUA==
X-Proofpoint-ORIG-GUID: zm9JbJOoeb4qxgxAMzvlyTswy-gyvY8h
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253da9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EqAhjb2nYBZgE56TgqsA:9 a=QEXdDO2ut3YA:10 a=s5zKW874KtQA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX50mKTwsUVIjq
 9IDz3Wn4raSr5PG5WMrevK4pLrQpOKzshbRcMbOJRMEFeLmj3oGVpv2vyC/MKHg0hAEdXWOZwDh
 rPSY9Q/O6pumFs2sgL+CpSoQMrmH5C0=
X-Proofpoint-GUID: zm9JbJOoeb4qxgxAMzvlyTswy-gyvY8h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

sm8650 has the Gen2 iris core (vpu33). The board is in a CI-tron farm,
which boots boot2container and runs the test image in a container.
Firmware goes into the initramfs, and fluster comes from the job's HTTP
server instead of a LAVA overlay.

CI-tron reports whether the success pattern matched rather than the exit
code, so the lockdep exit code 101 is accepted as success and also
matched as CI-tron's warning pattern, which makes the executor exit with
1. The job allows that code to fail instead of 101.

The skipped vectors crash the firmware even when run on their own, so
they break whatever runs after them. The FFmpeg H.264 and HEVC results
vary from session to session (HFI_ERROR_FATAL from the firmware), which
the flakes file covers until that is fixed.

sm8650 also decodes AV1, which is tested with the GStreamer V4L2
decoder. FFmpeg has no V4L2 AV1 decoder.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm64.config                      |  14 +
 drivers/media/ci/build.sh                          |   1 +
 drivers/media/ci/suites/fluster-sm8650.toml        |  14 +
 drivers/media/ci/test.yml                          |  56 ++++
 .../ci/xfails/qcom-iris-vpu33-p4-sm8650-fails.txt  | 284 +++++++++++++++++++++
 .../ci/xfails/qcom-iris-vpu33-p4-sm8650-flakes.txt | 129 ++++++++++
 .../ci/xfails/qcom-iris-vpu33-p4-sm8650-skips.txt  |  60 +++++
 7 files changed, 558 insertions(+)

diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
index 656212f4dbcf..1e8947d93425 100644
--- a/drivers/media/ci/arm64.config
+++ b/drivers/media/ci/arm64.config
@@ -14,6 +14,9 @@ CONFIG_DEBUG_WW_MUTEX_SLOWPATH=y
 
 CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
 
+# boot2container
+CONFIG_OVERLAY_FS=y
+
 # Qualcomm
 CONFIG_INTERCONNECT_QCOM_OSM_L3=y
 CONFIG_QCOM_LMH=y
@@ -28,3 +31,14 @@ CONFIG_PHY_QCOM_QMP=y
 CONFIG_PHY_QCOM_QMP_USB=y
 CONFIG_RESET_QCOM_PDC=y
 CONFIG_QCOM_LLCC=y
+
+# sm8650-hdk
+CONFIG_SM_VIDEOCC_8550=y
+CONFIG_USB_CDC_COMPOSITE=y
+CONFIG_TYPEC=y
+CONFIG_DRM=y
+CONFIG_PHY_SNPS_EUSB2=y
+CONFIG_PHY_QCOM_EUSB2_REPEATER=y
+CONFIG_PHY_QCOM_QMP_COMBO=y
+CONFIG_QCOM_PMIC_GLINK=y
+CONFIG_TYPEC_MUX_WCD939X_USBSS=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index 81cb012cb021..74946665490e 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -15,6 +15,7 @@ apt-get install -y libssl-dev
 GCC_ARCH="aarch64-linux-gnu"
 DEBIAN_ARCH="arm64"
 DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
+DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sm8650-hdk.dtb"
 
 export ARCH=arm64
 export CROSS_COMPILE="${GCC_ARCH}-"
diff --git a/drivers/media/ci/suites/fluster-sm8650.toml b/drivers/media/ci/suites/fluster-sm8650.toml
new file mode 100644
index 000000000000..1e72dd487097
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-sm8650.toml
@@ -0,0 +1,14 @@
+# deqp-runner fluster suite for iris on sm8650.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "GStreamer-VP9-V4L2",
+    "FFmpeg-VP9-v4l2m2m",
+    "GStreamer-AV1-V4L2",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index c4b05e74e6f5..b80cd126eafa 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -69,3 +69,59 @@ iris:vpu20-p4-sm8350-ffmpeg:
   extends:
     - iris:vpu20-p4-sm8350
     - .ffmpeg
+
+iris:vpu33-p4-sm8650:
+  extends:
+    - .use-debian/arm64_test-video
+    - .ci-tron-arm64-test
+  stage: iris
+  timeout: "1h30m"
+  rules:
+    - !reference [.scheduled_pipeline-rules, rules]
+    - !reference [.valve-farm-rules, rules]
+    - when: manual
+  needs:
+    - debian/arm64_test-video
+    - testing:arm64
+    - fluster-vectors
+  variables:
+    HWCI_TEST_SCRIPT: install/fluster_runner.sh
+    DRIVER_NAME: qcom-iris
+    GPU_VERSION: vpu33-p4-sm8650
+    FLUSTER_SUITE: sm8650
+    FLUSTER_BACKEND: GStreamer
+    FDO_CI_CONCURRENT: 1
+    RUNNER_FARM_LOCATION: mupuf
+    CI_TRON_DUT_SETUP_TAGS: dt_gpu:codename:a750
+    S3_ARTIFACT_NAME: arm64/kernel-files
+    CI_TRON_KERNEL__URL: "https://${PIPELINE_ARTIFACTS_BASE}/arm64/Image.gz"
+    CI_TRON_DTB__0__URL: "https://${PIPELINE_ARTIFACTS_BASE}/arm64/sm8650-hdk.dtb"
+    CI_TRON_INITRAMFS_CATEGORY__50_PLATFORM__0__URL: "https://${S3_BASE_PATH}/${FIRMWARE_REPO}/qcom-${FIRMWARE_TAG}.tar"
+    CI_TRON_INITRAMFS_CATEGORY__50_PLATFORM__0__FORMAT__0__ARCHIVE__EXTENSION: cpio
+    CI_TRON_INITRAMFS_CATEGORY__50_PLATFORM__0__FORMAT__0__ARCHIVE__KEEP__0__PATH: './lib/firmware/qcom/vpu/vpu33_p4.*'
+    CI_TRON_HTTP_ARTIFACT__FLUSTER__PATH: /fluster.tar.zst
+    CI_TRON_HTTP_ARTIFACT__FLUSTER__URL: "https://${S3_BASE_PATH}/${FDO_UPSTREAM_REPO}/${DATA_STORAGE_PATH}/fluster/${FLUSTER_TAG}/vectors.tar.zst"
+    CI_TRON__B2C_EXEC_CMD: "curl --silent --fail-with-body {{ job.http.url }}/fluster.tar.zst | tar --zstd --extract -C / && curl --silent --fail-with-body {{ job.http.url }}$CI_TRON_HTTP_ARTIFACT__INSTALL__PATH | tar --zstd --extract && export SCRIPTS_DIR=$$PWD/install && $$SCRIPTS_DIR/common/init-stage2.sh"
+    CI_TRON__B2C_SWAP_SIZE: '16g'
+    CI_TRON_TIMEOUT__OVERALL__MINUTES: 75
+    CI_TRON_TIMEOUT__FIRST_CONSOLE_ACTIVITY__MINUTES: 0.5
+    CI_TRON_TIMEOUT__FIRST_CONSOLE_ACTIVITY__RETRIES: 3
+    CI_TRON_WATCHDOG__FIRMWARE_TO_LINUX__MINUTES: 0.3
+    CI_TRON_WATCHDOG__FIRMWARE_TO_LINUX__RETRIES: 5
+    CI_TRON_WATCHDOG__FIRMWARE_TO_LINUX__START_REGEX: 'VB: RWDeviceState: Succeed using devinfo!'
+    # Mesa's sm8650 jobs stop on 'CPU features: detected:', which this kernel
+    # does not print.
+    CI_TRON_WATCHDOG__FIRMWARE_TO_LINUX__STOP_REGEX: 'Booting Linux on physical CPU'
+    # CI-tron reports whether the success pattern matched, not the exit
+    # code: report lockdep (101) as a warning, which the executor exits
+    # with as 1.
+    CI_TRON_PATTERN__JOB_SUCCESS__REGEX: 'hwci: mesa: exit_code: (0|101)\r$'
+    CI_TRON_PATTERN__JOB_WARN__REGEX: 'hwci: mesa: exit_code: 101\r$'
+  allow_failure:
+    exit_codes:
+      - 1
+
+iris:vpu33-p4-sm8650-ffmpeg:
+  extends:
+    - iris:vpu33-p4-sm8650
+    - .ffmpeg
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-fails.txt b/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-fails.txt
new file mode 100644
index 000000000000..cfe70e4bf031
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-fails.txt
@@ -0,0 +1,284 @@
+FFmpeg-H.264-v4l2m2m@BA3_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@SP1_BT_A,Crash
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Crash
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Crash
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_A_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@RAP_B_Bossen_2,Fail
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_A_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_B_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_C_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_F_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Crash
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-16-intra-only.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Crash
+GStreamer-AV1-V4L2@av1-1-b10-24-monochrome,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-16x16,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-16x18,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-16x32,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-16x34,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-16x64,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-16x66,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-18x16,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-18x18,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-18x32,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-18x34,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-18x64,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-18x66,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-32x16,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-32x18,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-32x32,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-32x34,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-32x64,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-32x66,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-34x16,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-34x18,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-34x32,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-34x34,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-34x64,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-34x66,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-64x16,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-64x18,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-64x32,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-64x34,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-64x64,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-64x66,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-66x16,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-66x18,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-66x32,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-66x34,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-66x64,Crash
+GStreamer-AV1-V4L2@av1-1-b8-01-size-66x66,Crash
+GStreamer-AV1-V4L2@av1-1-b8-03-sizedown,Fail
+GStreamer-AV1-V4L2@av1-1-b8-03-sizeup,Fail
+GStreamer-AV1-V4L2@av1-1-b8-22-svc-L2T1,Fail
+GStreamer-AV1-V4L2@av1-1-b8-22-svc-L2T2,Fail
+GStreamer-AV1-V4L2@av1-1-b8-24-monochrome,Crash
+GStreamer-H.264-V4L2@BA3_SVA_C,Crash
+GStreamer-H.264-V4L2@FM1_BT_B,Crash
+GStreamer-H.264-V4L2@FM1_FT_E,Crash
+GStreamer-H.264-V4L2@FM2_SVA_C,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Crash
+GStreamer-H.264-V4L2@sp2_bt_b,Crash
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN_2,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-16-intra-only.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3.ivf,Fail
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Crash
+
+# Interlaced (field, MBAFF and PAFF) H.264 streams: no interlaced decode
+# support yet.
+FFmpeg-H.264-v4l2m2m@CAMA3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMACI3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMASL3_Sony_B,Crash
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVCANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G,Crash
+FFmpeg-H.264-v4l2m2m@CVMAQP3_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@MR6_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR7_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR8_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR9_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Crash
+GStreamer-H.264-V4L2@CABREF3_Sand_D,Crash
+GStreamer-H.264-V4L2@CAFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CAMA1_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMA3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMACI3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMASL3_Sony_B,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L30,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L31,Crash
+GStreamer-H.264-V4L2@CANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CANLMA3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAPAMA3_Sand_F,Crash
+GStreamer-H.264-V4L2@CVCANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CVFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVFI2_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVMA1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMAPAQP3_Sony_E,Crash
+GStreamer-H.264-V4L2@CVMAQP2_Sony_G,Crash
+GStreamer-H.264-V4L2@CVMAQP3_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FLD_L30_B,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FRM_L31_B,Crash
+GStreamer-H.264-V4L2@CVNLFI1_Sony_C,Crash
+GStreamer-H.264-V4L2@CVNLFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@FI1_Sony_E,Crash
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@MR9_BT_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_1_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_2_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_3_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_1r2,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_2r,Crash
+GStreamer-H.264-V4L2@cabac_mot_fld0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_mbaff0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_picaff0_full,Crash
+GStreamer-H.264-V4L2@cama1_vtc_c,Crash
+GStreamer-H.264-V4L2@cama2_vtc_b,Crash
+GStreamer-H.264-V4L2@cama3_vtc_b,Crash
+GStreamer-H.264-V4L2@cavlc_mot_fld0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_mbaff0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_picaff0_full_B,Crash
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-flakes.txt b/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-flakes.txt
new file mode 100644
index 000000000000..50f5359b7cdc
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-flakes.txt
@@ -0,0 +1,129 @@
+# Known-flaky tests on iris / vpu33-p4-sm8650. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only add a vector here after trying a lower --jobs and a higher timeout; a
+# genuine flake rerun that then passes is reported as Flake rather than Fail.
+
+# ffmpeg: failed, then passed on retry, in the first clean run. The failures
+# come in bursts with "session error received 0x4000003" (HFI_ERROR_FATAL)
+# and no firmware crash; not yet debugged.
+^FFmpeg-H\.264-v4l2m2m@AUD_MW_E$
+^FFmpeg-H\.264-v4l2m2m@BA1_FT_C$
+^FFmpeg-H\.264-v4l2m2m@BA1_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@CABA2_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CABA3_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CABAST3_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CABREF3_Sand_D$
+^FFmpeg-H\.264-v4l2m2m@CAMA1_TOSHIBA_B$
+^FFmpeg-H\.264-v4l2m2m@CAMANL1_TOSHIBA_B$
+^FFmpeg-H\.264-v4l2m2m@CAMANL2_TOSHIBA_B$
+^FFmpeg-H\.264-v4l2m2m@CAMANL3_Sand_E$
+^FFmpeg-H\.264-v4l2m2m@CANL1_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CANL1_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CANL2_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CANL3_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CANL3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CAPAMA3_Sand_F$
+^FFmpeg-H\.264-v4l2m2m@CAPCMNL1_Sand_E$
+^FFmpeg-H\.264-v4l2m2m@CAWP1_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@CI1_FT_B$
+^FFmpeg-H\.264-v4l2m2m@CVPA1_TOSHIBA_B$
+^FFmpeg-H\.264-v4l2m2m@CVSE3_Sony_H$
+^FFmpeg-H\.264-v4l2m2m@CVWP1_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@CVWP2_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@CVWP5_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@HCBP1_HHI_A$
+^FFmpeg-H\.264-v4l2m2m@HCBP2_HHI_A$
+^FFmpeg-H\.264-v4l2m2m@SVA_Base_B$
+^FFmpeg-H\.264-v4l2m2m@SVA_FM1_E$
+^FFmpeg-H\.264-v4l2m2m@SVA_NL1_B$
+^FFmpeg-H\.265-v4l2m2m@CIP_A_Panasonic_3$
+^FFmpeg-H\.265-v4l2m2m@CONFWIN_A_Sony_1$
+^FFmpeg-H\.265-v4l2m2m@FILLER_A_Sony_1$
+^FFmpeg-H\.265-v4l2m2m@HRD_A_Fujitsu_3$
+^FFmpeg-H\.265-v4l2m2m@MERGE_A_TI_3$
+^FFmpeg-H\.265-v4l2m2m@MERGE_D_TI_3$
+^FFmpeg-H\.265-v4l2m2m@MERGE_F_MTK_4$
+^FFmpeg-H\.265-v4l2m2m@MVCLIP_A_qualcomm_3$
+^FFmpeg-H\.265-v4l2m2m@OPFLAG_A_Qualcomm_1$
+^FFmpeg-H\.265-v4l2m2m@PMERGE_B_TI_3$
+^FFmpeg-H\.265-v4l2m2m@PMERGE_C_TI_3$
+^FFmpeg-H\.265-v4l2m2m@PMERGE_D_TI_3$
+^FFmpeg-H\.265-v4l2m2m@PMERGE_E_TI_3$
+^FFmpeg-H\.265-v4l2m2m@RPLM_B_qualcomm_4$
+^FFmpeg-H\.265-v4l2m2m@RPS_F_docomo_2$
+^FFmpeg-H\.265-v4l2m2m@SAO_E_Canon_4$
+^FFmpeg-H\.265-v4l2m2m@SAO_H_Parabola_1$
+^FFmpeg-H\.265-v4l2m2m@SLPPLP_A_VIDYO_2$
+^FFmpeg-H\.265-v4l2m2m@TSCL_B_VIDYO_4$
+^FFmpeg-H\.265-v4l2m2m@WPP_C_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_E_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_F_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WP_A_Toshiba_3$
+^FFmpeg-H\.265-v4l2m2m@cip_B_NEC_3$
+^FFmpeg-H\.265-v4l2m2m@ipcm_A_NEC_3$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-13\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-47\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-54\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x196\.webm$
+
+# ffmpeg: alternate between Fail and Timeout, without a firmware crash.
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_3-4\.webm$
+
+# GStreamer: failed, then passed on retry, without a firmware crash.
+^GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_1-2\.webm$
+
+# The numbered Chromium 10-bit AV1 vectors fail either way from run to run:
+# caps negotiation fails at once (fluster: Not Supported), or the pipeline
+# stalls with nothing in the kernel log until the timeout.
+^GStreamer-AV1-V4L2@0000067[1-5]\.ivf$
+^GStreamer-AV1-V4L2@000007(1[6-9]|20)\.ivf$
+^GStreamer-AV1-V4L2@0000076[1-5]\.ivf$
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.264-v4l2m2m@CAFI1_SVA_C$
+^FFmpeg-H\.264-v4l2m2m@CAMA1_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CAMP_MOT_MBAFF_L30$
+^FFmpeg-H\.264-v4l2m2m@CAMP_MOT_MBAFF_L31$
+^FFmpeg-H\.264-v4l2m2m@CANLMA2_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CANLMA3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CVFC1_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CVFI1_SVA_C$
+^FFmpeg-H\.264-v4l2m2m@CVFI1_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@CVFI2_SVA_C$
+^FFmpeg-H\.264-v4l2m2m@CVFI2_Sony_H$
+^FFmpeg-H\.264-v4l2m2m@CVMAPAQP3_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CVMP_MOT_FLD_L30_B$
+^FFmpeg-H\.264-v4l2m2m@CVMP_MOT_FRM_L31_B$
+^FFmpeg-H\.264-v4l2m2m@CVNLFI1_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CVNLFI2_Sony_H$
+^FFmpeg-H\.264-v4l2m2m@FM1_FT_E$
+^FFmpeg-H\.264-v4l2m2m@LS_SVA_D$
+^FFmpeg-H\.264-v4l2m2m@MR1_BT_A$
+^FFmpeg-H\.264-v4l2m2m@Sharp_MP_Field_1_B$
+^FFmpeg-H\.264-v4l2m2m@Sharp_MP_Field_2_B$
+^FFmpeg-H\.264-v4l2m2m@Sharp_MP_Field_3_B$
+^FFmpeg-H\.264-v4l2m2m@Sharp_MP_PAFF_1r2$
+^FFmpeg-H\.264-v4l2m2m@Sharp_MP_PAFF_2r$
+^FFmpeg-H\.264-v4l2m2m@cabac_mot_fld0_full$
+^FFmpeg-H\.264-v4l2m2m@cabac_mot_mbaff0_full$
+^FFmpeg-H\.264-v4l2m2m@cabac_mot_picaff0_full$
+^FFmpeg-H\.264-v4l2m2m@cama2_vtc_b$
+^FFmpeg-H\.264-v4l2m2m@cama3_vtc_b$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_fld0_full_B$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_mbaff0_full_B$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_picaff0_full_B$
+^FFmpeg-H\.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1$
+^FFmpeg-VP9-v4l2m2m@vp90-2-05-resize\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_1-2\.webm$
+^GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_1-2\.webm$
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-skips.txt b/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-skips.txt
new file mode 100644
index 000000000000..a003a7f93298
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu33-p4-sm8650-skips.txt
@@ -0,0 +1,60 @@
+# Tests skipped on iris / vpu33-p4-sm8650. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only for vectors that break other tests (firmware crash, IOMMU fault, ...).
+# A vector that just fails on its own belongs in -fails.txt instead.
+
+# Under ffmpeg these crash the Gen2 firmware ("received system error of type
+# 0x5000003"). Each crashed it when run on its own, with a known-good vector
+# decoding fine afterwards, in at least one of two full scans; many only in
+# one, so the crash is intermittent. All but the last change resolution
+# mid-stream; the other resize streams fail without crashing it.
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-18-resize\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3\.ivf$

-- 
2.47.3

