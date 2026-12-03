Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316823;
	b=UttheWYm6wowPZeA1nPvAY2S5Vwl5c0PRj2r0klvC29TxuQwcCm66tFa9S/TdyaLYStg
	 1Vet3lw3CmQzAqTzQePFrXXnsKpwCipwkMdH9SYjASOPJ/cOgZr3MF9EE6WckSPQCc8BN
	 L+0WMYL5eZgqbUA+WW/TVqapEH2cpfvn8cab/NOHUdIpwc727pmlSi44nNVxfI9rNtXyc
	 PiCiqDRbCDKuEvhEjnGz4RjSvd73+nRvRfT/x4T5iFhZisbNpvI53Yix+InvsLM51FYPj
	 7H2ditLui1y876VDc0M6syS+e4CT7j4Q7URCT9PuiRLCyu/lIq98sJgmCWYmLC6/1/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
	b=mYtfJAveq9w4RJuOBRu+62BVSp4ZUrMX7M5NHWvCujKJy957Q4sfkLjCyd3flAJ2ktYg
	 vK0eTzgWcYFltIec0DNR72cMSYdfcXUeEfKZc1aYCu4F9xNS4MXfvY8grgN2cmxPTYyjK
	 sGcI9sx4YMbX1XvPnW+EKjEMvOiNBsCWN5mWmy/Mi/7HqPCzOeP29Jk0j3VGniZeccP4/
	 GlkHRJ/otlLMErezmVI0IfkSJaxYcEdGLB9+IXjQx1yUS631Wwy3V1VFHVwS2c8IVNq1D
	 3F1WphzESPUSk+fcQtX7O1c0+JXKZD0RoheYVPGg86s9aKSlHAwpsNRJ62WmznwpPug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjAIFJm8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fq96J8aG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260B2606A330
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260B2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjAIFJm8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fq96J8aG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmLhG531613
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=; b=CjAIFJm8HpWLkNI2
	N44aoH+eaOItn/Ua+l5hgzue1p+iJ9C1fL6DPWnY0c8ptY/aIBPs9b17hHeYbJcA
	UJpd64NqT0czPaODuZmmf4W4dyorUGXJsjhXbo4gY+CYFCWmJ4dr2v2hE/M1p97f
	3jZsU/8QRhgqsiCD8XO247TSuvNog8nJtqtBM8Brr8vUddXEnWHxgybS1BxyiSln
	Sl00uWpK8saW7zzOLDek8N06kthUsYqC5J6tnIC7tdaVvXujOcY0ljZ83vRb0IBH
	UovkaIw5enxFnyVb2yj+z0ArAifn+iWcDolRbWS+twJ/iBODQbJs9+c+HBhixIeh
	pj1nsA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jnrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so172061385a.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316822; x=1796921622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
        b=fq96J8aGhUvYTdxPsts/WBOMLe8ImkEBlWmgQLV17b+jnz+bvL0BgPxAVZmAXEEGSz
         wb++3bn4Djna9VNy5rvqkw2h25MibjYi9QC6bkGiqUyi8lRDf708wDc/gay4tOR/ZW/d
         gzPmPb48FvM9OIirVYFdTMMq81pkr69m+61EO1Yil9VXrdWix9eRj+ZjMwGbv7aL8QOI
         KTf3oXzk4v7tEk5EAGBkalDdcBf0uZJPtHzcF4rsZ4mtL+S2ft/5nctU45tfOxIKVRXw
         M2pVeWPFNtOOVJ9HmiH37s7UFuob+hsRw62hNFTHcEocM/Blb6VI3mRoh9ZVP2gz2WHp
         dCUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316822; x=1796921622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
        b=eXFwxycM7Dy96roevWu0n0NDXTgQIXek1TbgBz37OHWvFs9hgM3d0C8zJ9FQ5+rhFz
         6+JEK/wVzCKKvRD22aFCn96ngv4YyRMvoDn0N7UIliDfxPdTCtVyoZ8Oy3yZjU7uP6hs
         eqQ0DWmnhyD/mIjB9GTXeVY2xuUNrG3u13JsT7NSWYgbnkES79BTtEmpG7klsTRtz9DX
         VgsgR1xOHLBpWY6R1JPet5WWiPiSZY3GB2ePomD43MIgnd1Q2f+oyDgY+QNCTKh3O6/y
         EfmoiwUcA6rAhdT/R5345O67RDwRfuky55jFartVFe+PNMAlC1cqonij+wRCmteTVbe9
         4dUQ==
X-Gm-Message-State: APuU4Z8sopiXXoBhxobymFVct0DcZHlT9442FjzyKHgTp0OtFNAT8oH6
	jb/7d9eDyU5cYjPbpDXG+7O5kfoUmKunb/VQ1V1uqrHBjYZAL7v1fLKCrflHKu7k7qK5SsmWBQK
	sZBtwkk6eu3A31pnCgceGD2GzbL+OmzOm+zwaUkPndUOhw4f3XOpog+QfQS0okFEQIw==
