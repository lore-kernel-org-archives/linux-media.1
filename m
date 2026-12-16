Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457369;
	b=NwspqKuez7qvJBqT/j/05PVMyFmy7nXg0XariggokC4OsFKtV+74ubR8LAuIfTUIB0FR
	 3xDNW9HMGnWPpy91d1QZ/cdUNYg6v/pUByVPx6IGVBqUedbAwZtC/S3pDYVXjC7g3goRH
	 OPq99sFtqQBAndznbQChRb680qrAWGlkARGoWY4/Kt4Lm5NKTT7J7CkZdAnPOjBqQDwRG
	 rTe/XItpMuZbf2ukVJ6IDJGqurRxzx2jrsF8b3vHO7H3BMa7GxoghjUGkDDX6e9sIKcbA
	 p3GuQsx8qTB6vCkxojNUtN0kS8WwACsOWILBjzj4Ia0InAbnyzLgGUpEazRp+y6mMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sTW98QqCUcgxmZ3YPWbo4TF2PGy0uIslreeEhlXShpg=;
	b=aRTtKO9fSF87Itd20gvYMr/TDiC/rqmzK+VVaGQysdMCXGUnYY1Sx4MLMr8UaDGZ/A0C
	 NDTrpnSkCsX+oANlMD+Kp8Y9VdGIzZJhcBi/wdUmfSIzL/Xa7Y+AhYBTNXHMJ01qLPySn
	 qeYLZriAGyJnuGfo8X2zdEDG3gfI+C8I00dMT0lumc9VwpUTos2qcT3wv7a8I/UIgOgyH
	 hMz/AWwuSlh7oanMEZVF/pFfIvVZkP7YvL4GcT2cYuUtUjTDRqSIq2rKrj5NGJYVqvN3H
	 DwPSUX78a9g0hHP9fy0UO6/7ILlhAY3LJ3qMQv/bEmOSVxwJbY0z1Us5byYRxo1ZQtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZG6x2qv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aG6z0sWy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BF2606A6A1
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BF2606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZG6x2qv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aG6z0sWy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6j8m4078983
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sTW98QqCUcg
	xmZ3YPWbo4TF2PGy0uIslreeEhlXShpg=; b=OZG6x2qv6obi307+wKHKZb9KD7x
	bLLm+2UoNJvZ3yS33F/wyQIiVdoE3x+oDgKFABMI5Ju2tFs2V9gdfCdpHeuIe/6f
	88hxZdvarlbeHzPFRRT4CUna5Vi6XhvVvRBcCXQxvZpn4zxA/zs+43s4huWODAWX
	xPjeIw+knWyk3fUIqKoWffFrtSC40OVEfqBnNdbjSVwbqQXl//arzUqXAGlYiHPt
	neUcmCX6FjBbADZgdWLcyihOM7B+89eR0FbIOhV5roipqZNPVDwytKRA205dIa/E
	6Ytu8vqqAO6s1aL312a0qfobZ4/7v/4mVHsp1NNA+8nNEI6FpjFfk5iQS5A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46k4h7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602bc25cd4so1741311cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457366; x=1798062166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sTW98QqCUcgxmZ3YPWbo4TF2PGy0uIslreeEhlXShpg=;
        b=aG6z0sWymB9mTjwNBTT5Fl1ZPIX+kNhjg+vOlHsOy5SMxWyd9S55nFwJvwEwwhdnBF
         B3b4Ukjp3TER1VolQPXotiex1lanBkEykK5FLEzKUpG2Yuz6itZIHs3U7/DpY44R3d0A
         rF2eYKiDoF3Qt+8cv9EHijzmG+BabQAk5oh1sEohuGSzfluPMSOILdJywYrSQDncU4xo
         Yifzr5kHhWj9AfDyGveHIPdw6tpe1edeSglaKPDP8BvpPLGS6KYmNiMd1D+eKby4DVYw
         JDSkWfrvQLGI+fEFmSkba0yLWSmnW6GESXhBFNukNjJvwhaffwTZibnXHECqVMkNmb3W
         MdMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457366; x=1798062166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sTW98QqCUcgxmZ3YPWbo4TF2PGy0uIslreeEhlXShpg=;
        b=vhNp3kqh1bDWL55OC6QNqu9PyiKCwFebNHb/oMn3nXkiKr2jP3CpkhClD9wSeCDXfs
         rRhutjAXomunyfqI1/kwdJQEO6ndqnhX+/OHAAKnDGPHeiYDz6N/wjB52DXwu2PJsffx
         Yzbv9G8EoDCCMauIA7mLiXZn32mJvy6Fo2i+3qpYZqWR36QUa85LMWS4urLUpR2zDaw9
         CsJiDN/cpIjgqeDt5m1YyAXNdSJuzikUSkbpwOl3Y9tlz97sPw5p+vg5vsrV8avUROgP
         tMtGG4lN0CBjUX+tf78/iOmyhMNMXvdtdWuIYzEIxMRnkienosbCuxEwrpLgg3jsf94/
         3a+Q==
