Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758493;
	b=Bd02smdmHPuNkREPJeGsLQfMvgSlDu+1Xoigm5v8wafSF8jl5hcRPVGyRAjQv9bQ97OW
	 vNraXuZwGIsXNfsS91dHYvvYtVfRm682s0A0S5PiosuK6IxjWnXCk1p7DuUZOPOu/6FNc
	 e2CIgjVQyDX3W3nXEVmTs9tjpM+4Ml0YcELp/pu5MM/1VG2nM7hOq8Qvh8SAYc9SZiaAv
	 VrZ2XuWvjqD40MzGjwbI9Jc6ibsBb6hVvGnx8iXNmgZ4TKFrYemYN5R2fS+bbgn4RHk2R
	 EtC5vlFmNaiWkHfS0u8gguHkATX0mNTRr/GCZ1ByGQBPkffn5M7+liWvw97sGNEgxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PyKvmnePC5a3U0sqi7bseG7qGZVLv9klbJICvJf197o=;
	b=bzrsyuFv3p0G8SDEp6Mj0SFolGTBlDTKFA0Pb0dXvMdlR0jgVGhvmlaNN/ahZ1l1dQ5q
	 TkX+fzQVKtPrLFGfIxp6ULbfObZ95P/g5Gnq3/jdd4M+P4m7rrnKA1RjbgRLfyV+R1eFQ
	 Sf7HMGATsXlUDh38P3rcL/bQh7A+PElDmSmamHyzusIn++1Y1oY6Ss8GuREM9E3dHaX6a
	 Zk6QUQtltiC1Lo72l6NpnjpqN5qNfLLhkAiODWhIiZ40tuodCTsPpFNCxrI3XIR3FJFJS
	 VlSyqsOwBXh35B6k9Js7V6bpDE4V9FGXShcka7jMB+hYSEj7lZOvo+d/MPNCTGZGBGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClgDW4gN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QItAHw77;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C0A606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClgDW4gN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QItAHw77
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqP3V145330
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 19:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PyKvmnePC5a3U0sqi7bseG
	7qGZVLv9klbJICvJf197o=; b=ClgDW4gNxrc8fhFEWOIn3UdL1KWO/9sXYttNJA
	3umyGO92CjnBgVBo49lIerr5iV4ayTHmZrZgC6NedAm93G+7BhiIrtYx6elPr3XG
	wVOs/ptTwkFcyIkbJyfuYw/DoCznawQvkPfkZSs2N89TXYsVyUDiOhKE3b2kYEj4
	Hz/tecmFGHPrDc2bRljslQYMh8AmMtItq7fd6nby4SOBJP83HJHRazrgyHhXfAlg
	3xfFKELBrD+kZHcc0xr3ly/fv3bfgK7xmhmrLTwigcJwFedh01/gQTRg1mvIjfmy
	rjQsUr6CXHyYhgksIWWnbQwsdKjjeovRBOu2dLkSDPbTZ/Gg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nargn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:34:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3bf3so39073185a.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758491; x=1797363291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PyKvmnePC5a3U0sqi7bseG7qGZVLv9klbJICvJf197o=;
        b=QItAHw77Ur3RNpProb122Fu36kmpBodYIulYbtOx8hraT7uOLeFcJBUi40jfXINl+1
         fbCf9UKR7H121lZ4LbKUj4iBB9iCJi4ahsRxaRV81JMkyAWbFkZ/8mc5FFUSRQI79rgn
         PNNZ9Z84i8+WBb8RrmkwE+yrXAsGA0wQy3A3h3SBF+fpSVNtGhL1ewiktDBx36chGktR
         0Oae9JqoUd/gVBqzG3gBLwtbdB6PdW7EOFLde4HUmBdU69axr1LsKkXFDfZvcpe00s4S
         ufbVBfJHwEpA5QH4RQxWzgD+y4C8SaocWfySL1a6un2e6cr7DNvUqeetiZ/HtpDbyRtm
         6YNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758491; x=1797363291;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PyKvmnePC5a3U0sqi7bseG7qGZVLv9klbJICvJf197o=;
        b=iQmvR9l2KFFOIg3bfJb7g33YBkZaQAjPRVT506wEaQgMUq+Qu5cFnsofF3MYSCNgjk
         DKW0Pekj+HHdD0vzgeMQKmkhrYgr1do5AyduFO9vHgowZOhV9mEMYm391AEHiAxE8Na2
         HXMBBSA3WpaC5AD8GgvAH1BfLkwTE0mawwnmytICvB0/C+yXUdgMmyb6asND3itzbTU2
         KQokwDS+TOL6u3bDOutCyedfMTH4bmwLn23BCnyS4eUCZNwKmKU5l0MlfsIkI9s6imw1
         hS8Ll2iMxCCjkHQ3gBAoI7xdsZSxcsma+dhPTigFZQVqBaMyhfOkNgNYkbXn3lCEYbBU
         0uCQ==
