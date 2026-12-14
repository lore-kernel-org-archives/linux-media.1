Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251518;
	b=JI9q/deftCHzRedUbTpwm3woY96DBYqlolURFPHMRcO/zsB2mmGwlbzFB3hOCgd/hhOT
	 d3+JkxI2paPxJBH9fEZAdabC9fAAOq5P6h6wCCCKOzMf9jEK3LTt0TOjYxfcKIIG4DUJS
	 kCSnHsXUuJLpsyDf/WSm+FZMxJwqmtuJ+M4OMF5hsrp6IPomS/9OAnjtB7ecs2sHucNQg
	 Xc1D4oz/dlehjw8u8i8qTOXciDaC9Vc0MaxtAIVq/hwftwZMOc8FgvW2Rzm33LNl3cFBR
	 zlmJtyIPEFgsglIG4WgNRcnKaPhAp5k1jozinLwTVY08dofzjNFXnopE2yZC9h0TZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
	b=OP7Rp5NTgM7fK+7BcFyKumGTY1sgxkCbGWt13f64cBVNu9UlIMm75+sDFt0d12gqKvsz
	 VZ3koHMLrmbBEkbBe30rIB5jHbLePbcQlZ+rtkKa+vTuB9KmI06mjEx1Y+jwtAUV4NZ67
	 JQQK/0UGlNWPt9VNERA+aLU37BF9qYWdS0TlNsFWKPeQojJ4IoSOnZeAMXv/sYpiDKcbm
	 9qQBk6RdqWNccDVP6u678dJ1J2kEIXRbabsYIV/7DtvROhXvo5V0E60tokclYGneotJ33
	 o+9FzxCHC6dPZnvTPTaS3WXgo0h67Zi6yaUeC2KRARtt37r6e/d2cJKF/WhpGdLa9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkNwUaS5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B8C606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkNwUaS5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso4977727eec.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251517; x=1797856317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=LkNwUaS5+trF8Zpq9OoGhZb4dq3PjAoUMo9opR1NW/2CaTs2W+rjthwY2sufCtYA/z
         1RAVoX0PFxXVpcRrmSPbsWUBwUbNM13sZyo4UMZNj+e5Hv3NVnwvC1OR6iubEw/NHId7
         mNsLZMHa4Gxg32TnQcdJ3ylAZAwYmBI5OYC1lIhOgRKr5wkMx54qMssvrvD3pNiFCJCu
         I3eX4vKVOBFYhQ3SHNha0YhwEHFzQhhnaC0qNME9MCFdQXRXpyHjpkW9pW4SeuMvqi1m
         RpoLiNHNzgPWZ9VQmhhLTdW3q2Fh1MIT6zmGlCg0wJYRFYe8sva8+tbKQEeQSgaRifbY
         yr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251517; x=1797856317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=XD+6JM6HMWqlq1/lRgjD77GFf9DCTskDcPPwTKWoxr0bP71GTMo3MrN0xZmO1VKeIR
         2/IsORH1kQHraIkbM2ChlWo/8pyrpT2igzbgbg8AGXKB9VjhjvHrowEOacThP2IS+0/5
         CJjpLGH3F3ICup7fnFeceP7pc8aV4Z7XEXuepk0xE5rnq/rE0PIGXhCWglsgihNxjtRS
         o3YcCi7NklMhebClhINM8usplOEdaU7fiTVBd2fQuow+JZK/Mdnf1OTJeAhRJqqvObS1
         Ij9MvqRzBJOwy3gUpIX+RPKyehnZrIX2aXvMmTAfl7VPBqB0vKRowgZSMCaftkJeQqDj
         GHtw==
X-Forwarded-Encrypted: i=1; AL+hErFfIwjCV30Pgk28LoRc/OAw0bGim7785G1ocKohn7o1bDHiBzkK5/X3AVIOtcgbfbFD3rfMijQHjcNTlw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pEwv0NC4pREmRiFB00erxdWfsbHSMzqCTAp4IqjnsQNz3VZ5e
	yDsfWpbuTv7chJnheFqPc3uMxY1cR8SQLEQGyFeD5BwQXAjXcDCAOwyTe24QOSiE
