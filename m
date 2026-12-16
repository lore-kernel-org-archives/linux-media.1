Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456978;
	b=pw/U4+Lx7u2xN03noIQx61pdAIc/FjfMsuBCdPQYrdZH6mOT3WhI9qjaz2OUxf4oxECb
	 5Kj8Ik1uHpaE5Bzxdwbw9lq8OHviXaKb+P8WKL3HymAm799RdV35Tmdx5L9HiLKR3vTvp
	 fGTvjkz5rx4arX7ChhieeB2HuMPtldlAKNUi0ExnmDYXTOyyv+e6QNDdNowq/4zklhpVC
	 +92HveMMKPT8JRs83nryMzTPQEElfB0oeSsVOPTBaZmcYCUzZZ5cyb6619LIAEKwwAknp
	 MX7asgwOGS3+IQmIbzdGt4PZH668EGm9l5IHOJVucXV7ojv7jglGhTJKaBiQA2UlW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vPPDsYLrfaYUZbHzLKoBMoTGcKsbWvMnsAUlCZx7R3E=;
	b=GfhCxEpElpEK2HDKzyzu89zHvuT6rNJPqmrhbJy9rGgrUK4SEvpTJ6MU0hAtmpjwyILJ
	 yRnalHEjwaxPRDaEJj50ia1M1FA8uZw03Aaku1INW3HinixsA0mi7bUNKE2cvT0IZMXNv
	 veOKPIQ2ZLSFbM4QZn81nbn9au4PZ+/+MvHFGR9Ww964sRx8KMIYOJeRV+gXd6L40vk+4
	 EtjnO4WWmmYqBuJza+GTS7iyPq2++xE5YXmYBk/YAfcT0yQZQgIX+1K5Z5XmzXr/b9Dos
	 UZmGK71aGzOu6lBV59/PvI+bCZt3HtqZtucbBc5+nV1nuj/ZGMPk5ryJNrBq8ftlrdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NpHtDCI3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9hu9Fvo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEA5606A688
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEA5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NpHtDCI3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9hu9Fvo
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK72Qc2597992
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=vPPDsYLrfaYUZbHzLKoBMoTGcKsbWvMnsAU
	lCZx7R3E=; b=NpHtDCI3775LQnCKhX4Y9m1UCUTkF9FnwYkEUWr2+kZdMmq/sl6
	SouK4fY7aT7imAUDn0YTajd6DbWjgARDhOndQjtoAK/t5jlMFR9TT+lqJhMYiG4T
	sbWBsK7bFj/e5p32s4vG0Ma5HR1NMV+7WtxvW8FCdicqqLi+gcl4JHqVYF09/gR3
	gPKbbMywlNzD7BJnDueJqfR5GLPzKHpUTIzHUiEoK3/P9YIxsruzc/ZuV/OS5Ost
	YUkd5TyIAW3a2lxiAO7L+oI41ULfZdwz1vP5WYd/ggYJYvJkJGk2kziu9WHlS7N1
	Q2f4TpxDj4Koa9wQCn+iQu1/Yuo/XFKt8Sw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72ksn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602169ed7bso2656141cf.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456974; x=1798061774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vPPDsYLrfaYUZbHzLKoBMoTGcKsbWvMnsAUlCZx7R3E=;
        b=I9hu9FvoJdp3osuuQLCQ1ZB1SQElumDc3u3HderIDXVOHSXUkCTYpAg0Ubjue4y3vm
         FqYhp1oBC+aDdgDq9CCta6+vQSlBl7bMN8k3OMkSDOQruo42hFtq3OOZfhHwqMHp9/86
         jjlmaV4c9zyhaLD7t5vQpPGCiro4Vuhuv5PrdvFtcg0O3MAifIywUYqb/JPc9NoMEmeF
         WK3mvRrjXw18gDCaFgI0712BUX3+KDczPbHmQ6bHWZu3UWc+Ef96luTfTQoYD1tj39Ll
         HdKnhBo2kXzFUpWzOlHQPkgUjiyknWgQZvRGkarnR0cgELzfNaHkVDrwCJdal5BfQ8TR
         G7WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456974; x=1798061774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vPPDsYLrfaYUZbHzLKoBMoTGcKsbWvMnsAUlCZx7R3E=;
        b=KFyI5cffy3jLAmZmSz8q3JJPi8IO0npeSQ1aa2I2is77zUhGIohbIG4qrWkbTsjOkD
         iEz0vbGWVjL3eb3T+YltSyI5JGRwZ7S+rx04Ey0WcxypolT1bGORb4YzHW3NEmf+u5nH
         8VzCLHoAghMfiHLqSq14/j+s+d7qr9cFha0blxuZuIiwbGng3L8ZN+94NS+JKr6/JIKu
         kcS0qCcxq5QXd6p/kcQtAiQW99LPJd0jpghDTHmstbi5xIiy67wE6KNvprSYBEbdWdh8
         g0tZ2NJyF82oNum8w9RnUHUE+PWvu3mc3RPf94zjXM2978W9lN1ioGpcsIk/dOE8I9oy
         6h8Q==
