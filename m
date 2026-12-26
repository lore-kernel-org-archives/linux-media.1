Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285306;
	b=dkgTzjC9AZzAeWKHEnTdb6iPuKRZLiibSuSks5d3HHi/mtYNjOroY4Wjym6jg8QBzpZg
	 ICulZJomaeN6bowJ73eDGrVKJlKVw2Cp603yjK8nrV9gAbDASVwW9TiyHrez778OYZVR8
	 7JzdGkWLV7uhJeeJFR9v7w/4IJQrznvRgV1A8lNqH+U7fCmGNbn0QIcAZME7HUovvU/PA
	 KHoNX6AtlRZk4MdRy9C2c+xUX8ATrByJmjCTBNf9B4grWh2PwneHlk1S4rjrbAKJ7klcz
	 VPH+OqJK/4LRSER5b6U/tnnHOQjPv4cHnrN5hPDm+0LQ0n7cJtuMxTfzupdtIGxjjvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4YOJ5iiaw8JW28QPaOW7p/5EF4JDQ5LVylIHCl0a1XM=;
	b=OmBsQjPrfarxmvtbPfcy10Px/fqLOb5/l9riNJodkA2I2UdOrMk+CHM1C7DQSvLIi22R
	 8kURLrtypZam+hUOstBM9wx5tot5ceo3ki5LB8CJDupkS5CM5H/LYCIhYZejJDvtxSNWZ
	 sX4gCAL+nD/QasYv3RAa83GffHBaRY/eJM1azTDKvPtzaDdSnH1hnGVTz/mzYXNzm918m
	 KyMcUiKC8h8SL+YHgxah+ZtJziKMY0Wk4pdc/AKX7JSfTQezQQNkO0xt9fpe/WbjvIK6F
	 gJcKiUy2OGbprThj5xPFJblpJnaUOfsJNZqXNmUGvwipsGoVSOh1E1VOl2y/LDC5ruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILPMdd8s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=csKv2uRa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F83606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILPMdd8s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=csKv2uRa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7ann81732914
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4YOJ5iiaw8JW28QPaOW7p/5EF4JDQ5LVylI
	HCl0a1XM=; b=ILPMdd8s7k5+hXei3WQ2mKKI74LEzVx7AKt4tCK//WYgLSA998S
	brS7ZwpSSEgJZUUTHAv92koXNHfmReTwFKscfiBKSEHy2JPH6tgNKwlyyfdLbRuk
	fUT0RjWk0j9t5zzCRfMab8uLKHOZHh+nNETomQufE/bRJomMf8KTBQmizY52j1Iz
	+8/WXZrXS7xxxXOjY7PMR20zf5vXsxulY2ISC65j+Mhj3G50N3uGc/Q7fPcSXV6T
	URLONLNHnz6zkKr+voJLJiZ3mqHDe8HRnbRRSe2SASyUU8dWIggBCKAW6rgkgXDl
	oVKl42vn/MHhkxm8vtVCM0tB7yi4m7haVfg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k68psk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9541f7a9888so558032385a.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 03:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798285304; x=1798890104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4YOJ5iiaw8JW28QPaOW7p/5EF4JDQ5LVylIHCl0a1XM=;
        b=csKv2uRaERaLRgjfoq9PjTVmpMkC8YB6WHO6Bu9yW70eInb+WCKkpkWfiZ2afvefqd
         Se4PKh3xpsmI548Vvm3KdEIL/SY9sNF/DY5vAm5yRZLliJdnLKOm2vTv51dgnpSILMwm
         vXofAg+wEi4lpOUbVA6kayGt4zzVL2MJNgJ4rqCFrfzartLy8GsZQdgyNjJxAnyypOdm
         bo2xTFKMSSErGDnB/+4bsUHATo5Q7OF/OSUSjDgh/MPtNOCuz0sGuy8aH4QzOtHNpI0l
         givYCio5SAXroVz/uws67yH0um4zAmR/2Ax03UfrdnYjcLb6cyka7VClpErqLPlaaiAl
         TKAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285304; x=1798890104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YOJ5iiaw8JW28QPaOW7p/5EF4JDQ5LVylIHCl0a1XM=;
        b=WmqnWJHe5bX3/TEJIvueSyAew/zed1bO8GoyehVm3wdhNjw5DiygSSm2pJH7Dmyco2
         SeJUfvmXbESjOHf80RolTxTI0HI85tTt+VmVgvlmQHYE8uoXb3k8XU+yi4NIFpaCosv8
         +wSoxKIfGyenL44wcCrekrsVt65fEilyhuZ+Cn6PiPcOKbbTyqGQJiiXvRU8Okg2bu3N
         suRTRsZnYk1AZmHcflm0NnakAqubgL1pirPflmFjwn6CQCaklIzg0tnaZN/ZSHNgTrRk
         YUWa3z1FKreXyVWclcr5BQZzJ1TxsOWL5VTXZDZXK2UxOKahlnjN+It2TTh7lOPmy8gt
         wqdQ==
