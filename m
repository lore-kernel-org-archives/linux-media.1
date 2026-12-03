Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316827;
	b=P1xBHR3pIhu5TS0oSceIaXxdE7iumy1iJNTEFS6zNLmVvCrkTBb3Cjj6FOLSxOk+yi7I
	 kBDQJzepbmTYHBV2VjlIiXKt2qjOP7CcZFNXWFYJnTYWMAthKLnSKQELzCDZZsvwhl6wL
	 keDxH1obqY8Jfo7bFIT9CJHKwk4x4jKMmneJ+E9iSN4dRzHjZvly/+g4kRvF7mUoKyc5A
	 ps9Aq2Sn4T0GQEsA9Bbgqts0KA9VmlO3dX4KQcBB+0sNwkr1oCU9ysHLPIYDBcCvNYRnl
	 7WWwHcS6k4FDThhl2czeIretJgVbgFqkguhrsJUtuD74uSM1wYvMswj+nBfzPW3Xo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
	b=oJpvifSHVAryTDlnOC9FOHwo80j/bcEPfRzJGzLSpOj2SjHcqbNHomkxFuvRSDZYRijg
	 E77JllFISLvYJxVKlvSoGwomr9TR5NctEVFcrsM/x6DwG3Poh2RZtS5id2QI4CSDo2ulS
	 YDF06Hy7wQUzn2y5r9UWakSjOp0cAjPIyV0bcX4PYZ8C7xfGkWzhI1vD/MzkLS99f7+4L
	 QTHWMXLQR0vjYuCH7vzRzKBtSOF6fExzjM7BUnw95UWoBQi4H7QpHVBu38AEljHceLBFR
	 9w0sxLP/MS9TGiHzt0qFRPsBSU3iiA6uWenPgJu+aNMLxEV3YNsmCh/Ociq7Px+y8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O58GNat3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyYk5NHS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672B2606A6A1
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672B2606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O58GNat3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyYk5NHS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmZWV3830301
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=; b=O58GNat3m6shBZR1
	/6SKvHG18pEZcXsR6fp/o8R5CoYzcyjZfo90PyHBfe5N2+thAp+zLH0o3mdbiapX
	Hnsjjl3asgh6KMR9bSmxFixaQl8Q6muG4deUGzll6QFH30T4uC6UQ4eftNpvESLB
	RJXO+Q9XB+LjSFnpy2c5n6l776HYxI4TTE/V57/kAzq7I/FB9uHZVYBDKb8GMZB5
	x5rwIIQ0lhgWAvWl5gzAE/GkSGT/7W2yHIIEygONcCZhXKLx1L09N6uHq05cIhYI
	PwN81K/4oxonGvU2kPU2yhmu1GtqE1MA7OCVRarJQbO7cUq0aQRdRDUKodsjMcEG
	FfiG0g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42kd0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:46 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d60a8bf5so25635137.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316826; x=1796921626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
        b=NyYk5NHSJDQQz+WCP8wKdBYN3fTHwX/nzNduuOAJjOFrL4qEQSGTB9HnybZfp1+Q7B
         N6Tu3avqzFWDpaN500ELIfpYGyt++56xv/xs5rvmkgrBSNWBVVMHxI4D0lbIrgJdGx3C
         NbNIfX4a06w0nI5V/fDhWugaJTCpHKsJMJZUrFzs5lrafQ73LlUMVsFZZNhXpWY7IGYo
         drsdl5OMM/nNiyHa7bCfQRXDrg9rEa2+ixTuT8BAYyNcj0HZLqPMz0la9eaQ5a2RTJcy
         RqtEJT5KdF5SxtTgbqms5QKoYD2uukqAcJh+LuzNOHLvgZ/Dbess0X6VmUfwFO3eIXP6
         hQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316826; x=1796921626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
        b=rWHpXwyeGLb4yRua3q2QetK7s/1thFGwN3s2RMvlPoueVJe0eXBEJzyLThJFJekRVq
         pyp6hg5oUpq9VKn7LymNWVO/F53QpS8bzGFRQZ60gRNlDZ2spJ237HvPWjBHyJV50Vs8
         bxupeVS6+ldSAZSouPPZyp7YV7eYInXSIvE1UmUxo7u7C0ee7ZK821pMh5r1BJrqR+mC
         MutUQygaDs7Ly8iX9Qtm16gJ/rsZSpY7GPDEPJ6rgdMbSWID5uGVwi2Qig4TpPsfVUsI
         LqKoYbb+K+YrPaRnT2GZKhz9JoMgJpiUiV0EeAFRbmHOFxKuwPRsTXkfBVJvzVE/k4sB
         ySZQ==
