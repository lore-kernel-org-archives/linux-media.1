Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061887;
	b=XDsQQ3szDgV0ER608qSIuCQzw9LbBrbadVrOrc/GahVlQ4GMx7un1AHfkIkhpuZhGCZJ
	 /UfD1Jh12hAaM0P8NNiANSvljS7gV6FEcALW0ZvhC3INZyYXMajgA7aKsfjlqQt6ZiCG9
	 OXCmPIqhGgYVljxEF2Az4NAk66h87CMpdkRYpuT1LXmOuDMJAeIEI+OYjRUTvFiE55ze/
	 GoNbIH/kVDr/+2UoMbzWYtVapiY9QV+b2tjz7M+3bCNWWIvmYFil6vlJzkaEnXPC+kM+M
	 gF+m66Zxlz2sRJ6CKGFDV54eufDXsY0ccykDn4RMO0d2J5Pq9r3wNCXTngmgedloMPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RfnDCzeBGDorMenFPoLprouK5yUtqN8OOddqa8oZK+Y=;
	b=VaX7UpNewufFG28PUy3DgDleq3HbHEKcG1KJF8yHHnUwswYnp9HuCnFmyuG+7aDNaBpS
	 qy7xUNz/6FUWHVkVYmUVY3Zl/5xbnAM0o3CPU3Ip+kgaf6sYTk/HORQwlcG2Rydy3iLN0
	 HiV/s7E8YsIA+7oZwO2O5LygYv4grnm4tqpCNI5c2qvm+J9lY6ZNY1rJIwolougnN1hyz
	 2xtV3N39QajYkaaIGsGFq4iiGEW0X2rHS5jyl39Q0I8is3U18tRbqX9WubdT6znlFb6jw
	 06uW8JyNW2a0cjotriz3EWOXJxg6UC2wtL8j+SXqEAvcHsIeirm4Yfoa5eoPwWB72TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz3DO595;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9839606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9839606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz3DO595
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1792030f8f.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 13:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061885; x=1798666685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfnDCzeBGDorMenFPoLprouK5yUtqN8OOddqa8oZK+Y=;
        b=fz3DO595k8NrrH5oHHOsngmuLnieFj9VFQQJDZ8pwwChg9o2YT0ne0WmSnj1iOH9zX
         CZsmK9TlqAaULddMJRMIiknoXUDPYWyq33kGl9tYygeBL+AU8Lf3LqA3tgSExRwdEMKV
         X57cooDIL9iAkVY7rsc7A5rWSL+XRtlBjhFz1S0Axlwzshq9VRen4ucWpKg3exrA4U00
         YtWjHGF/s+IzuLI0EFl0p2Z2S7hmDpZqqpuegBEQ/voCh66a4ldaRxBvcIswB8Jqao4A
         Dp4gCAJn5XKnOgjZeDhHjJC3rHNx4bvhGzd3INKYk3yZzQfhmx6u25eqJJoxbgqL9kfy
         C5YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061885; x=1798666685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfnDCzeBGDorMenFPoLprouK5yUtqN8OOddqa8oZK+Y=;
        b=UB1lSkqO2gh+b1pu2MQD25j00Di49l/VYwexzQGa6cNf6pOT1YhLJO92I5HkoJL+Le
         dg5KAzUe/iUILUjbGT4bEBt+CMfnYjRd+gw2A88MMxmy0Dxh5sVhNbcRabAmM/QmsKzO
         k2NTR/vtzxA2Gno6pgshHjr30d8SRVWvFiI1ZV6XtxQnb1zoS6/p6+ViEQzll+jfXwVw
         1cHjyD1yxM+l9XEqsv0T41x5dnec2o86bKH+SjBQQZOjoHeaynUlku692fyiz3q0uuWB
         s3SEkIq8Pkt2oOtvi+kltuQnZR9keJDcBqtdU+adeO26XFjKrFZ/wH1gy9di4goEgYC+
         suug==
