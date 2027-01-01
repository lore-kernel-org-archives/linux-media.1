Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840823;
	b=vhVWfpuKc/nlOUuE5pECcyM2aWBKNJ2UfMQdZgw2dYE0KwGcMTNRx407HaL7N2GpHcia
	 fqZWa3JTFK2fUj+QRdpf118jq/LbSOzRxbV8vmjG1Wp1dmDgFdxtKMX0T60EVWvOJhBc2
	 VY9ByAyzEDKdc15akW5Oya5vP6lbNGc/S6lMqywbgW24vwQMA9Ry/mnoGjNHca22X43fh
	 rPk+/wD0gARs5k3A3aw1SfSksriHgeBrg4pw3ukLLcr3ZACEWaRDVvzXzoAET/Sdeqn4a
	 u8J8/aX3Lh75ia0wUx6i4VSSV8/Aqp1p/mtqguyqg8erj74TRvZcPz4iFWuVHSPLEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
	b=Yihnl6OUu5aaWIdkJnOj/9Vv7ulejnEKD+QZmNQv7/uuqEF8///xk47D6Vq5eBAmPp3u
	 +csA6DaDcS9hbrn5sIFkiKI+3PSlLgUzDuKzdoKT/yXqi7TUFyR8TZQytcc85ExvjvmKP
	 zJj2GfTWBMor8yWX8ZWD5Q93rtElY4+/hQjcu7/veMmLItK3INuUm62miIHBSCsWj65kJ
	 VrzGdIFNy3zGX7OuJsMSFjfwTM2njw4S1QsLFVe1VMS3VBlKwTU3H4MbdUaa8nDrnvfvI
	 y2/Dm2GOEIERHHCRtskTgatyhy1Mx1jNJ6vQH4OzNiUaMdIfJFqCoCwxJ8G5dV+wAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppaIp5xn;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06064606A684
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 22:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06064606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppaIp5xn
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so55966455e9.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 14:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840821; x=1799445621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
        b=ppaIp5xnmCzu11rZzcOqy0qWULVzVJ/9o6snIUHXELq4Luj+W5vofDbJGEJlS28w/O
         elXqPbzVFXhNvGAQQPIONy7MXEwlNn+/Hg3FVKP1wJds52btWkSmOTR+68sgisfyOaT7
         eSv3Fs4tM6zymff3kwd/T5Reh/h5cd80Hyevm1pnMh+n4yksVqz+B0TG+8iA7ozHis/A
         500+pJvmcO8604RYhfkHBBA7V+TjXF4kOm46Snyyiswh86p+uYeCiHba92ySxSMJi/KC
         m1H3C11n1Og5QZ16yGWEGQ9FqCUxbxdLKnOXVxj+kGpYNqbwMRZ5JkwnN3XTsTZJdTRu
         OYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840821; x=1799445621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
        b=HecQK0nT8lDJcIIRyWMWpk2yug5DuTTlup61jJkwOdyCj6o8nErqq7kfYsnnDA6i9H
         NRqSFa//THv32MIZDSjDgWNUsxqTIq6N1bQ+ix9I230kQUoG30u9cxgquPmF1Z8PRxOg
         HvwY9UaGBgEOymj4X8SGUgH4NH+waN6REyR68CN7p696pJ9zlYQ8nw3bTfn/vySRnF7I
         SYe0Qacn5dVbizQqO+3DaRGnooj+7w/LbvmsZBGsj73KbXOG221ZFS0K37785ziQgeZ0
         TxvsZ78buQM5s2bwmRw/of55qchfpHExzDD9ie09mDwMHnS2K2IBPKHkOVOBaDkW7j04
         JFbg==
X-Gm-Message-State: AB4q+uHcH3ZFnsk7aMGVVGc1mhvFhCvk2aF+8xfhB4LT+abB++oG6y9X
	hFt5WsFZivTTsVXN5Ut2PVsHKOBoL8BNmZLZ/X+KHN0XzSQ+udZa7dB7m4JT4xY/
