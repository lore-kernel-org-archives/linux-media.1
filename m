Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504801;
	b=WF5zhaBot2EZQJSquuQJsM1V8GGLx22uS3PimcJrqRoTvMqFbEwVBJuDphjsxChCsgGu
	 XHeU+rZ1uvubzFJmKvJI/2XaS9oZe54wzMSLTwxvZzg3c/A293fcqRdSkLotVfZ8J8Ycd
	 4DkYNij1lYXwbE+M4QESpaTgcjw7v604PF08o+2BsOmHBHBB4npTEMGo+TE8aw0rdmhln
	 +J6+tC3tWSL/Bv47gHxUwBIJE5S0/Yy4+ZwdNVUm1SjPJze4iGVsIHjap5WCGvDzXmciH
	 Q3JGLsritIbH5ld0XPQDYDQv9uGbg1+NFPHvLumM70sC4cxJAZP5d89pcB/qVoN+xSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=;
	b=ykNAfCDabeQWcl6H1vCDq7GvvaXX+0N1ttB81w1nxEvGzYVs4jGbs5Io0AuOuKCq4DuS
	 A8qWW6Yv7CR/SIH8XkMM83LwIzLcYN23lGI039bBPbwo2g/wvc902lH02rIbjzgv0p/7V
	 jenEZ6Tcb3ZQ8EyWvIOIYkdu1qe48elQf7aYIQ7MXQHy64Egrpr7xN0MPi0EkdoFdmUE9
	 wAx+6fNP0DqplaMPYwXAhwn40Sm55/HVD9G9/n5hPZhNg5hCUO+b75iaNlR5Zr2k/DSB2
	 dwyx7wH93FgXgAE2EtKRiNONzHvvmv17fj2qho84U02wBJf/+E4KZO9OMEL7tSzz1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khHFIUMq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBBtD2nV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395B4606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khHFIUMq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBBtD2nV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHApCts2832937
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=; b=khHFIUMq25t6zo2G
	CTIz35/G6IlAV+JOdSXFzqFrZQoEUbULh91exnSfvfn9LOf7OSIPyBfaH1rtDihQ
	G1LOksMAOfZWgxaxgt0igmnbshItbDLMODlwNWB6UuolK8fgk5Sy9ACxZDnIVo0g
	T2u8CSr7ZgXgLT7gJnN7FKDNbCQTjX9xgssfmI3PcgnW87aPa28Qbwrx5YZ5+Xx9
	caIitJQ8BnR2o6I7KJY42Db+7chczz7HBscN2OpXkAmqlHsubvKTScbY/9Ibob+B
	XzvIo5rrG3jJMJi9FmZ/U1TqP6ZuuaUApu+piwhTjcTE42RnHQNQhMN3p6GNYGRT
	/RPW6Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkwck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so122980085a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504800; x=1798109600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=;
        b=QBBtD2nV8AW3osfVEA9RWqT1Nr6yObxva6XeT+hvVxqeZRq57L+BjX21nd0V3K4tiK
         dgmYYP6a2GD3KzgcDCtvATUu/DXQb+kvO+u6DmQAg2H+Yd7HN9LcjM6BABirfJnvqk5Q
         2A4F70WmRGyNaK8FpYhOk5Yu/XlR1loNcQlMD11kiJszo4xRbSg6pxAwTOUCUR/VcN7O
         aDt3K4rlbgCl7zw5KpV2ikxjrpEujVDRPeBvXkwUHgFiYRzeA4MTzz2ZgF/dJGV0gWob
         j3ADmkt7caERrCjPbiek1Tw9JKdlUmmOGHZ8vQ8Y2gCjIhNvUhpJNvARKHFfXh8hrHEt
         dhfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504800; x=1798109600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89QvTr/Avnz19v7jnwS0G/YOYwUNFJx/vINTcPhvJp0=;
        b=k0KbseYzaDqpU3zheai7t2acxpPa725u+SE/kb6jyH0aGj4N6Pcf0oNeOrSrG319ij
         tmYOtZxh6q+Kx3F3WVnuT4eLzhxVOdOipL817z3NNmDH1u/TwD3oXtw2Erxh3Zbo1MHT
         2DSa+yp2kQyWhrPadA0SjL/TK1DM8+5n8PJ1p2sKRpzqDbn1BRVJ/dSftkQUQh8DkTkt
         fU0SGlWsKDwxEWEDage8R28FLuAqbD5aoPN4g3IhZvu/vDOu7e8FH0GiL40r5krFIrsz
         rZ7W7vNEmJMcbzrsDr1c/HrPM+/t+JLldiV0nBYMsemHfD57Cs7Ut9KXNSSwWK6ODWQG
         22cw==
