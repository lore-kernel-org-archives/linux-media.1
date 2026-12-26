Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285312;
	b=w75UiDUl9tSrc3/qtOeMl25PS8Hel8vaQFzyTxAvlzaHJDwC1XBgyQs/P2S0olsFZcRf
	 zNJJMizQzZwsBz2gFOjaLiYmdSb/LEgegwYLcmaq+3p30Z+uIDPIG6r+t5YHzLh4tUwqn
	 xHhUoRKyu9Q4PpBRxUGECP4hOodsL+V1f0BuQ8/tr8vXMHznV3J8dOn2fCh5AvVo/iyZo
	 YGcUq/nDhEOr7oeThzDsOvR+2FB1ZZ2jCifx6JLn+2DoCOtWjAuzDAAYWp4P/GvP6WPY9
	 9BVQDN3m9k9+OH51HKfzwDbX04oK4GOULNtE1+m/cBihSyBrKCsgpluMu+rJ4e+Rxug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+ZVZTLymVhV2rrKOgwYGW6ulTRRqiCgogk0YtPgAX0Q=;
	b=VecQcnnuSag+JAR7r07zwUXZj9SA8jUAF8ciiPibmqlUJVRjr2PNmcjlqCeU7jQitwwa
	 wNaEMtIHLB5hJVMUGCztsmtmec+cykjLn6M3c/HzVmZojNZIs/aUl9+caOIEcjYY+sC7+
	 J/wmX4rWsnhA6XcSeXQNs/gqRe9heyh6GLWjH+fOaViekONRAfPWl/D0zgpJA8vRjjGHv
	 uO7r4Y3+dTvtcbotXXh/x1snNcFFfjudwB1oETTUnwO58ICnyndeqPP1zPzrHdw1UsCXc
	 YY6irilrIjqlBi0vjjJo21qAJrK//S6W/SFraIT32wHif+GrLS1iDaSYrLBXwlsfg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvQD833K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fG7tOZfZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFC5606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvQD833K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fG7tOZfZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7bOna266373
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+ZVZTLymVhV
	2rrKOgwYGW6ulTRRqiCgogk0YtPgAX0Q=; b=IvQD833KME8aZg5Qw5voYmmTdPr
	09tHQX4CAeSennFte3zHORexRJ0jFSssotMHBcubvQLYisrh7xQl0ts3ae2NJfG0
	WgrJ2mizOOoxKjqj3Q+stM/h0xE9A69e3eP2bLDPyTm+1SvwTCoj6HWC/HZwscZg
	QgSwlMshyji97bwVdX+zZ3WE/ZrxezXQjkGtLE7QmXj6Xxkqt1UQAF4eJy91JjzQ
	hj9xMvTjzMyvb+/BlxtWYs0ZLAzVSDlmVUMMe10xjBLRhRgTb7mEOk9/MH/Rfcs4
	3vEQmR9He4qD9eWiKk2YpvEVPUSLoIQMZfJQL4BKfp1NOG9Voasll3V9dxQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7gk5s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so905509885a.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 03:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798285310; x=1798890110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZVZTLymVhV2rrKOgwYGW6ulTRRqiCgogk0YtPgAX0Q=;
        b=fG7tOZfZvt68nMDUi3CtdEbDYc+B2se8a5UfvFjLWCWnYFYxbjqyRhEYsQuag5klgV
         kbJyhGfmNliAryaj6GYwZyYcqJVM38YmLJuQrfpbEsI5Ovzoqp4E5qGrP9zPNFoJDkjG
         GiMJ8mhmufMDv8HJIh6hkO7KZHESLpGliZ+rcCS/KCHdNzvv07yF1G9FIT09OACrzeTa
         IWmCMNXHkmK9kWHHuxoeqpE+GOX47oQOHMyKISyLLC0GMuIEXKWMgUS5zNGky/GKaDZM
         sWkLWy2oeBcgDdqHaNU0NXGtVrfXqPmtyRMPaaBD2ZDO6SwljXSygcTDz88cDvB/th4g
         t2Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285310; x=1798890110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ZVZTLymVhV2rrKOgwYGW6ulTRRqiCgogk0YtPgAX0Q=;
        b=Rig9mbw+00qim6NfwzCCCc7pgiJpej2DVGjUesCU8r18paQ5x4i0eByqSRAPeITeCY
         KgYn0O5lYEgUGNpC5fcxERE8wZHuYa1Lsim8heufTTxgkuW2HGt8TDYxrmIeI1R105S4
         uGqPH25ZyP4UEvG33+B95r6OyEm/RGYqo4Y+M+Gg6uqT2sni3+99Br7AFzdmuT0xFc6V
         ADNZTFjflazfQaB+Skp3iro3Wy21YnCi+1KKKT3xZAHSaaTaQtrAUKstA/iUaeMT9ffa
         ZRK/n++i56WsCTCoKMIDU2R74HtdJOxkmAf2WAEOZ+LJ0rTfERcRB6eilTVsVVZmG9Ml
         6cZg==