X-Gm-Message-State: APuU4Z9DdsqZ9WxYBqkWoxAD15Tl10vV2QhVpTh6GtHc9AZDUqYExMP3
	NiGr5tVj52lsaJf1CBPKP1HsF6Gb73hBVcdTTUrz1nP0KPvgRkQqVmMcmCWImAaInqRu9CgV7/y
	iBMrKjTGOLHvRR0FtU7xaozK5v3R+ofjyRFMuOjsYzPZnmRuKY//9g70XfqhKpwvRmQ==
X-Gm-Gg: AZFdTZd9YfFbRc9hIvfbU0nKtiUkMKOj+RpMbAkkgV775keFSY4hx+egqiMEK0P6YfL
	ucn6Ma4b8uLAeLTUzPaXp1A0gvjID/8J+MckqV0k2pXzl1AxKVIllmjNrEgeZ0Opd59peCbFDgG
	X/CE9eC+QPLHwWhPmBoa6RSTKa7ex+EBP/X2KYDLM9q2IFAIGNvSGUkLQIfbt8VyhebsHaeD72k
	BR9VLWHAfnfOTSX+DuXlU/y4Q9mS+UlILMJyaGnV93YfjR3fDWlXBexyoTzCfqi6zo9AgiLFvPC
	hm/dLcNNZDMkHFPFqJMkdZkjT5B51omwnqK5k0F7FV1z4/LCi5dWRqHR7gbkpsJhUb9QZOdUq2M
	6NOxdqBGATHDscwYvPVUZy8KvBXzKWMZ0tp8EcCT8dpFwV0yJ+ONzSpWccN+DcVeHLe6iPvYcqy
	DxDC7D/xVDW2ar1yRFW0GFnOtsc22ErT9hK/SJGTvCYR75Gn9vqbBWwHZb2CMYO8NHaUhNTlhpR
	UAph3iWM2rkC/xCgZwhmlmUa8yi
X-Received: by 2002:a05:6102:3e8d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7d73935af9amr29226042137.10.1796316825560;
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
X-Received: by 2002:a05:6102:3e8d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7d73935af9amr29226020137.10.1796316825081;
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:39 +0100
Subject: [PATCH v4 04/14] media: camss: Define timestamp registers for
 csid-gen2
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
Message-Id: <20261203-camss-hw-ts-v4-4-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b119e9a cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=3Wk6MWIrbtHnLGL1blMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXzKuQvWHVYf/c
 MlxYa5j9v0FEpIsiz0q/iGrtL+ieHMwMhrFcmjmo+COH2J3/dQCh5GaEz36wlsiDiMsRKIsNZo2
 pzoauQqianXfat1NvK6G3MqQO9fAgbx1cNDVoYARRB+FMKFBmNXZOHb67U/xBFcgq5NCzVai9M9
 sDBiesVdw0tfZl992ymKrI5Yk6HtZsuScb/mZ2YtYDtaj7DCyhaAe5MrHxhh4OiE2bZ3JS1qCoF
 AUlScNmwFmluQ2Y4HH4x6nRCrvg1DajpTSWsKOHIB7TUWN+z1RqXSZjM5COJaMj8/L42N5JuVXB
 fwFaj6KsJSqMHzsbQ1DEsucmbKYKtSIA9JSeqh4miLKUw4dqXnnwhtjsiYJBIcMwEQT3wbMtjPD
 uoVsEaPuAo+/l0Ndk/nB5HIMRSuaNW5uO/92OoQw1hyWHbEzJxhoLrqN8Z+Gtd4lBbHKiATt4Dt
 VJMKUIGW1MOAK6qqs0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5yYaOGNQwkU6
 Fhklkbj5MwPFZRloZLySj1006h4XfTowwtU7UpikgPvX5Ivoww3k6KEGjTkgtEXjgF3eh+Km/3w
 ntO/kUnnDeHrqwUOtTSKM7z/cnFhjU8=
X-Proofpoint-GUID: OHGimz_M4ThkcEtuinbwMN5bdQpEOLaG
X-Proofpoint-ORIG-GUID: OHGimz_M4ThkcEtuinbwMN5bdQpEOLaG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Timestamp registers inside of the CSID block are available at different
offsets from the CSID base depending on whether the CSID is lite or not.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index a351ac4b91728b981fe80e030fcb5ebfdab138b2..85e9eaf78df75f95d5f44f83b45dc7a3633401d0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -121,6 +121,22 @@
 							+ 0x100 * (rdi))
 #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
 							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
+							+ 0x100 * (rdi))
 
 #define CSID_TPG_CTRL		0x600
 #define		TPG_CTRL_TEST_EN		0

-- 
2.34.1