X-Gm-Message-State: AB4q+uEp6K4pYqDdNqCacApvqmeWSbALPwjdOnYR8V+Wj9VuW25qYcYE
	Gkcw8LznzHOOrLCZ8t4sarXgmOexycXWT54e1Wk/0vYO1n1N8sK3plE=
X-Gm-Gg: AZFdTZd6OJOB1coCkqH+hm8JXiwXpbBHbFWdfLTVdNUePZG1i481ZnV4lcwj0yGm8YM
	zu3OPFxzbGeRVwXbYOVZ5ycDVESWNxjfBnSmuWenyHbbzabltLxGaBCSPMBGASEc2h+EfTpbfsv
	rbcHVFIG/TZqbc58KrQGGdVLXj+E9SkdTDmxq5KcjSV4L723fQjKJKE6mvSZ0WtGvMf7KxehTde
	n+kVTIfKb4WGBNQS5rlrKrO0NOSS1AokydKUFcnUh1H+IheJwsD/V7EnqIEaFGuxizB1X7N+yHc
	epoV7BgpKQrY4EAez3PtlO67rHNO6lpgasS5Hqk01CBPdZ3cZkzsWVZmWpQJtO1zH66RZKxHMtq
	XBBV6YPWcctgoV483y1/foFyuBOyq1oI1DK4DqpalZzmic3Pfx4LcdgTSuzaivjKs/z2gOsFlR4
	mYt0k5amgf7umWVaySoyXSP0HcUg6gvdueU8gh0CS5v9IMIzViawvgKFz6I9AYswE62T+ClDei8
	0XTIYgVMzVh4S7zGEJax6jmCWhWyDT5v5ILHGm3mHs01Q4Mz6LgnXthtGr8lsjCLdOyKdKlqVIx
	ggkF6k61n1XiU/sQ8jiL0HvuqugrhTJT5WEDoNyzoA5myCDvvg==
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr115100005e9.16.1798061884830;
        Wed, 23 Dec 2026 13:38:04 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm159562405e9.0.2026.12.23.13.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:38:04 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] media: ttusb-dec: validate PVA packet length against buffer size
Date: Wed, 23 Dec 2026 21:37:55 +0000
Message-ID: <20261223213755.410532-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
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

In ttusb_dec_process_urb_frame(), the PVA payload length is read from
packet bytes and used to control how many bytes are copied into
dec->packet[] in state 6. The length field can indicate up to 65543
bytes, but the destination buffer is only MAX_PVA_LENGTH + 4 (6148)
bytes. If the indicated length exceeds the buffer capacity, the memcpy
in state 6 writes past the end of the buffer.

Add a check after computing the PVA payload length: if it would exceed
the buffer size (accounting for the 4-byte tail appended in state 7),
reset the state machine to discard the packet.

A similar bounds check already exists in ttusb_dec_process_pva() at the
processing stage, but that runs after the buffer has already been filled.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/media/usb/ttusb-dec/ttusb_dec.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/ttusb-dec/ttusb_dec.c b/drivers/media/usb/ttusb-dec/ttusb_dec.c
index 825a3875989d3..a2f2ca0fef779 100644
--- a/drivers/media/usb/ttusb-dec/ttusb_dec.c
+++ b/drivers/media/usb/ttusb-dec/ttusb_dec.c
@@ -703,10 +703,16 @@ static void ttusb_dec_process_urb_frame(struct ttusb_dec *dec, u8 *b,
 
 			if (dec->packet_type == TTUSB_DEC_PACKET_PVA &&
 			    dec->packet_length == 8) {
-				dec->packet_state++;
 				dec->packet_payload_length = 8 +
 					(dec->packet[6] << 8) +
 					dec->packet[7];
+				if (dec->packet_payload_length >
+				    sizeof(dec->packet) - 4) {
+					dec->packet_state = 0;
+					length--;
+					break;
+				}
+				dec->packet_state++;
 			} else if (dec->packet_type ==
 					TTUSB_DEC_PACKET_SECTION &&
 				   dec->packet_length == 5) {
-- 
2.47.3

