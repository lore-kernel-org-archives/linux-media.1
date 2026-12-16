Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457379;
	b=NPk+iQRZFZCnxdb3llTWNpzlERnYVxWLxgU4ZRNy4V+Hh63fIbIE68o5Hwb7cuEeH42C
	 nCd9FtffXE9CL09EnK8Gc3rVAv2IH0JJ8E71/d1wshxwc5uydThkb1vQZI9bp+qKDqHY9
	 JQAEZSG22JLJFPJjFg4L8yWQRfxIgrpzqJJn0dromO+ekqohdgXiCekrdGP7wKHDYsgzM
	 ShorCI+G6Ljy2XejmkC+NFQ9/kD5mZaRbeQce4ZzXc8k/BH+jbNiuhNKssFQ0GvT6Wu18
	 Sx4j/tFhyNJc9F64N6yvJ7od3yOXSaV85iSWXgRegvUVPu/HQwf9WF23hpa1DwfHQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u4gJtwJJZs8xFDANk4VVuk6se5UwY2V0zbANB9+mg5c=;
	b=NMevRR8tuTNsmEccRzhGRWcL1P70fnWndMpU5hLFcqeWUf8If7h9j/M9szwbGU3vndpa
	 1d9rS45koudozwAKahycaHus33DidjiBqSxadiWYFqibJVxW5Cqu0E83zwS73nzGJMPXT
	 EN9VaHZiUV5iG9ohQPM6BTERP0xutYDBTwPLDxy2+nvIv3vTqKUVgP1p+i/x5oYow5hBR
	 U9YZlYKtz+FOHANpSb6ZA8jNCXz5K2xjk6WIo739eRiYhhIeeUayVVe0Fh8r0bAAYDnfF
	 AgL6yPFrgEjDO61pqnMlRs78Kk6Ydl810bRGKe3QnPSoe8UycISFqJQ1NOKD8uvazWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aAxGDTrD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MA19MaLg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DE0606A336
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DE0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aAxGDTrD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MA19MaLg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6oFO1411336
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=u4gJtwJJZs8
	xFDANk4VVuk6se5UwY2V0zbANB9+mg5c=; b=aAxGDTrD6+PuIm1TC32J/DtC/zI
	+4aeK0+3FpEmvbGzr1yh7pBR1d/SpFzDTglmMVgoJy1tX9SlEcqm9Df9EB+/LzrA
	/B3BkhPFRpoc/qI4gNOlMg3Q9mi9qmcMZBvnOc9F7q+ZziF0NYZAnMgWIyPyNiu7
	GEsH6y8xWehXlRr7IDJ+xlCNL/XfNf7r9RpvUcmlaIYfMt36dm97bhYXlJJ1WjiL
	7/Rp3rzts7GCxCxTCeNgIMB1/tCphqHLMdVXNCR1mFnpCmebqj4sgtunQ3+nhQpJ
	1hEV1a938n0oIIwhV+XMiuThfNy4ptZ0SgF0AA8xohzrx8iOKwAWQ0qxv+Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0k0hj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so2109621cf.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457377; x=1798062177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4gJtwJJZs8xFDANk4VVuk6se5UwY2V0zbANB9+mg5c=;
        b=MA19MaLg9KsORmJ2hy8WIKAPjyHbW2LpYU9YIn20wIQ9+VsJhd+9Jdx0ORN0NFG+Xt
         kg7qj9WPRzvKjTrttCznVleOKKM4ymZv4z6N09pUMJf6oT2nRss82MkpLZ5UFeW9hnve
         MC7pMjOExRgvwltJNZeRCWNNhJ5D0+CtrC/PhlPmE0ean3wy23KVmU3AOMzCBYSqts8B
         0BJnZp6zqt6Fsbq1qrG1Bfzp60SbFy6SJ1OVtuWPHY7gxy3ukBQ0/M9ouRtdkL5XrCco
         eIFf3UAKm9d1XR31BbiUVh8d986GIxCOlC91lb/wb8vBm4+al6TXtjITXT3DD4MASJoA
         mFmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457377; x=1798062177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4gJtwJJZs8xFDANk4VVuk6se5UwY2V0zbANB9+mg5c=;
        b=H+Fw8reXe4qoD22tAoBqcPF3e9Miy1EqONf11Hpm0qzOh/c009ws44U89c9LdtIc0M
         D+YDih+juU9xvQqGOg56INmMCIjdCC5q3Eu+tPInE1AvnQ4zMMHcJUkSWwlpFsPomKGa
         Mbsik+QugxoaqILypwrtyRmDlHYQGWePV213/IR7SV2q9hs45wZWKaB+2UvS3TJYyeBb
         Z6KwRsWCA8eep3E9m6bnAiesovGXdD51ho39lnk9qgn0Z4Ld29xyNEaDGqjW5xgshs4V
         JKcxSccB/1b6axkiZ2tH9GLAGC2j+CRfUT7ghlzok7tdXByd3uQymCudnVT2/RcJtJhq
         nqyw==