X-Forwarded-Encrypted: i=1; AL+hErEN/RQuBUUj5QCNB22c73VYQ+pt2XFIBSw0doaabKXRUWJoNDDw1aFSfrXVQh0bOI0M4uvnjrPNvINfZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4PRUWqrFooxkzGH5YUGlVM+Lqfaf2yeqsHSQP5Z7UPuuJMCFK
	vZ/cKlmybeFnY2X7Ly/8xp/3CNhHCm2aPL4CTBQLcC24JDt8DVxJEbv7cl3s1JXphoSeU1AXQjl
	vWVf1Kro4jDarbeJzGATPvg5hfmQlxRWy4AbXuAVykDoWAvrsBW45V/D5ehoaJjygBQ==
X-Gm-Gg: AZFdTZdtincuvMrnR217P12RhHwR7zPBVAkIndRcfpobli+L6bUPOVjluysQvi+n3Ku
	yNrpZz2tbP8Hz5Z2w8kONGuDlSNTEdnD0Vp1KDkurCZeuQnVDh4FYgI8QD5uJ9TBq5L8WZrHkQb
	gFTlqyaQfbXOVlRvVx+eTqWYK2Num/Qt8g+GtCI+o8TuoiGhOoKlq1ox/YqWuYu6jRpDPRz25I5
	DJ4vAuhEYe1LZCW53TOHqejRFQYMPiPUTpO4PX4wL/1Xe5rKlgRDVkuj8gVZoefNQ31OUmYjDgn
	+sKOnictwTTXmhrLEG1BfOlpcnjJyY5bzxaO4aalJ2lt3IED8obC37f6y5146sArGYmdILjcZ7R
	6q5QbasU9vr1sfOmuosulyuZ8QuUNqmNd4UG7pbXsP39QUzUj5aucckn/7eVHlzagN/pbwKQ/Sk
	WsZQ2dkWgGXjqrSyOqwqjF36U8doJG9lz0xi/R/oLRWZEMMtoYUaOXdAJu6bMniK8jDEJV24I37
	jfp/8bsnBIBv50Ifl9snrYcuw==
X-Received: by 2002:ac8:5a04:0:b0:55d:137a:244 with SMTP id d75a77b69052e-5603dd8d022mr70763281cf.12.1797456974136;
        Wed, 16 Dec 2026 13:36:14 -0800 (PST)
X-Received: by 2002:ac8:5a04:0:b0:55d:137a:244 with SMTP id d75a77b69052e-5603dd8d022mr70762841cf.12.1797456973592;
        Wed, 16 Dec 2026 13:36:13 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:12 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 0/5] media: ov5693/ov8856: Define system suspend and resume pm-ops
