Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330312;
	b=v+CWPUtsAKGB14+y3uLDhJq/WLr58DxyALB8WbtXO5UO4VTRfGRLrgxVNj+7LrEn/uI2
	 pJWdgkuO/tPypvVreaQTUbyghAAayoJo9/14Y1u7bXtDyBhOLeGmYrx+eyk52L00dLvrp
	 hH1Z+c/39Jml9dOuZjiPU1FikExQyepEbhWg/LB/fxpdcafPCf4t2TCmzoUUYzSbXync8
	 mneWHd2tIWTyXxUpyasykwtLLs9E8GGQ64xBX9G/lrJTQ9lipbVzQEc2YTINDGPJtZRFR
	 aGASZpo4ngYVXQo7PtOuf+UaDHgajBZD39WXMUIT3fnkFs2Sla1OSiwSGD6cuHiUU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=;
	b=Am81ZtI4FES4gitpJ1YprJeydjxX75gjSu6BxlhOWvRtM4HqneQvScihLvJrICMfm79b
	 wj24YP03tcj0Unr/Pf7ExpTN9qIStKVm2EDQwR5px8c5kp/zJnnZMwp24+/zAvioUnO+2
	 5gZyI+dec6E0g1DZ2aXwhZo6G0/hn1CYuLyT2t1Rocv8zgkMDOiVeCD/O3eryK/YUFPRn
	 wPzVZRxCpOnOKPhDrWonuBAOrPc+7QhYMHqfmol30j7SninR2BtMDi+ki+CREMuJC59E+
	 CrVMbbQkhwfPj0w7EUbuPwyofwZaS0//UDgEMR4mEtYtosjqHyJbAtxgFSKFT1B44VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BH0/1fvQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kuin3Bcj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835ED60A2623
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835ED60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BH0/1fvQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kuin3Bcj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cwTc3917762
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=; b=BH0/1fvQBa0EVniN
	uMSCZXtb33KNQGZ0D9rESIOvskosTNogNEsYMdKiczDk7f0nISMKm/cRoEDgE2lW
	IfSACXNgLaUMCExe3lWOZDu2Ok8WaGbk9RdboBLzsosdrMM5dRlP54OhxvNkLB34
	jtcu3viOJV5IAP+Vof1DDnBmhtmUw6wdJHVMZgXXQuC7CKEew1qiY9hNVp3+cpGk
	530YQBvBjPo/y4EEWtUKhEya00ZrHXV5ChHOQ/iNNZzWd49NVnVk0Vxghek02jkZ
	W+rDp55sre8vLvfuzPQei+Pa0R/HPsOipN+ZUKJXCUP4OhRvVwsjWOtDlhx1zzsK
	+QZIGg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrse7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so14661401cf.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330310; x=1797935110; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=;
        b=Kuin3Bcjj/tUr9IC84eYys6KPlEQzea9sQIm4Eoj/1wMr6HCo6KRg22Ehpe3ec3Avp
         RE6a3heES7C36aiMKRteT/1xF56P2rGHLGeLm9edjQKJ10LbzpouFTgUt5qcBi3Q5BD4
         pTCv1FsLR04593u3sbVJj9nKcoCKpWXqO5Q87Is6ZK4sLuIc5fAm+YFe4TDjFtie+X+b
         1OA62FWODvRl4lWMwfQ+iB8FPg/XzA7exf4ERhoibYubJ2UJ3KkfwXqtZGfhOSSKqCDK
         2vFQ+5E7t/t9OXHgf+ipM95XebuWIWQjqueb4WULveNLByFP0c36VSp7w3zpZSoyfLDN
         E5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330310; x=1797935110;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=;
        b=YSe3KKX8O6YTf75mn5r47czxESC90zfNY0k0D9k42z5G0CC9MOA39qJ08UPmbC2VgE
         F9P3D4N7q5HkAN2y9Tdn9HGcZF5FoH8Rbh1nFJL6T2mZ9Zwn40pIK7+6OAc3XhuFlM9X
         dbQX0h/U+AeJAobaRetfRzr1ho/r74YwqYVBRziXTgkPS3AxkxmBTIqbZkChMxrpXBjQ
         79+oT/rKORWsYmzVOgqqu2g7bFwxVaiVZ5VqMsfSG8US9UGEwtzalhKp8Z/WxGUcTgRA
         Jxcithu8k3XArKMEVhbN5M+ZSLZotfGAdC+VChhzfKx1hXzDHGjJB5YVYq4T7jtuAusC
         eLBw==
