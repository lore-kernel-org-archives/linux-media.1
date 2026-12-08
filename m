Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755388;
	b=Paoh5ZfXj6IPZAlWTOA4MYyVHa8ShG7sjFom1tkD84DSVMuzvw1QSmlFF2Vc9nKY0ftA
	 165nULIvvJIJORrS6E4hClFUruVmqhZ9Q7LB84GvgWGlYUlGo03EKqZq14t71PZbkhcFO
	 uK7EPXZF+8WtMuXonQyBe6ibrbnFoS/btebA378MlL9LkPri5rg2g7hzASvEJC+whNZHC
	 UKiPYhlnRAojuIuMkRfAcmMsa1hhA0J40i7a7+gFeDw5bTz5PBZKz1Otz2pmEymjra+kl
	 lS2kS7F0C5F2YXMcQg0t6AbHR6LmOu+BAdbdTF8SBGPFBcONIxKRNa2YibpyHJZ9BjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
	b=DzAIKukro2EB0UF0pI6qbE/V2WxaykOqllXnnsafA81k5Q/N5txX792HA5tm56VecJxz
	 2JHQ9HObW9oxYUX4ZaQskF9eE1+/FTcNmcMf+BnNmKXcTspLObjF4yXrQtygvoH2Xi5Ec
	 3WKkkcyJ8ipi40mLR1oFigpvH4iXqYfUvRe07GPVjEcgpxG5YcXoeymDKXhWlDXBfU+nZ
	 MdNnRMEQUV9WLkYu+gdIUh+2vXHtlREM+44a1NJmmsWP9+vziYo/h1OMuLOpGD0IRlPcF
	 j/vNytQxNCOakP9FqHU9ozHp26GabNvPqHGyj/6XPOW1PF4elWv8AMLZ6RwaoxhBDxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zROAvrey;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38A2606A333
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38A2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zROAvrey
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so165250f8f.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755386; x=1797360186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
        b=zROAvrey+VO8T3x8A4kN3jem31lrulRAZuzMiAHtTjCw1J0SdFQJ9rYGaVPPaNIU6A
         G/XsfjFyYT5WQnLhNp1LVGSVqTL71D0g/mvWWWR1igE55HMV4Vrgt2VSrsrwdfwlw3zh
         dZLUVzSTutF+E21GgZixUmCEQKrlsozNxfc+h7+wvE/Y8ifgfIMK0+L023sf07h7iQ6D
         G4EvlCh/HRJ4Rxlcf2MfpdbPh1k3uUoNCaVj+ekFKFaosaEWdYmrndiCJvIiFdMRO8ir
         ZmOr11HTmScVXIg4IxPZZWpVhZLKxYnKLqHQWCiC+xohcroCsel3GXwUrcQibDLztR5t
         4TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755386; x=1797360186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
        b=Da5c8W1n4SytNcIa2wEuKAs5ouMME6bXhFF/LpPi/QHwrLY/tDVuoD8cox4g1ggqJj
         rkT+8yIaN9yIKOOl2T1Mn9SdX2X8tvAqXSYZ4c6KFhX4AiImnh2jQDaM3tCUY9Drx+L4
         D4/2DQQaDiqGDeLBLYCr44n8bnoCrYJ0IFKMsrXDKDJ2TWcGjisuZGPL8+6JWxNPUTrz
         v82/A6/k3PaZjoMzE+lS6EmGbxAOkvGlMz5E9ap5l7DYEn42j+Ph6TrC8VGyyS4C+OgI
         G3Cw4rwBCB9Mpgtyit16r/xOYpYJ/qfPsSqNlduLfKYJrKeyEvX3KjBhr1J16ciE5yvb
         kxJA==
X-Forwarded-Encrypted: i=1; AL+hErEvHH5w9uQ23Jp39D5IijqO3iu4WKzwDxbf180hkknn5oeqhDga1lYs86Ht6++d5T2wg3hDIqeaouutlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhJL7ZY15Vg88fUZWZo5PCWxSPoAi8hBguYbD+GolykVTlw81i
	ZMgzqNkMLGQ9Gv133h47iGXx6pClk06htHWvNcuoiumqRqKYs2jVXfOK
