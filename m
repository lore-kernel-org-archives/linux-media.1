Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330308;
	b=j0u078mUnULbtKVo7sV+JLIQvVMJ2xaYzxw1dBjBzV4J+jJcMhtKAj+Ln8zUIJgNYYV5
	 zLBBj6OJNK6QuMthwPH4yxljy1S6z/CoYYdwReKuS0UU1ht0nKqfVRuSpmYXJ+gdZHY/a
	 4LDg1CvkVlFQuT4mioSkkZnoGs9j6qZOOwloVjgFgOzVVjcAtpvn/Ahfl7XZd3UQYhGOw
	 PR9lp1v2U6aELZxDJv+rOypdgbq0GSmq3hCIOygnqeGYrvbE2MOAa4/Ph0Ed9acTV6gVm
	 dBjxBQSudlryLn2IJi9vfrBrjRrRDKWhAQ/zzMIDc8EcMxM696ElQvdnswtKsp5nDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
	b=jWeaZiGrr8yiZ2yYrJxX4zScsy4Z06X7ti31IYPEQCA2eqF3j1QjFTIMhQJiSF2wqwKL
	 dAEn5LuE6PHZ0N3EnH7XSugZLgqpbLgk19g6IToVfcTN4vaVfuCoVHhJVCWL4Ny7EQsn7
	 lJcKaE4UlnVdGij5JPlJfOBBHEJo67xJ3wBdzfpc/5zuo5FIulY7MK7HuPQAgclzpMij8
	 LXXznpCJpjjsspbtM4rv52zUtqVCnc1JZQ7AEqQTFKbowj45G5HC48ZLfc+WHpDtwQ20f
	 fkS4+Ocj99OpYp0TyV28wXuVyzdle7MKk/IKMnIDLrLDvrXzudUlrgsRuVVXMtq8Fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVDXrd+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmsSe91o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93866606A68C
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93866606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVDXrd+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmsSe91o
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vSew2763127
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=; b=KVDXrd+qWfKdNKR7
	wfuBpiiL8F9623e7hkRwYuJjwsp4f9XTdv4wacW/dt6ULCJIQrbCX7REPVHWaEm3
	CC4bd0sWCdePwR+08DNapS7eYxd3EMC6cDBhIjnedyZiH6ojBiluAgc/h9HsGpLQ
	7/hOnty4T1YYoi64lmO4W7Fkbqg2595o3lZX39QHOUqpPk5i/HMRuCIlG8C6P9lY
	5ahdY/KmMUb7KP9UushUIBLjAzEM4bp9I6EuXeSJPN/yAuWdJddiEkkHhZqif9Yp
	Tz+YVBTWvL/iZnIN3yTvhwM8GK0B0iGw6h/LsDbPrKdDzui7GPdxwB8d+9bP+qXi
	+rTCJw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sasnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so11021021cf.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330306; x=1797935106; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
        b=CmsSe91om7M63NAPQsqcDF5Y4+9oGA6zYCxnRFYvdN0ye7GDkt81jjAY4Vlv+pQCRN
         63E52ch0q60Oi1S1DtF3UvphSHrBMBDCJzsiXYmtgnWssiQuGzyztQOMfYP/RxdnVPHP
         o0I3vZoppY0KvB4nBwVSMu5VfDUm29XbgueoDk64Z4T33wO7kQ0u25pOCKSTWEUJt3oL
         o/IikljyRWsrLMrC55HdiHZA30yskrS0YgjTWixTAMLsWzCFynWUdR1dgrm6EKBxBJhg
         kkbvtSr/G8N23zD9VvlDDQ8VjHSyWmnSoVSH3hBPpvB111i1Q6nHlpKV8lVe2I6fXMUD
         TodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330306; x=1797935106;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
        b=sR13V+2Nhsf4wQzBJ6q8zs7vKEYULQWFWIOfX1I5C74ASS8Cda6bfcr1HyP5QQ2EU0
         gDrGqiyOmrLh9v/j3bDF3FduGT5L5e8K/fzIVkn26KPOBMRtDNSNjQUNIuLaGBvNQu5U
         EptJivKwC71BH3+AxCVX/WacyMfmzJFbIMJ8WHQNHvNBzjSuKZe5hfAF98h080HMpVyE
         aciszMszaqI4I5iIfNXGMWNRm2BONCISfb9+yJwQyv3CyhHaOoxAkMuYjfNFKH1xS0Zo
         xPZD7Huz+5QfwS2sWXorOwQUu0x7yI9gFJmkJn0Saggz+y5jDU7uTbihicgLs1cb8EpH
         DkrA==
