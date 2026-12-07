Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637620;
	b=ZJT8BBdmJSoLJQX7HakLE2gg839uDXK/T0kK0r0l22qCYSlkIxzouSx5smRNvpV8olIo
	 /xOlgSkugNSHLcNPj3P6xm0GOFIp5jjk7gbZkwIin9VzAMd778G7L+azayqxOMgeq6gRm
	 iPLiKO/Srf5LeXpKpKiMeuQC9SfYB7mrrLJvFQMTRyKXmGFiikeD/ZJAgmPbuzNOKSZ5r
	 tYkSiX7B9VUKF6rG7yLLTLhgAZlSodsqoJdBvT62aXndsLlcKGnrFBloM7hhOci3TS8nY
	 Mv5Bx19go3kBHjKXze9ro+Bpy41dtEBjWbbxWAJG7g03Y5GNkXyxNhA6LGQYHocT9Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=1xrWHLJrw+D+Oi+2k1y0sDE/9ibjFiIDkHBTmkE7CLI=;
	b=dh3/MV0sBKYOOImHSEodK7CfY98i9gAmUkTs6hzdtXlpgwTZZf94sNt3IIohhlCWG16P
	 +OUJGVXqBsX9pT1KA4CW+VU/RLNa1vd8RWNpcnPjqlTeg6j5AzC4UKZhIeXI0Zmbm0I5V
	 NydRpWBFPAMRiRaGIHIwfYuBrHD46imu/ygxFt61MS3EkjUnkTE53TZ2mx3FXJFKfnmhy
	 IasNacPrUPAc/IRAsbcSK+no2B8WQI5+CFpe7NWXysNhNTT7sXw1H5zP32UC44I8GpMlh
	 w/D931v17kUGeRgEu2gi1kQQVPoKc5U1/Ux9QkxsGJnEE9z65hodOXvqHFBfaBdtS1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dW5ylOYQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F44606A32F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 10:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F44606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dW5ylOYQ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874781f6easo437425eec.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 02:00:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637619; cv=none;
        d=google.com; s=arc-20260327;
        b=VJXeAGnU0V2ocWIBb5j+HemHynBMMKSYx1iXmIrUTBycT5peyE4inGaKbO5QxIG/ch
         q72vcj+cgFh8FV6+ZT3Q/IqYI/tFaPGiL7QI+YqdGbnmjIpFPfiiwHVR7z1cSEwngW6w
         n9YFg1Fp1HHs+wMUdFO7X21RMF4rxHHNXpVWoS4ih4MFsH1odr1eh2Vq2x338ar7dpIx
         HwVmSnBwuNfv0pr4Dm8BtGYkKMOAwai/i2uM/Fi55uwz8VT4pzIbGnl/ctXsHez/5rdi
         0+Fn8w8xxeL0cTEblhCKkfeduLLDWziA+0RZkEldgIXjtPqCVP6RucAX1Amz9TV2T7Fx
         /oCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1xrWHLJrw+D+Oi+2k1y0sDE/9ibjFiIDkHBTmkE7CLI=;
        fh=Gna6FNXyY5LolU1wEyQNn7JJSJyNAcOsggojQofvDZc=;
        b=SfQjRuJ9B1ZzSaDY5cyTUw7y9Mfzym7awyng7CFnywSeAa5QUnTDrNMf6duLMyhU6v
         m1dXh5pNgwT09mrKHdIc06VPR9HuapDNlbaCvPnPprPHk2UrUhfVQzW+soYT4csAVCRY
         UJm+JPZ2j6Df/cGcvm3S54oLv8PMtnJyDeo1+WvA5t2B0IIGJxABpBIz9y2redvIfh9m
         xlX81rGMKriVzSutwnVh5r51alM4pRxzGdJneltpkm3zyOsF6D1QrxdKETFpOzS/7/K2
         DwqPSuHO+Yc99GSgo8X8AU3B+PoEKM3IKj73I5x2dXTYQCQ0qX1rKHDJty6Yc79xkj5o
         oFJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637619; x=1797242419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1xrWHLJrw+D+Oi+2k1y0sDE/9ibjFiIDkHBTmkE7CLI=;
        b=dW5ylOYQQhfFKdVB/gfEoMZEcWcEZcfIrbbWkJNVko9EtAB8Tkka1Opjdms+n2WNMb
         w9IXVWlYwPy7qDALVxYR48KGtmX1RRY6i3cZa14accSNjECK267ln1TMlxq3hbNy/33d
         Pd5e3jIxTozH1MsPahOBt+745HwSeiSMgFXXV+5id0jkQM0Np6UaOOmSJBVKaTxPcXpx
         eH10mQ6zeTYse0oO+WWOWv47Wm6tyFJqZO/wCiCaGEPrF0TtoAqUf5Yj6czzfpVnG5KK
         337bbbCzSeNOrqnxlwqC6oZ6ou+C7yMkqfcNk2MJbjHweVMWG+LRi9lXfKU4H88ecIOr
         EXUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637619; x=1797242419;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1xrWHLJrw+D+Oi+2k1y0sDE/9ibjFiIDkHBTmkE7CLI=;
        b=fQk33Ulqe6dv2TMxhtGJ4LmG2PY8FnXhkLr8SQ29mrGL3YcasDE/7Gha4XPK8BvhcT
         3kEY/bBBkf1F2Xa2ythwiySS3gAUHgqjX2sizJykY7wQUXeKJX0R3IQ5aWEK+iYfZPgF
         4eGbRZ69NOqg6sGIpPdhOCXuyiVIfst+Jdr0Y7m6rCT12nkkynrvpFcOOfVKcqFRfuPh
         E+OKdJKTiwP52hEznYEda8hhN/jvexBpZtCNPHyuSQQ+Vl+Nn1O2IagWKSRHgwKOZfOe
         gRtKHL6AT+Ewg6KTaJlaj1VrALVFiQqUEnD89eCCcaA8Nbx0c93G1riJ0d4lXPV929Xx
         auqg==
