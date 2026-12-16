Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457366;
	b=WYE3SR77genlpv2qBUqLFCOwyRmYOYhHcEBXqHFoSvnQB9FJ1O8Wk6eoeL97pi6FuNoF
	 ZyACenZt5ughnCg3f6B99vo2aMbc9l1ZjyKymvYft9p1f2oy5WiF1e7XcKaNnZmUvH/NI
	 l5qw/bVNNpGpTkBuPTra+0rN+zO7LFnqdLCM5+UWrx1yXRM52Hyzx1uWccMa+fHMv18rq
	 Cy066U7dt+9T6oY9UE1k+VL9UOi9AQlalBdkz8AcCDNHu+3M0Izpm/Ipzq9/LuK5n7dNb
	 /5krlfAJhY+EumBdCdibh6N09/TFju9bNzDufWBbaCDxBM6iWcCHUozoqGVMgDFlX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EkEr+JSEAA3NCIgAjOW5rz+lmv6crwPAIOZS+h0l4Dc=;
	b=q1bEd7fQbAXy3tQF3goPnycbY3fUPRSaoNR8r+RF0+UClJLYjUeAQtEg09mVYUHP2J39
	 fFyY7mhaAFsowpcp4nKZe5YYAWxGd6e85/0I1u29kqHO8I+qHJ1kJw4cvvEyhrpQYEmdr
	 gxqw0fQYKO+84yePbsxezgLEbHz4K6+xEfnw6Ttv9mUiRBYPFAKesVVIQuElOVbbgabJT
	 5KuWqRkGhKa5v6EnMILPNkz7GRT9z7fAiKTUY4eqwBhwqz9jl+gInFeP1RF3bQ4qKQUB7
	 7TvPlmHFj1GwMa5LTc8JhFzH5Xgny0zXdemyvswX3dL5XFpGwqZ9FXqJu3HxNfqXJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhcsYrl4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LbmAmOL/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4B2606A337
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4B2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhcsYrl4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LbmAmOL/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6viC2040071
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=EkEr+JSEAA3
	NCIgAjOW5rz+lmv6crwPAIOZS+h0l4Dc=; b=WhcsYrl4j5JXX+n2E2IE0vCX/AE
	ZL4l4b5fYFgxweX+f56inq+VDw2sti0Sg7W76ccF1rqYlX0Nkh3yZT5INIAz9x7P
	XfHT812EkM6xVtYX8yyck63xBbEU92VG4414E61ERcsmOfBbC7YG092/q5qMFtkw
	v8G3Qk2LtNpKxzHCoNJot8XRjsApOULZ8DP3kpUSfk05PWZJRp2mG6HYKJTFRrMP
	hdCoqEUfUx3WJPGeHCOo/bYfzou/CkeJiJvyFkhqlbXHF5yzzMjVehuNnc1LYE4V
	+r06ggFAb4wHB8xXoGPSXBzVp3gMLOAs5smJD4EQfaXhFamtkTsH2nRosyQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8r69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:44 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so1693891cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457364; x=1798062164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkEr+JSEAA3NCIgAjOW5rz+lmv6crwPAIOZS+h0l4Dc=;
        b=LbmAmOL/BwuYez+P/8yFBhyNv4VcKwD20zyFKONX6tFNwWS6cb5+Wdzlk2KVzTv9iV
         r96Z32KIzP2RymZQ/y7E0AfaNLjufPIb0rP/gtVBWKdsVAO7rT+4cgiRxLgboJ3cl7G+
         JNsqm/KJUYuiA3LCh40X8f73VBxzplb7E5rFJBPwdtDiytEGgQ4ZOZfG8y40jcpULgn0
         MCiAN77RSTbtsJfj/KOcLJl4eSTPLyUYsGKRRa9dlNxpqzgUsBv/HbAmqytZwIy//8xm
         Hws84xSmogHhiEVsXfrlp9wYtcsD7rUY7Bojkx6r/eHqe4PNmAz5Jw0JaFm22hN+kOYh
         bwMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457364; x=1798062164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkEr+JSEAA3NCIgAjOW5rz+lmv6crwPAIOZS+h0l4Dc=;
        b=aEx6F/HEbuC1l/tHiyfVEjWvSXSnFYvkAOXLx2yIfYdK7qYEgS2POzowZ4cmcfAXAc
         cMQi5Iy/HQW+DqQxIk1A0oLBsuRFjiMUEm5rZy1p0BCe4rQqDJnZtlkQi8hlIM+2H6eH
         08BWVGxXBIo0+qSCZoW1H3rOMXoMxJRrM5kCXerkrNZ5m1Q3x/9OL6+tQg56Ob/heOMC
         GZnwQEbrUfMCdC2HQJmRW4IaWTfPkhJYaKsH9GBD2q5qOmkr8o1ziMqBEienLywmoZlB
         MgGRF/XWceLYeCydgXw/mqfwqNmKNed+aIG5sb/KrQr8VcHKYzvEbW3iSDuGO8HU8euG
         ogdQ==
