Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330300;
	b=0T6GmXFYo6bHW8PribgRHwesliDwZsnvJ05MwCuLXRsmP4cXEFNfHqI8Dj4r+2eAlN3b
	 IpsrCsSURBA9P0y2cdIoaEn2OdiVugJHNy23CvDBav2FrOKlTI5kFhwynUg1cpHMfIgNZ
	 jfuHWEG+FX+247n2RI619gbjV7Cl/HAPRBPlc7fqz365WCeSsMI4FYuk/659vm/MGHNfV
	 dS30ucZMnnLG+qV20fcZidvhuzlds0wdVDTeZq9iCgcURG8wNL31LA6M7H+cZeUq+Wukq
	 UIW9mNxg37x1p89OuSkW1Qs3Ddg9F4RRTIDtWsXnYWmdbh0e+/D87QJ3dxGi+bjASZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
	b=0HTUThBTJriXQXQiCMZkIYUk+Ys0idUGReMgmgls7fkP1mxaPSHtt4M6EnaMfszMbTy4
	 6W8HYV7vWHmRuGFbTr3nn+z78WstSOA5nvHAaE7m5s7aEqlZ639+ema8KVb0kqyhJyTeu
	 bWZ7Q3nfKDe+DNUNmfMXA4Xyqlvh/6phoy2OfXyEDFgjqZWiVxPlenF7vxkbx7ZfKkGAb
	 FNOF2ad9kXG0dPDkJlhPp5ujC1nZrRMQ6Bi+IiVBD76A0zIIioes7bmfT1/JeoCOKofzv
	 KTioLpPuXV+omIToeKAp35I+RMH9UP4NY0ePj+//ujaSS6lIGGnMhT2JfbCPlePZArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTfkqxAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d99SMMn8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298BC606A338
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTfkqxAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d99SMMn8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9uHet1465419
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:24:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=; b=lTfkqxAuoMeWqaTn
	mX92TKFthjvnHKHYTcyr8DKRgqLi25GWdg3+OiIG2Qe8Yxy5XOY8EtZTCeo+dmRL
	FOd475CF9Q8kuWdVrSewiSE4wMHlyVSpOYoSlNVsQA08rUXLoKC/gODMB2/slhsg
	UUodexbMtb6mEAEVPyX6AGsNbYidw/dwc8gZ+wbm3ZRPTa3UOZdBI/viphtG6GqJ
	jK0Ows5lpxAkqOs+UIQj+fE30o7khfIdM17DbyxkWqHMmfUJWKyuB47XTf59Fofq
	vWPr5Xv70d/wiNG/oVl6q/W9N7aenJT+FEUK0ad7v6S7k8DuuglHAlCPZ/KheVuN
	AKBlNg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41ba4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:24:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so103838885a.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330298; x=1797935098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
        b=d99SMMn8YdzSP0rYnL1Vm8LGRfGN0j78jLRrGTMKsYOryWr6T++lfGyXcH9OqF/IKT
         oeIvddYciE2YsM55l4tYFeJXqKbYiH/iZMtlfcHhsBfevgP5W5XigZIKazbqg5QhCn8x
         ut2BST0t2pgUM312BxACGylDGJGV4zXhnVfB43+SSHctBhaiE2DwzJpGQtkNcsO8RuI/
         x53RnMf+QrI0wjjwploRs9ZdGGFjsStByDiNZxOOwrpdihIzXiUBi4wIJ/lkCBdZn9KJ
         xVsEemR3J88VAunyIHEuV/ZNyxoH47XtJ1z3yOzvtcAwWPg6ZhQsNPQDKikyK+EY/5mx
         ISDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330298; x=1797935098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
        b=xMd9ivlgnihuREgKxzft6JXoV2UwNHZqhA2La3vV9n00jEx4SxpgGBdhdsc/o2tHw2
         Usn6v6Q8n7TnqTXp+cG6ebz5RaoaFKZy2uZqUHlqCjZuk3wvr1LXqa8OG0c8hVhe6lMR
         ihYGMOV6xQQuOjY4LbPKPBrAJddKhTlp3WBO1eb8NX4eMB3ZQ4d4T7kKlmN0BPXtuSsx
         PAavbqDY8HNlxXgDhMcfr6LYKOdtRBJ5yc+0LAug2dEY41/miMKiNY95FSprGOR9IVpT
         SUoVKsC7N9fNDRo4jTeT6+xQsXeptc/M+NX2ta8oMPOmrtZpUTAyZ693b0tdXwwhJStu
         lb7g==