X-Gm-Gg: AZFdTZd8lMDGV/mhu2qTWEOXPLRFMOdBMZ5w57MVLuzj3BJW2qAEIn8dtBolU5UDvsi
	ui8ppu6cdmxDSN4JyMJTHHRvmJTJdXEGMNeQv6wm5a4KkoOoyOs57PjNfs0nfSqBRFevD8h9Ld4
	jP05UG2BJj6gtR61ruD/4b27BlMk39Ar9qJ8OP8v0Jfmn0bPn5BZSYGBASSnjddr7TVSUJ3ReYN
	uIc06z8h2pYNrpXenSIaEh2ggdNVHrKrPRweTqu4Vq8ZwOlp2fyWxTIPIIxpqmbS5AJbuOas3xF
	P31cqWiXbb8cQoubKrzEtPywJZY+hcYDbmjeeXRcFMQbnkPsFwAYkLGzqhwzZokbPAgYu2eESkH
	zwgtAKfq4pSdYi18FjyiTKhZp6akYpJB1VI3RVipDcP6swmTljDfMjiRouuizSDV1PdtFBKtjYE
	FcgSX3ShNVmvCnhDiyQ2Dy8d96BJHJcocYopT+GckP3OiRFJpRX1p4gzL28DXT24UHqWy/sYJWi
	De/UV8DKhaxKoFrUAoKpxTryG5MNbLtpFCcgOL83hqbGUVvq93OXqf7Opserq7tJdiAZ701NnDs
	WTH7cclsSGQ9LtlGld7s9Zn58Xw1EOESYYmND7NIFfvN1V6vhneQ50dmxRYSJb1NzXzxyenZk6x
	hgxzBn+UaAWcn1EbLOzKCYl30oSJPsmUNVo6MrYhTOYc=
X-Received: by 2002:a05:6000:4545:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4e04aa168femr270078f8f.45.1796755385927;
        Tue, 08 Dec 2026 10:43:05 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:05 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/7] media: iris: decoder state and teardown fixes
Date: Tue,  8 Dec 2026 18:42:46 +0000
Message-ID: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

This series fixes problems found in the iris decoder while making
hardware video decoding usable on a Surface Pro 11 (X1E80100) with
FFmpeg's v4l2m2m decoders in mpv and Firefox.

Patch 1 returns buffers queued before STREAMON in the QUEUED state when
the instance is in error. Today they end up on the done list from
start_streaming(), vb2 warns, and the next STREAMON adds the same buffer
to the done list again.

Patch 2 queues V4L2_EVENT_EOS only at the end of a drain, not with the
LAST buffer that completes a source change after a seek. Clients that
honour the event stopped playback after seeking.

Patches 3 and 4 fix a deadlock: iris_core_deinit() and iris_pm_suspend()
hold core->lock while iris_vpu_power_off() waits in disable_irq() for the
threaded interrupt handler, which needs core->lock. The deinit case was
hit twice while unloading the module (a task stuck in D state; the
system had to be rebooted with SysRq). The runtime suspend case was found
by reading the code and was not reproduced.

Patches 5 to 7 make the source change and drain sequences follow
Documentation/userspace-api/media/v4l/dev-decoder.rst: restarting CAPTURE
completes a source change even if the firmware never sent PSC_LAST (it
does not for VP9 and AV1 after a seek on this platform), restarting
OUTPUT aborts a pending source change or drain and resumes decoding, and
a CAPTURE buffer that carries a stale LAST flag is returned instead of
being lost.

Testing, on a Surface Pro 11 (X1E80100, HFI gen2), with the same changes
applied to a 7.3.8 based kernel:
- mpv, 40 consecutive seeks (keyframe and exact): H.264, HEVC, VP9 and
  AV1 (1080p) 40/40; playback across the loop point;
- Firefox, 12 seeks and a loop: H.264, HEVC, VP9, AV1 (1080p) 12/12;
- decoded frames identical to software decoding (timestamps and md5,
  120 frames per codec) with patches 1-4;
- with patches 1-4: s2idle suspend and resume while decoding, paused
  and idle (9 cycles), and 20 runtime suspend/resume cycles of the core
  after decoding; patches 5-7 have not been through suspend yet;
- this series builds without warnings with W=1 on media-committers next
  (arm64 cross build); it was not booted on that tree.

Not done:
- only X1E80100 (HFI gen2) was tested; the gen1 paths touched by
  patch 6 (SM8250) were not tested;
- patches 5-7 bring no visible change with FFmpeg, which already works
  around these sequences; they were tested for regressions only;
- an AV1 720p stream still hangs on seek: after CAPTURE is restarted the
  firmware does not report the source change. Not addressed here.

The problems were traced, and these patches and messages written, with
the help of an AI coding assistant (Claude) working on the device: it
used dynamic debug, kprobes, ftrace and strace of the FFmpeg decoders,
and ran the tests above. I reviewed the changes and the results.

Ramon Jesus Miranda (7):
  media: iris: return pre-queued buffers as QUEUED when the instance is
    in error
  media: iris: send V4L2_EVENT_EOS only at the end of a drain
  media: iris: do not wait for the interrupt thread with core->lock held
  media: iris: do not wait for the interrupt thread with core->lock held
    in runtime suspend
  media: iris: complete a source change when CAPTURE is restarted
    without LAST
  media: iris: abort a pending source change or drain when OUTPUT is
    restarted
  media: iris: do not lose a CAPTURE buffer that carries a stale LAST
    flag

 .../media/platform/qcom/iris/iris_buffer.c    |  4 +-
 .../media/platform/qcom/iris/iris_common.c    | 65 ++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_core.c  |  9 +++
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 +++++++----
 drivers/media/platform/qcom/iris/iris_probe.c |  9 +++
 drivers/media/platform/qcom/iris/iris_vb2.c   | 12 +++-
 6 files changed, 121 insertions(+), 17 deletions(-)

-- 
2.43.0

