Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504803;
	b=B1EiujLxfZmk66GQiZ6E7urVHUarHUhP3wTZyV0GVaNQ/y99gZBsn5k7H+mwxfBUT08m
	 gtAZwJfid48brRQZHfIf0HGwxhrEKMPefR2MbJpxJc3q0iyTAuP/WzHwphb8aLMZn3yc2
	 Yqmy15KscERj/zI4VcGlsxLa+GHfJdZl7w0SfcgsfYB+SHG326Mhm4ri1TAyEXBlf3Lmu
	 eAZsqfHz06femP7rz9A5d3lJ3LYDkU+iOJ7rpEVAU5Z48NHzL0r+hT71duS4nrstKHqNe
	 G5U7bp7KzeUgBIHk97WMu5tB8JSxseqIj7w6VQYsSmXLXVLacaZ59O6y57cJP6vPwVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=;
	b=dNg0U6Lfeozv1c8z2D3UTfg8g6QgGR++U2Pubg+Ikq4KFHvUb77tc4Sqc4IEr4XSyf4l
	 oCnRN2ajqdij9bY7cNrg8zOv0jk1/xko1XLFSuyIxX2G+wggRNigp+9qos/69rUY+NZvw
	 yJ1c1sRWODjbGXO1tCh7y0LGNhFPPj6MZHJ/kGoJTnJaK+/OwQnn6sMAPtAmJ6+Hbtm5A
	 T2WrBT+31pAwxHp+GEQdCI3dTdXD3578UszwYqD9xYAxTUyhVaM8ibK0avWA8RhAFPRmZ
	 WalMBHh3ZFb8BQ85lpqPhHov4E6hPNiGMwWS0inrar/4NoQBoOTqtmLJKUcoYU5uiug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmzXgeu2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfWcIZNC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92B1606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92B1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmzXgeu2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfWcIZNC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoIq43206944
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=; b=dmzXgeu2ybZXw2/4
	r/M/zAFl15Fsva/lmQjw+D18p03TX0nfuQN59wJhyCmxwdQoAlOEumw5JseZBT4t
	KNP+n4zR53biuCCGQZvoifcQvpcmz/TMzDTAha3PhPOX8BILobSHlHOL6Y/QxzPJ
	hM544rWCIAbEhOco73iLObsZOkAyyjFu5eT5VoMlhm9XOiO0W7U5ssSXFs7FbG6Q
	qp5c+dn5ZhUWVdtmEA8AVOUu/Y2qS6QjKh5s6zYvvXK1luCmNoa14vq2JI+KMEsx
	m3wBjkrP3RRKN5aulvFUlg8iBooftcyPVKb0DbFQG2TyVmvbKyDiWO6gDGjGOwEe
	4I3NHA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygubr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so68384485a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504801; x=1798109601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=;
        b=hfWcIZNCN+d0HJOfoSoyJ/3Ha0tlfZJsJchKYmRvZtqphEnNWf3N8VOnV0P9cLmM2c
         JwmfGB9X6XTjDh9lFQOu8VXH7D38VkUniuXxqvJeUjtaFBDR5eDJJJpbTcY2GdVXZ7IC
         NCf/lkzBKlt1PLte5etotuW/BFErP/NveGzewC1rEdI1Ynr/NdE7zQGD1ICucSXecS/M
         URjbrl7b1mUF++5avaMZnBnJiGh2zZ+yZGu/vr1Q0CHspB1iIlYoHAUNKWqiYPd3iWDS
         eNLdpdoyuQevobj/YOF/H4OAMuDbiv+IyW8YxXa+uRa+7JrJ7/rxblHEvExy7PaAxNZW
         NBlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504801; x=1798109601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=;
        b=m2dEhNUbsbVZFWtLg7eahbHoe3lb9MeAF1mLHbZd/G6+VwEsjmPAl1AEkJX2Lg3BDh
         blACA8yHti9vNdcad00ULPc+IQLyQSXEtKQFtPOsOb2EBXkYRuCKhcHN3EcyKH96IKtS
         uI06GdFsBxgslT1OniAtHRLDjicikgFDiDr1FqF8Lz/EcsMAdNeZGPUXyO3bVf6TzhWl
         pLHmiAGNKwcXt3a8chlqD6uo6Nw0ljs4/0+d2F0VMWeaId+kB0F0HnAk+FsbvZpMap/j
         j+PQiN2AhbP+X6Q5JwvRTnsWB7PLlwmpztLwqtYGSeL/xHLKDjvqVPF19yQp94Gth6if
         FNVA==