X-Forwarded-Encrypted: i=1; AL+hErEcRbqOjsIP9HjnlgUvALjvvZPNwNJFKbDiC1kjIWezeoXuL/heXXWZDp0vweeqFVe/ISNi+1MhzP/CaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEib+Zg6863VRbQ4qsb1KFXCkjOcgpW9Jg56lmOdYLgigQaamms
	3Gf9s35JqWT5oFccLeUgTClYCpQcm1fn9nnr/MBGXEHtBiWGqAFC+e7W3Aq0z6SftU4LRgn8vf4
	eBy3hL/1t7RhSJgJOEWPYL0YLl7Oa4bxCzD+ROB8u9vFLS5uunrJJrlCVRfv5wnH6VDNK9WYDs3
	Io
X-Gm-Gg: AZFdTZcfi+CXDFVIZqGs3lITMS64UwoiY3w8isIkeEa/dP+UPntUVf8s1IZstp+o9VQ
	EqLk+sHD52qM8CkI13F7m+2j97RcXKdLnjASbw0+rUEDF8BlxsjCZ0HtH8AH4oSOIfzPWfVNN4N
	KFkkqEAskLEurFi2inRyMukg3L/8NFhqR6Ico8+g0Mu8SxdSF2CwNRjP+Jo1UGEldDjsBv+4wAJ
	KKYl52zxUMo5PfrmMSiVUEOiOX5I0LgcU8za1DDskFLUp5dKsDmdGwG6j6PWePPAU2+zdMlqP74
	gVazgIvDGmlAdtWk0rhP53SPZjNlGALoJQmegS6/+DYRPgSpxnhQ68ueJxYfHD6yoUQYXEYE2p7
	+F0UN+M7tR7GBlhebsmTwD/G1Ao0wPO40a4XqX9TH+tXgC1doXHau7O2aJyZKSBnOEVxGaOi6D+
	qFW/zPnolj+Yrgh7YzGdpVj+nYNJU7Z1EDbdL+46WN97vB90xXj5pxnohDWsaSTyC1oUKzELz0Z
	J3SWZojR8Pax7svA8eGT35tEQ==
X-Received: by 2002:a05:620a:4448:b0:94c:b39d:f711 with SMTP id af79cd13be357-9562d278ebcmr2616572385a.27.1798285303884;
        Sat, 26 Dec 2026 03:41:43 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:94c:b39d:f711 with SMTP id af79cd13be357-9562d278ebcmr2616570585a.27.1798285303325;
        Sat, 26 Dec 2026 03:41:43 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm602717366b.21.2026.12.26.03.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:41:42 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
Date: Sat, 26 Dec 2026 12:41:35 +0100
Message-ID: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: FgXE1OglJcFImuQJuYHzwoZ4peB02b8t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX01ddkfKSsd+3
 uQ/KnNqAkBtI1v+NBrV/q2xmM+nWchEzbsMBkJsr6fCY9RpWTA0tZABkNxzhSic2M9FPzNQRHdX
 vg49d0Y1/Fgpa02e8fus73srQZRuBFA=
X-Proofpoint-GUID: FgXE1OglJcFImuQJuYHzwoZ4peB02b8t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfXzyTn0x/x0SOq
 wGtzft3tGJ4tCZnACnEaz+CK6Sy2YrjmRmXDZTm0YvN506r8IsV7y5fpaUKjHYuMUGjDWnc4v+p
 gxxKq3V95LQQ+H//4U+ZxRTl3B/XoZSHlwG7agGT/D5w1Iv6nLCZvCfaGKnXM4ttlkrC1YPB6S4
 BqPtFWqhRNUsMKuMvlz8Wo1/K/gbX+u0mA1V/oFOVwhKmkYHeJ8YhbpLxHUpUPFJE0lNXcrlnDM
 T1izUqdk1hZajKCxtBLBBV7ND0JFQtXGbYAcnq59R/qGeRlufGo1hUPCR6m0SOTFU0xiUD8mxNR
 fAj+9jgh9IeNLaQljLTfI9zTfHK84SCiD2SyUQgm1NVykWPoOQGkuRvv0Wqcz+tw+e0xHcQhX7u
 xQzuDI6kDd9PV7UurpVAuqiqP8IzTvXkpHef7Ng3u2Cl/eHDOxDNa3LUUGcuZn/DOgIpHe0kl9w
 h9u8fotyUwTu8UwkGzw==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b2fa7f8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=HtHLQvWAg6z_pxJBE-kA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612260046