X-Forwarded-Encrypted: i=1; AL+hErHccb0XvOIQyErwIurebFdwJVcl3JpBal7onMhQdE8dgyLxq0ToX5xxNvz/em8ahesbkCR+oSLsLPYxdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Ehf+jQjwFZaJ45E9k2x4w58OsKbByegDAOQixb8qIMDVOLJE
	EOlOA/1haLm05B6PLk6b9ZrYIvsAr5WVT5B03X6v0jLUQum4KPtPcTuzv5G0/17H1o0TrLHzdQD
	4uwTLpGtQFA8whrX0/P6H75eCjxBT1VLq0YMaRlF0wZMys5UIqoPXB8hfK17e3jcDwd9Zuf3Gs2
	aX
X-Gm-Gg: AZFdTZcHCBfOw4HrexAt4bc+wv8t2czLZCLeV1L0GUIY2x+ryZqJ91nozOdGM9tRH2q
	8l/faM6hk+h0/AhLlAlc/ghspxWwL1pfrJzituENfU7IaQJLDq6hzT53E91SseY6U2rhIa6Kwb/
	3BrlAZJR1U77JdBHDeXky7zN46c6zMzfnZN6KigCuhYBxR3ZmM1DTXrcQ+sAdxWAvi7Om+qbstR
	iE+4FjAEb1p/RJX1gQlzn4d3M3HFMUTN3GPFyRAO84zvbknocxxoX7TJYRGPS1B2+vTGVZQk9Ms
	+vch7S0vbReNr/p+6VygJrDiVwHBnEJKxsF5QbP0m1UBE9HTm/GXKbC7SSsc7WDPkMOoQ+oR3E0
	1W5EIi6wf2vqowRA/LtxmU+jzpTxyIXVCLmJtP10KcfI/hvypBanGDZUTLYIp96y2DZjryh6Q17
	4PaCJLC2xyruGaBUw4zfOyKQfKhjCcI0pRxw2ReugheMc3D+v1QvWOtHgiqlqeZX52sD4G0oUBt
	P1hk76y4uVGPVi3HVoukuGq
X-Received: by 2002:ac8:5984:0:b0:55d:3122:d2d2 with SMTP id d75a77b69052e-5603fd77184mr63684611cf.2.1797457363870;
        Wed, 16 Dec 2026 13:42:43 -0800 (PST)
X-Received: by 2002:ac8:5984:0:b0:55d:3122:d2d2 with SMTP id d75a77b69052e-5603fd77184mr63684131cf.2.1797457363316;
        Wed, 16 Dec 2026 13:42:43 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:41 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 03/14] media: hi556: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:22 +0100
Message-ID: <20261216214233.420672-4-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: 4a8BC6jrdXitvI3vpzbOlOfwLmx_kTRA
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b2305d4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX88ZhH54AtdLH
 aW6lopVcBib/emO7NIBA6RzntUSZjUzefmk2wqLyMLAf1WC0zNY+xG5sKrQheCH3W8U8OLt+XcO
 ra86coX5xNWXviK4+Udh5zeWtyRM1uQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXxo9AO6BEDVFX
 HKcmR/SEDdUWextxhpnGCS1BudgWEu8RllT/vqcODpfuVg8X4EUdfl69pB0ChGN8X7UU8gYSUOd
 PfK98N+hHuB2ZxKpPuUCoLQJ3ge3Yp+bJCzv1ROJh6ra4p/5SF5wSI634dCBsLAGin9fQhhcB/p
 fb85KSssD41aPwpDEa72wya18v2VOG8CeG61NOMmeOAcTdk8pfuJ49nJ3FAoSjuhDRiAmFuUxh2
 gvlft55yxJVWNrba8UgHkMJ7FulVve23baX5EGNSxxf3SZYsVyWEFVvCqOaEOejvCfVisvNDmDp
 mnoD6OAq1ijnRhQpGrvT866KWbEorrSJ5qNXB52zc3ZtPCn1WpG6JnJ3OxLMQp5EhuwlaL7Zy2x
 jRS0qlC9fJlRfZbmg+IgtqbdUko9VbYpYFI0TEm1Gb+cJbDYCODZvNIS/CXHL23e/p16bfKwgDx
 R9jaPoD1Ac4EvCbsTkA==
X-Proofpoint-ORIG-GUID: 4a8BC6jrdXitvI3vpzbOlOfwLmx_kTRA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/hi556.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/hi556.c b/drivers/media/i2c/hi556.c
index 55c2a59bee07..ed4f869d431c 100644
--- a/drivers/media/i2c/hi556.c
+++ b/drivers/media/i2c/hi556.c
@@ -1443,7 +1443,7 @@ static struct i2c_driver hi556_i2c_driver = {
 	.driver = {
 		.name = "hi556",
 		.acpi_match_table = ACPI_PTR(hi556_acpi_ids),
-		.pm = pm_sleep_ptr(&hi556_pm_ops),
+		.pm = pm_ptr(&hi556_pm_ops),
 	},
 	.probe = hi556_probe,
 	.remove = hi556_remove,
-- 
2.56.1

