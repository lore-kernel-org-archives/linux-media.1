Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512352;
	b=pRmev/cyNW3KdswfDGiYRMq1n1ftFcOd/yziGw267OtUs7uz69uOQ9oc92lCBN7upn73
	 FxsNDdVs14m58h04b1lpdcqM4MrbNciu6REWGvHAOn6X2ezbbQyLmySwaKh2no42JSHNM
	 nm3Ns6eFzXMkFoFO+BmpCHgHi1/0jKGcXe3kojW4R1Izbit3I2xXpkPEKimo8/DHYgc0R
	 b/0yxYbCYXMA+//dZ6h8azNzuQFv5PxBMK3KCIHFI/AXiroqCRsg82Yelx5HotcM3gR72
	 Q1Bsrthl+8kgYHxum+MwoMyByV/Xhd4DLcF8p8MvrlM7bxhkiBgXViw31jGHkruJoOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=;
	b=nvGXC8ZxDXh7vRGNwUNbrPDhYBNIujcMi+WKDIx6bL5qnYEozH2scmoF2OZmEN793x+D
	 tG0WAztpaL3xmeIWpNYCLQxGtFiPRw8LBaTL3BAWgN0db6Syej4WfH0QNymz66u2noEJz
	 SmlWcXx7DZm//MHX5Kz+rpEEI5EDuz0z7ZwH5V8kXmfJqTfIFHbq3T239zjNaVKvTV1MI
	 mIq0TpdkrC5Yv1QGyh9PR103cX6ovP2C5G/pyUKURtHmhMAogyjwxCXCSJin/ws6fQyhL
	 Rh5kWRgTXldgTT3FQmpT4PQ3rNUPMyVGEBj1oX3oubeSw2W7XA86kdzp9qL+NAe+NZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Lv/4aQJJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hB0SHRq8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACEA606A330
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 23:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACEA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lv/4aQJJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hB0SHRq8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K61Ir3617048
	for <linux-media@vger.kernel.org>; Sat, 5 Dec 2026 23:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=; b=Lv/4aQJJHUHSj/r3
	nzLap2M/0rxZ6+c2OkuO8FTqavTIX53mCGfeUMjf6whaMSV16+f3dIc0NsxQ+AUY
	UioKZuP7Eq5kZQ2kQZsuDRETH47CpP0uGf+lMIBmjJWyYZTl6Yp20vprGpQwMn0z
	QyHmyekSFGT7iVwtK/dHTcKqz6uaxZrn2NDkSxSfeh2MmzjP0hS99jgvNu08XiGw
	In1nJtBNNrMHWsMYoQrDa7ZIqUJ7yuB2Db6KYtvwyWuukWJH++8z8WPSIOPQzJtZ
	/i0roXU2ShoEMay9G00Q3mCip+VXX2/U1iMLjiPQU4TT4HlFdLQh/dQTBmvrskDx
	UauJDw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh2b25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 23:12:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so386511685a.3
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 15:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512350; x=1797117150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=;
        b=hB0SHRq8cFB19lfpMOXWXxUywNauEbvzvIv97sZktH1PZuR+Bno4pzLfu2TUDCJdTB
         nJAXVSlWjffrQ4TaPQPCrk1il4yhmD6turSgYJmMgEZTmHPANWRssP6C3WHqRWoJwYqL
         rYoxZeoQTHC9UNFMAjxJpQoPktz84+qSEchvP/Teqnjq3Ch9W3D4nbKttcfAMzVsLG9r
         RjJL081mQXAjluCmH8MRXInYet3+XU0OyyXl6cqhWVzaqfgV/hhlRdDkemmMmIdS37xa
         +rG0OKnNDrHsEz+4qggKCKWjuPDxuDBP/CiuGhJKugYqyk4dItA2A6mSAbz5v/QgDpn9
         zYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512350; x=1797117150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uypNqxNF+ns1wW+o/do22A3BIiywp72M1WvtWZLnaP8=;
        b=S/iFZdCPqZ77+SyJb15RK7A5R8B6SlAA0OCM9TNtBH0jN7u5akFGTNjOpEBX6hzsqi
         ddHLE1CgYG5YcrH3eOjls6W861ojrYDepJgPsTu2fSS+QDFce2kn/X5iHE3go/Mb0ECs
         mTaVmCogunCnnHDGgw9hiEkFsnOPy0jLKdhKiEp5/5XClyTURiRcPW5zG1NIWDKZvLEm
         zWnuJ+Q0Z2jHuvCn7qwCObC2vFA4jJ9e9+4M6TExA5sqKQ3kq7ORIfRVIL9PI6s7qsp0
         2vUyViOYIZ0EI+nyV9utluB/eQabFYuwSa4zrxj8/GFeQmeaOQLUdcGuzWggmhPAgOHe
         HRWw==