X-Gm-Gg: AZFdTZeZtemuq1p95qjR9NCRQsud9aih4ASCnTA6NVUCZDw1I3DxI4NSJVWkbZI2TZ2
	gVOtDcOR+Jedi8Jhc2DNXt+LU3WkpKn6MEPSvEVQeOv1n9rtpN9cc2vSOcBe9zu82EkJM5DjK7u
	ngyZSZaqb0kgniKTqXq/W4UCkAk70a+RyRD92SOL4eWgwOV4XzKbcuAY8w3zzhLim0ejfzTTpGm
	jozXTj3vRSZlcnEzI+ypKLWshovE6Cvv3o197tWkT6uMZghHrNRgnVaN5sq9Tj9WnjQupAsuhkW
	0zpWtw1UBa/DDeMzX6hDE3bm3l4qPdu5VpUiegye5NNhf+3n2ojy+OhEzlBZbuKbQ4BXqwRK6hC
	nOkWXXlZhykNP8aLY/P6hwbQ1gzzQR/MLGKS/bh1CTugC1sFx6HasSUVdwBW1Gds5heC9HySJNn
	RXFqNgndM4NyWT5VLpWVNXfjsU1Xw/gZ0EPISltGGbnQr1PbNa2MGqmWUA749KCoB/iCxoZjTOj
	Q88fLDNvGbSVatGijKh38ggAqpS
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3610450985a.44.1796316821451;
        Thu, 03 Dec 2026 08:53:41 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3610445785a.44.1796316820883;
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:36 +0100
Subject: [PATCH v4 01/14] media: qcom: camss: Add csid pad to port helper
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
Message-Id: <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b119e96 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=gL8YbPdMY_OOZm72eTgA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX8heHkG1hOwkK
 /SwxLnk7HOoH3pS7nIszZZpEENX0z1VCiNnjH7CT0YEJjl5bAFeOhG8xIVuK/YTscF9+YuofTC5
 JU8McjSEikyxJMNuwfTzAMjiN0lD2DX8NksWnpoZdk+oP7Mg+5KjBq3R0ip/AsQhESrXxR+CYf/
 41mTKfsPdDZZovmfDgfpbP875EhDG0a0uiMaml5zq2WenNFOR9boL6KsclE6JjbHbiO3TA5ID9V
 0PEBMVA3UHzLhBGF/kZ7LdawTAO+Wra3o2wHL79fReddXeAg91NtGlSFYAvU1e7aATF+LSOEmw0
 FgpoihnPvA2l2QlZhMGzrhyKV1RXaOACAfUiD+tcP1XZzoDkLJIH/nCf9tfIEgWrkb8WINkODT2
 7WSwxu5qMAgEaBuvbUM3OFt7kD4qHiRfLpDpYLY/1rCxxhBqstbmHH/VXUfiSXvtX+4doNS8p9b
 QC5G6l7gOiLgRB+IILg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX6kGUQdnajJos
 WbK5M5rgsXaNpm3c31VelLmRxoJCRn4pTG3nJ/6X5SDiqSWlsZGxs0sR8jwXYisVRSSLrQtPjNO
 iN3crxE7IgguJ8i6ubsarIhkkoPLmW4=
X-Proofpoint-ORIG-GUID: xDO566zWLwV6fN0IIAdy6x9dVToLKsMz
X-Proofpoint-GUID: xDO566zWLwV6fN0IIAdy6x9dVToLKsMz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

The function to convert a source pad number to its port
index, and use it in csid_get_sof_seq instead of the inline
subtraction.

Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index 588122beec854ae5b78de9997b68c7a81d4207e1..0f819c34e760e2df1aebf2215b8717521f11bb86 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1356,6 +1356,17 @@ static int csid_subscribe_event(struct v4l2_subdev *sd, struct v4l2_fh *fh,
 	return v4l2_event_subscribe(fh, sub, 0, &csid_frame_sync_ops);
 }
 
+/*
+ * csid_pad_to_port - Convert a CSID source pad number to its port index
+ * @pad: Source pad number (MSM_CSID_PAD_FIRST_SRC or greater)
+ *
+ * Return the zero-based port index corresponding to @pad
+ */
+static inline unsigned int csid_pad_to_port(u32 pad)
+{
+	return pad - MSM_CSID_PAD_FIRST_SRC;
+}
+
 atomic_t *csid_get_sof_seq(struct media_pad *pad)
 {
 	struct csid_device *csid;
@@ -1367,7 +1378,7 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
+	return &csid->sof_seq[csid_pad_to_port(pad->index)];
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)

-- 
2.34.1