X-Gm-Message-State: APuU4Z9jgknm9uNNuI8q3TgbpOu/N9GoHPDKwsnvTGdNBDzN+g5f4KUq
	rE/zNifk04VySa9cZkWIuN951s/Jxy9DlvmFvWWcONPx8Oq6eOrOcaRARaI214y8Ql0SpoUOBEO
	lQiGy9v/vNTx6loWZKb9voudTC0PIIs+RsW4uyIIxAE6jw7qXAoGX1PrpBk0XtABCzw==
X-Gm-Gg: AZFdTZfCFy70ZHOlzEjjtJ7MBuB/oD8PRg3sqsId4Js2UcVIwZLdroZGnPlSiOSdv8Y
	oSf2WCpuehJTZ1RiE+Ns94WWNZxiblTLZhuxYyVw6ynsCjjINjvUYYEibBCrWPTNBSH1s180M1T
	U33qWPI2Rdufh/PMVYtEXajibyTx7kxMaFTsMROu9WmC7QXojp6QXMpwGFzp6700yXnllJp/Yn9
	uNXawGcXVNuCfpVCVYFYMqVexyUVf+gps5BRxcnU+oz7X6mXCW6Hb6uLEtXkmIAW8KE9aMUealn
	BCccGWxiX1XBF+ZNYzAMgkDIQT4gxVqCSnUEqI/gARHE44biFMyYWnErT2jec9ZjRI0VubWWJlY
	00QNl36ETkRotoq/hGLxkPdfdMvxJM/71T0sJdsKNqZhzuyAMLWNgOwpedRsYnwp4uQ6My5ueA+
	2ZI8BOEmsxFW+r/+TXr/X9HKSTqevezj6Y5+LIS4JBc5ObwNVSQxVZmKrCimbzus2I/C1hAovu6
	uYo6pFf1+hTik9qRWkk2jsdMw9zYFcq7ssAasc=
X-Received: by 2002:a05:622a:1b88:b0:532:9282:ea51 with SMTP id d75a77b69052e-55eab58cbaamr147631741cf.38.1797330305645;
        Tue, 15 Dec 2026 02:25:05 -0800 (PST)
X-Received: by 2002:a05:622a:1b88:b0:532:9282:ea51 with SMTP id d75a77b69052e-55eab58cbaamr147631471cf.38.1797330305018;
        Tue, 15 Dec 2026 02:25:05 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:04 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:56 +0100
Subject: [PATCH v5 05/15] media: camss: csid-gen2: Report the hardware SOF
 timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-5-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxFKVqQJtMbv4
 nf9vmOJz9S4vxPSVBCl1sAPDhWHUWu3JPl+1Y/oU+9oUgcKWyZEg25OhCWhdsBaMy4VGtvQmPpA
 q8PE4eX0bm03P1ky1PezT2wsj/QK1D8=
X-Proofpoint-GUID: ZADrY6ihfA1sVx6DUszQyjIAQeciaY6b
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b211582 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ZADrY6ihfA1sVx6DUszQyjIAQeciaY6b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX3KLHNnyCmxg0
 nO+NOe6xxfCyQ3b2rViYD7rStTn6L+sgwXQybWm32oHwZhc0rjZ84Uw9rv5dCw4rcF60WHrXH2B
 QzuuEJufHkxFJnvbUiO7WcTzApvfz86VSzwd0Y7WhD09rgMZNpbryfJUxPDC/DDbpqauIZ0J2/6
 FHRKVgt+0Kqk53H39YJQ1jwHqm2QFxvydzUvpWhb84JuFxXW/SoEh3m05Xx/+tHGkFGy9bU7elb
 5ch7Yrs1BYU6o39FRR6I4yn4YEtW9ebCdMDs/3uNObc3z3cJWHjXfEGGHOq3s2ZDtchRiBNHpcV
 Y9pJZfKFJZhquiWZRIUNYEQRKDoKUzS6oV6jiK1TV1E4W8ADpkWbd3U/pq7pZWzWJxJhoaWtYyE
 rFeAL/LOKkwkKfeFcd+87m2hWUcr+bXPJLOqn+oQpHMXUF1FNhgL4q9Ioss8A0ZEaTR6H31NXRj
 Gd+WmnHKSaciU+rvnqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

The CSID latches a free-running timer value for every RDI at
start-of-frame, a timer that keeps running across system suspend. The
driver already enables that latching, it just never reads the result,
leaving the frame sync event to be timestamped when the interrupt
handler gets around to queueing it.

Implement the sof_ts operation to read the CURRENT_SOF pair
instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
following the reference Qualcomm Camx code which only interacts with
CURRENT_SOF.

Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
directly.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 429576b108c5292888c527633d9ac19682d06377..858330cb1e31876fa8391957836a458289f3d0e5 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -380,6 +380,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
 	return 0;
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
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -463,6 +477,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