X-Forwarded-Encrypted: i=1; AL+hErED59iIE7eCbTGupst/mbsF9cdxva7mgC5GvIAY6780NNVrPz7ETOxl+nXUHi63xjdlrO4VGBzmDkXp/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9w64qXAlupqJsiXJXb4YI1tFwqK1koikl6doNE115CUtpoC3Yu
	G+Eo45rJxV7W74K41NE+7ibaThGELKF0zSjg0R6pWCOSIwlaYm6ynKAZH+/5FsBTzGCno6L70s4
	SpLR1J2SYWYH1aixmANpHsc0J67bltoA5r6xjsCsCBb/ln5d2X+l5k8aBcZ+3wwaxGw==
X-Gm-Gg: AZFdTZeDdkFfwiNRkgVcE+0QyFrO4bm/pjceupKqlGBeFgtNcCVNjLl47gRuj0XWvt0
	oHke1w55oFCSOlhWpFM65gmeZznuUSmW4aw9snwAmcAR+oqqND0KkRgNLaN1oB1n8LPwOyXQbPy
	16ZAUQHw9rnu//HRuasl4U1nYYdGOKyrgA8RpgrrfpCyljp/q2pWvE1R6pgPvIJZXailL+/4o1u
	d52mGqcPGCKgGFjDOPy/ahAzHzGk4oKU+WilFH0A7cA1OYGJWGhGj2lUyZe5AeJQAwmlYjOMZys
	a965oNp6mYIQXjpn7v383kwum8jK7rlH5nP1I1wxYKWorq6QpaZKfj3R188DHslZqITS0wGRNez
	Mp5Mh/bG+qE8UNLOxT4NQBQpou0WtyuIklAJekksvHhJxNxM5VWWwsdUEEi4Yop2g6K405jV5JD
	V/dCOsJRtknQ9VMzxkVe7dieycC/Af5PB1oQZc/EOKpLxBLYHe7C8zTAoGbpaPTFwo2tbXhiFM5
	Uj8KNVEDlZE
X-Received: by 2002:a05:620a:241a:20b0:949:710e:2cdb with SMTP id af79cd13be357-94ac2f95853mr65182985a.69.1796758490913;
        Tue, 08 Dec 2026 11:34:50 -0800 (PST)
X-Received: by 2002:a05:620a:241a:20b0:949:710e:2cdb with SMTP id af79cd13be357-94ac2f95853mr65179985a.69.1796758490399;
        Tue, 08 Dec 2026 11:34:50 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798251csm7288266b.9.2026.12.08.11.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:34:49 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 0/5] media: v4l2-subdev: Add core runtime-pm support for sensors and VCM