X-Gm-Message-State: APuU4Z9gIlvv7LG2bq2zn8KzSpsvw5LDQwZzhMTWG692sFyrsHdVlFnV
	If3dzjkZoFyuZthoxYM7aRQi8Ts/xABNBNy4cHvvmVr0qGqK/eCpKdqFNm+joyay9nCGSA8pSXl
	IU3HqN4ogKI5kdeaHjcYpDoo/sp/5JEjfqOqLedT368dRBTM3VmBijGANzG/R58XFYA==
X-Gm-Gg: AZFdTZf4Ad6oFggh943ARbzYsEwtPEXWadrHOx04yLv4F9RPun2i3HaMOovb4YIZEqy
	jfcKhkbWL61Ry8V8ORgaCRftP6bAKKPOO/ZmUg07VPgl4Xy548CJfGPwyRoXPAHwMJIWJA61VwO
	CDYLo9ql9N5zuutJbShJ1DfZm8YHQunbpN2yYTfNi8i56wuYcW06eKe4UZ5SzIam0pgOqER4bhO
	/brRTGcKf4SfhGmW+nNJP9vonVDQBJBq5C+tZyU/4ajL8DXSCUb6CDxQ0L1dl8wtCyH1/uC9WkI
	BvUfWgMwkcBX3aSUBinj/kBaeSzZCoKwp1Yy0f7lbKdOYbyw4geaXt952KOzKONvK5qPDwfw+r2
	S9+JB/Ua0FqmiJtJJ0chwGXC/5MSootmp2pDHGludT9CHQCyE/wWrCjzDdd6Yhx20EOwHxdrqrG
	Cne+MwpT2M37tBYVyBRdB06/Hmf6kPZLHVBox7Yh4kAUXoPUfMvUBYcCr9kshWPA==
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1041775585a.32.1796512349985;
        Sat, 05 Dec 2026 15:12:29 -0800 (PST)
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1041771685a.32.1796512349450;
        Sat, 05 Dec 2026 15:12:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:48 +0200
Subject: [PATCH 2/5] media: iris: decode 10-bit streams on HFI gen1
 platforms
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-2-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8096;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3ucpW8Lok661O9qWZfOUD0hMwtU3eGCzhd9j/soHjuY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bIrABzwyW8cmITbp7wqkxL2PXzGf+WZUo9SQl3tfWL8
 /Kjmvg6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRnUfZf7OZPc1jLv+xOcK2
 XOBuhAmjbtv658yV6Rbe+6sn6fj4m10LqjsW6b7Vbq7sXOOMo5b1eoI+FgciJVmOhum35CnrlYa
 yJ7wXSbne59Fncp1bNuPbsbotd/JSd29ddq3RbC7n/EO31soeUlOP17+b0Lf0dBZTw8/jK245W/
 /nV5k+h7O+bHVWxNs375w8ggI/HOC9oXg19/Yf743fm6ewrvUvtDDd5Pa3avGhh/cn2V2/wWIZd
 7r+uwOPlbjp+Qr1YJMnmhGHej0N5y596Wyf8zm5wGtmZPBvZ/cDP+P+6j1Krvh1TEgz7bqi6ybd
 ndsiue0qWnO+zbt+OeLUv5yTRjwhbCcm9lzU94q5/aYAAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX7YqZ0a5RHxTI
 Mx7TNDqb04S9koy5WDWAEZ5zvhLGqkTVYzL6K7YJys+kKooIoXCVRRH+eRYt/ZTcjHS9X5n19Kk
 Gr3BBVgnTDno5x1MAWbzLpBeqFzLZBxTy5oncjEla1ngycCn/ljC3teVael0yYmZFWT5WFIY34y
 dEnmUIiGXWEq6scQWQe82k1pfeuM+XUlZ/LJ9AFNhI1CKHYc2eSZQHNmDGqPYaFazcsGwgB6fjF
 8HmWKkaQuYKY0ZGjkC7vcfbD+sFlvbhVaWK8+qwbyXLDFHfPFSuZJSC+/ORPv90lAIdvEl/2nyT
 KsEBL7Ub3f/Dice3QAmeFEQ/jSWWYMOUe2GiM6SysKeF274wxTrsQ2yN66erKFA1rAlC1xrTRKF
 4zP2gkE5r2ycjo5ZFMlbAAc1xM8lA3UEdunzt4ztqd11i2elDS0XPCm26KWibD8un063Z7gdOfD
 UnDsZjfi0gJ3jldtOPQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b149a5f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=RGMRGVxXQLaAeKVE0s0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: qeIdIKRNaL-AH3Xmw8ZR14jXykGjFMIL
