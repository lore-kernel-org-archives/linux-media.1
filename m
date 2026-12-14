Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288046;
	b=iM4dJnBfWzefh8EpxEMj9IliuDllQ69FDmLAo79bYd2cGiTA+qWNMXGLnaKy+oDX1wTp
	 fls+ZQqAQ40to2wlUMDRblvKs84U+f+rh1Byc88L+r34r6Yf4Uc+wZIjvfds1x9h2TZpY
	 s4j5t2ZTiUou0D546F2U0RDZ/RW9IQ2CLvV9qHC3sGhp9eice/lqn6J/9PqyDn+26slF3
	 DqltOJ8x8qVjdQXM0cTd1hgEdYZ5zjpLYtZ8OuZ9Qfktyl97ffmi394dhglrs7Bbge/jf
	 mFuESk6V1DTxnmwbLriA4eCMn162U3vDoW0meVgOwUVXtyTm+Hlw2Yeow8QCHamJiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G5EcRFnlh37fjHb1jFohvsY6mxtc6oE0kt1e4Sfbx/U=;
	b=v7sisQ5SEU1YebJh9SintFpmGub/vrEFsg2PIoMzdsOo2DUdQPFR/duLX1Xr5wNV9vWX
	 tlSXWDsK36GxtOifZrpIqAE2kJYH38X3p2RqzUueeYLU3oCegjN7NOGMoRi42f3LInk7A
	 E7aUAUZ/PXIYp8pHfeWnU9iuQdAaTN1t5pWexo65mNb/5ST81xtouwvxARGCffD4X6FdX
	 0jEPad7XBUq50wf0bBOD6CQZKJLt7hpVIwIBTkmAmrprLAFsoho1Yby4Jvmm4tpBrvWFp
	 rPobPt1llB0bir+M37VbNgrGB1i+Aye8KLfZ0g8rPcVYpLdqnrZ5OCWPMBdtOY4sVKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ4ul9pa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4YBOr0z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012FE606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ4ul9pa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4YBOr0z
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Ig23194075
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G5EcRFnlh37fjHb1jFohvsY6mxtc6oE0kt1e4Sfbx/U=; b=gQ4ul9paQL8T2BRN
	+pvsKQBjU3/6xMm+sTgFcmY86yuYQOhd41juZ6QVL07XROpho3S6z7PwRAZEOeRo
	18XzaiBt65SXFRMzNY2mLcHc3oEPBS5eR9CTK6g2pJRwUBnpVssTQipp+CBX7sAu
	OlYyWxDrFVEi+h5cb/IE+vKsrV0V6JerLMHLgOWTwqL0ZBFwjv+zBzL5aRi0WM+O
	PnBovMGhybDR/2sG9sO22Yf1a6zcGGrdmmj3w4wJgA3d9LeVmTdNcsgranDIvrew
	tCXSPgL5eToEEpFCAgKYYzGls0WlDXDQaTwmU8c4W120rRV2Rpaax7GJpdU6YNXO
	i4f4WQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw3dd5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:45 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92109408212so873786d6.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288044; x=1797892844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G5EcRFnlh37fjHb1jFohvsY6mxtc6oE0kt1e4Sfbx/U=;
        b=C4YBOr0zxWSZOUFL88Oclh2dFS51yA0EmT/mqMR2/cIkSwr2OfPtp5lMLE/i9HdBUv
         NVyqjpz8d4VRFGmlUrdaEd8x1M0bbQUNTbk0u7XbcOELOd1paCYrZeUafj41Jcuey4Ql
         Qvgyp4per8aDLE/8lzm7kCp/+Vw4rdgbyT02ZhXZX7vFS3p2ZBoHr4dFubR6cYkH1rfN
         KbUqz56SyvceZO4YXYQfXTF4VjNMbsCbETgsLKpSZUTUlc9/5AQewaX+UFkEyddoEpt0
         ehUHnTQvJrMoiU1ldbSRWiLnRP1R3CHhRV0ITkfMUdlHxkju1GerChzaaYw0gw1E2r/Q
         NxrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288044; x=1797892844;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5EcRFnlh37fjHb1jFohvsY6mxtc6oE0kt1e4Sfbx/U=;
        b=n1kVrMpW0HMw9tNK/IYnoBXC2y1vNBN+nsXh6ykOfqAZZvNKlhyTc/c2Y/FCFJ483y
         u1TSea+IYRws2ggMoPvLE/oiogJAnSHR+tiZt2CZz1Z5c4UT9PYrYikM66DDhZU/jtmK
         krOwe7XAgznWVIRYbA+XHPigRdbTcU/44pgsxY8F/01uivcjZgArFXYjFT5nq1a8/43n
         3ClvryEuR1EYwparY7HBdcz6WjOeVv5JIK4NqgGfMsgDzlkM3ko/VvoMXpLFJ7wTBe7u
         zhue1I0hmlUXwVbB6S7OzeTMUcZgfs9ltbHyIxPKUydrgWrHpsxqssnxzsLRtYwM2kxt
         tPgQ==
