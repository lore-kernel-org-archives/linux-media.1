Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846417;
	b=GYUyEZ0SSvxYz0quEAEGxrgsFwj9whViaNrrfRHvnJYA80QKvGCtagT5hAsml7qOGahV
	 jnzmaMbjKxC4+sKNt7/AFheuM1H+UJLp9Yw2T5VOTaMKZhL8P/Fss33WwTrfd1WrKYSl2
	 Y/wF+wytaXMo+j8eEOc7KZF8necQmouUSy9yoKGUELJklSzpE9VxPQoNRaS2CfTEMmZ3N
	 ttlaFw1Vt2gqsXkZQ6GP3mK/Y2c4qbdHqg3A27IjmDpREJiSPGKkIOY85UDpkqetCVOOc
	 JimG8D6N8R2Bqd+kgJ3jEh8nTOuudOTrn69297xuoqaYs6Qcc5ayv1I6DI1/nWrbJ/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q6Jb0Ozp3kw+lC76uozxt69jAMhe1w8oqbQW1/v0kcM=;
	b=4aM07sjq8rWctqspOvLZWFW18Rw446brGddhrZAXbsyc26hVsVtwcBMzZXH4P3qwQ02C
	 /8qWlWpJ1JzJBS/oooQcaFtd8wg99xrgq9uHUqzAK1U/jDUHP288C5YLQFSlrA7YHpfoD
	 YA4LX5HNcF8AiliOMNVb49Clh+bJsTdE0FeNKqJjZ34dNSngoT3Gf/OJKqF89fq1okZK/
	 FRrPi8TjIaeGSmufmsCLPuJaHp1oUvKPhW7RXrqMkc1xTxrDroODuCqUe+2LICC3IjSfI
	 oZYJhRsB39xHswhnIPNxLxbIoS0ylTk2c+rbSBhwidSWkh3j3arq1LWPpIfyuuwk+vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1a38.nl;
	spf=pass smtp.mailfrom=1a38.nl;
	dkim=pass header.d=1a38-nl.20260707.gappssmtp.com header.i=@1a38-nl.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Z/KvJ9W1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5087606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 20:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5087606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1a38.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1a38.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1a38-nl.20260707.gappssmtp.com header.i=@1a38-nl.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z/KvJ9W1
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2498631c88.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 12:00:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796846416; cv=none;
        d=google.com; s=arc-20260327;
        b=Px6pjUyKni7NRYLzWG29N7eYX30s9wmG4oSUFNhjASKlZs8NChOBdiDnsQ8Qm7+AmK
         aoGkpmI9u8sk0HhIKYBVtVv5MkYBGW2RzCc3i/S+flecSs+b3W1q2i0Qgl9DY5CRD05h
         mP8NkmnbEP4pTzzZIdFAh8A1dzckcaTAGHPK2SdFv57jPi2SM6Ym2Q3WRLp4cHXZ3DpZ
         99k0YJRV5GGDksiyxYyoUbrR+7XOVNaq8cDLCWpfe/c5F2mez4O30/qQJaXhRDddG6A3
         uy30kB7lf1G49YdtL+PosNtqnkTuRhoBN9qgdoWletenfZFVZJzwLIFzzp3PuvmDaUzm
         dV3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=q6Jb0Ozp3kw+lC76uozxt69jAMhe1w8oqbQW1/v0kcM=;
        fh=BHNlE2UqT2Kp8KvAs4hFKA9p36BzPItdULgB9uVIsyk=;
        b=SE2irubYRE9ZMsFNNxm7VOT+b5WihUuCmOrnBehBCg+7ft6x9TgSdEduQdoLB/MUmm
         YCQdowNmLaTV3Ihr8p/WVF5i+syJ2UeB53WSyBRJAEONZGZPlPwadMQNbVbrMDfjEu89
         5rU8Y6bsRoCKOMKguX32hZskR5VNSqS9JbXa+F9MK5JtUbm1VwDheiOfh4WQRpgg6Csx
         kmeGU94YAxQemKGABauoaLDAWFtdPmCaBNeh/nLFU6XssIAM1pOgvaer2NX/Jbs3Bmvx
         U+L55u0Gie9NatyPSazyh4KpJgwXKI6bQzpZLaay08IT5ceHoXpmi0FTjiMF8kMV+m2e
         NLRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1a38-nl.20260707.gappssmtp.com; s=20260707; t=1796846416; x=1797451216; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6Jb0Ozp3kw+lC76uozxt69jAMhe1w8oqbQW1/v0kcM=;
        b=Z/KvJ9W1f8rGBiNmhxFfzDEtf1civAwZaJSPyug6a19ujo7iVzuRAuhr6gBsgwgU/R
         53WEu0mg630Z5cK35IV1Js9cgRNddV3YNh7Wocrf4nj8HwVr386aan5U49dkOzZhOgB8
         5Shp6+mSQVSqZlfJwuqjJ8rtml7EVSqDdkKMIxyfMHg8u5kWaqOrFlgfvyW4SWVRd4EK
         JrbwquHx49DwmcnaYVjjSZhdNICauBYCr8cpBfoMOuTKqI4eaQHHEapxUgHxB+s5UdUq
         yX5u1d4CsuQrhUEX0nby5uIaXcdwAJcqTYfeghrPWbN43efqDvqpy4p23V5gzYRZL1Mc
         ODow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846416; x=1797451216;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q6Jb0Ozp3kw+lC76uozxt69jAMhe1w8oqbQW1/v0kcM=;
        b=FX7NmOaYLXVGCi4F68ZL+7eYI2Mxl8ySvVpgW+cUp+44qTV8zxsvYhKWyQCD3l963k
         53ant5Xd5yfZXWUTYf5+sipX/RdgS3XGo+f5rlnEg/ayWOXqKFNXTMxMMg0Oj7hGzWY/
         GjG04vPwyEsr8O5HQ4Sgz7YGwKLh+HR5+GzgwgsBpXPoYB7scThBZhuXFl/YaeUjcbQu
         X/kyU617gkQ7ACNvMMm8rTFxirvDhR3hcsJH2nzE4hnulYC03hGOwQxM5OMq9wsWI2Px
         5ZjhqCsyvA7hGJiQ37PhiK4YVKQWR2gjcATVhLJBbHeYrLnMW85DPHDsEqvOAJszgHTK
         FIoA==