X-Proofpoint-GUID: qeIdIKRNaL-AH3Xmw8ZR14jXykGjFMIL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX77BPswUa09U1
 bgqNnKuNXYDD+GQVfuXYlvYQJBmoIHFJYIEe5wzTZ/Rj9Z+ucz4bzKH+xzuCRAbm4W+uFgZKx7c
 vZW1elXxMfyNtU9dnqQzEund65d3gpc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The HFI gen1 platforms (SM8250 and the SoCs falling back to it, such as
SM8350) reject every 10-bit stream when the resolution change arrives,
and the capture format only offers 8-bit layouts to the firmware, so
P010 and QC10C cannot be decoded, although the firmware reports the
bit depth and supports both formats.

Accept 10-bit streams, switch the capture format to a 10-bit one as the
gen2 path does, and program the 10-bit colour formats: compressed P030
(TP10) for the reference frames, P010 or compressed P030 for the output
frames, as the downstream driver does. Send the P010 stride alignment in
the plane constraints instead of the NV12 one.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 33 ++++++++++++++++-----
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  7 +++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++++++++++++++---
 3 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index bed0e0adb524..7a3c6fd0fdc5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -954,6 +954,20 @@ static int iris_hfi_gen1_decide_core(struct iris_inst *inst, u32 plane)
 	return hfi_gen1_set_property(inst, ptype, &cu, sizeof(cu));
 }
 
