Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288037;
	b=SZa+2Sa9CccydC9RlV3GujPZiLj2o3uRwwOnj/aS1H/s5rsPdPE+kwZY4L+7K7Rmqrk4
	 WXJ5eGqhIoYoHQ7eVFLUFi1z3PBcdAJgzvc9qO5d07ONJQCv8qfZ7jcqmx2+ShcDQ35/8
	 uF5q3x/cFrYgvat6qWAMPlPf1IJOo4OTdjUUjqyYUbqd4Et+E8gcPd4mF8EVHwEUj8XH8
	 obEnKrhsQ+LR8jRzPQtkvJmBJgQ1PZLipySn0AyMsOLCPGyoHsax5gYU6qASoItIed56Z
	 eYJT/wVSm36OzWfPi8Ru/oufJSj8UQN3rO1IxWkiVPdASI/CiHKxBIvWgAUkN1Pk12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0dvHvVzmEJ5KIYntbl/PMS5mxNN1fx4yNwzoGs/gQCQ=;
	b=mUxW9Y2UuBq5kGQ49HA3sA4p38xlWT4hBBmwjup/Vhc+dl4GVK+4OAokSnWjOwSLn5XX
	 R9oxDg1/kT6pi8XS0HlgTbnq7RHFY+fXWW1Ou5QwG+zAWEq56KivmRokYFawwQDKFpxFG
	 GVg3LIpAZDXc3IpntQC5N9Na1i8aXNXUNldl2+EUqO4z89EA2w5/X+wtijLL8S1v8U02p
	 0Nk3PXg/mtFWNgo1n7TFzH7F56A3F+9XpIINvDENO+suLQw/IbBRk1PL++O/3HO3/7jPU
	 ewPS7E9JlpAo3l1cNDicZmjVkrDudRr80K//nTDptfihXrSDv5Dy+nrMFcYpcRfFlTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CqvKshr9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqVf7h6J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D57606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CqvKshr9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqVf7h6J
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9H2j3987776
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0dvHvVzmEJ5KIYntbl/PMS
	5mxNN1fx4yNwzoGs/gQCQ=; b=CqvKshr9vBLlBdIdusRtOJutcjh1xYyoOQc+pd
	jBJiTRCHb1ChWk32vafmxrcEnlaN1xDL8gN/6m4A4N/Wly3CdlTKsXwQfUftWZYy
	3trxJxrBbDxY3WEpZbrTfpuWtHmRAjmOIsRoAjsOx8tdj2/uJduc961Tx720ksgl
	5ehsiml3Mnik33xwlLQHOW4OvBcEBWDB4SfK8xtFSuxx0L24575p5iuO+uLESgsA
	gHLlN5MBzdbf5hEsVbA3qhozUUDsRBOhznN5jWcOuJPbRmpG22wMJJWmUyOU6xpl
	hbaPBMMzTvkn2Izs/NgmCFZUbJFxTM+a84Rg28w02LLqOM5A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfjd0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso1088721cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288035; x=1797892835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dvHvVzmEJ5KIYntbl/PMS5mxNN1fx4yNwzoGs/gQCQ=;
        b=hqVf7h6JsFbLuoLIg6PNX60HKXJdHtz+QJv0R3TPKo82q7J2Yn/1jXCDk7bouS6Iyl
         EmqdIPKCmXCWpBVbhK6+tphoTZH4zKunyf0LWAh+T8nWB09Lbz0pWAXGXCKfXYlbKlO7
         DQ0s0pWWvKMKvueIwCUB8klVYS2UUYSqs22sicT8qowUZMFw7AZLN/IT+Dod167NxVsO
         +HOL3Ebm0q8cBb7DVRC2P6O9b41vJmShNTgj6oJCPJ5zUtUpYrskMSKLY1SJ015CDh32
         /fbKS/EwT71hB87yp79HpTxY+wGCOUF/ozcBCCRYBG91F+d9ChGMeNiFNpmcew/wPSAD
         wEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288035; x=1797892835;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dvHvVzmEJ5KIYntbl/PMS5mxNN1fx4yNwzoGs/gQCQ=;
        b=YkbWXe3b7T0I3LBIE2JN6IUzW1aeaG84TjIjp6ZeEnDaEt1K8Vt7k1SpsjysXo8cjT
         TBF+smRoyt3L9McOslROrhBQ0+axTN3BWgGpavwkkk5vfHZZh+bAKJtdZ0TTANf28Htl
         o8+acYVgproylVxhsywBzQ6o6+/aOLvW8GgUYBwYj7Zr1qlsTcuxpODNMGX7D5fv7ukg
         MN8NXZTKxU7osoyqHOntJOprsU7JgXNHOj/9CBpF2N7EvnwDKHv/sR7ZRRnzXL4HGt0f
         9CkbGnMHTSW3mAE4b1XTC8gImtjsR5jfXWOBAaw2xNZXOOB+F0jXLQ5mS8eI7FxwG0cv
         SvJA==
X-Forwarded-Encrypted: i=1; AL+hErFwPmChZxQtSXEA5avQTniUMQLw+DRynxOniTfH5ZkNgStPmPqz9S33qjOMZUHm+AlMwICgWNG1n6NLIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kMm3rFFvHctx4NQYWQu2y3rmlqpEUJJMs/mS2c2wUyrY6Axmf
	JWcJSC/L5FHv5TcBWa9vQbZPIaD1s1jEOW7uClj8G+bROSV4faCJ3GtOrzZtoNxbpkGikucIGJW
	6+vOIc2ZlzTQJnmDR4iwIOXIhK2+qZVys9jQ239J9/2oNDOPEdUDcXQ2F0+q2Nlq68g==
