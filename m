Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457386;
	b=f2vNsFTTbb2QPFiaUiTHSJBGvF/YySQPA/3CGegjMaHMbEmN/t1AiHzLPnjutj9nfD/g
	 JpfqdiZEwJpNZzBeQjGbRFI7O1Ftdl0mV1khgKofruSPmWsJ8BJyE9E8ocqTdW+ZBM9nH
	 VNTw7ONbUNxlUma9EnD29smlB8kVLkLR8Q6JzX2YcH3iMhZ1hbOxWjb9cRQB7dD+VLkzC
	 6tfh+g0iwtF5qKd/In1rW1h/haNTTqKpHUVLZzp/oFfWGBZFdGAoa7szGKR6INiOG9F1w
	 t9aRzZ1bOWaWJmJ/K+JVbrZtOBp9UqgYhaHPCbG7Ng9L79mGCyPq+JMDJEtN/hL7LXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/cIsf+be2q0buh5TAVDxgdYFgSYxDjiJrruYB3NBFUg=;
	b=PopizvhlUvD5spTuV/GKzVoDMKpuFNHCH9AM7riLEG5hnB/pKpdKcxO5b2QZafLXXBGg
	 uOKCsoGkO52BrLT36Udmq5CWMUP7HMZuysyn3MbG1wR1qG4Z2Fv7IEvjUhav1izovVUDD
	 v4nK92gqWIRhqFpzZ7RqkGBtAqeFT49T0JToxrDGocXLuoas9b3Aq0KStHGCoIERp6IUS
	 Dbpjp+f4YlvotSgUIKGF3b6C3qd7SYpX3n9NkNgrgV474358m7jPDSJFqC/vXVpG6rYuc
	 JTyfnYbmaCui69cGJRQii4y156PM5FY6nOAtqggUjLbe0l1m48nnofp6xQgEfJxOiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkoaEuMe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4xdv815;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E45606A33A
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E45606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkoaEuMe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4xdv815
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6qoI4079953
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/cIsf+be2q0
	buh5TAVDxgdYFgSYxDjiJrruYB3NBFUg=; b=mkoaEuMeDx10ORe9Y3X6vReBNY2
	aGAtkRwAgtHo87PEZPw2CD6E7yAZQ1tFNATGSWm7/iCa1HeBw/RgN7r5FiefSoUG
	494AgM/8h976yBD5k4koI/OKDDX2/V3EvsotvZ5IB01MCkFpLnLSFmJ/pQwHgNGj
	iauWSTuszr9t23qqulr1O+x/IyCAtjcT3nCMO17/NkJI915jNyvm9jh0uPXofZLp
	gejAkAwqmh2QBEXcJ4xR/zD0aF4A/Avb5dKAN6hrf8W5GqiBMlApatnGygrBoc9W
	gltu4sd1ruT+IFUEPX6TDaCmH2gRxChJfofKasvW0uK+xQdYhcvOZjchCSA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46k4jm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:04 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so1961551cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457384; x=1798062184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cIsf+be2q0buh5TAVDxgdYFgSYxDjiJrruYB3NBFUg=;
        b=H4xdv815RtM32obHokXF7D1xtOvb1Uoj72JSHthSz/FElVJav1FMp81geWWsgEQokw
         /mqUeBIRKqVRJKDcRbiUPtIBIIaM+O+XwdMYoUfkU7/ut6hFWARvOuKhOaKYGNFeefYO
         3V1l4kvlYIwEPD8suR9IYz9r73KzuMle7e6NiJOJzSOCBbF2usIF4tezvBQfb4jgeYEg
         lGvwbiJ6WWVTnGGbynCEDO0ARWJjkOlZPdi6ZVtC40nXjoPnLZiWd3JBRhKpmokswCj3
         0h/Otgd3++2kU1ARau0SmD5mIOFUV+mFj+ChqQ8pju2uyTxIR65PugAc4SECLH57JUye
         RIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457384; x=1798062184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/cIsf+be2q0buh5TAVDxgdYFgSYxDjiJrruYB3NBFUg=;
        b=bIjngIfEyumO1qbXCbP59HaUuMjtV5V5P/1a9DxNVQCAPb1SoqmSCF/lcvjLsM59ea
         ndzt0x1fhvxyMMKhm6KDmKz4gl5iAGnmAopScja+Ajek5IuA6eA/0wrVoe6gelLNTwxM
         QkGyAD10h7eVNktiEHf76CyuP4NxmaHFOErBqM9bAcLJCIbVi1wVIZNhzqTTKhvH+9k4
         QOG/ftPqswDRBRJn/5mlQQs1K3XdhWZutaiXVElQCL8Vsh8NIuTQa3Lk8AAofTWwIQwB
         axTGzsqId8QyM2Ou3a7O42nHK+srVNETN6wnETSJZ24PexRikbdXB4/NKxj1JKmElWXl
         akRg==