X-Gm-Message-State: APuU4Z8J/oX2EjYUUYWMMjF1Di8aIyKezIk6NjUEVGJ3HTe12nk2sFEs
	iyT2lSoRu9071/CGFmGhXbDYwp8hVZLFGtrvW6SCCz92tN3Mfi3XdvLQcIc8fpaORFIEOzn7NhX
	/boI5xX2yaAsMJYxSKG2lILkhr/wSnCnxUtmM9OK/juDC4OOdaMlI7bqhyCqaPiSuew==
X-Gm-Gg: AZFdTZcdoiphghRNTbzSwoMh2U7nXbo0Utdy5jm7CyYR34H3Gm9I1BejNyPZI3abpEZ
	9HpBEXbPmPdVvZc+hwyyxSJS4QW2VTtydi4lpDSSaUwPVqXiRwJ0+0EUguzfCOJOeDCZwO6ZlJK
	Fq/bfl0UxSQTvClkj65a5yRoy7uIxSYVlIgM38FeJ3TQlscAUtSM924VMz9IsowdEM7ptkDQcZj
	MyToZdBjFOTm4grfbYTml8jH635xdI+GsyaQdik4XXgNZ1cMDzwdGZIJJ5L7VBYO5Rbcj8Z5ZAA
	eSi98BQgJXRt74hMEsTmPtoDmIv93R/FTYg8VCllxRx73LilBeObUvPhz5/7/Sv/isHhxDA/hnN
	mVOBbFMXNo5D2TscXwIf59hPE0OjcMvZj+cUK/2XjP3OR+v9hZfgKg+xj5he+OubPYdTGEmlfRV
	YdNcDjuQgvBp6ajb9oR021UVpK4PYwy4psymUQ/O5ZG16IjmQ8FF+kBiuqODgxfbtnpL4ny51cd
	/pDaDhvBYpHhB7kLcLhKC3MZ+W/VuVBN8eukec=
X-Received: by 2002:a05:622a:c18:b0:534:20b8:5d1b with SMTP id d75a77b69052e-5602fde33damr31595861cf.38.1797330309677;
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
X-Received: by 2002:a05:622a:c18:b0:534:20b8:5d1b with SMTP id d75a77b69052e-5602fde33damr31595521cf.38.1797330309166;
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:08 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:58 +0100
Subject: [PATCH v5 07/15] media: qcom: camss: csid-gen3: Report the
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
Message-Id: <20261215-camss-hw-ts-v5-7-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: SJZefVersV9P0eXbB656PNr_okDh6Ea2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX7ZRZgYLwXoja
 +e4rGim0xFD0KozBJTIch2FLDCafTzPdJTLTMMCK0ajHIw5wBu/VxWYMiG8IRLGFcBx86phtrkv
 ss1E0BT846g3QQpW5fGvSUwtZ1UBkts=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211586 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=uYcjsKY6Ai37ZVY45MYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXwyLZBz4O9a93
 tOCnoYeqlfNfW2tniwdyFhTuLIVblNUScBFpGllYSsb4CRS+MiFvVlJR3vrql2jGKI1VAn4fxGf
 sER+p/EcdsQWhhu8FcSDPr6jajsVM7+GvJ8uiDxUfmMjB+uRp26dEefSZ05cWLWyP9Md7fEoDjw
 3m4/WLF7C7YetjNgXXVItmlx4GIhigfvEk799L7+HUPzloua43m8lZrxIRxmAKPjLx+7OFWnqE0
 1VEFfxDHyfIDLOwTQmJE3VHAFa09X6vmA193i/P7UcBzIIlxuzIl5FDFWACGvNFImgJpylMkNfF
 JGONxX0kL41dcVvhxnb8glsy4Gb5o0O053ciwuabeDsLRGD02y3QBWEwDVk8uQrk3goZgOy+yzQ
 Urfuwfh/Vyy5PzCCrzseEebPaocrzCjB4OwysMmT50u2/BzkbwxGsvDN53HTpNVa6Cu+tYAJybx
 G3299Uhz166a4/5D0NQ==
X-Proofpoint-ORIG-GUID: SJZefVersV9P0eXbB656PNr_okDh6Ea2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
on every start of frame. Implement the sof_ts operation so that the
value is used for the frame sync event and the buffer timestamp, instead
of the time at which the interrupt happened to be serviced.

The register pair is latched, not free running, so the two halves belong
to the same SOF whatever the read order.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen3.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index e3a06b54e999434e95c5bb72d326fe5c81646879..183a86801e7b56f3e5376821ba0e2f0e9d6fcbdd 100644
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

