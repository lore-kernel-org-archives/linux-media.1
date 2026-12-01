Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157485;
	b=SK/1mmOjeo1uWOTXxNBR2RRUD/h93Z4Oyl8vkbXmkMQJVvyiSFdmx2Kx5h44g37RrUCb
	 jN3vH2tZ8E8tY3xWwOLpKoyltZaMjZe9sTM/taFWspukW31kytttT59ZsVzMR36XmfNbQ
	 UsED9gFgaeBB68XZX01pMBwnXpQjyVXazICMaH5IHD2WegEasPMPy4o/l64zo8xsv8ykb
	 7tX+kTcHox/a9it0as/LEMnG62toQBn+iJ4hViC0rhtaKlychOaBfdotFgB7GdBXQKN3g
	 2K2RJ76LLfmzredyowzE/cH1a4wwoRB9WLfmHY+7pqmNCXqSjjHuTOO+GydiyWEH7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=njOI+aWXBpBepa4KookxEgMi2OVIrQUtjQiOB15OxVg=;
	b=ckad4EFrRd9Y5Xwh/nSPOROldcZhVrYJj6pxvvcQHpZNU80TaLVu7vvesYKdLS6cAz03
	 YoBGeIKeC2UUP/pzbF8b+yhWS3CgWkpk2RGO1HLaBBXmeJRnIn5iu5LjDVtwo5dd091TG
	 A3m4weYw1tsdXZWEJP2IOUx/l8rN3zDMRebSMQAxJBYAYwRsM1qqIR6B/B7+SYrwg7JII
	 ZSN5vSaas5ubd/CNf2kIgBbFDWGJ1TRSMlBc58PfVfJDuQ5NHWK1P1V64cZ1+6dBiZLHt
	 UAtpGL3eWEid/PigBAU34BK8Ic9WoQAr3tbkK+cevVrlsAJJBDTqrKW9e/rvZR4pghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/PseLg8";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7C1606A322
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/PseLg8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so7329621b3a.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 12:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157484; x=1796762284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njOI+aWXBpBepa4KookxEgMi2OVIrQUtjQiOB15OxVg=;
        b=u/PseLg8MMpN8BeyAsKTStr0wpAAwNwgq0y760J9C2rK65hMWghOPDHjeSy1RR/TeC
         9LA+tsYGKD8+8AG/kKthQb5hENOQIi5ZubAduQQR1OkY7lOatSCJEejixvf15LXFR4yg
         pFvVuNO34OaK4TOUkv4jyoxl65+oH5kta1O7W/XVslIZosGmMgvJF4EdgGpv94iBvAJE
         BjPtr8xxnyPw4v+oDEdVwyPiOlRfEexpEB06MOMiR+7x2bTcnL+8OneJYmzq/fgt5q0G
         8nb+b4EJC74GzhuGPmkS0SC7YyxIJWi4OyGsjN7A3x1HLSNKx+EvAbnAPhoQ1+ib5znA
         nVCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157484; x=1796762284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=njOI+aWXBpBepa4KookxEgMi2OVIrQUtjQiOB15OxVg=;
        b=Rit8gWN6W+OigmoeFK5puP/v+fszdd0+Dqje6fYLU0zwTzy5do3LZJJ7ngpQ2UTOHw
         POEux771tFW5+lMoc+zn525Tz7ab5FlDibVSTbxbRyVxB1awC1C2ZJfBBGtSlAMJ6JZY
         IdNR7pXActJ2P7osfYYGAK6L2Waiajwc6oQDYk9qiCSzEPoh/KKl+S2s94f9x9eKGyKl
         gTpaR0NhI69Ohrwm4cULtfljpp+vlh4DP7qE4kDgBetsOwKUv90vLR5UGqYZf4xlTRiT
         9FsIvF0exQ9MgbcSiorflTdkp47y2qzedzPNtze7kUK2rbRhSFdQh9PPl0/DCWe6qh6P
         qgKw==
X-Forwarded-Encrypted: i=1; AL+hErGPEpMv1SXVUi28S2ldBtbo+Vob3m53e85l5UUT/Y0PSDmne+ODj5UgZs2ht7MqvTB4c756TvGiGxJaeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+oZw/yjU7S0AZ9KmOWrZPVeJyH0IdvxxD7Fs87asJmd5NCDu3G
	/4RhEy7Lh+wEK65qQae9BoacqwZpW8gK/kciUwI6T3hDEypH7+J0YwRR
