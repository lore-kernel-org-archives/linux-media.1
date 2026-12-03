Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294088;
	b=HRlS2SpgFimptGJ5E1T98zoR5V4uWy9iI7s0iXX4lJbyXBK7m1Dp16mCxjZ2hfxnjvhc
	 D+aIzftBR7v+nZ8QqBoeXrhbLC+o5oUzaBptiW2Mbh/gmdxt7GRU4uWQZCTNXGrsLk984
	 SBBErYkEwaj6uAHsl6eUWaE8xmLvHS9HkJseTv4Zsn3WWW/sJuHymZtdB4U9bgrt/wQrk
	 bPMSY8p/ONuQHXR95jVxHCOmeNX3pnrspMYrWfknixfkEg5xEyH4p4G9ko9bMaOpyvlpZ
	 3FzVCkYOUxZSF9MVt/0oJRTZyV02eBSG2ysiWu5tk8GxcDWZfQF4mmNZ0PGaqZ+oFwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
	b=qRpOyu1DjPrxyPOf+RpYc3Ne0rs5ox8Hu3D1ZNwaN/YOcp8TpQx0jo1TStD0OwYmn355
	 aqDOR20PFvEBYhBXSsqDvTBhvTcMSy0Igj7p7i1AJ6X/26zzVyKIxFUIEGka4MKyxzFNe
	 f6foUioeufSLt3iioa4J5XVHKUD9WD7rbJsDgrfWIX+wvQYSYSkfsZzp3/wrMDWJmwQ2w
	 4W1lOvztYV+zLtoNC6AqM/9XfpVxIxc/+XxSEsBL/MYTnaTPmk62DkuWiQDJieR6q53Xx
	 oi76ezNXJhdgWfy0WC2ouvJqccquI1pJSlo4A0jX2jh2ZwrHeAf6GuQOGu87EBPaGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m26dahpY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgjkmF7Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD605606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD605606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m26dahpY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgjkmF7Z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGBKQ1683718
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 10:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=h6LvWbDb+lzvQ0BAnwrRaQ
	IrCeUr8x4xNQd9tIT+M2k=; b=m26dahpYim7N3tZ1EfYMlHCNI5uzLoX5S6L+BP
	iuqjOzPZYiVQWzc0YxhiU3VTt4Igv4Hcwl+ZvIvHIG25XYI5XhEkmLmDcnMz81+a
	nMjty5M6Wq9eRgfDVg22MatORk7ayZ6oScEXt5vPiv5KSwmZj89G6fPSXnxrTBGq
	ZgZSXMRC5fyRNvD0niUgartIkgDctyQdmKND6IH1OBLOWDNrBrRJ6RFuKv5o80Jg
	B0bMBPN4l+BdPaL/YBqd/9VJv68SeaTi3qPAYAvEGTSYEyscpalxx0a/jGhfz7mi
	ZMRAQrJLnIxvOnOprNppx9miVijF6te1qMc1ZJzBxnOMSwPg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur3sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 10:34:46 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so276182301cf.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294086; x=1796898886; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
        b=WgjkmF7ZV49HNA8odH2sd3gSExebMVjNoHegJw9L0pLyOTfO3AHE98lvSDl157X0J5
         FFUXZwDmsy1uBByW7Z4UOQ0VPl6WmdKOAolN57ss23mLKN49Y0w2YNVJUNXwZtjkRW9l
         /Qmb7xahCeSau/PfcR5v2v98khKkacoEAPnoJVwZdmJN3ISk9RdxPEHdQrQWxVyyyovV
         WC/H3DgWf8ANh6RhJ9NcYr9Bv6HfaATCzh4uUlcfax2tO6zEsJMeqAMd8ZHvGwBHD72B
         E9cSmV6uzVHvL7ef3a/PJssBJPLzCQGk7CmqYkx9emCD31frXneGJIUsKwpiCsD4Ip6D
         ybZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294086; x=1796898886;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
        b=U1+Y/Z0MomvDfQfG/PiapxWz7eJDRu4uS20EB9Qwxz2RU3SEKeXKY03oCGnZ1dmBdm
         5fW/tVz/PHiofIHz1T1hg8KvEkK0tLSdGv8Jxd+r+rjrdY3wuJnak9dgfIseH5kWmA1r
         OWFsrJS0bpzyuL/57QV0ZdUSgHc+A1ivd4B2g+n1hoMUdWfjRfD5Kuryox17LDRKirY3
         vI+d428vZrbgA/Z8kc7iuiTK1i6vFxC9Pl0F93lHWyMlbP22RCL5RtAefnTkwU72keon
         rn+f57Kp9ihW19BKB9p77X4fglIWS4L7ZaDk6EJ0n9Pc4bgPbvQgPzZ1eqExlbV5F1Am
         ZHaQ==
X-Gm-Message-State: APuU4Z93sD+h4gTNI5b9oZ8YECxZJoayTzEdO5WHY2PLcaUKacrTGpn4
	No+vSy4A16vzYDE7HkkTrfvCgvTkoExf9EriKgcUFoQIeRE2UhCMLkAn58zflxgTqVlEttD9dEN
	84Uls9rcc640fjj1MLIZhhbpF1lkpKovNybwEXwKwOPj4ApnEjCb2/5MXOGZq8iZZpA==