X-Forwarded-Encrypted: i=1; AL+hErEvMf4cqP5MeMe2heGy6Gaz/R5IiXBtUYXJOOKivn2emhwmoL7PlNhZenODizEuEeXF5zmY4rxgt9dgbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pWCZ3MN/7aLKc7J/gWnkwLsqETGdYMuEsjZcQyZ7Sza/gjP7r
	nB1D5rr8IYPDGYcSVn1fAyMPdmNMfygPsREWdFBCKJp5m8cSZzks3zIJs6poAEatA2cocYlcb/G
	qqYK5WyBHQm5MaoRru4x+UBjaymD8iwUH8FmpJvW1kFRfs1V9+Bl6c8pj4zs3BGGCkQ==
X-Gm-Gg: AZFdTZe4YeJ79TjEkfwMD7ZjjPeTflPfdaCUZaNASs5j5ew7SgPSnFFYBlbTdPxBFUk
	iTFrR+W796ijMilYkj2/Zj37O9c/OG2Fn6od/1ctkZosM/6Gp/Gw134rzuUcoubIqCiF7+hWOOP
	B5+QWPRciflq9JWxSfCfIZsyAIdJOrUOyGBOV/OsXM4GaOckBRu5X4D/ItrFKfDgV2KS2z2OMLp
	jFpFwf9HgX649/KmoQY4EvwEeVnoeyfzAv/wilMBPFl48tvxKdlBI/18LDytvfsXx4KTOB+DAXx
	XqJAhfI7jIUotva+xxd59vBt1zsx/OJ7q6mDdoSDAscKuMRePgDIUupHU1gUpZjrv8rBZzZG4mj
	13QOXZrBNDOYdcvCuw5WHlYmD4d/rYZ5hEzVVcNGlqBoJPzmSBqwOoa97ekugp5yJyD2ZDFyr38
	Qxy/Q0I3pGdqUZQqD4BvX0Si1YoLVFit0fNrzH8A33q6a1jcvmqhohaX5jjHRAQb+ex6YLYOWgr
	Wi0Y806bqGrqqD58kOxOgo=
X-Received: by 2002:a05:622a:4f13:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-5602fe120e2mr8001011cf.69.1797288044152;
        Mon, 14 Dec 2026 14:40:44 -0800 (PST)
X-Received: by 2002:a05:622a:4f13:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-5602fe120e2mr8000741cf.69.1797288043584;
        Mon, 14 Dec 2026 14:40:43 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:42 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 3/6] media: v4l2-subdev: Add V4L2_SUBDEV_FL_PM_RUNTIME flag