X-Gm-Message-State: AB4q+uHlbIHdOfLY6xgA8XK+aoWbgkx7L+c7L9a3WuOiKwKQtRwy4pyF
	QdObak+XjLlXPk5CVLkvCaFkmLN1f+8YNWSunEHi5zaDDJrkvqCivivpAfLg6dAtnmA7QutCtvI
	LhMwI4KZag1hQQBPfFqv9W+2wurMBxuTeO+dIg9w4GvW7yndm/l+GyGDDo0LxTju39A==
X-Gm-Gg: AZFdTZfShEOkzBmPSxPdY4jCYHgDpyUjNQF1WXAlOU2DINZclxh3bY91jL9sbyqPZgA
	/07fZC4jOQtOKSDd8KiFuqIFJ6MFF0FC8BCAt9gETRBqEDwJuxfiDitubfX04r0CkYmDMdXst2o
	9sMTuV4ET8PopAFoCv3SYCUHwjtKchGTeJjfEvHPEGFOj8g0+SB6RHwoRFM0av7uSBfJld6zlP6
	/R4PuE0cFz2PHa5nPv9m7hNfZzXkEqAWu9jvsUWymi98oj/CcrWyRrCe35KmE25XFffSkcOuCiy
	QLmVFX4E19A3ORWkatbh4LauevoAC8sIFP9y//r2WnJOrbk/Jyxt6sUcW0acp3k2BLB9xr3jrqu
	EMecAAMiqiHefk0cF86DygS2UrGeXvuUVg9xJ+6EO4uNK4Q3xx8G2RyKF0FHA5aKv9ld8+UMBIe
	D4qdoSXUca80AJjP+aNiiVkkIRxXQsrtBysdO2LVogYOc8S0snn6pt3QZkpLlyLaYrDT7npK1b5
	kROpnV46K9nHgNw12GRCQ7k9PQOlDSkUM6+w9M=
X-Received: by 2002:ac8:5d15:0:b0:55f:cf8d:7d4c with SMTP id d75a77b69052e-55fcf8d8942mr124070431cf.47.1797330298328;
        Tue, 15 Dec 2026 02:24:58 -0800 (PST)
X-Received: by 2002:ac8:5d15:0:b0:55f:cf8d:7d4c with SMTP id d75a77b69052e-55fcf8d8942mr124070201cf.47.1797330297911;
        Tue, 15 Dec 2026 02:24:57 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:24:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:52 +0100
Subject: [PATCH v5 01/15] media: qcom: camss: Add csid pad to port helper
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
Message-Id: <20261215-camss-hw-ts-v5-1-122f2ea5108f@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21157b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=gL8YbPdMY_OOZm72eTgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: yDo2gu5m8DmolzFXkobyJ0YTPgM6-dLn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX15HPGxZHFTvN
 8OaK0hMRLA0KZAxJ1kOj0sOKzhtCdCP+1oU8TcZO/2LKhx78Oopqpk8aIBTJEIm/wH1hY3fezsJ
 2FAnBjJvdX7X+uPK/5CeD0Skvb3jKHiwk3JI96uc8fgIeA8f42INf8KsPNJyioplZ5VANfEAPNg
 +O9dq1RNDeohDct0aOGfC2harVSyGB39k1rcEVuqdHGhUgW6p4UAea+S7a/K1JUY9BoLWU6J2JL
 odET3fbWWA61Q6ygZ1Pn8qru3Pk5ssAmzc5dW+32+g3XQxvAdfRNAWQAwzxMll8rXlHKZhqVoYu
 MCN1Ij8PJrPpO2mP65MkuLb/wF6koEopN219KIBVQ4uZkw35ZDfNSHKdS2NS1muaB7ItqTe2z0z
 xIHApIhsTNO0NHJ6vbrlSJ6z1wJls7COEKdctvPfZwGZ8uZ3zF7aG0C4cp1hM/iK6RY9pg9u7+j
 zVZhi2t9i2ejIDR8uLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX7KL+nz77EeX9
 2KeqRHg6OHGU2lZBi570FbzhdjbGI27TWE7d7+CWjxZHPzvL9Es/2CIWXPc5tcpeAwySyUNVlYn
 V4MdlmQLDQr7f1YU7QTvAVP8XUJZ0Gs=
X-Proofpoint-GUID: yDo2gu5m8DmolzFXkobyJ0YTPgM6-dLn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

The function to convert a source pad number to its port
index, and use it in csid_get_sof_seq instead of the inline
subtraction.

Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7789f84ecc233ebe62457b6690ff1..4a8a8295a9e9cd07e6152adfb8776bcb638af9ca 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1351,6 +1351,17 @@ static int csid_subscribe_event(struct v4l2_subdev *sd, struct v4l2_fh *fh,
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
@@ -1362,7 +1373,7 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
+	return &csid->sof_seq[csid_pad_to_port(pad->index)];
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)

-- 
2.34.1