Date: Wed, 16 Dec 2026 22:36:06 +0100
Message-ID: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX3SCb8FvtBiiR
 byOLCDnnkWydk2eM65l8j4xu2NX0LMzH62SZIsZ/M9VQjx2nVgTsDLClF8HPri7sb2R/lzmSC7R
 g5LVHFhe+BW582kFCwa4SjZrWS4n5SQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXxH8X9z3ekpHD
 eWRAV95fuk+5vYvmhoWaC1+4bDf2ExgyhCyhTZSaTQa9MtKaaL+i9YGrvWVPjMcSZ38k2F1Pa+k
 FQLB1xY88k8uqAf5da5hSsJemqKWbDbH5ox6+Jj0vPc7k7ewD+n5kxWq4+AfYq8TAogsFHvuuhi
 ybO80mhBVOfscw1XqjnoeMkPCbUhncrtQCJfxj9Z5Iy1SG+bhqDiZFhj4Ocr20G/Mh6RmyTtl8v
 Fs7AY7WRFhldq4JmH5CRtroCQamLsa7b1+MstV59Q0Tr+azQ/jyjP5rQf02AhvrEeukXLvb2YIV
 ONiM4qaGZXbyW+ZLd1pDzD/IlvgaueBPohhlXwrsonAY2uoQsbph4Z9x7NEvo4rZ5ErpOQZChM9
 /o55wMLT+XIPD0JBWTobiNcqn3nX954p+KT/C36u4puPHkHZqA7PFhLzA2l/LeDUl7Bqygwk3GE
 DHTG3HpoViyAHHEacew==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b23044f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=opkI-JdcAAAA:8
 a=LJYb1Ue24DcBFBE8NYEA:9 a=uxP6HrT_eTzRwkO_Te1X:22 a=Ww8VKtPN2Pdc02dhIGwG:22
X-Proofpoint-ORIG-GUID: qOY9Bm65Gso8kyk8IwxAfWKURdPtdFsh
X-Proofpoint-GUID: qOY9Bm65Gso8kyk8IwxAfWKURdPtdFsh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Hi all,

This series addresses the issue first reported here:
https://lore.kernel.org/all/20261104-ov8856-pm-fixes-v1-3-1958b730ce66@tutamail.com/

Basically due to there being a single ACPI fwnode for both the sensor and
the VCM we end up in a special scenario where only the sensor has the ACPI
pm-domain as pm-domain since only a single device can have a specific ACPI
fwnode as pm-domain handler. This leaves the VCM without a power-domain and
this special mix causes the sensor to be runtime-resumed on system-suspend
before the sensor's system-suspend callback is called (more details in
the individual patches).

Normally this would just lead to an (unnecessary) quick suspend/resume but
unfortunately quite a few sensor drivers do not define any system-suspend
handlers. This is based on the wrong assumption that sensors will always be
runtime-suspended whens system-suspend happens but that is something which
simply cannot be 100% guaranteed, so not defining any system-suspend
handlers is a bug and something which needs to be fixed in all the drivers.

This series just addresses the immediate issue at hand by adding
system-suspend handlers for the ov5693 and ov8856 sensors which are
impacted by the x86/ACPI VCM problem.

This also included a small ov5693 autosuspend issue noticed while working
on this.

The last 2 patches modify the dw9714 driver to avoid the unnecessary quick
resume + suspend cycle during system suspend on x86/ACPI systems.

Regards,

Hans


Hans de Goede (5):
  media: ov5693: Define system suspend and resume pm-ops
  media: ov5693: Use pm_runtime_put_autosuspend() on stream stop
  media: ov8856: Define system suspend and resume pm-ops
  media: dw9714: Modernize pm-ops handling
  media: dw9714: Define prepare pm-op

 drivers/media/i2c/dw9714.c | 22 +++++++++++-----------
 drivers/media/i2c/ov5693.c | 13 ++++++-------
 drivers/media/i2c/ov8856.c |  7 +++----
 3 files changed, 20 insertions(+), 22 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

