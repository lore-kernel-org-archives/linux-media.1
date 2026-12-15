Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330323;
	b=NciV5LyJ5cbue1F9+hEv3JBRl3N2UN5cOpO6wOmnFGuMeFkAOrluYCaOS7aAXpC1FQj6
	 SfXxZjLlMAEVwNKyAEKdorzjnVdgQX2+g2kvrxJyjXZGN6pVEIaekZLrml/ZIM9+/AztD
	 nhnBd3mHRoOpfvCtNmeYjTBcu8ZkiDT2F31Q1b6Zt/j2bZ90Abm3daSuwvUGag5Srm1D3
	 pFCrHHGsd/wz/sdfWHbRhIX0dp/ztx8X/Y9HjSeUUnJTWsM48WX+Zr1BYIu5yNxeaqouk
	 jXzp0EdvO7SLRinvgrJzrFfZtnK3w3BKHq8zBtRVcvqLEd1GIpJoZxKn8MJGz5TNgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
	b=3SAKWEB38KtXN1ZRIOnGW/w7j6X4n+ONDl2j25evRITZFjEKur96JuHH09l08dypNmjH
	 azVujv7ld86PuJoI0EuYt7RRX7ProyvWZN418CNON0HRQxlfUi0jPhsrbt8haLQXPpu5F
	 Etx2eMv28ebk4wuM/NB9wUxQ1RZZH4VxugPFgNNGPNQirGXXUr7A1B/LQOTI7Hn+/u8XW
	 Q7ZwJhjzEzuObVZBE6Xg3WvFgb4z87RsmFp5C6z5pXuLEBayPspWgmTBv7ris4u9WyiUF
	 LCmQA7I3i3kfJ20Zmu52gRzXaPLOFQBzS4SRC83TvNlmbqseq+Leui77v8J2F+IFsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvHlvfk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeWZb1+y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C631060A2610
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C631060A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvHlvfk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeWZb1+y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6s7W144710
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=; b=pYvHlvfkTxcE4alZ
	2j7s49E0Wc05WUaTQElYd5DWA2DPHxe2MjFwG1dl3aAI/PCQUzVJL7z54Kr/NxoX
	R1wQVP4+1LFAa6tbOkRf0UAjBoVxekd9BJWl5aUkXQoAbgUuBFMuRxuke8bS6UOD
	+VHSAJSzbP9F16V2T0TCVG3SHWZVNncypi2UGl/VxF/QQi71fx0PK7vkIxEjIDwC
	C0qWox8QwAEPi79WewZMzk8u3/uYWdKe0bCcciKvgY0AaQyDi7MGgdJBSKknIshz
	CP1m4XNzSCpUHnIKCGFaEHeAbeefhu5fq2pzMNfl74eXDvm8O7UBF0MabCX/lQRg
	FJBrWQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhb8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so10874901cf.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330321; x=1797935121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
        b=IeWZb1+yymw/agzBNEY/1Av6yZvnoxWMZ/+kAQRrTS+E51WbHsCTNnZXkPDRnzXqxd
         0gYamogILi98F6LD+6dbCpyztsNo8K7CsNcj4fFarbWcZSsjsJ7kMS+m+38Lubrine+7
         MCz1oQrVJyhEglfFpU3acy3PiXf15DTbcPwG0r1sBSIICqUY4qheDoeEe6B0phsLvND/
         1xOOZ2wjzvFS5YU1nSlVaAA/IhzPeQAi9lR954HGfPkrkzUhzOh0HcgmTCmbt042l27g
         A7em5PAVQDWBMg1XjfIlv2ITY0vgbbPz9eJOhyfDnwXEKP9UqhxLigAopgDgCSWhFeCs
         jphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330321; x=1797935121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
        b=XAZ4N04DV4uuoHuIH9AfAToC7WPVgdaESmyHi3rxhQC4Jn9uRI3je6yPIqHjOgPjKP
         3a9M8kzhWD6oglAnr8EZhXyZModl48FTAkzN+yGH71wmeaEQM41d+QhinBl2CKsedo6J
         uKxvWxAVYaYc7F6gnqsNntxgaUNPhUFlntvVQhMX/J5+CMYRThsOjm2k1ZBLK9Q9cvt5
         9EOeOUhpUyQyQlBgvdCF0OTd8wbhlKnnqN2hnrjUUKN5RxqmQX5ZSGQN40beO/D63Z93
         s4+4YkOMB9tx2FIyzItnSQF70G92yhITF4uU86PhH09Y8Gw0OZ5pI/xpU343YbDTvRSZ
         7Tuw==
