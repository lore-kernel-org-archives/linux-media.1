Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420969;
	b=0favG78M31uXvHZLV0l4UzTHQgoZuBiiHNUFgDhjSgjHkU5RTMxunCCXyoS1RCqRrvrj
	 8bSvwrlXqSlxyj6O2MdrHl/dat9cgYBx5ri5j6CLoKrPmeJe7QQZauI/lHGO2yIciQ1Fc
	 l/fpJK7HhkbNdEbLs+FGryYABcXE5qEv/yMpyx/h2ue5XBkKX0i3eDu10ausMzsW0eZ9F
	 DHShrCfMb02v3WmUTJA7e7MkvGfA5aZqKICmln5pVoUuj+fGekeAcAk6bIKiwHsvYonkH
	 PTLWjoswmWVu+9s/5TVfLBvKVAXi2j/pLWb4mjAidOqzS3+lJojfE2LAavgEQxBJ4ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
	b=f8nAjSOuG/0hDyJHjvSa9ak8M7cFcEyjtbDzYcYE47boeO6uJrLqcQ1pt4bvPQv/Wir+
	 npjsi8Puhn6tAwhVF4QkBhtJuGtB0m0n++CbAjSSavjpnmf/VhxED1mHaPkqM3l4vlNqT
	 XICPJCEhEMkpYx2X9qogv+Vm4t6ceETFgK8AwY54msEuxATf83KiJId94vONOeiH3IMKx
	 JRz2GLqCvI7A4m1nPeNVmH+Ch+S04kzh86jAvpj+mhvGfL82BfCF1oM44WB7hWfsGLaxm
	 ERcT+pDyCApQhzwvUDJRYPC22Y1YGGrIN2WauNR9tiHL+AtgbsJ5l29/FjqxjBHaBsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45263606A686
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45263606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4370717eec.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 03:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420968; x=1798025768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=CplAadXQmAqG40+jo+O7G2k+QOW1oF8wItEpURazCbGyP0zjnSc/KZ3+e/fdLPFDlX
         6/VdrT6HofZ/Psm13yMdLIcdudda9e/lCE26+PE+jnoHTrf2U4rltToiLjfP7Q2vKCb6
         tynQBN8GYN4ugL3H8o/SkMykRKwRCAUXfbQfHInKQlScx5wI/Z+y2rTjqfOMr6uiys1H
         i0hnFiuiV5nvk0EngDfN48eIkaJFLcTZLBxIpqunsn774S/gmaQ5xkcNc6rozqzGI37m
         cpKeY+azYgV1lkTO6q8HMK0jmAHXEySNJrhb4Y/WTuT85V+tcBVQcXsUu7+YyJaE4MEr
         TNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420968; x=1798025768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=It8bd9kFQFK6ByLI5jE/zCcC8WIgBQZtmxkgF0frTOIABmm5H089a7dp7o4Q39+U11
         hEvD0N3bPWcjMY3fNMpMpBrVY0Y/aCt7w4aJ5GcgaGRT+a6IJyHib8LRy6Y6N1/5T1RO
         9mCxWLBKTQGDxTuS5bC46v3+Xv7uEHlC24rbSeBdJF7bElHaHR28kboUfUuMIm9L1HAK
         QGYp4tMZbpn0t+6wGtwkGU7DuqlGkKJS6XWAgB9iySUTFSSorDCD7O2TlrZNkIUPlQ8i
         fq11c8rhhoU6kDFdQwnzMlNQcc0KxHQKon95FnnKndVEcADrU5KrPz5Kf9ChWLFc/15d
         WMDA==
X-Forwarded-Encrypted: i=1; AL+hErHnMWz8NNNUJVK80Okrv5/j/BaReOCEmZBG5RVq4uBOCgGUOHdTry6+L9J1dMFBdOAh0XDYdaqV89b0wQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEy8kmR4HcSYzddPxzc4RnjHAgY1aITXMuo/VQ6zNsWwJQpzgo
	ziOwT7qKV9rvYmOhbv9gA+NoUnawJXeANuMpw97tlWZTlZnbu2QKYQE9
X-Gm-Gg: AZFdTZfn9LpoNuvvfAhFwFKCCWzp4xDAPmOWeB71CDwoBwIsfKxin0U8L2PqOFtMZdc
	Sv18TnUkZUKTojX1pzJI7aOk3UhtK2OO8hgX7eeUGKjmJulPkmNNui9WyTVipNZUKFMqliVQMza
	bbbcim0e5EblyeMsIqnC7nzwWzGy0nOi6NNcRYMqK08fY3p75l9vFdphOvq1odRrSr2LUmuhr0Q
	/qmirt3BNowYG4wWIyVMsCpqd6lZMVWFxS0HdvJUoOdpUmHG8SXIccP/OeaeC/rXpwTcNA7U47K
	rIdXZjfxvCbM0ux1Uu23uVnIEQyLbtxiRxmCUPdqRdSrKzqHY2MY2bjTKAooW0v2xI3EbWTQhSi
	1YWLEPeTwyIxDphYuntb+nj9iebZltEJQY92CYAYG/SrY5wkyQ6mejulWXIO95kRwSblVkM9v03
	uKogxkgr26rKBgffUvrInVHkjm+ddqkyIwZhcwgUKK7zKcA1Z2/0psxJso0r6pB7pR9eFTtfRSI
	3IwifaVcbpWM0IAqfQ9+rqBh+o883+Soh3YJJWMyS67OcLjgP+Kb8hLIgLyYK4SGoUp5v12WuYP
	KwMiOL+WvtNJnap1V6b8Ag2ZV1w0siVdVF4vJcoNhLlMC/n55dSN8ro6tG032iVCy6wa/4M/5aY
	iUvA7eQ==
X-Received: by 2002:a05:7301:9c90:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a57804f17mr2534019eec.31.1797420968336;
        Wed, 16 Dec 2026 03:36:08 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm952961eec.2.2026.12.16.03.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:36:07 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: busanna.reddy@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	bryan.odonoghue@linaro.org,
	deepa.madivalara@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	hverkuil+cisco@kernel.org,
	hverkuil@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	quic_vnagar@quicinc.com,
	stable@vger.kernel.org,
	stefan.schmidt@linaro.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH v3 0/3] media: iris: Fix issues exposed during decoder seek
Date: Wed, 16 Dec 2026 20:35:14 +0900
Message-ID: <20261216113514.4095376-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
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

On 11/25/26 11:10, Vishnu Reddy wrote:
> This series fixes the issues observed during decoder seek operations.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8

- Without patches:
  Seeking in Kodi (using FFmpeg's h264_v4l2m2m or vp9_v4l2m2m) caused
  playback to stop for both H.264 and VP9.
- With patches:
  The following scenarios all worked correctly for H.264, VP9 and HEVC
  10-bit (hevc_v4l2m2m):
  - Seeking 6 times, followed by playback to the end.
  - Seeking 3 times, followed by stopping midway.
- Note:
  V4L2_EVENT_SOURCE_CHANGE no longer occurs after seeking (checked with
  H.264); there are no errors or warnings related to "iris" in dmesg.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