X-Gm-Message-State: AB4q+uH6ajAPm+RNIenMHFQ8agveNgRalbxMPHnK4nfQE1rEhlVE0afd
	P0Vi3j+Q4yIx57jKha0KQRRhduPrSpx2rJAzfxq5tJ/+PHnEM7klBzH4kU9OVC9YHE/UMwaVTTb
	yS+NjsWIy8UR8r0cJrOd/sJDvvnhhQAgaMNOUvMAOTxl38MoIudwFTkkYOjC2v/iKzw==
X-Gm-Gg: AZFdTZcI63/uYZO+MqIF3m5DLvb8Gu6na2QOheDx5PLJSqawnP4uZwHRBO0308ifJbu
	jwu6nT1SRxL2xm/KEWqnC8t4x+2nHizWC8tHScjdj5PN6Ns3gRh3yPjZVSOqR6hOIPcUHP2AH7i
	wJI6+nTAUtVHCjh789tXG1ZUDWf8xr1F5ddKng+cD872olYJr1w8ilT2adpRpI1lrMYbxk/KuIl
	96KC37oTHdZjMpaniNQwMTD3hw/NcvVD2nFBoPuLcnSvaL4EpNUmR3Ubw6f7F0OXRZgB+NMiRGX
	hJbOQGFEHpFL3yo80gFIoLwBM6l6JauLwkBWDCPcaDE2hymaXGYSZW/rq8vhnVjPHPklg0SIRJD
	1dys8zBWPN4gbQ5zfF5rX/4G0hZKBWwdFifyN/zsxLWuJF3Npq9Sk8wVMcY/x52gHhkRCZ2U5tO
	mBSHgHdpSaq29kEwQKZEG/n/E/9nD5WbHyzwEmXsnnc1/ey1T9LrlO6QmF6mQeBgv+9UhcRunmD
	Bxe3Tj/c7OnZA==
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr217419185a.29.1797504800787;
        Thu, 17 Dec 2026 02:53:20 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr217416785a.29.1797504800158;
        Thu, 17 Dec 2026 02:53:20 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11236636f8f.43.2026.12.17.02.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:17 +0100
Subject: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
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
Message-Id: <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
In-Reply-To: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23bf21 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=gZ4aIBoJpEVIEF-KsNAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX+6XcrH2Z7G27
 zgEovwTzl0v32qORloirOJwtRur+K5tUyzEJZ782AtVHCgWxkKrqA4aG7rlHTkoeal25FkzsqRS
 AYoI0e0CjhBTazUOWzyMyHo8hs17ZYA=
X-Proofpoint-ORIG-GUID: 2apvfeybUcT5OS7iOpEALZbpbJ4GEW-v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxrXgHNIQr/dZ
 wcZNNsr10j6GRzJu2orDm+CxjKYxinAHnY7rZvR/myWFwK3+ulAtS/Tyftlqrkld7oAsMUXGO69
 iOYxdrHGKvYXGZSEIA5XdckjuXJK9nL9MdhsxSD3AhvaeP8giposqxSvYzkZSyn6vkzS3/QP+2v
 sDo+lo3KDrK/j0jUcWaYerGYbqJj2dhO4FEJycBqVUISWUFUAS0NzHoB5dYasxeBBFeHcTLD7oY
 Z2aKagqSnUdY2mi8IAecpRUSn1xTQVDYUVgmI8gYim+E9TPuLQn1YK1wQYpJAsw+mkureLLoNUn
 IRoW2NdyNZc1fgkydO1RT7p64AY7nCQOl68YcGVL99CQwtMwCF5p7bLVBCV0NT4My/jCjfRD7NC
 AidGh5t1Dq4nhfrhTLuoLP5ftunOc19kSj7KAa22ATZesyQkoR9Z4gt9UrDKtpiusZChjAQWrDj
 rvc5Z7yremAhaN3sElA==
X-Proofpoint-GUID: 2apvfeybUcT5OS7iOpEALZbpbJ4GEW-v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

The TPG subdevice does not set an entity function, so it is reported as
MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
information test.

Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
index 518bc800fd4a..33524e7ab59d 100644
--- a/drivers/media/platform/qcom/camss/camss-tpg.c
+++ b/drivers/media/platform/qcom/camss/camss-tpg.c
@@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
 
 	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
 
+	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
 	sd->entity.ops = &tpg_media_ops;
 	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
 	if (ret < 0) {

-- 
2.53.0