X-Forwarded-Encrypted: i=1; AL+hErFJmUgAdkZJ6geQuEOukNLny9XYoxWap0OS7SXk9Jt/8HziyEHoUG/Xv2Wpf+Eafpz/oSo/kPWmFPcBJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhpFIZm6Iqtt8OvVzN4l26A6icpAk2Jep0+PyBHxrQdlnhAo8F
	zOFj9MLdu4n1cIsBNiYfk98+BVdUPA/0oqmzUuHX+x1N6nPg3oa1Ne0UBAoxLIAeCKCrs96+4gw
	hvo3AhcFy2ebC6iID/xLP6waR/LfboG/uggYgyK/Rt29BQ6Fsag+eIuaJlsAvEccJxQ==
X-Gm-Gg: AZFdTZeI2I6X+R8j5xT5LpZLMtG7P8k364tbsourE1uUrO7nBt3Lh/rQmlwMot5ANCi
	7teZAmu/nm6mY2SSxWlkOKKFJ0aoUSG5F0r/qXI5CWLdyFpbakJ/jJOK3AWchGxwOCFTBi2FaV9
	Wbnv+kyMVrxo2R0qCedLSW42eNQ2/2XNssLga+Zg29ucnT7MgwdhSDJenkwHQ71SakkOD0DNjjD
	7D4hS2W9PcnhTerCPEZOsjFwOqbkZNE1z6Oc/5GjC//YiDP83VA1W6OJEg9TRVGX8wpVzfZ/vtH
	nOLmAoIMc76RQ2iyFnJaRXpWbQ8PDOYIYEKZ56q2KT6DG0N5PFazqhG15M73V0+San59tLCKxqm
	s70PN1V+BOHpL7HIS3Yiqw8O0HLouXFokMJu1cHH9N0ajQhJ/uw/57OMSbuO4VG62E9UADlK4NQ
	bJJ5H3MKbzNsX7y1cWi29GmOR+crMZ/fgOsfeQ3/jRCWHe92f4tHdhYhMQzkTlwpiu2MwEMOdTK
	R522zxzAho3ITaZ5/vMNmQN
X-Received: by 2002:a05:622a:8d15:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5603de3ea93mr62765421cf.72.1797457383886;
        Wed, 16 Dec 2026 13:43:03 -0800 (PST)
X-Received: by 2002:a05:622a:8d15:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5603de3ea93mr62765021cf.72.1797457383258;
        Wed, 16 Dec 2026 13:43:03 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:43:01 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 12/14] media: ov2732: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:31 +0100
Message-ID: <20261216214233.420672-13-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
References: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2305e8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 9MFRTlDjlXd7hqNQKt_HElnD5FE7Lq5Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX4Je6sxZDFXwu
 EfcnibMX4KgrWQQWP40DiBElatpw8bYV4wbTC60ikvpXnPnDXVRsoXxMhyAO71ZQUUJBe54UgwS
 F6SEmsx2qtFfriiqy2p1cDZ8jO2YOVs=
X-Proofpoint-ORIG-GUID: 9MFRTlDjlXd7hqNQKt_HElnD5FE7Lq5Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX31DOxnx7OTpq
 tI+Ov6xjpF+aQKkFfwKX+mM7LPLN7qxUwMVD9xp1keVsFkRMgciKYSteOwIuoRwQqNzqW4C7Zpe
 Mwsww0Ux7RxyP8KM4jgYCoAA7YeffCDRZMCd0dP3fBhsqo8T3snjNlov6CrHhcSldzlefgjjU3K
 6skVvb3Vf0DLdSUGYFilzy+8dv4Zi+zB/2h0GaVvI7V+xhxa1rxAK7lNS/yozlmZv628mgQgLQa
 kEuWvPOvqpY3idlYqBCzUdade67AnKjwL+gJevjK4CxcvKZ7ExnutfPVwKjs465t5qOCgIqL3a8
 0jK1BaW6RAJiPw3Qlv7hJwXFGfeg4D1NMfBsHkRopOeWaQZquNP5T6IHbuQnHPKyQJ9lNbtVtS0
 Is/Ho+rw7KB54zJrS7LRBUZBXdEnQy0l65slmZvBmXRAMBGtBz4TBJEW8wpq9V0gk9KzSGlzFsx
 w9oWHd7tWuWMXcawmRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov2732.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov2732.c b/drivers/media/i2c/ov2732.c
index 57dd0dd3fd85..2982c6dc64fa 100644
--- a/drivers/media/i2c/ov2732.c
+++ b/drivers/media/i2c/ov2732.c
@@ -780,7 +780,7 @@ static struct i2c_driver ov2732_i2c_driver = {
 	.driver = {
 		.name = "ov2732",
 		.of_match_table = ov2732_of_match,
-		.pm = pm_sleep_ptr(&ov2732_pm_ops),
+		.pm = pm_ptr(&ov2732_pm_ops),
 	},
 	.probe = ov2732_probe,
 	.remove = ov2732_remove,
-- 
2.56.1