Hi All,

Ideally sensor drivers should support arbitrary output resolutions through
optional binning + setting a crop window. But in pratice most vendor
written sensor drivers use an approach with a fixed mode list.

Recently we are seeing the community upstream support for more and more
camera models on phones / tablets / laptops based on out of tree mode-list
based sensor drivers. This is a good thing, but there is a lot of boiler-
plate being copy pasted in all these new drivers and often this is gotten
wrong or deprecated functionality is used.

This series introduces a set of v4l2 mode-list sensor helpers which contain
all the common/duplicated code between sensors allowing the driver to only
contain the really hw-specific bits like mode register lists and setting
controls.

Advantages of this are:
* Avoid duplication of the same hard-to-get-right boilerplate over and over
* Making it much easier to review new drivers, since most of the problems
  are often in the boilerplate code or using deprecated ways to do things
  which will now all be gone
* When the new "Common Raw Sensor Model" lands, support for this can be
  added to the new v4l2-ml-sensor helpers, making all sensor drivers
  converted to the helpers support the new model in one go
* Instead of extending drivers to support the new "Common Raw Sensor
  Model", they can be converted to the new helpers reducing the amount of
  code and often fixing a bunch of subtle bugs at the same time.
* Sensor drivers based on/moved to this always use the newest v4l2-core
  functionality, like:
  * Use sd_state + active-sd-state locking instead of DIY locking
  * Use [en|dis]able_streams ops instead of the deprecated s_stream op
  * Proper runtime-pm, with 1 second autosuspend to avoid needless
    power-cycles on quick stream stop + start

This v1 series only converts the ov2740, which might not be the best choice
because that is also one of the sensors getting metadata support in the
"Generic line based metadata support, internal pads" series (1).

For v2 I plan to also convert the ov02c10, ov08x40 and gc0310 drivers.

Eventually I want to also support sensors which support arbitrary output
sizes though set_selection with the crop-tgt.

But one thing at a time for now I would really like to see the current
helpers (patches 1-3) landed + a couple of conversions as examples (1),
so that we can start telling people who submit new drivers to use these
helpers instead of adding even more duplication of all the boilerplate.

So I hope we can get this reviewed and merged into next during the 7.5
cycle.

Note this series is based on "Merge tag 'media/v7.5-1' of 
git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media" rather
than on media-committers/next .

Regards,

Hans


1) I don't want to get in the way of the metadata series making progress,
so I'm fine with only converting the ov2740 driver over to the helpers
after that lands. OTOH it might also be interesting to directly add
metadata support to the helpers as part of that series (behind a flag) to
make it easier to add support for metadata to more sensors. Either way
works for me.

Converting the imx219 driver should also be doable and that is one of
the drivers the design tries to take into account, but that is the other
driver supported in the metadata series...


Hans de Goede (5):
  v4l2: Add v4l2 mode-list sensor helper
  media: v4l2-ml-sensor: Add flip support
  media: v4l2-ml-sensor: Add get_selection support
  media: ov2740: Convert to CCI register access helpers
  media: ov2740: Convert to use v4l2-ml-sensor helpers

 MAINTAINERS                              |    6 +
 drivers/media/i2c/Kconfig                |    2 +-
 drivers/media/i2c/ov2740.c               | 1035 ++++------------------
 drivers/media/v4l2-core/Kconfig          |    5 +
 drivers/media/v4l2-core/Makefile         |    1 +
 drivers/media/v4l2-core/v4l2-ml-sensor.c |  990 +++++++++++++++++++++
 include/media/v4l2-ml-sensor.h           |  215 +++++
 7 files changed, 1406 insertions(+), 848 deletions(-)
 create mode 100644 drivers/media/v4l2-core/v4l2-ml-sensor.c
 create mode 100644 include/media/v4l2-ml-sensor.h


base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
-- 
2.56.1