X-Gm-Message-State: AB4q+uFZgkxlt8FT4RggW96ZBDy0J5IwpIooC6MtabkHIbH7H4b6KeNU
	STX+oLuvm5o89kB7tRkyfzLgPrQYTtep4l1m0SyKsoHGXTWsUEsuVMpzvfj+ruWUYp1w3l+Kt3U
	Z08WJASnjWb22USDIwnBIpg0SvyBcyzyt8jjHj9SzYhWymyfGOPOx1f8S9t8efg2vhA==
X-Gm-Gg: AZFdTZfiDw6fv8PgK9RyUzjZT9mhmGYqv3u6QMsCO23CFEk1/s3xe7JF7HA/kUQhUS9
	bRF9ZLF1NHmtX6fPQuwfbkK96zSjRdVLYVo7Qzs4mr6uYaQYFAHouB++w8wb43u2SHmmoCPRl3O
	X7ClfQjF6PeZt67NHJdg3CPeXSjP62V9rItIWOzERATP1YTmpZuRsgJVy9aSwowZ2tsn6zjgzbR
	effh7+vnjyWRgOiaG/MKqhWo8pmGrHEYJpu/2nSGVhfOF3J4bh/s1xd8iGHipmLVfyrUt8O29mh
	ckPhUcz5EZ28Anb9uE4zdkMUAPJJv8odxAu8/fSeXkgNcG/Jwu0r2o4ORWXxb4hlSqViRaMUqZu
	sqeOAZmqdPHQEYv7YJfOP7IuBblL2+3viAnDstZ/NeBeDevrAhr6tVfgXduXFr3Q3ay3FZDbES0
	HRUPNQFi8b9vi1w9Mj6TDQEZTH99vJ7HEE4yqjWJAl4VcC7nWbaxBAO+neg0/KukSCPcj3vjkZa
	wyC15gVrytxl/sehJ1eGYHaZqa7BodyNrr/550=
X-Received: by 2002:ac8:5fcb:0:b0:560:495:1dda with SMTP id d75a77b69052e-5603002e679mr26596361cf.21.1797330321157;
        Tue, 15 Dec 2026 02:25:21 -0800 (PST)
X-Received: by 2002:ac8:5fcb:0:b0:560:495:1dda with SMTP id d75a77b69052e-5603002e679mr26596111cf.21.1797330320519;
        Tue, 15 Dec 2026 02:25:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:03 +0100
Subject: [PATCH v5 12/15] media: qcom: camss: vfe-680: Report the address
 of the current frame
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
Message-Id: <20261215-camss-hw-ts-v5-12-122f2ea5108f@oss.qualcomm.com>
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
X-Proofpoint-GUID: d5amf7OH32mB3XZPrKvow5nxaABZ40Am
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX6E9n4jlWmrIz
 2pkxOVQX1SzRGnwGDbpXnMkXXE7twi1/5xIcsqpY25eZOucWrvKTtdrzf4B4TRmVJ7g6nwib7Nn
 MAorp4s5Bh6N7JLvqRBSXSjyIYiVWoWQi1Qs/31iks0cPDFi1WCxaaqiRTE5MzXDmogjlVVq61z
 1DbAb/+586kSyFPVmOfU1g9CgO65oZWqTUhTQf76inkv8ePmvweSMfMxg/Mo+VKxVce+dqUFAgR
 AtGcMLifXvVjZqec6MSjmCTFyMr28ElZx4SKGTGPbzvDuwM8wcEl5zw87yu+R6/YIju1XCzyT/I
 QZJf28GGMY8Mxx1rz3MP2ZfnEA7/GldQozC0YLYaah4oQ10rBL1MgkP5Yd8qtC6YmrIq2NAsT/4
 XAwqXKa+/J6roqKN9Z2XHbDkpppGHG9N0DmCLNwCqRLrnaHtR2zknIia0TjX+h2SmWGSO9vI5ou
 U7B+A6vQIzpqPz2ltqw==
X-Proofpoint-ORIG-GUID: d5amf7OH32mB3XZPrKvow5nxaABZ40Am
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+6Y1//GhN2mr
 0Dk5WD6Focr4imQsLfCQoAeSzCLCmhLFVpzCJLhH/2ns4lGI0EWbTxXvI9nqvvBuJT0sGw3oZQh
 M9eeLX2JBbQaASe4fxfVnkZsl7MxBzg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b211591 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=qUNMMjP5CtFENEkIioAA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

VFE680 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

The block was described as a single register, with the wrong offset for
the lite variant, whose write client has one more register before it.
Nothing used it, replace it with an indexed form.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
@@ -54,7 +54,10 @@
 #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
 #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
 #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
-#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
+/* The lite write client block has one more register before this one */
+#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
+						 (k) * 4 + (c) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME	3
 
 /*
  * TODO: differentiate the port id based on requested type of RDI, BHIST etc
@@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
 	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+
+	return readl_relaxed(vfe->base +
+			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
+}
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