X-Forwarded-Encrypted: i=1; AL+hErFwbnn4tcvziT7DRgEwN6lJkUTcBjk2M3tqW5Q7791eqLuKnRKvvQlFM/3YepTGG8px5D/pxThaRNXACw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOuJLmL0gnA8HjEQiDxVzl9cnBvATTlNC/CVDNrMgHio4VnN+D
	6OMWKP5IkUUb1l68kd46Iy2p/k7jfwB4iTlsaydTNCcFP0mLm5STAKxI7PwTnF3rVwmQiUPAEei
	oXm1o7jmzMu+7nHYslArEZ1g9z/2isuZ4KzvNPABB59VQgZ3bUdWEEIdnL1aSGNAznQ==
X-Gm-Gg: AZFdTZdvQZauRKZoRideX7WUv3kzYYpkVMcy/DgpCBT1oV2lKPmcpgg6sNDLBXpIVDJ
	hhvJGzGb9qmjLgtJPtO/wkMyydYKIyanf6MP4n5Ve+zk0Zx6RLZJPUog79Z3VXwyaXLkKTkYgcC
	8rqnH3JzbAYfr8mN/JrsdTJxm7meJ66hWD30k2NjJNW1NfXnkO+65Wh5Czs85txDO4pWVv7iLKo
	/9jLvh3xaFQUvCiNtBJZcxy/QuHqlClTy2XEOyT1gyQbfFV9wByOTivU4V0X7rKsSQsi1TDEOtk
	+WgKofvwb9nB+cCttxhZpzZWlsPjwxSvokB7bj/DsBlCihDGB0SiAl2esr55U2aRTkQrXH0aYjO
	2/EJhybk9j4P7W+ohbhBkHbIUkvrkPAxup/8+hIswBnVddT6v6VzCx/COXtZNmBfJdDOAp7/Qa0
	ijo7JJ1x0UtJuzztL/+NSUGA02JpPJoR6aEhqs0y83yySMZR2K1QwuLgNNS7T98tDuXX4NrWIJb
	fHMvQEZUcKUx90tDx3H0sWkAA==
X-Received: by 2002:a05:620a:28c8:b0:94d:6c7c:f98a with SMTP id af79cd13be357-9562926416bmr2640510085a.7.1798285310116;
        Sat, 26 Dec 2026 03:41:50 -0800 (PST)
X-Received: by 2002:a05:620a:28c8:b0:94d:6c7c:f98a with SMTP id af79cd13be357-9562926416bmr2640508085a.7.1798285309620;
        Sat, 26 Dec 2026 03:41:49 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm602717366b.21.2026.12.26.03.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:41:47 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 2/5] media: v4l2-ml-sensor: Add flip support