X-Gm-Gg: AZFdTZcK7QGnWPRtazJTZ10pJcEbWnNhU34FhvXskAbpo/f2wmC4gUCd1RqPCY7PPMJ
	clo783cw+gRJk7jWGWuCrO7Ao6Br+ieVktlSOSY2EpmYLYJo2rdRKVDWXaUIWhOaMFVqLX+5R5D
	QXdjIkXMxymqU97YAadXuSpgPmtC2iscnOI1uXZzpSga8kWHfLHNPfcd2C/WpeWJ3QjsIvWhgwk
	LtatlL9xqy8jWwqjbm/IzmQX8J9PxofJplv61vbW7O3n99IA0cnBTkQ6umzyUlxzYHmL2pJg2dV
	imzexgGMQSOAmzmd3+RhnpIppJwEgKbNTX4HBYrk3894iM56r+fxKx6pAX6o6GdBzfE7csVFvBy
	SR3f4brbUy0QACH857xrtkM7Y1ktXc0Ft+6Y3pHSZVL0awA2tej3LFGJip0YKThWU1WY7iW7pPK
	WBKiTwjv8q/4lxdj5sW6p8ODjpoZREba5qBRsGxNldpA3qBLVznxcxkNO2qZHtERnXn6l1CB7RK
	5C0vwvVwgs8MjexTNN78VQH0X6YkgyZmP30mxSNhQmQ7g26Wbe6hN4zAl04LCYDVKAYbOufehP5
	/u3XoOzs5uOokNzrodvblrD6xLtB67RFzZEZ4GvMxf+ohGgpPkPC3OxsE0WvB2KnVqaogkMGo2F
	e5n9ntK5LNmJ6BFh56CJM
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389fc97a7c4mr7794722eec.33.1797251517345;
        Mon, 14 Dec 2026 04:31:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/7] accel/rocket: Fix teardown with a job on the NPU
Date: Mon, 14 Dec 2026 12:31:21 +0000
Message-ID: <20261214123125.1896111-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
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

Hi Arun,

I ran v4 on an RK3588 laptop (YourLand CodeBook), v7.4-rc6 with all
seven patches, rocket as a module, NPU at 200 MHz, MobileNetV1 through
Teflon. Patch 7 needed one line by hand: 7.4-rc6 allocates rdev->cores
with devm_kzalloc_objs(), which I replaced with your drmm_kcalloc().
No KASAN. Each client alternates two pictures and checks every output,
so a job that never ran shows up.

SIGKILL during inference, counts from dmesg:

                 kills  job timeouts  IOMMU stall/paging  iommu.c:157
  v7.4-rc6        10        8             25 / 16              7
  with v4         40        0              0 / 0               0

Clean too: unbinding core 1 mid-inference with one client, and clients
opening while core 1 binds.

Unbinding core 1 while three clients have jobs queued is not safe yet:

- Wrong results with nothing in dmesg: one inference returned the other
  picture's output after 3.2 ms (a job that never ran; 11.7 ms is the
  floor at 200 MHz), another returned class 802 instead of 653.
- After that round's rebind, brcmfmac started reporting SDIO errors
  (-110). At the next unbind the SoC wedged:

    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    mmc0: cqhci: timeout for tag 0, qcnt 27
    mmc0: Reset 0x4 never completed.
    mmc0: cache flush error -110

  and the eMMC never came back.
- On an earlier boot (NPU rail at 700 mV, left there by another
  driver), the same case panicked:

    rk_iommu fdaca000.iommu: FORCE_RESET command timed out
    WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    Workqueue: rocket-reset-1 rocket_reset_work [rocket]
     iommu_detach_group+0x24/0x40
     rocket_reset.part.0+0xb0/0xf0 [rocket]
    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    SError Interrupt on CPU4, code 0x00000000be000011 -- SError
    pc : readl+0xc/0x20 [rocket]
    lr : rocket_core_init+0x1e0/0x360 [rocket]
     rocket_probe+0xf8/0x1e8 [rocket]
     bind_store+0x7c/0xd0
    Kernel panic - not syncing: Asynchronous SError Interrupt

Both times npu1 failed to idle as it powered off, and the rebind (or
another bus) paid for it; in the panic, the reset at unbind had first
failed to reset core 1's IOMMU.
I stopped there, as it takes the board's root disk with it; I didn't
run the same case without the series, or narrow it to 5 or 7.

Tested-by tags for 1 and 2 in replies to them.

Thanks,
Weihong