X-Gm-Gg: AZFdTZdxdTlRjPl/EwxI2dFAu4PuL0/OfbZHpR6XvKHB/92+Zd1HQwYNtVcQZXW7Zpj
	y+l3HVg77A9SB8SzEiXZtuxqI+z2067egmkW2SXerhOqSeMBgRaq/swDuyLWt3W4w7I3zKQb9nX
	aozFQftxiQQ5m3qBMMfYAA01J+u5y1L/JVIDO+Few/J7SQi0aV0zxI1cw/D9VsVSXRbbnQZrRWq
	mEnEDF6ipXMH3ES8bkt5/9AS3mWD3qjc/3SnvetlZe5Bgd194FQ2Quo03Rpg0w1pxz4zoMrTmxO
	26SGpk+iBR6rnghLUIMx8fcOFqSE/hq+913VZuI/e7qgU2P/zP2qDRkiGUXQu6V52kWi+VxA/Yy
	5zUvkM8Nt9bl7F6a8Hwb8yKfNOHvpldAWTfe7NyzLSC6VAQ91ZhtuXgxSzjT+6K3LJESwd6UPkz
	PtOkIiFIsK5/yWpVTKHPsd1fh3A6ogj20ju45TfDD4ntqP3ndu1EToDqzI7Bzhlaz6cjeZAhIQL
	+8LOnWyS1OSRtSGR55X9cQ=
X-Received: by 2002:a05:622a:a882:b0:533:972d:ff91 with SMTP id d75a77b69052e-56030223881mr7935341cf.26.1797288035199;
        Mon, 14 Dec 2026 14:40:35 -0800 (PST)
X-Received: by 2002:a05:622a:a882:b0:533:972d:ff91 with SMTP id d75a77b69052e-56030223881mr7935071cf.26.1797288034702;
        Mon, 14 Dec 2026 14:40:34 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:33 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 0/6] media: v4l2-subdev: Add core runtime-pm support for sensors and VCM
Date: Mon, 14 Dec 2026 23:40:24 +0100
Message-ID: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: PasFGXwF4GEjsFZf0e9HX8nnLuNlHDCc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX7a9GK0gg4JQx
 YycXGPKdBIdQtSdmXOe/MWLtoQmmkzIJZ5ZLWpsr7pyHWDkNPy0M+PTinHSru9Xg28iPsaaiQ2A
 tiXBrhR13zZ/MMatdFBAQ8igdytlcZKyhqjEoXduOH10uwbM5yygm9dKbhOuvv/JlPQ9zXHrNwA
 +ibD4w5kpCXLzL+wrsAKoNIZvYkqtDuXMlKGXGEgAopcfY3sVRylmPzUdQCt4v/9K3OBqXDPzb7
 wZANsrN9+PpoKEIwHxOTJCVeAniwIZz2Nhx/4uLA9qZGmOcJ2qPncWYRwgnDshmDzDfNV11GIKQ
 AP5Z2FxEbjvitS8rgBysP72AJfLXnO/PE8k57LThQCge0GRLuVDI79qhkM0+PVOHWY6ipByd2dp
 RbRd8F+fxYSTMvAf1dNmaInLokYlr6BUIN/sOfJ/0FLtYAROiiIbLM021yVLOuHPV2gVJC7jrPH
 mSs7CC5IslbUsPYeAYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX0NdGYvAPzKVV
 vQCjx6QhGOcwDR4cZNTAwmswwe0IP95rbQuJT7dqwvTdJqdqunZX0W1mFREl9P7qjVz5nKFB8sz
 zv/mAVPD4LDEIOnW+UGiSrBD94ZY3tA=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b207063 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=D2P7nPblWyeeNLmMYscA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: PasFGXwF4GEjsFZf0e9HX8nnLuNlHDCc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140090

Hi All,

Here is v2 of my series tries to solve the VCM power-management problem by
moving the runtime-pm get() and sync() calls for VCMs into the v4l2-core,
as discussed here:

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

Changes in v2:
- New patch:
  media: v4l2-async: Always put the privacy-LED before subdev unregister
- Fix pre_stream_on() / post_stream_off() getting called twice when
  sd->ops->video->s_stream == v4l2_subdev_s_stream_helper
- Fix post_stream_off() not getting called from v4l2_subdev_disable_streams()
  because of calling v4l2_subdev_is_streaming() before
  v4l2_subdev_set_streams_enabled(..., false)
- Change clearing of sd.vcm pointer on unregister to use a back-pointer
  to the sensor to avoid needing to call media_device_for_each_entity()
  which causes a bunch of locking problems
- Clear sd.vcm (and the new sd.sensor) on media_create_ancillary_link()
  errors
- Switch dw9719_set_ctrl() to pm_runtime_get_if_active()

Regards,

Hans


Hans de Goede (6):
  media: v4l2-async: Always put the privacy-LED before subdev unregister
  media: v4l2-subdev: Turn on privacy LED _before_ stream on
  media: v4l2-subdev: Add V4L2_SUBDEV_FL_PM_RUNTIME flag
  media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover
    VCMs
  media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
  media: ov02c10: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management

 drivers/media/i2c/dw9719.c            | 23 +-------
 drivers/media/i2c/ov02c10.c           | 22 ++-----
 drivers/media/v4l2-core/v4l2-async.c  | 40 ++++++++++---
 drivers/media/v4l2-core/v4l2-subdev.c | 85 ++++++++++++++++++++-------
 include/media/v4l2-subdev.h           | 11 ++++
 5 files changed, 116 insertions(+), 65 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