Date: Sat, 26 Dec 2026 12:41:37 +0100
Message-ID: <20261226114140.45586-3-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: KY-Yh4UOoGEmJfEPrAz8kKWSO_mbh-m-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX5Rthg6441R5E
 190hRXYKgAKY51U5EE0Ezl1HUt3jPYS1+ducb0IMBUptvnfeRaE+B2cMN7myJjfF3ev9eHQGA+H
 SVI1k2a+BVIElKD5YBw2eUsnbwmWevlZ9f70BtF1goOpP+1bvefq7gtr5+WPZ3cg+aOqul1YuYf
 mZKfichpMQPEcYNF43ggc+xZOQ3FQG4Ra4B1RkDR9iKWikBDbqP43rxCW9hXms0GxZSB9OhLvOe
 WfCeAxbsDM6hyYodKGeOoV4+3r/XQJvYsIp9vz/sewDNpaa6OA6/PolnPhx+Hex+HBLGGlSMTV5
 MYXWgcbbAfgGQxXFzq6U5CUawZIIKmtkPZT/1e+SFRD5oFY0YuEYPaic9Zr54nGbcipHWKPqNjZ
 maFVuP7WYRU57nHLgCLyap0wUCnmNxbpf/a2pzJBdOCB2yBl3Lee86yfDKoBMaI8OGl4QIul9ps
 MsJum3VynXR8R3q7X8A==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b2fa7fe cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=pTlqG6c8PY6PnKDDgQoA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: KY-Yh4UOoGEmJfEPrAz8kKWSO_mbh-m-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfXwy8Tgya64Kr6
 Yjb+hTVupN1E7MiHxgwNcLf5mU7NiV2HQnRojVRT2myeh0C8Mr5lZwHMzFIeNtIfiZIeUxJazQ2
 yfOoDEk7BIzXZ0WdZ1gXNUxZIVpeBYk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260046

Add support for flip controls, including taking care of
V4L2_CTRL_FLAG_MODIFY_LAYOUT.

This also drops the bpp member from v4l2_ml_sensor_desc since this can now
be derived from the mbus_pixecode-s.

For sensors with V4L2_CTRL_FLAG_MODIFY_LAYOUT this tries to be lenient
towards userspace wrt accepted input values, like the vd55g1 driver,
since various drivers currently behave differently:

* Accepts all 4 possible Bayer layouts as pixelcode in enum_frame_size()
* Accepts all 4 possible Bayer layouts to select the bpp in set_fmt()
  (for sensors which support multiple bpp values)

This does report the current (adjusted for flip control values) pixelcode
in enum_mbus_code() and in sd_state (for get_fmt()) and set_fmt() results.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/v4l2-core/v4l2-ml-sensor.c | 205 +++++++++++++++++++++--
 include/media/v4l2-ml-sensor.h           |  10 ++
 2 files changed, 202 insertions(+), 13 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-ml-sensor.c b/drivers/media/v4l2-core/v4l2-ml-sensor.c
index 94c1da813df6..9ba05593dc2c 100644
--- a/drivers/media/v4l2-core/v4l2-ml-sensor.c
+++ b/drivers/media/v4l2-core/v4l2-ml-sensor.c
@@ -26,6 +26,14 @@
 #include <media/v4l2-ml-sensor.h>
 #include <media/v4l2-subdev.h>
 
+struct v4l2_ml_sensor_fmt_info {
+	u32 code;
+	bool line0_blue;
+	bool pixel0_green;
+	int bpp;
+	bool mono;
+};
+
 static bool filter_mode_by_mipi_cfg(const void *array, size_t index,
 				    const void *context)
 {
@@ -47,26 +55,162 @@ v4l2_ml_sensor_first_supported_mode(struct v4l2_ml_sensor_data *mls)
 	return NULL;
 }
 