X-Forwarded-Encrypted: i=1; AL+hErG3Ad6TfJ0QRgwfUJ+Sm3WG5JpmZH6fTPDEFLL8uO8t+A/zwQZme4OpYV9MFJgQOrBHDf1794BAZn5OrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9UvgIgTLHn67gK/jpWvrFv6z+u2W4pppmP0Rq3RT3hsHkxoRe
	HlaOLBeMLXSzFie2tFpHrISczc7s3kKwtSRm9jJZgtDyX2h9uW6rqBZpl4DXisoI6IMo0vu1G9y
	oP/pqIeU1gMJIm2di5mG2KGBKVafMkNE9Iw41pj/zWZPbN8bUrDWXUVwEi3mLfW1F+zsLNmKT11
	N4
X-Gm-Gg: AZFdTZcSjL78YJQ4MHkB2kxlFKhZtXdjMpXe9eMoSXd0prnooveRoaK2UNfsLCtB3Cq
	jRem4ZzCDePtx5oR06n6Iqkb3ThOWSKCY1FYBiqRypbjlp9NNdRinvlM4WPF30OxTsduO6mrOxW
	FR4Xbzl5uwzGTF3kBzg328K2Ea39OJXJ7RpojxVchRMFrMiHEklC0z3cnRQJashY0+OKeVWTc5s
	O2p49ta1NvHKA3HtXJp2xpMHV2+W6E50r51M9ulQzEMtyTXDbnxxCDx6KK0XZQBcjJP1G1vpNAj
	mTR/tTwNrwijvHECjwG8HOpuDxTXauWD1bRSzXHtGTo3o0UxZ9983R0FAabG0gNZVnqRNCazcDx
	QP6IOZqCVXccL3QGMVyJaba4FjB2JBQiZdDVDpgvAZ8q4/elFPT7zbn/lWupMqio/BLJrmoDz9H
	GLBx5AzOGv9aC2h+2Ks1Lyc7UZpohmXmxU5iOClOBmh2M+GJ6nEcU1rg2LPXl/CyusTDEczOGRB
	6kM+gqsk0S9Y00pYgL79+o0
X-Received: by 2002:ac8:5f4b:0:b0:55e:8178:2d29 with SMTP id d75a77b69052e-5603fe165admr60852631cf.54.1797457376590;
        Wed, 16 Dec 2026 13:42:56 -0800 (PST)
X-Received: by 2002:ac8:5f4b:0:b0:55e:8178:2d29 with SMTP id d75a77b69052e-5603fe165admr60852401cf.54.1797457376182;
        Wed, 16 Dec 2026 13:42:56 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:55 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 09/14] media: ov02e10: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:28 +0100
Message-ID: <20261216214233.420672-10-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: GJwRg0nq_xWurdh0zo7vCaH1O9jkIzwu
X-Proofpoint-GUID: GJwRg0nq_xWurdh0zo7vCaH1O9jkIzwu
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2305e1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX4/uAxlQhM+7K
 t4vZNN+nyMb15xZTPyxA+MEuZ3StBoMKZfoeD4x+D+ZwOJt1o8MmqAdO8ydKumJkwyGAlsYKkQS
 8sDPGUWYRG56suzpjpe7vr5XY5XWfgo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX59tWR3hGMfw3
 OEcdvYgoteC/jBa6Y+FI0Tw796LHaJnCUDc6ZNM/PFZjd8xTdR83gl+9WxTduCi+dLlG7VOu4iA
 5Qg80twzLR50G1EejeftGYRyV+qzghgQhLHR/ImH9+oehJyrfP8YHMTg5XQTIPsjdE99iVQgTdw
 B+gyPZUqh2ut3SmycS+Vn2PL+rs/oX/k+eLL9ROHhkLy1EVsBcGgjnhhzS7iyRRGimWqm1HBpg+
 dG4zHzAlJG70tMjDaoteHpez6iIG20NsFTQx9qwo33BwFOdyJtgByxoO2f/M5b7UbRHpWbhvvU/
 Xm3dCqQ3TBGNHtjxiKlRPzjs5CUcfbsOQZu8boSV9eycAlaDhmHd4iLtUEFUZ19CiENnoeUzXhb
 WOhox+pH/ohdfob4tm8GlG/KWXGEYH3bWi2s7xybBbMsESxfaERIi9Xaim5qc0AHMQbo5xRaZ5J
 B0DXFJA82K5ayHXjm5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov02e10.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov02e10.c b/drivers/media/i2c/ov02e10.c
index 8e2d3dc5888b..49d0adced0e1 100644
--- a/drivers/media/i2c/ov02e10.c
+++ b/drivers/media/i2c/ov02e10.c
@@ -939,7 +939,7 @@ MODULE_DEVICE_TABLE(of, ov02e10_of_match);
 static struct i2c_driver ov02e10_i2c_driver = {
 	.driver = {
 		.name = "ov02e10",
-		.pm = pm_sleep_ptr(&ov02e10_pm_ops),
+		.pm = pm_ptr(&ov02e10_pm_ops),
 		.acpi_match_table = ov02e10_acpi_ids,
 		.of_match_table = ov02e10_of_match,
 	},
-- 
2.56.1