Date: Tue,  8 Dec 2026 20:34:43 +0100
Message-ID: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: VfcgeQSP9ummRcvHhZW_KFxM4KIPBqNZ
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b185bdb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-Y48PzbB8UHtg9UaCkIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX0XD/9QcCWFh0
 j6kuO3tW7MZ6c5gjbggEyD4oCTm3OPyBh/NZKvmOUqLtRisSFIJajlcJMwEjBKLtLiWOiuZaLKS
 Fg+6uYwCLHxmrg87nZt1XpLeQe61lTM=
X-Proofpoint-GUID: VfcgeQSP9ummRcvHhZW_KFxM4KIPBqNZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXziAXThL9iUp4
 MUK2LGhiH+AKxw4IPJN1JySI/zUGppTaA6UfQgWr0Bq7i48lmPgv5GwdT2lhRtbtY6H9EXtwjTl
 7e9L1NniufysrNCh3F26xyOxmML+qJXW+v9Sl8ClYWXRLKw1Mx7L17zRufvmrWZ8UeP57CfhB8z
 uhrID505MmpgGkhfmazxaHyY4ycJYM3l+SCURrcZiwhqt8BFsuMy6hgzJXhA+lJaW7BJgxJ1QHE
 CcXZ9j8B2VUnhEhzgRfOyHKXxmv6ehTWsy+l7A53ktrrf+PBbBxMVp1dxbbSX5uE+LZtPtnvrj3
 NuIyUWxwZraY2SCOAqKvvOeJqkNIE8A9eOKkKlB/Ls8bzTphvHxxJns5xQ4JKESaCeCNOdaBNXo
 qCiYslY0dkfs3HhDfsr+SU/rSeqC2iGWYZaCRvhYvYj8Df7Z9OyoplmMnvN5lFvMJIX6RptTM02
 N6jRWkvfRD66wz05qcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

Hi All,

This series tries to solve the VCM power-management problem by moving
the runtime-pm get() and sync() calls for VCMs into the v4l2-core, as
discussed here:

https://lore.kernel.org/linux-media/22ff0499-1427-4d2e-8326-4d30262773d4@oss.qualcomm.com/

For consistency this also adds runtime-pm management for sensors to
the v4l2-core. This is not strictly necessary but this makes the whole
runtime-pm story/experience a lot more consistent. This allows removing
a bunch of boiler-plate code from the sensor drivers and makes
the stream-start error-handling in sensor drivers more straight forward
since they no longer need to undo the runtime_pm_get() on stream start
errors.

This has been tested on a Acer Iconia W4-820 tablet with an ov5693 sensor
and an ad5823 VCM. I've included the conversion of another sensor + VCM
driver as examples in this set because converting the ov5693 driver is
non-trivial and the ad5823 VCM driver is not upstream yet.

Note it is not necessary for the sensor driver to be converted for this
to work, just converting the VCM driver is enough. On x86 the runtime-pm
link from VCM to sensor will then automatically turn on the sensor before
the VCM just before the sensor's s_stream() op is called. On non x86
the VCM will get turned on first (for unconverted sensor drivers) unless
such a runtime-pm link is added there too.

We could also move the adding of the runtime-pm link from VCM to sensor
currently done on x86 to the v4l2-core to have this done automatically
everywhere.

Regards,

Hans


Hans de Goede (5):
  media: v4l2-subdev: Turn on privacy LED _before_ stream on
  media: v4l2-subdev: Add V4L2_SUBDEV_FL_PM_RUNTIME flag
  media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover
    VCMs
  media: ov02c10: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
  media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management

 drivers/media/i2c/dw9719.c            | 21 +------
 drivers/media/i2c/ov02c10.c           | 22 ++-----
 drivers/media/v4l2-core/v4l2-async.c  | 20 +++++++
 drivers/media/v4l2-core/v4l2-subdev.c | 85 +++++++++++++++++++--------
 include/media/v4l2-subdev.h           |  8 +++
 5 files changed, 97 insertions(+), 59 deletions(-)


base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
-- 
2.56.1