X-Gm-Gg: AZFdTZctJfvNV6qwBSmZedoAN0SrnuIcWD6Mncan9+kBWtxOCF0ms+1/wQWtdHTN3Op
	6N9q72zQ9ltsOh3MCmve1+Y3HfBY28v31jABCcftNwDq/byUZcgu3EvhWKtwtfCNlSro5eiDUHS
	vccnX5/veWuSmrtwCOJMuy0H1/rhrnOwEo7jk+qL9z8OHVdJQPVoQzcN2qvEIKg+OwHiKKdfgNz
	nsdVd2hFBeqUWVsoZAM4vvZY1eKlH1CeAM1PSq5PkxgVd08ltplSQ56IJZBGb/+ra8telY1RR8B
	wwsaGqiYiJ32tt5FFPynunHGOIaWz7hXJBo8jK3dNENAd97juGZ9zFLkb++fRQD8zPefqT357w2
	BK0Sk5g8tykXgUjvSNbHu6XMxzI/fwNVk0MSiP9VV4Wf7Hk3w4GCwKU3cyeaJfKRNwHwu/xp1zP
	KLYfgvPapnm4J9CnS0R1X7Zd9mya10oPgRrY+PbiFaQEpx4m2EeHQmVycNeBuEI/8NIdQgKwVeC
	zVu5pKjEt916NShkAe+SxychskXmbqCjGQF+gmFzJCgNpZXcjdn0I4BFg83Rvu+V5yKeTJnU2a1
	TvRmclRLnDaWop952a34HLcqi4uGCoLs7DIUixly1pucNAzgS4DahU4p5dQavYfCvDOnZ4/8Hg=
	=
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr423822515e9.2.1798840821340;
        Fri, 01 Jan 2027 14:00:21 -0800 (PST)
Received: from localhost.localdomain ([89.16.219.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm697769305e9.3.2027.01.01.14.00.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 14:00:20 -0800 (PST)
From: Stefan Dej <meteyou@gmail.com>
To: linux-media@vger.kernel.org
Cc: dave.stevenson@raspberrypi.com,
	jacopo@jmondi.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	jai.luthra@ideasonboard.com,
	hverkuil+cisco@kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Dej <meteyou@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: i2c: ov5647: Reset HBLANK on mode change
Date: Fri,  1 Jan 2027 22:59:39 +0100
Message-ID: <20270101215939.11543-1-meteyou@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ov5647_set_pad_fmt() updates the range and the default of the HBLANK
control for the new mode, but not its value. As long as the old value
is inside the new range, it stays active. The lines are then longer
than the mode needs and the frame rate is too low.

Set HBLANK to the default of the new mode, as is already done for
VBLANK.

Measured on a BIGTREETECH Pi 2 (RK3566) with kernel 7.4, each mode set
after 640x480:

  Mode        before      after
  1296x972    24.2 fps    32.0 fps
  1920x1080   25.0 fps    32.4 fps
  2592x1944   11.7 fps    15.6 fps

The bug was found while testing the camera with the help of an AI
coding assistant (Claude). It also wrote the fix and a draft of this
changelog. The measurements were made on real hardware.

Fixes: 87b2b6cef208 ("media: i2c: ov5647: Add control of V4L2_CID_HBLANK")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Dej <meteyou@gmail.com>
---
 drivers/media/i2c/ov5647.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/ov5647.c b/drivers/media/i2c/ov5647.c
index e1120ca688..998a36133d 100644
--- a/drivers/media/i2c/ov5647.c
+++ b/drivers/media/i2c/ov5647.c
@@ -814,6 +814,7 @@ static int ov5647_set_pad_fmt(struct v4l2_subdev *sd,
 		__v4l2_ctrl_modify_range(sensor->hblank, hblank,
 					 OV5647_HTS_MAX - mode->format.width, 1,
 					 hblank);
+		__v4l2_ctrl_s_ctrl(sensor->hblank, hblank);
 
 		vblank = mode->vts - mode->format.height;
 		__v4l2_ctrl_modify_range(sensor->vblank, OV5647_VBLANK_MIN,

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0