Date: Mon, 14 Dec 2026 23:40:27 +0100
Message-ID: <20261214224030.5039-4-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: n9NDLLTpzKS1yDC-UNV6wcJYP5msLV8T
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b20706d cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=LCWlJkpBAAAA:8
 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=IjY3aW6mamrkEVxGKbsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22 a=z1lahxahPt366DkPXCx7:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: n9NDLLTpzKS1yDC-UNV6wcJYP5msLV8T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfXybWOzrO6P3mC
 ES/jbs9UoWphgtuyfPUVuXqZ2GwH5nRCsf+4tbWmHziDLiYTfL3LHca2ch8s+9bodEPbrt+RL+F
 otKVqQlcftfiVeVH8WchXH+ho3+iIZtQWleUXyYBkHT1yOHc+z5+I7g2gX95mUZZwuIo0JBhE1x
 9EnIbexkfwOW7r32iijl41vfnqpfmZc6WOzmczvV/Q548D5Utnv/jR3qwhxl08TBCORaSZjYEV4
 pohVWpyYLOn3+qCH1BppZ2Y17ia95mtVoA2wbaQoEuNCGDnmJHRVMI/A4Q6NpqgBcvlZeeI3BWu
 5LsN6jqWHPrMH0hq9arGcng+uRGO6vim0WPRTjyHdt2fcp5WsiXzQ8KGc8+J15YI/EkazxaLHir
 NK2eX3QFU8jJZ2SVDR7j7CJDXCCv+fFutkGilTfNXr8CzFerYMSYBU5+/D8RuYbutY0PWjXoAms
 mhBOWgb705afACKhinQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX5QwYikP0EPVs
 VfOD2hsOJ+iOk0L90yn5NHxFwVjNxvOO70NLPcE37VlMPTgIMkdS3hiETo/8avem5dJtdKSoz9P
 5my229Ysdbv2PGMJ8EHzMcOAuNaqpBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140090

Most sensor drivers duplicate code to call pm_runtime_resume_and_get() as
the first thing in their enable_streams() v4l2-subdev op and call
pm_runtime_put[_autosuspend]() as the last thing in their disable_streams()
v4l2-subdev op.

Add a new V4L2_SUBDEV_FL_PM_RUNTIME flag to make the v4l2-core handle this.

This avoids the need to duplicate this in all the sensor drivers and helps
simplifying the error handling in sensor drivers' enable_streams()
v4l2-subdev op.

This also is a preparation patch for adding support for VCM runtime-pm
management to the v4l2-core.

Cc: "Cédric Bellegarde" <cedric.bellegarde@adishatz.org>
Cc: kieran bingham <kieran.bingham@ideasonboard.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 12 ++++++++++++
 include/media/v4l2-subdev.h           |  7 +++++++
 2 files changed, 19 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index adb1d2046dc3..9e911174e2ef 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -14,6 +14,7 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/overflow.h>
+#include <linux/pm_runtime.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -172,6 +173,14 @@ static int subdev_close(struct file *file)
 
 static int v4l2_subdev_pre_stream_on(struct v4l2_subdev *sd)
 {
+	int ret;
+
+	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME) {
+		ret = pm_runtime_resume_and_get(sd->dev);
+		if (ret)
+			return ret;
+	}
+
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led,
@@ -187,6 +196,9 @@ static void v4l2_subdev_post_stream_off(struct v4l2_subdev *sd)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led, 0);
 #endif
+
+	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME)
+		pm_runtime_put_autosuspend(sd->dev);
 }
 
 static inline int check_which(u32 which)
diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
index 5796e52678b9..75fcddecf503 100644
--- a/include/media/v4l2-subdev.h
+++ b/include/media/v4l2-subdev.h
@@ -994,6 +994,13 @@ struct v4l2_subdev_internal_ops {
  * - Multiple streams per pad are supported
  */
 #define V4L2_SUBDEV_FL_STREAMS			(1U << 4)
+/*
+ * Set this flag to make the v4l2-core automatically call
+ * pm_runtime_resume_and_get() on v4l2_subdev.dev before the first stream is
+ * enabled through the enable_streams() op and call pm_runtime_put_autosuspend()
+ * after the last stream is disabled.
+ */
+#define V4L2_SUBDEV_FL_PM_RUNTIME		(1U << 5)
 
 struct regulator_bulk_data;
 
-- 
2.56.1