-/* Return a supported v4l2_mbus_pixelcode, prefering "req" code */
-static u32 v4l2_ml_sensor_get_code(struct v4l2_ml_sensor_data *mls, u32 req)
+static const struct v4l2_ml_sensor_fmt_info v4l2_ml_sensor_fmt_info[] = {
+	/* code,                      line0_blue, pixel0_green, bpp, mono */
+	{ MEDIA_BUS_FMT_SRGGB8_1X8,   false,      false,        8,   false },
+	{ MEDIA_BUS_FMT_SGRBG8_1X8,   false,      true,         8,   false },
+	{ MEDIA_BUS_FMT_SBGGR8_1X8,   true,       false,        8,   false },
+	{ MEDIA_BUS_FMT_SGBRG8_1X8,   true,       true,         8,   false },
+	{ MEDIA_BUS_FMT_SRGGB10_1X10, false,      false,       10,   false },
+	{ MEDIA_BUS_FMT_SGRBG10_1X10, false,      true,        10,   false },
+	{ MEDIA_BUS_FMT_SBGGR10_1X10, true,       false,       10,   false },
+	{ MEDIA_BUS_FMT_SGBRG10_1X10, true,       true,        10,   false },
+	{ MEDIA_BUS_FMT_Y8_1X8,       false,      false,        8,   true  },
+	{ MEDIA_BUS_FMT_Y10_1X10,     false,      false,       10,   true  },
+};
+
+static const struct v4l2_ml_sensor_fmt_info *
+__v4l2_ml_sensor_get_fmt_info(u32 code, bool no_fail)
 {
+	for (int i = 0; i < ARRAY_SIZE(v4l2_ml_sensor_fmt_info); i++) {
+		if (v4l2_ml_sensor_fmt_info[i].code == code)
+			return &v4l2_ml_sensor_fmt_info[i];
+	}
+
+	if (WARN_ON(no_fail))
+		return &v4l2_ml_sensor_fmt_info[0];
+
+	return NULL;
+}
+
+static const struct v4l2_ml_sensor_fmt_info *
+v4l2_ml_sensor_get_fmt_info(u32 code)
+{
+	return __v4l2_ml_sensor_get_fmt_info(code, false);
+}
+
+static const struct v4l2_ml_sensor_fmt_info *
+v4l2_ml_sensor_get_fmt_info_no_fail(u32 code)
+{
+	return __v4l2_ml_sensor_get_fmt_info(code, true);
+}
+
+/* Must only be called with supported bpp values */
+static const struct v4l2_ml_sensor_fmt_info *
+v4l2_ml_sensor_get_fmt_info_by_layout(bool line0_blue, bool pixel0_green,
+				      int bpp)
+{
+	for (int i = 0; i < ARRAY_SIZE(v4l2_ml_sensor_fmt_info); i++) {
+		if (v4l2_ml_sensor_fmt_info[i].line0_blue == line0_blue &&
+		    v4l2_ml_sensor_fmt_info[i].pixel0_green == pixel0_green &&
+		    v4l2_ml_sensor_fmt_info[i].bpp == bpp &&
+		    !v4l2_ml_sensor_fmt_info[i].mono)
+			return &v4l2_ml_sensor_fmt_info[i];
+	}
+
+	WARN_ON(1);
+	return &v4l2_ml_sensor_fmt_info[0];
+}
+
+/* Must be called with a supported v4l2_mbus_pixelcode */
+static u32 v4l2_ml_sensor_adjust_code_for_flip(struct v4l2_ml_sensor_data *mls,
+					       u32 code)
+{
+	const struct v4l2_ml_sensor_fmt_info *info;
+	bool line0_blue;
+	bool pixel0_green;
+
+	if (!(mls->desc->flags & V4L2_ML_SENSOR_FL_FLIP_MODIFY_LAYOUT))
+		return code;
+
+	info = v4l2_ml_sensor_get_fmt_info_no_fail(code);
+	/* Mono sensors must not use V4L2_ML_SENSOR_FL_FLIP_MODIFY_LAYOUT */
+	if (WARN_ON(info->mono))
+		return code;
+
+	line0_blue = info->line0_blue;
+	pixel0_green = info->pixel0_green;
+
+	if (mls->vflip && mls->vflip->val)
+		line0_blue = !line0_blue;
+
+	if (mls->hflip && mls->hflip->val)
+		pixel0_green = !pixel0_green;
+
+	return v4l2_ml_sensor_get_fmt_info_by_layout(line0_blue, pixel0_green,
+						     info->bpp)->code;
+}
+
+static u32 __v4l2_ml_sensor_get_code(struct v4l2_ml_sensor_data *mls,
+				     u32 req, bool *valid)
+{
+	const struct v4l2_ml_sensor_fmt_info *req_info, *supported_info;
 	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	u32 code;
 	int i;
 
 	for (i = 0; i < desc->mbus_pixelcodes_count; i++) {
-		if (desc->mbus_pixelcodes[i] == req)
+		if (desc->mbus_pixelcodes[i] == req) {
+			*valid = true;
 			return desc->mbus_pixelcodes[i];
+		}
 	}
 
+	if (!(desc->flags & V4L2_ML_SENSOR_FL_FLIP_MODIFY_LAYOUT))
+		goto invalid;
+
+	/*
+	 * For sensors where flip controls modify the bayer layout, try to find
+	 * a bayer mbus pixelcode with the same bpp.
+	 */
+	req_info = v4l2_ml_sensor_get_fmt_info(req);
+	if (!req_info || req_info->mono)
+		goto invalid;
+
+	for (i = 0; i < desc->mbus_pixelcodes_count; i++) {
+		code = desc->mbus_pixelcodes[i];
+		supported_info = v4l2_ml_sensor_get_fmt_info_no_fail(code);
+
+		if (supported_info->bpp == req_info->bpp) {
+			*valid = true;
+			return desc->mbus_pixelcodes[i];
+		}
+	}
+
+invalid:
+	*valid = false;
 	return desc->mbus_pixelcodes[0];
 }
 
