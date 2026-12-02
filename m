Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216631;
	b=UuMPpttcepEs17jN6jhYWpMUnos1D4P6aJTAkXTwjnVq4v4wFCOPE2vdbWnPCxpoQnYp
	 7mnd9c0+7+QB+UHY5KFitTW6R5E+gVrHmUdQJ8wns2XfhejG+pkwtT7V/wtrwUuC2pYY+
	 H8wMzttwO0FwrRKTgc2+Axxvu/8TfMOy78gy79zwUUQjitmqjPsPqSysX84yXfsgz7edX
	 Y7pXg0iX0Mv5PcfAteFhuAm9ifGjjBIP6Ne9vQaGwffm8VcQhRFdAFd0D94839n6CKXtF
	 CgLfJx2mM4VVOJ+4I3NnrGBba5glWtAXyArsktxXliq4zHDOexCVYN3XPFB35QnuKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VrZzO1TnnqF25/Ep3IvVf/TxYyhu3T1jzJNgGkAbmiQ=;
	b=XQsAcmfciM4RAUizQPXQQDOqAHgrDFnIeXUjzHXqJMus/SKmsrNBOcBXzvlejuP4M/m6
	 4+wOLMy/XvsQHVN8gV4rkWaHa4uNbWn0PwhEvuSggL0DkUQFJlouLg/Y6zlze+W+wfS0i
	 T5njrTeYTpPyO6KCQiEUZAcNDKAXl0t60OharxF2AwRlwv6Q6y5yK123Dk1jw6B/krjvx
	 jgBXEtzHncjltsRTijuAXOjR0LwyT1hskBVz23ycMN3Dejw+79rMDC21/1jyWBic1Pq8m
	 JLU2mshT8bYqJlQBzYMoFhLjYamzWfobHfM2md1XN31LFA0hI9To7zHp6ujlVkk4gfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jurbanowicz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onqj8OzX;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4CA606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 13:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jurbanowicz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onqj8OzX
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso4145618a12.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 05:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796216629; x=1796821429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VrZzO1TnnqF25/Ep3IvVf/TxYyhu3T1jzJNgGkAbmiQ=;
        b=onqj8OzXDnpkHd0JAHlWOG3+oOgKEYdnIJPZ2x8QS+jgzZZ3s1U2xvHNjgiceRf9mV
         251AQrktVafRhdOKAoS78eTFYDOhIR3m8JlrIzFqVjMi3YIWkiuPM2Edi9rKJ886oTqZ
         sfo1l55JksexBAqD6th+ujzbE+GKnG0JgkXvh8rEsl4U9fVbaROGDNH+orVm/GsLwxPv
         PivL4/W1A3Qnv4/tYbyM2yjl4H3u2PAqQKPlxPhFQebGp8VRiKn65i+2+bxWjO5azcmj
         /V3GZqSJFQt+6vi4aByUMC9enB6Ukxs9h1i9r8IaaLgVmQZIZfwAjAXwkdsUxHWYJJng
         ydag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216629; x=1796821429;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrZzO1TnnqF25/Ep3IvVf/TxYyhu3T1jzJNgGkAbmiQ=;
        b=Z3T8eRQtA/6huurVb/wjTvjsLhWjYlvgdXIL/BttdX7AydkaGjp6/aGDmVej5YUMUY
         HBIm5PRRKPbATiCj2yzJfUxMVRM1jbVJv7YKQMDbMfP72wdjiAqNgQAXh/vGrKUZ/oSf
         Y4NXHoO9nnB0W80lmiC+nQiBCDXLm5MEy2cJADmSiua+d63MeNw9WPcwDMOwPQOJvUJw
         fSOybHIP7sBrL1pK9ze42clxq4kGvAEM6pY02z+jW7TJBiTh32anTKF2BSrGxdxeYZ0o
         1UQjeu3ztMuPUl2wZuD8MX8RZ3ObgidNWah79BPSTS7TF4LRaHh8crMPjxkJb/JlgDZy
         ndDg==
X-Forwarded-Encrypted: i=1; AL+hErH/jKlRNmnIutaolKBUSA5M7LGnu+kyVjhBkCOM7uozob04GqynpeGbuUORNjX3dR/YFteYFFMbOFZ1DQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9H7lF3B4NTPl/RNmyH0Ml9JOvsNaM6VOKRk/Qx2O4MGIfoBhuM
	fE3lgXMdtUYEAPmIRofh1OefaKYMxHN1NEx7VzfHvbSmoSFzmCm2dBhs11PTrs0IR9aYMDL+iu9
	xKNbsLLuuDsGrQAlBeFCAKfiP+g==
X-Received: from edcob24.prod.google.com ([2002:a05:6402:ca18:b0:6b8:94f9:d813])
 (user=jurbanowicz job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:4028:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6bb2a86201emr19234479a12.43.1796216629145;
 Wed, 02 Dec 2026 05:03:49 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:24 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202130324.1739821-1-jurbanowicz@google.com>
Subject: [PATCH] media: i2c: ov5675: Use fwnode_graph_get_next_endpoint()
From: Jacek Urbanowicz <jurbanowicz@google.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, 
	Daniel Scally <dan.scally@ideasonboard.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jacek Urbanowicz <jurbanowicz@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit c409dea36f00 ("media: i2c: ov5675: Wait for endpoint") replaced
fwnode_graph_get_next_endpoint() with fwnode_graph_get_endpoint_by_id().
fwnode_graph_get_endpoint_by_id() requires the remote endpoint to
resolve to an available device.

On the Redrix Chromebook, the ACPI _DSD graph for OVTI5675 references
IPU0 port 1, while IPU0 defines port 2. Because port 1 does not exist,
fwnode_graph_get_endpoint_by_id() returns NULL.
v4l2_fwnode_endpoint_alloc_parse() then returns -EPROBE_DEFER on every
probe attempt, and the sensor fails to bind.

Restore fwnode_graph_get_next_endpoint() at the start of
ov5675_get_hwcfg(). On systems that use ipu-bridge,
fwnode_graph_get_next_endpoint() returns NULL until the driver attaches
the software node, so probe defers as before. This change restores
camera probing and capture on Redrix Chromebook hardware.

Fixes: c409dea36f00 ("media: i2c: ov5675: Wait for endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Jacek Urbanowicz <jurbanowicz@google.com>
---
 drivers/media/i2c/ov5675.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov5675.c b/drivers/media/i2c/ov5675.c
index a86f7af7798d..3d83a142dc7f 100644
--- a/drivers/media/i2c/ov5675.c
+++ b/drivers/media/i2c/ov5675.c
@@ -1182,8 +1182,12 @@ static int ov5675_get_hwcfg(struct ov5675 *ov5675)
 	if (!fwnode)
 		return -ENXIO;
 
-	ep = fwnode_graph_get_endpoint_by_id(fwnode, 0, 0,
-					     FWNODE_GRAPH_ENDPOINT_NEXT);
+	/*
+	 * Do not use fwnode_graph_get_endpoint_by_id(). Some Chromebooks ship
+	 * broken ACPI tables where the remote-endpoint port does not match
+	 * the host port, so the remote availability check fails.
+	 */
+	ep = fwnode_graph_get_next_endpoint(fwnode, NULL);
 	ret = v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
 	fwnode_handle_put(ep);
 	if (ret)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