X-Gm-Message-State: AB4q+uF/uQs8fyVghEhLI5NAN/oXNkES55RyFL0aDJUdQVPfVdWE0Tuk
	USGZlkFVUToNf1HyZLTQba9/wHshTvCr9CSt7j3PIs8eZp8V5UpWlBXjY/uCWU9USkvqDYfk4x1
	4KkFPzRMBzQ82F8rq9HW5KLkxhWS0XKQQy9qwdTPl6jsDz/Apb0Nl+zQEVJiZUofV7g==
X-Gm-Gg: AZFdTZfodznTBuBjE6TMnK1ACkdLYSaWKoebD7MG/yGNxiX5sX3E7q/kjYEb003kCU2
	/LqXqvQEZSCQ9tmRbeCVyjo1bIbHxLVjTNldOtANS1MmU0caWrFQxTD5wlAcZk1jnnkSUWAY2WZ
	DDQA0D3PC2DIiBPj6w/xCsCzNMBqtgyZUslVIgcZb+Y+ffFbVriIBaLw4Oj7aHKuAQLJpF4f/Vj
	ksz8IHONSmWCkdFvVZpNAsJteqH8v4aXzwz6jNWwaZ72O5Sd8f6Q44PSo8hr0jHz6XSNH7nvUYZ
	8bkCwUqHxk0V7/7cqhZG1XffkuP7/q6ZAJpGYztgCCxzh1BOeJHGgIVnEj7D5ncPbGmWTcjQE1x
	OpjE4M+3Mm81KGVr3olzflbspQDevIF/qlGGg2AkzCm5l6n+RGJiwXFbjv1mBGznm4HeNGiu/nl
	MRMnRuQUohiKJ//ow390CvP5Cmpf3rqUiQ6bt/9r6QJ0beL62peQqdQ+/QuhNGFbB4GaFEl9d7c
	7n3xNs5ZKnK+g==
X-Received: by 2002:a05:620a:294c:b0:949:6b0d:7309 with SMTP id af79cd13be357-94f13175cecmr216241885a.75.1797504799516;
        Thu, 17 Dec 2026 02:53:19 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6b0d:7309 with SMTP id af79cd13be357-94f13175cecmr216238785a.75.1797504799009;
        Thu, 17 Dec 2026 02:53:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11236636f8f.43.2026.12.17.02.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:18 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:16 +0100
Subject: [PATCH RFC 1/2] media: uapi: Add an entity function for test
 pattern generators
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
Message-Id: <20261217-tpg-compliance-v1-1-847ea066ea04@oss.qualcomm.com>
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
X-Proofpoint-GUID: NXJRy2Z4PIlYzEpHdKg8LWCOSfrguLLk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX9rg6ORBuMIEc
 hV6mAGgylcIwUfIyDsCVq2pfbjkzzwbOif9gMI6Dn4Ez9aLbJ8b8d5GnB/etoIAA7TkuXm4O/w9
 VjbjdhPj+nWFdZXxy72ymFQ1ywPIU1w=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23bf20 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ggZ2yTkKMRUvtQh4necA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/pCdUKzPfIJ+
 O8N8BlpyBfa0rg+pV2mGH7k7JAN0D9lvWfvrgd6ahd9sjpbU0rMtjghU62cew2MdaN/Lnv5OhXo
 YGXKm5V1GvHdIDcN46eLj+BChF8lxx3j/Ca21JtdO1BE+1HKClWEWH7BKjjFMvI6+ke8gcYiIJu
 Cd19rgqbaPpZychxNLYAEggy0oo770D/oQDEG76a7LMdIzf3kQll5rt7tnSQM97isoCZqPjmwUP
 M+1Kw4wY721qqASN6HSBUZcXUXYZ8nOnkv4gXWEkSy1k0BMEp4YfdLNMjn8sXiaKqGuJU6AeU1C
 LLpFl3RP5PIFCR7tEdacJAwpar+Cnej1n3WTaGWWv19SOLfNBR4V5eKIgsgaQtqxTX3Ws/YXNck
 EzmKV37Bq67R4Im2DHVqJbqWS21+5vkgSWdE5CYc1dycgCg2DaF/kJBbgV0dsgIrLkakLbNyzlN
 O7fi4qj7zLBi/DJdwPA==