-static u64 v4l2_ml_sensor_pixel_rate(struct v4l2_ml_sensor_data *mls)
+/*
+ * Return a supported v4l2_mbus_pixelcode, prefering "req" code. The returned
+ * code is *not* yet adjusted for layout changes due to flipping.
+ */
+static u32 v4l2_ml_sensor_get_code(struct v4l2_ml_sensor_data *mls, u32 req)
 {
+	bool dummy;
+
+	return __v4l2_ml_sensor_get_code(mls, req, &dummy);
+}
+
+/* Validate that "code" is a supported v4l2_mbus_pixelcode */
+static u32 v4l2_ml_sensor_valid_code(struct v4l2_ml_sensor_data *mls, u32 code)
+{
+	bool valid;
+
+	__v4l2_ml_sensor_get_code(mls, code, &valid);
+	return valid;
+}
+
+/* Must be called with a supported v4l2_mbus_pixelcode */
+static u64 v4l2_ml_sensor_pixel_rate(struct v4l2_ml_sensor_data *mls, u32 code)
+{
+	const struct v4l2_ml_sensor_fmt_info *info;
 	u64 pixel_rate = mls->desc->link_freq_menu_items[mls->link_freq_index] *
 			 2 * mls->lanes;
 
-	do_div(pixel_rate, mls->cur_mode->bpp);
+	info = v4l2_ml_sensor_get_fmt_info_no_fail(code);
+	do_div(pixel_rate, info->bpp);
 
 	return pixel_rate;
 }