X-Gm-Gg: AZFdTZehqFRufcUX/4bYupsSW+WZiMvB9GiC9H4ltVsX5GaM3ypqE90FhmzkfCQWtZg
	UD/Ugq1lQmbaL2zbXFNIz0mtirKAI/cDctEWq03CGcmJCatjJarKpquPvtbMWtMyydecxwuujb5
	s2IwpCgNx6j2TVtt6g2Q5bFhczTCB7tDgu87K8V7Cz50hPHlR0rrHSpRoA9EPntinDkMqStLCUH
	I3mD/4qBxkv2ei6JLw1uPSfZD495tsg2NQYSVPfnM7jwk0AT3R2qn+zp0xUtv753+nQIqzqBmTw
	BoWfnOY+rUv/yLA65JFDKVz4vGtUQXrs335nNH72JjcORWQsGusGP0S10wRyExDdBREwFh9yzIH
	FgquZj5CN+VI+XzPeDVwApZtFqRePb0iWwXMaYfU7ypo/qZdKAX6F7tR2/xs/kb25JDlisxleFO
	hvnwjn/hi/9DCLwosoucVA/lcR8bAQvJ06igqbwfbg
X-Received: by 2002:a05:622a:178f:b0:531:172f:79e7 with SMTP id d75a77b69052e-55d76a6595bmr795916121cf.39.1796294086052;
        Thu, 03 Dec 2026 02:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:178f:b0:531:172f:79e7 with SMTP id d75a77b69052e-55d76a6595bmr795916021cf.39.1796294085554;
        Thu, 03 Dec 2026 02:34:45 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm359578881cf.21.2026.12.03.02.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:34:45 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH RFC 0/3] media: qcom: camss: vfe: Share the gen3 code with
 VFE 680 and 1080
Date: Thu, 03 Dec 2026 18:34:33 +0800
Message-Id: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALlFEWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3eTE3OJi3bK0VN1Ek9Q0CxML42RDQ3MloPqCotS0zAqwWdFKQW7
 OSrG1tQBJBQQZYAAAAA==
X-Change-ID: 20261203-camss-vfe-a4ef8483c117
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294081; l=1633;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9zsZ1YovqgshPuwF9QFRD6psYNYIrY3/8TAFUMoJBfc=;
 b=YOQZW3fojZo47E0V+120AN65ocRJL7gE2wTrw3wH8ugwBp8RVu90w1B794yrstfF5Ko9YGvee
 6+65d2AWJU+DhU9P/YBe4qswBQpKN71Y8WeQ71cPc5sjwgH+VBHPYdF
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: QcfkdeL8DYg3u2JXqOHVSg5DL0c6eNp9
X-Proofpoint-ORIG-GUID: QcfkdeL8DYg3u2JXqOHVSg5DL0c6eNp9
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b1145c6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cjixwdqhPDNTvw9sUy0A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX0HMF738Qu1yA
 R6Pb+MQ4UKKfsV0kI5K/j6DfFKqjuxzaJ+dCVbgxnMLYvs5mYb8y5ond1/GW9nKkiM0PRjB9i7C
 fmskMZZqGBkNcSVgwQBBqBe/W0Z7eQ3NdxKocPhwgAQeXNi+j+wm6UqvnskhtAZvjFrIvs8WfL7
 uIEP1GM9MIqFZi6rDg6aoADq2P/qp2JpmzHyTwof+csesmswEJIaYDNCToJgncEOKi2ZwjBjf42
 R5o4NoSobZYsph4clkJTNd+9rRX4wWIx1aYGsC3anBKmAnyEjxI9u1V5uMt7DDxPUHCQydUKYct
 QJlC9m9akT5fcKrSK6ZDQ8pMNAMxJPkw50B6OoxM6nxV+4pqcYowSxsBYlHLJ2djw5B1/LRnYJL
 QIiJNzlRt++r3U1WF9Kzck9ykIqp3HqjscDfBCt8r3/mSXo6ltSu4pLrmztlMRn1Fe3nxW76Z3N
 tdWmUxz5SPGBxGMUzyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXzFQUxj7EOhcc
 ep2uk6Bhh1QvDB4d6tPJouN4JnvG8e1lA3cOj4bhGn4FaX/CsTeUMbjHhbI62urr6qHQkPhD33L
 2HzLFj9SqbAfWWWDdFq0tyl41yt6v3k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

The gen3 (690 and 780), 680 and 1080 VFE drivers program the RDI write
masters in the same way and mostly differ in their register layout. The
same applies to VFE 970 and 980 from the SM8750 and Eliza series [1].

This series describes the layout with a struct vfe_gen3_cfg referenced
from the VFE resources, and moves VFE 680 and 1080 to the gen3 code,
dropping camss-vfe-680.c and camss-vfe-1080.c. VFE 970 and 980 can then
be added as gen3 layouts as well.

VFE 1080 keeps its split address and register update through
vfe_ops_split_aup. VFE 680 switches from line based to frame based write
masters, like the other gen3 VFEs.

[1] https://lore.kernel.org/all/20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com/

---
Wenmeng Liu (3):
      media: qcom: camss: vfe: gen3: Describe the register layout with a struct
      media: qcom: camss: vfe: Move VFE 680 to the gen3 code
      media: qcom: camss: vfe: Move VFE 1080 to the gen3 code

 drivers/media/platform/qcom/camss/Makefile         |   2 -
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 213 ------------------
 drivers/media/platform/qcom/camss/camss-vfe-680.c  | 244 ---------------------
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 170 ++++++++++----
 drivers/media/platform/qcom/camss/camss-vfe.h      |  11 +-
 drivers/media/platform/qcom/camss/camss.c          |  53 ++++-
 6 files changed, 178 insertions(+), 515 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-camss-vfe-a4ef8483c117

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