X-Forwarded-Encrypted: i=1; AL+hErG1YLtlti6R33FHjbQd9z0lr7jNaWrcy92rWqgKbdvVayiLusp5WWBdYAHN0izGM63l9uFAbJ9Yl9V1pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQARStx4LmjCUlNDzs+Hj6ICwp+1cG9yjVcYN9SWb5NPbBQSsP
	6e9/Kuhlb2KJpouUGxwjHd+fvhEiwnakx8PCIhm9CdTY4vMWZdwrBKiAqDBFZASep/zwuTklHRp
	TXRlvpq5EqpGmXO/YnD+5gK/FCApoLNLDWYkZniiT9JIZk/olvZIMGnrZGOWouGGhRThY/MMPrQ
	t2
X-Gm-Gg: AZFdTZcuKcO8gVNDLWXgcyejoo3K226PhalWH+9eglpfEgMbWK7nNrCv4Lr+qpsWyzk
	hQW/ykMAweCf8NrXZrARWoB/qsNY13EzZ6IMir5US4wiGHRhGCJLRZnA8NBLqiBGMiWRXU5s/7V
	/Vn+sxb3xGDTX1bbI2Kef+d2uwLTeNpPARv1owKfzNHOtk21asDcwtsknGBNHQ2R169UebC/uN9
	qWGOQvJKQwUEIw90jEtsqr0ChQBl538xY8cI2nXU/ljkQAEjBAp+dACfYRuZIcpzAOHNE5pYgrA
	et76ulKYSx40X0kkeVSHGQrnFwKPeYBqHyYlChBxYwI5Dbs7JG7VuYig860VteMFA1fRmcE/gUL
	5rtEhQVZO2iWDmVXJoSnX5C9Ptr1cVFwdVqu1VSfPofzuL8DC/vcLiPeDySh7gBilLIR8+tuesF
	fXfOZpU1aIKcB+YHlP/uZN97Zfa19p7XjWBnrQ4WGbYJQKmdKfQHj9o4Yf9aCVbpKaZZoqGRHmM
	KpMl3bv79N3Cq3cq/ccFg39
X-Received: by 2002:a05:622a:ea07:20b0:537:af9c:1538 with SMTP id d75a77b69052e-5603dd5f2d0mr52961041cf.69.1797457365756;
        Wed, 16 Dec 2026 13:42:45 -0800 (PST)
X-Received: by 2002:a05:622a:ea07:20b0:537:af9c:1538 with SMTP id d75a77b69052e-5603dd5f2d0mr52960681cf.69.1797457365192;
        Wed, 16 Dec 2026 13:42:45 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:44 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 04/14] media: imx355: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:23 +0100
Message-ID: <20261216214233.420672-5-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2305d6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=TTgUw1EQlz8L7zVSC28A:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: uDoJT1kRBm8NOxj4a-aeUsQesGSgsF-M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXyG4SX1kzPYvx
 bKyFeUDaKBqjVERvxq1gHLj+O1bQOHr2bnDqfcvhU/agtt+dmvwSVC09sPJ/fUBPWNWN5YDc98g
 /sN57yBLbdlp1HLZ4enfqx7ewQFlD7M=
X-Proofpoint-ORIG-GUID: uDoJT1kRBm8NOxj4a-aeUsQesGSgsF-M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX7nwBW9WLKV2G
 NMZL1GzHxvgQGy+BFuHlYZ8FW6eMGQZ/nlztgBSpUMJlCjFnAa2f7yqSre3fl0JGhisAayMgb4+
 Tn/1yCZjJjWel70Ql1Bbs8wgHxliLcA0MuLVuLO9VTGjgzgrmU4LwOYmxm7DFFJbjIHIcYxfTc6
 V6ehv9E0x4/Kp4RcKm7aaQv2gxO97z7mAQdCPusmxwur+1tMnVfCX9cRILnYbFxfJbrVymjQrDZ
 0Xnczlg98fp4ctJDAe0jMylL/A8EtwRC+PyDrH08N+pOrsh3GQpEufJY8YUn9WuCg34sNf0UOtM
 0R/QnZPiq2rlkavsqmnlLEdsBUx0PMZ/h87xMZWdEanN/zTd2kqySsK+Yb1tN1XxKj9pyGgiT4/
 sxhJZM1Tsv++FlLziVel9uQdXOAaJl7E4dMEdM7fT60+qHHvv5Ktep/8674AvF6ahrSI0vOXjxA
 CIdMNo0rg6Fp4nXO4IA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160086

Use pm_ptr() when setting driver.pm to make the compiler optimize out
the pm_ops struct when CONFIG_PM is not set.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/imx355.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/imx355.c b/drivers/media/i2c/imx355.c
index 79a2c51ae6e7..198587d07b75 100644
--- a/drivers/media/i2c/imx355.c
+++ b/drivers/media/i2c/imx355.c
@@ -1349,7 +1349,7 @@ static struct i2c_driver imx355_i2c_driver = {
 		.name = "imx355",
 		.acpi_match_table = ACPI_PTR(imx355_acpi_ids),
 		.of_match_table = imx355_match_table,
-		.pm = &imx355_pm_ops,
+		.pm = pm_ptr(&imx355_pm_ops),
 	},
 	.probe = imx355_probe,
 	.remove = imx355_remove,
-- 
2.56.1