X-Gm-Message-State: AB4q+uHlbpJhymDx6asxkM9szCYSfHxmorbX20CSClFk/e/RW4v3aAVn
	17wCDiec1rjQUQmxwGyk0E65W4cunjytPrKz03BLlT7vZOBirJ3hK3eoP9wWkeqxGZ2qjHkS4mf
	Wzs6XrnF5brHtNhSZgqNlzKYYbR2OvCLCWVEksJI=
X-Gm-Gg: AZFdTZdeZZzd2QGEyqnWrwPI6cuzcVw48C/xiKb7MtduRxEvYU1B66WpL6yPu1Hz2G7
	L4P5iSI8SHOVzE0IA9Op4+E7ETOQwRKwmYXB4/s+m1M7tjbYPiM1+xOm5DXtiEVNfe/mhdKnwSY
	VRE8k27ea9XHqDn/K7ZlfFRxdYqUJPqv/RVgxlJEs+buaTW7/2j5j0yGe6UfbgY6JwRlj4SoP05
	T9RqM00ad8Uck2SAbGAT56OWpgGmaE1eaQkm30UM22iOtKhYEL8/QLL3NgIj2PVgnTag0C4fCG5
	65Uf9yeRXQ+4UutkESgfvpOcvSwrR9ItaUSef+8Ocw4UUTt0jicQxglAbtL9QW7DrKC4E7ebrZM
	8O+8uAB0/fHcAw9W8Wv/eocQtCRtpDbpuric=
X-Received: by 2002:a05:693c:8808:10b0:389:9ecb:135c with SMTP id
 5a478bee46e88-3899ecb177cmr3020681eec.0.1796637618414; Mon, 07 Dec 2026
 02:00:18 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Muhammed Emin Eser <ebotexo3@gmail.com>
Date: Mon, 7 Dec 2026 11:00:07 +0100
X-Gm-Features: Aa3M54pAGlZig_5JFuNAGfHBMMl8uv97keqfTPWPLDmCfMLiBa8O7Q2cZPPVVuk
Message-ID: <CAKMwXoShbVKxomuFx_g0A6trik60qTSUy2t4G3=AhYFtKo4eCA@mail.gmail.com>
Subject: [BUG] intel_skl_int3472 / ov8856: Rear camera probe fails with -5
 (-EIO) on Dell Latitude 7350 Detachable
To: platform-driver-x86@vger.kernel.org
Cc: linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Linux Platform x86 & Media Maintainers,

I am reporting a missing ACPI/INT3472 quirk for the rear-facing OV8856
camera sensor on the Dell Latitude 7350 Detachable (Intel Core Ultra 5
134U / Meteor Lake, IPU6-v4 [7d19]).

System & Environment:
- Hardware: Dell Inc. Latitude 7350 Detachable (CPU: Intel Core Ultra 5 134U)
- OS: Kubuntu 26.04 LTS (Resolute)
- Kernels tested: 7.0.0-44-generic and 7.0.0-1019-oem
- libcamera version: v0.7.0 (using simple pipeline handler)

Current Behavior:
1. The front-facing camera (OVTI08F4:00 / ov08x40 on \_SB_.PC00.LNK1,
wired via USBIO i2c-18) initializes properly and streams at 3848x2416
via libcamera.
2. Both front and rear cameras are enabled in BIOS Setup.
3. The rear-facing camera (OVTI8856:00 / ov8856 on i2c_designware.1 /
i2c-1) is detected by ACPI (status: 15) and intel-ipu6 ("Connected 2
cameras"), along with VCM OVTI00AB:00 on usbio-i2c.0/i2c-17.
4. However, ov8856 fails during probe with -EIO (-5):
   ov8856 i2c-OVTI8856:00: failed to find sensor: -5
   ov8856 i2c-OVTI8856:00: probe with driver ov8856 failed with error -5

Root Cause Details (ACPI & Clock/GPIO Inspection):
- In /sys/kernel/debug/clk/clk_summary:
  INT3472:01-clk (19200000 Hz) and INT3472:03-clk (19200000 Hz) remain
"deviceless", whereas INT3472:02-clk is properly bound to
i2c-OVTI08F4:00.
- In DSDT (CDEP / DSC0), Camera 0 (OVTI8856:00) is paired with DSC0
(INT3472:01) on I2C1 and uses VPIN virtual GPIO definitions, which
int3472-discrete does not map to i2c-OVTI8856:00. As a result, the
sensor's clock and reset/powerdown GPIOs are not asserted when ov8856
probes, causing I2C communication to fail even when reloading the
ov8856 module after boot.

Please let me know if you need the full acpidump or additional dmesg
output to add a DMI quirk for the Dell Latitude 7350 Detachable in
intel_skl_int3472.

Best regards,
Muhammed Emin Eser
