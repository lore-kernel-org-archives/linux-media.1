Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999898;
	b=YRL3btIz0qKDYeZhhJR4dTN/LlGA9/86jn5IRclLXDRHLAqkprEuDOCJeJLnOl1UKWkr
	 D9bESxZiBfY5E9//DpRkxdBsFCWy6gnHrH5SYvNtHba9L2C4gOqSLQaQ3xoNRHzKlXoEL
	 K8vCLTyV2oqc/7LH3wvxljZlplkjdO3yR2xkCebKILh5bLMFurv0A5bg4wtOIfG3OfGpU
	 MN2XIMwVJiz3q19z7ukJKkrgbWgVRU4boL4gfro5+aWgfnXSoMPt+1RmmMB5VM9VQj9bd
	 scX/EFOZsAlHHxAu9d5Gur8buX8AsBDy8dzIVobezj8n/w4lHH7QLm+lpdaqEO+Szow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
	b=yFsnfj6HmlNVdFMNY1c662NVgAmn3f7f4F4KVTMR8NWce8eoxUcWJfsDwf8GWBmJWB7/
	 2M/KhJxoNoazdOe6pVT29mTD/y6T0gqnsmdl+CibuJFdkWjgX09jNg8K52cjKpRvwTdD4
	 iQMj8aWvJv7siajGAxST3QRJhw4qezZ23xw/WlsKS7CJbm8iB5MGS5xYDyTz5ebf1CVNs
	 EPqe7hgltxVEsNXIF/La0TwJLG5Kxj9/mUVtDXwDbmuiosA8YTz7FWStMFdirfxhgCHg+
	 nvenQTLyrpX5qcOokMRMiE0FJoUY3fSOuA/RRa/PYhx3vfhgUFsVRgPqtn90sgsiNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Jh1ZwU;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB45606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Jh1ZwU
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso561410a91.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999898; x=1797604698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
        b=B+Jh1ZwUNIZBaM4QINAlAFYByID9a7CcdNEBUOSefLjtwS9ukIiNOHtbe2a3HDbejt
         jp/uBcltOX2hVdwXeCQTX+YdgODiLCedVxrpaGTfgdkjoOSJvh7sJMfvavIzpnXTqRfl
         3EtleZNtCkUj9WQpPjy0VF/HNkPG5uduaVviPAtQ2Ja8cpPvdUfZ++fQHOFKUsgaBhWd
         tplrgXzDTQd6VjxsAk/EX1pHHYi1gkdtByUJvUDKfGRvxEdeBZN3e7WtVdfXQcy875J9
         I0przdHAeHBe2WbzhmSw6zlL5isp8e5f6F1wPXzxjXqwTFHTKIPwPmNGDg+QdK0R4EH+
         eyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999898; x=1797604698;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
        b=kEgTjDUbY2sHfCYWBIGMPa9zLwtKCnINKjRM0r+KSiMxsbPjqjUNOejuLcpWL1AGEV
         JUN7dwwIxCjVZ7rDphkRqd6bRAyVg3YLqzrXhw5bVwWQKVZEfYFB1dN/TS6/+lc+95VZ
         LoyykJprqgfn1BdJjj2wE0n52kCWnEWgsbilIDqx9+B24IRTQtrhKbja3KCfMxLG8/Q8
         9KVoST87Kr0zowIKmE5TC0+n8L333kBU9UPgtV8rfSehThKbH15FW2aVYpfc4+6eyshk
         oMkgSeF8kIkAbsnDTZ7dsY0qPFtBPdLXWsHDjhmjucqM5tAX00uOUEIOTl8zJjDhAfHs
         c/0g==
X-Forwarded-Encrypted: i=1; AL+hErGsNoaWNYvIPOiZaR8L5pDcNU46ujCYBd+KUxWf7wuj1OzqDn06VoadNJNpp9O0HEWHS4gdaQojsUxrBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEEzxfhGUe3TcwmzURJjqT6iJyk1c4XrSoIKcSys3GDpR88Hh1
	kAWEaipKo5n0BAQ61D1zEBVmYnBomTLFQpUQxSE6iBUAJtruYAYNICaS