@@ -82,9 +226,12 @@ static int v4l2_ml_sensor_set_fmt(struct v4l2_subdev *sd,
 	struct v4l2_mbus_framefmt *format;
 	s32 vblank_def, h_blank;
 	u64 pixel_rate;
+	u32 code;
 
 	format = v4l2_subdev_state_get_format(sd_state, fmt->pad);
-	format->code = v4l2_ml_sensor_get_code(mls, fmt->format.code);
+
+	code = v4l2_ml_sensor_get_code(mls, fmt->format.code);
+	format->code = v4l2_ml_sensor_adjust_code_for_flip(mls, code);
 
 	mode = v4l2_find_nearest_size_conditional(desc->supported_modes,
 						  desc->supported_modes_count,
@@ -102,7 +249,7 @@ static int v4l2_ml_sensor_set_fmt(struct v4l2_subdev *sd,
 	mls->cur_mode = mode;
 
 	/* Update pixel-rate in case the bpp of format->code has changed */
-	pixel_rate = v4l2_ml_sensor_pixel_rate(mls);
+	pixel_rate = v4l2_ml_sensor_pixel_rate(mls, code);
 	__v4l2_ctrl_modify_range(mls->pixel_rate, 0, pixel_rate, 1, pixel_rate);
 	__v4l2_ctrl_s_ctrl_int64(mls->pixel_rate, pixel_rate);
 
@@ -124,11 +271,13 @@ v4l2_ml_sensor_enum_mbus_code(struct v4l2_subdev *sd,
 			      struct v4l2_subdev_mbus_code_enum *code)
 {
 	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+	u32 mbus_pixelcode;
 
 	if (code->index >= mls->desc->mbus_pixelcodes_count)
 		return -EINVAL;
 
-	code->code = mls->desc->mbus_pixelcodes[code->index];
+	mbus_pixelcode = mls->desc->mbus_pixelcodes[code->index];
+	code->code = v4l2_ml_sensor_adjust_code_for_flip(mls, mbus_pixelcode);
 
 	return 0;
 }
@@ -142,10 +291,8 @@ v4l2_ml_sensor_enum_frame_size(struct v4l2_subdev *sd,
 	const struct v4l2_ml_sensor_mode *supported_modes =
 		mls->desc->supported_modes;
 	int index = 0;
-	u32 code;
 
-	code = v4l2_ml_sensor_get_code(mls, fse->code);
-	if (fse->code != code)
+	if (!v4l2_ml_sensor_valid_code(mls, fse->code))
 		return -EINVAL;
 
 	for (int i = 0; i < mls->desc->supported_modes_count; i++) {
@@ -192,6 +339,12 @@ static int v4l2_ml_sensor_enable_streams(struct v4l2_subdev *sd,
 	if (ret)
 		goto err_pm_runtime_put;
 
+	if ((mls->desc->flags & V4L2_ML_SENSOR_FL_GRAB_FLIP) && mls->hflip)
+		__v4l2_ctrl_grab(mls->hflip, true);
+
+	if ((mls->desc->flags & V4L2_ML_SENSOR_FL_GRAB_FLIP) && mls->vflip)
+		__v4l2_ctrl_grab(mls->vflip, true);
+
 	return 0;
 
 err_pm_runtime_put:
@@ -208,6 +361,12 @@ static int v4l2_ml_sensor_disable_streams(struct v4l2_subdev *sd,
 	if (!(streams_mask & BIT_ULL(0)))
 		return 0;
 
+	if ((mls->desc->flags & V4L2_ML_SENSOR_FL_GRAB_FLIP) && mls->hflip)
+		__v4l2_ctrl_grab(mls->hflip, false);
+
+	if ((mls->desc->flags & V4L2_ML_SENSOR_FL_GRAB_FLIP) && mls->vflip)
+		__v4l2_ctrl_grab(mls->vflip, false);
+
 	mls->desc->disable_streams(mls, sd_state);
 	pm_runtime_put_autosuspend(sd->dev);
 
@@ -299,7 +458,7 @@ static int v4l2_ml_sensor_init_controls(struct v4l2_ml_sensor_data *mls)
 	if (mls->link_freq)
 		mls->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 
-	pixel_rate = v4l2_ml_sensor_pixel_rate(mls);
+	pixel_rate = v4l2_ml_sensor_pixel_rate(mls, desc->mbus_pixelcodes[0]);
 	mls->pixel_rate = v4l2_ctrl_new_std(ctrl_hdlr, NULL,
 					    V4L2_CID_PIXEL_RATE, 0, pixel_rate,
 					    1, pixel_rate);
@@ -343,6 +502,16 @@ static int v4l2_ml_sensor_init_controls(struct v4l2_ml_sensor_data *mls)
 					     0, 0,
 					     desc->test_pattern_menu_items);
 
+	if (desc->flags & V4L2_ML_SENSOR_FL_HFLIP)
+		mls->hflip = v4l2_ctrl_new_std(ctrl_hdlr,
+					       &v4l2_ml_sensor_ctrl_ops,
+					       V4L2_CID_HFLIP, 0, 1, 1, 0);
+
+	if (desc->flags & V4L2_ML_SENSOR_FL_VFLIP)
+		mls->vflip = v4l2_ctrl_new_std(ctrl_hdlr,
+					       &v4l2_ml_sensor_ctrl_ops,
+					       V4L2_CID_VFLIP, 0, 1, 1, 0);
+
 	ret = v4l2_fwnode_device_parse(dev, &props);
 	if (ret) {
 		v4l2_ctrl_handler_free(ctrl_hdlr);
@@ -365,14 +534,17 @@ static int v4l2_ml_sensor_init_state(struct v4l2_subdev *sd,
 	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
 	const struct v4l2_ml_sensor_mode *mode;
 	struct v4l2_mbus_framefmt *format;
+	u32 code;
 
 	/* mode != NULL has already been validated by check_desc() */
 	mode = v4l2_ml_sensor_first_supported_mode(mls);
+	code = mls->desc->mbus_pixelcodes[0];
+
 	format = v4l2_subdev_state_get_format(sd_state, 0);
 
 	format->width = mode->width;
 	format->height = mode->height;
-	format->code = mls->desc->mbus_pixelcodes[0];
+	format->code = v4l2_ml_sensor_adjust_code_for_flip(mls, code);
 	format->field = V4L2_FIELD_NONE;
 	format->colorspace = V4L2_COLORSPACE_SRGB;
 
@@ -470,6 +642,13 @@ static int v4l2_ml_sensor_check_desc(struct v4l2_ml_sensor_data *mls)
 		return dev_err_probe(dev, -EINVAL,
 				     "missing mode for current CSI lanes/link-freq combo\n");
 
+	for (int i = 0; i < desc->mbus_pixelcodes_count; i++) {
+		if (!v4l2_ml_sensor_get_fmt_info(desc->mbus_pixelcodes[i]))
+			return dev_err_probe(dev, -EINVAL,
+					     "no format info for mbus pixelcode 0x%x\n",
+					     desc->mbus_pixelcodes[i]);
+	}
+
 	return 0;
 }
 
diff --git a/include/media/v4l2-ml-sensor.h b/include/media/v4l2-ml-sensor.h
index 13ddd69ddc24..3aa791003025 100644
--- a/include/media/v4l2-ml-sensor.h
+++ b/include/media/v4l2-ml-sensor.h
@@ -69,6 +69,14 @@ struct v4l2_ml_sensor_mode {
 #define V4L2_ML_SENSOR_FL_FIXED_LEGACY_CLK			BIT(1)
 /* During power-up set powerdown GPIO to 0 after the reset GPIO */
 #define V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET		BIT(2)
+/* Sensor supports hflip/mirroring */
+#define V4L2_ML_SENSOR_FL_HFLIP					BIT(3)
+/* Sensor supports vflip */
+#define V4L2_ML_SENSOR_FL_VFLIP					BIT(4)
+/* Flipping changes the Bayer pattern layout */
+#define V4L2_ML_SENSOR_FL_FLIP_MODIFY_LAYOUT			BIT(5)
+/* Grab (disable) flip controls during streaming */
+#define V4L2_ML_SENSOR_FL_GRAB_FLIP				BIT(6)
 
 /* This entire structure should always be declared const */
 struct v4l2_ml_sensor_desc {
@@ -162,6 +170,8 @@ struct v4l2_ml_sensor_data {
 	struct v4l2_ctrl *vblank;
 	struct v4l2_ctrl *hblank;
 	struct v4l2_ctrl *exposure;
+	struct v4l2_ctrl *hflip;
+	struct v4l2_ctrl *vflip;
 	/* CCI link info */
 	int lanes;
 	int link_freq_index;
-- 
2.56.1