X-Proofpoint-ORIG-GUID: NXJRy2Z4PIlYzEpHdKg8LWCOSfrguLLk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

Several camera subsystems integrate a test pattern generator (TPG) that
feeds synthetic frames into the capture pipeline. There is no entity
function describing such a block. Drivers either leave the function
unset, which is reported as MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN and flagged
as a bug by v4l2-compliance, or use MEDIA_ENT_F_CAM_SENSOR.

Neither is right. A TPG is not a camera sensor, it may not support or
emulate sensor controls such as exposure, gain or blanking, and
userspace may want to tell it apart from a regular sensor, for instance
to decide whether it should be exposed to the user as a camera.

Add MEDIA_ENT_F_TEST_PATTERN_GEN for entities that generate test
frames and have no sink pad.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
A follow-up patch to v4l-utils is needed for v4l2-compliance and
media-ctl to recognize this new entity function. Until then,
v4l2-compliance reports it as an unknown function.
---
 Documentation/userspace-api/media/mediactl/media-types.rst | 7 +++++++
 include/uapi/linux/media.h                                 | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/Documentation/userspace-api/media/mediactl/media-types.rst b/Documentation/userspace-api/media/mediactl/media-types.rst
index 4f6d1ecf2853..b565e307a98c 100644
--- a/Documentation/userspace-api/media/mediactl/media-types.rst
+++ b/Documentation/userspace-api/media/mediactl/media-types.rst
@@ -44,6 +44,7 @@ Types and flags used to represent the media graph elements
 .. _MEDIA-ENT-F-VID-IF-BRIDGE:
 .. _MEDIA-ENT-F-DV-DECODER:
 .. _MEDIA-ENT-F-DV-ENCODER:
+.. _MEDIA-ENT-F-TEST-PATTERN-GEN:
 
 .. cssclass:: longtable
 
@@ -233,6 +234,12 @@ Types and flags used to represent the media graph elements
 	  signals) and output this to a digital video output connector such
 	  as HDMI or DisplayPort.
 
+    *  -  ``MEDIA_ENT_F_TEST_PATTERN_GEN``
+       -  Test pattern generator. An entity that generates synthetic video
+	  frames, such as color bars or other test patterns, without
+	  capturing them from an image sensor or receiving them from another
+	  entity. Must have no sink pad and at least one source pad.
+
 ..  tabularcolumns:: |p{5.5cm}|p{12.0cm}|
 
 .. _media-entity-flag:
diff --git a/include/uapi/linux/media.h b/include/uapi/linux/media.h
index 2da6ae4da003..a66fef53e0dc 100644
--- a/include/uapi/linux/media.h
+++ b/include/uapi/linux/media.h
@@ -139,6 +139,11 @@ struct media_device_info {
 #define MEDIA_ENT_F_DV_DECODER			(MEDIA_ENT_F_BASE + 0x6001)
 #define MEDIA_ENT_F_DV_ENCODER			(MEDIA_ENT_F_BASE + 0x6002)
 
+/*
+ * Test pattern generator functions
+ */
+#define MEDIA_ENT_F_TEST_PATTERN_GEN		(MEDIA_ENT_F_BASE + 0x7001)
+
 /* Entity flags */
 #define MEDIA_ENT_FL_DEFAULT			(1U << 0)
 #define MEDIA_ENT_FL_CONNECTOR			(1U << 1)

-- 
2.53.0