+static u32 iris_hfi_gen1_color_format(u32 pixelformat)
+{
+	switch (pixelformat) {
+	case V4L2_PIX_FMT_QC08C:
+		return HFI_COLOR_FORMAT_NV12_UBWC;
+	case V4L2_PIX_FMT_P010:
+		return HFI_COLOR_FORMAT_P010;
+	case V4L2_PIX_FMT_QC10C:
+		return HFI_COLOR_FORMAT_YUV420_TP10_UBWC;
+	default:
+		return HFI_COLOR_FORMAT_NV12;
+	}
+}
+
 static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 {
 	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT;
@@ -965,21 +979,21 @@ static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 		pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
 		if (iris_split_mode_enabled(inst)) {
 			fmt.buffer_type = HFI_BUFFER_OUTPUT;
-			fmt.format = HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = iris_fmt_is_10bit(pixelformat) ?
+				HFI_COLOR_FORMAT_YUV420_TP10_UBWC :
+				HFI_COLOR_FORMAT_NV12_UBWC;
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 			if (ret)
 				return ret;
 
 			fmt.buffer_type = HFI_BUFFER_OUTPUT2;
-			fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = iris_hfi_gen1_color_format(pixelformat);
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		} else {
 			fmt.buffer_type = HFI_BUFFER_OUTPUT;
-			fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = iris_hfi_gen1_color_format(pixelformat);
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		}
@@ -999,17 +1013,20 @@ static int iris_hfi_gen1_set_format_constraints(struct iris_inst *inst, u32 plan
 	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO;
 	struct hfi_uncompressed_plane_actual_constraints_info pconstraint;
 
-	if (inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC08C)
+	u32 pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
+	u32 stride_multiples = pixelformat == V4L2_PIX_FMT_P010 ? 256 : 128;
+
+	if (pixelformat == V4L2_PIX_FMT_QC08C || pixelformat == V4L2_PIX_FMT_QC10C)
 		return 0;
 
 	pconstraint.buffer_type = HFI_BUFFER_OUTPUT2;
 	pconstraint.num_planes = 2;
-	pconstraint.plane_format[0].stride_multiples = 128;
+	pconstraint.plane_format[0].stride_multiples = stride_multiples;
 	pconstraint.plane_format[0].max_stride = 8192;
 	pconstraint.plane_format[0].min_plane_buffer_height_multiple = 32;
 	pconstraint.plane_format[0].buffer_alignment = 256;
 
-	pconstraint.plane_format[1].stride_multiples = 128;
+	pconstraint.plane_format[1].stride_multiples = stride_multiples;
 	pconstraint.plane_format[1].max_stride = 8192;
 	pconstraint.plane_format[1].min_plane_buffer_height_multiple = 16;
 	pconstraint.plane_format[1].buffer_alignment = 256;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index d4a066d8765d..982300cf9c33 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -163,7 +163,14 @@
 #define HFI_PROPERTY_PARAM_VDEC_COLOUR_SPACE		0x100300a
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
+#define HFI_COLOR_FORMAT_P010				0x4003
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
+#define HFI_COLOR_FORMAT_YUV420_TP10_UBWC		0xc002
+
+#define HFI_BIT_DEPTH_LUMA				GENMASK(15, 0)
+#define HFI_BIT_DEPTH_CHROMA				GENMASK(31, 16)
+#define HFI_BIT_DEPTH_8					0x0
+#define HFI_BIT_DEPTH_10				0x2
 
 #define HFI_MSG_SYS_INIT				0x20001
 #define HFI_MSG_SYS_SESSION_INIT			0x20006
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 4d4bd5fa92d0..b445e5e1a6f4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -101,7 +101,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct hfi_pic_struct *pic_struct;
 	struct hfi_framesize *frame_sz;
 	struct v4l2_ctrl *ctrl;
+	u32 luma_depth, chroma_depth;
 	u32 full_range, ptype;
+	bool ten_bit;
 
 	do {
 		ptype = *((u32 *)data_ptr);
@@ -173,13 +175,36 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	/* pic_struct carries progressive_only: 0 means the content is interlaced */
 	inst->is_interlaced = !event.pic_struct;
 
+	luma_depth = FIELD_GET(HFI_BIT_DEPTH_LUMA, event.bit_depth);
+	chroma_depth = FIELD_GET(HFI_BIT_DEPTH_CHROMA, event.bit_depth);
+	ten_bit = luma_depth == HFI_BIT_DEPTH_10 || chroma_depth == HFI_BIT_DEPTH_10;
+
 	pixmp_ip->width = event.width;
 	pixmp_ip->height = event.height;
 
-	pixmp_op->width = ALIGN(event.width, 128);
-	pixmp_op->height = ALIGN(event.height, 32);
+	if (!ten_bit && !iris_fmt_is_8bit(pixmp_op->pixelformat))
+		pixmp_op->pixelformat = V4L2_PIX_FMT_NV12;
+	else if (ten_bit && !iris_fmt_is_10bit(pixmp_op->pixelformat))
+		pixmp_op->pixelformat = V4L2_PIX_FMT_P010;
+
+	switch (pixmp_op->pixelformat) {
+	case V4L2_PIX_FMT_P010:
+		pixmp_op->width = ALIGN(event.width, 128);
+		pixmp_op->height = ALIGN(event.height, 32);
+		pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width * 2, 256);
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		pixmp_op->width = roundup(event.width, 192);
+		pixmp_op->height = ALIGN(event.height, 16);
+		pixmp_op->plane_fmt[0].bytesperline = ALIGN(pixmp_op->width * 4 / 3, 256);
+		break;
+	default:
+		pixmp_op->width = ALIGN(event.width, 128);
+		pixmp_op->height = ALIGN(event.height, 32);
+		pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
+		break;
+	}
 	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
-	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
 	matrix_coeff =  FIELD_GET(GENMASK(7, 0), event.colour_space);
@@ -235,7 +260,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
-	if (event.bit_depth ||
+	if ((luma_depth != HFI_BIT_DEPTH_8 && luma_depth != HFI_BIT_DEPTH_10) ||
+	    (chroma_depth != HFI_BIT_DEPTH_8 && chroma_depth != HFI_BIT_DEPTH_10) ||
 	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);

-- 
2.47.3