X-Gm-Gg: AZFdTZfrznKxXQYKl5cy041O+ZqjbqNo+taFCFWgEX40EkFwJPdPpEB92blArp7sDPS
	RUp8hWhzAZFw0dzjOI18KDUBaVe5cq98GBUrNxdETdBNPLRSCvG78TnZ3Dp0ypjii8cQvSEFnIX
	qkt1ZXXEdaHrNET7pzrayjA4SXR776Z/ClTfDtxcEsp+zbEeJtKahKNgdIUBmugq70vI1xqtK7x
	SLSu31ZPABvw3DLl4AWPSEppGGytN+umecwOBz/2meCh4UE6tx8u/3zmS/4ECWhP0FLVU4ObeYk
	MLotvtLEcoHeP5Ry7MNnMUALeurPe29GkJapIftsU21vvRoMJgm/OjUs2Da8Cn+OW/MN8c9ZqRj
	nEQe2NO0nlolUcbTDhlrfg/9j+ULEt3jrRQPkTa7DLgi/mhHU4mTcP6Rc0Fr4pDIA3DuNSi91YX
	dhn5twEpIqzKEe08RH5/OOQvfoba8v9/eqjpN/nNpPEKwIOV2TfYgDUlsvdvjMRjPN2nURcRCwH
	JoJ8QLFLTR30PuWt2GHkIQ2+1G/LvAy3SJ1aSPScbPNHduoa+72H7DBUBFH/8MfVJ3qpFdU2us4
	uGuHGUTLbgO6pVXulaWOCzoMlTKZtQ==
X-Received: by 2002:a05:6a00:b90:b0:8b6:ca80:1ade with SMTP id d2e1a72fcca58-8c7dea69446mr27836269b3a.48.1796157483401;
        Tue, 01 Dec 2026 12:38:03 -0800 (PST)
Received: from omarchy ([206.162.60.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm19583169b3a.23.2026.12.01.12.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:38:03 -0800 (PST)
From: Kaylin Aurora <kaylinaurora93@gmail.com>
To: abel.vesa@oss.qualcomm.com
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: iris: Unload the firmware before hibernation
Date: Tue,  1 Dec 2026 11:37:54 -0900
Message-ID: <20261201203754.865719-1-kaylinaurora93@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261026-b4-media-iris-unload-firmware-hibernation-v1-1-c1af57ac16b1@oss.qualcomm.com>
References: <20261026-b4-media-iris-unload-firmware-hibernation-v1-1-c1af57ac16b1@oss.qualcomm.com>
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

On Mon, Oct 26, 2026 at 03:39PM +0200, Abel Vesa wrote:
> Make sure the image does not hold an initialized core. Unload the
> firmware before the image is created, and before the kernel that loads
> the image jumps into it, so that the next session loads it again.

Hi Abel,

I tested this on an ASUS Zenbook 14 UX3480QA (X1P42100), on v7.3.6
rather than your base; it applies there with a 4 line offset. The
firmware was loaded (a decode had run) before each sleep, and each
check decodes a short H.264 clip with h264_v4l2m2m and compares the
frames against a software decode.

Without the patch, every resume after a hibernation fails with
"failed to resume" until qcom_iris is reloaded. With it:

  - hibernation and restore: decode afterwards is bit-exact, no errors
  - hibernation with the decoder open: refused with "cannot hibernate
    while the device is open" (-EBUSY), and the decoder works afterwards
  - deep suspend: no change, decode afterwards is bit-exact

One problem though. With the patch, hibernation aborted after the
device freeze phase hangs the machine hard: black screen, keyboard
backlight off, only a forced power off recovers. Reproduced twice:

  # echo devices > /sys/power/pm_test
  # systemctl hibernate

The same sequence with the unpatched driver (firmware also loaded)
comes back after the 5 second wait as expected. Nothing reaches the
log after "PM: hibernation: hibernation entry", and this machine has no
pstore backend, so I don't know where it stops.

As far as I can tell, pm_test=devices only adds the 5 second wait to
the path a real failure takes: when a device fails .freeze after
iris_pm_freeze() has run, create_image() is skipped as well, and
devices go back through .restore without the late and noirq phases.
So I would expect a failed hibernation to hang the same way, though
perhaps less often given the shorter window.

I'm happy to test a v2 or a debug patch on this machine.

Testing done with the help of Claude Opus 5.5.

Kaylin Aurora