X-Gm-Message-State: APuU4Z/UqmPuCEuc6EAZwBcsSB+StMG/FuTb7PsRMIMUPlml4kGwdIms
	/iQN8NOQOwp5rjRUW5EjrEX9fFTLsUvUAQxNWgXBYmAn7oUTW1VLUR10RBtHMAap3xFOrts5rvq
	6Gnwb0uVt19MYADYA1YSudnzkfMWMnWr9Uek9kbF4sBKw3ia3VzKWQ8exNw==
X-Gm-Gg: AZFdTZfISwoSj8zaa79bg0J8udasNaSjicTvZp3NtXLKpMtXdIKMX2CsYYOmtqOM0/J
	AEcbAMqPQYMHb8Mw9fz5y9sTWz9rXEi2lBCJfkbIlnHg6JzENrEpzr4hNni0buULKYHEEAiIQGL
	Owwkna22apWeG34ZKvc9Q7IZHuZ8M0QMa3UXjpyPhIRB0XAkIIVdkZ2n2ciBkZIJLUGZuJXTywO
	JedIq0ibi+xJYpM+5lKksXnFRlk42kDydQKRQHxrj34VOVqdhrGrKfeeJAvjeMZ5XoYey0jDBQU
	Ubzjju+N6f7QUe8ze8ZEbeZ27o9Mt+2krRBKnCakUT78E0ebTDDR9PuD2ewDPqxylfNFNw5GVMF
	ZqdbqhDwuleZIUdqrAeaTnl/zrmskzBg1ZjXD
X-Received: by 2002:a05:7022:b053:10b0:168:3243:c911 with SMTP id
 a92af1059eb24-1b5fe886811mr3468209c88.37.1796846415372; Wed, 09 Dec 2026
 12:00:15 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Sam Burkels <sam@1a38.nl>
Date: Wed, 9 Dec 2026 21:00:04 +0100
X-Gm-Features: Aa3M54qDJNs3Y9NIA0ruwhhxGO1BhKquvGxhVKvFbGlovDvmGRvryRzqP943154
Message-ID: <CAM738iDi-TAMbeckByvC1PfNG3p1FxjM7FTHqC36Sg5vyqW-RQ@mail.gmail.com>
Subject: [BUG] intel-ipu6: no frames from ov02c10 behind IVSC on Dell Latitude
 7340 (stream stop time out)
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com, bingbu.cao@intel.com
Content-Type: text/plain; charset="UTF-8"

Hi,

The internal RGB camera on my Dell Latitude 7340 never delivers a frame.
Stream start is acknowledged and the camera LED turns on, but capture hangs.

Hardware
  Dell Latitude 7340, Raptor Lake IPU6EP (8086:a75d, hw version 5)
  Sensor: OmniVision OV02C10 (OVTI02C1, \_SB_.PC00.LNK1), behind Intel IVSC
          (mei_vsc, ivsc_csi, ivsc_ace)
  IR sensor OVTI01AS (LNK2) is disabled

Software
  Ubuntu 26.04.1, kernel 7.0.0-48-generic (distro kernel, not mainline)
  libcamera 0.7.0, Secure Boot disabled

Reproduce
  modprobe -r intel_ipu6_isys intel_ipu6; modprobe intel_ipu6
  cam -c 1 --capture=10

Result
  No frames. Same with raw SGRBG10, libcamera's software ISP and Intel's
  camera HAL. Same with intel-ipu6-dkms and with the distro's own modules.

Dynamic debug shows:
  STREAM_OPEN_DONE
  STREAM_START_AND_CAPTURE_ACK
  "stream on CSI2-1 with 2 lanes"
  STREAM_CAPTURE_ACK
  then no SOF, EOF or PIN_DATA_READY

On stop:
  intel_ipu6_isys.isys intel_ipu6.isys.40: stream stop time out
  ivsc_csi intel_vsc-92335fcf-3203-4472-af93-7b4453ac29da: failed to
switch CSI2 link: -4
  intel_ipu6_isys.isys intel_ipu6.isys.40: stream close time out

In some runs, but not all:
  intel-ipu6 0000:00:05.0: too many consecutive IRQs

I saw no CSI-2 receiver errors, but the journal reported lost messages, so
some may be missing. Forcing sensor runtime PM to "on" made no difference.

Possibly unrelated
  At boot: Direct firmware load for intel/ipu/ipu6ep_fw.bin failed with
  error -2. Reloading the modules later loads it fine.
  The log also has "GPIO type 0x02 unknown".

I have not tested a mainline kernel. I can provide full logs and the DSDT,
and can test patches.

Thanks,
Sam Burkels