X-Gm-Gg: AZFdTZeegZHjbKjg207rFn3XaDZWPpcDac8nUAdJzNRpPGJ0nhm68P34Qu5TBtEw5TX
	t80i0B+fxA1YWjBmFU0qXGEVMWlXXhIiTAbWi2qBtyS8SlQ6aAa1mdT01dBIrEklRqWgU04gX5i
	Q+hHL9XdsnaH62WQc4X2kQ50997OnsWJFafo/NWVWAL/WZkmn0ZNdDI0mBL/gQ3KHzTZpipl+U0
	iJWet3WNC7B6EQOfXPmq6mpkKce8Yr8nhKmqNiggnEBrQuc2kK0F9Sa+H94uOuxfyLy6M0EVH+C
	pRl9SzC2j9rWKy7ZjBMMDFCvbwnc9B3HviYKc+8w63ypkNWADqO5ZuiI6BkD5boYJRanh9eYEGe
	u+l+oV2nkUirp2C1oLW+7uCyuigoYAUfk1C2hnDkD82wYl9zef5Hq65gImIPJPrXZQpYKcjgcjn
	txtprOfxwkExyHoeypqTgRA21XgJoxgafSndPorV1TxG6FHH/tDy48sjN/JiS8Vq3CP3VBcjeiE
	/ABBlQf3r+oAQGVbIyA/0RqcompdgkL6ShrUNKae/FaVHCrnxUZcYRv06TkV79jPlGh81yPHQAS
	xyaCfIFjXVR+vQSXwwH8fPqhduUzMWU6XWE=
X-Received: by 2002:a17:90b:588d:b0:3b7:e56e:49b4 with SMTP id 98e67ed59e1d1-3b8ba7e6719mr2283751a91.51.1796999897489;
        Fri, 11 Dec 2026 06:38:17 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2045170a91.2.2026.12.11.06.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:38:17 -0800 (PST)
Message-ID: <6b1c0ad9.05085ab2.56b0e.a841@mx.google.com>
Date: Fri, 11 Dec 2026 06:38:17 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Stanimir Varbanov <stanimir.varbanov@linaro.org>, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: venus: vdec: fix drain and restart on SDM845
In-Reply-To: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz>
References: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz>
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

Hi David,

Bryan asked for sm8250, so here it is: Xiaomi Pad 6 (SM8250), Venus
HFI 6xx, 7.3.8 based kernel, both patches applied to venus-core/dec/enc.

1080p30 test clips, 600 frames each:
- ffmpeg h264_v4l2m2m, hevc_v4l2m2m and vp9_v4l2m2m decode to the end,
  and every frame matches ffmpeg's software decoder. The same is true
  without the series, so the drain path does not regress here.
- GStreamer v4l2{h264,h265,vp9}dec with a flushing seek in PAUSED
  before playing (start at 8 s), then seeks to 14 s, 3 s and 11 s while
  playing, then play to EOS. Without the series no frame comes out after
  any of these, and EOS never arrives. With it, the first frame after
  each seek arrives in 13-28 ms, and EOS arrives.

Real playback: a 720p H.264 HLS episode through playbin3 and
v4l2h264dec, started at 13:00, seeks to 2:00 and 20:00, pause and
resume. Without the series nothing decodes, and the decoder hung hard
enough that the tablet needed a forced power-off. With it, all four
steps work, with the first frame after 0.53-0.80 s.

There were no venus errors in dmesg. vp9_v4l2m2m logs "capture: driver
decode error" about 30 times per clip, both with and without the
series, and the frames are still bit-exact, so that is unrelated.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # Xiaomi Pad 6 (SM8250)
