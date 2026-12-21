Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828621;
	b=Zq+PPUS8uQMKjJcb1ScNI4wkiNT1+/aXwhSEeUEnnzokO9cyPcSZiwJuYN+vP1b0Ebvc
	 vb5yo5X5kl+7RhU3sY/zlJAPPNfnwWj6oSfzeVbYCSoyXPF/GoDTZvmhcAe6RMsAu4pXV
	 HYmKfNVJ1SxrrH+HuiXuzmjz6QnnLS4Mi2m0G5ohD9fpxH0p0ZyTejtHhTVjqpgKTV/rA
	 xrYr7NfnPoMBWdnGY3Jqn9/KN6oNkecTkc5CnXXTFwe9rFIsP2OH7/IwVIVIqWaohJTTP
	 VlgMzvGcIpht662TYaUAnVzWCLET9rFNpLgM9dgK6/5xk9/PLyvE5rN90Dr4cBtiIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
	b=ZrlYzZdFZNB/+Nz06AANyMyX8oRxmEeFpIAVn87V+n9twEfAko8GYQn8wEBSQindf+Xs
	 4jnDYZud2BYY5hwNv+zW0+ckHXyl0vzedjndKKJmXKfn7GSKzU3XbAxVn++wR4YBeAVPe
	 QsFqrIVnRbX/gqkRJopDtrjEVBc3Yi/zwCTjMxQPyy0JIHNpM7s+P2CbInOV+1zdSro2d
	 RSrhpers6WzImxrW+2ADbnOlPOd12LKYZ9Rjy4g3O0EPrxgPx38lR7MyQL97rRSf8HeJQ
	 /r3hbEUjR2zfAIljiPnFCysgsPV8RKE13xmG6d0vFOfA5h5HjWiMXcdj5EY7rv4cIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwKhBvFz;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63688606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 04:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63688606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwKhBvFz
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2779176a12.2
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 20:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828621; x=1798433421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
        b=CwKhBvFz+38xQYqTkeLo/KGSA56xHn025N2h9JSFE1+ss1HZhcVczm3+v849G0oEyy
         TnCAUA+bw2LjExvWwazmD3P67aygfCeWIysLzKNTm6c0adyvW+LnpRik3UWCaf4u/Tso
         qQT5yXHMlkdNHrBmlhP98DZpe0D8FAyIGvKDiprfOsiXw4Ga2Bc+0aXdu82+cWOi2Mbt
         VV51GtIG3VQcJf2MNKTXbDtbNA7BLQv7Y6AIb8q4F6uH4tBFm5YyjJMc0tmBQ6pBwydM
         huLJ/uCVFhDZNytoE0LweLJJNa6lzJdwlDRHqtU7I1hUF+zLan2Bi7XdWi/Gsri7phTE
         mFBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828621; x=1798433421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
        b=2oS/SgE5qxNcZQHhOahy/6kBipz9uQdS5fOvghmDL+WowqnW9r1vaMyn6YOrY6Eeux
         rDthZmJqMusvCG7y2UK8Q7h6dnWGTqUBYhnGrOWt2EZoebPgokq5eIBAnB57mCp/r4Uz
         ggHWMaPjfekBbUW++y5SkvwiSNTtL8Kvpek3FEcouv/wvQ/GimdY+jDQMwJwVF2Ni4u0
         vIdkf5VRbrbEQ6EETby+5K37FbaiBb6EigQQR5wbGHhb1Juvb5oAUCtyUsy3cHKmGoD5
         BqvIs9lfPWbJ0qQJxacXzoiVQjwTH2zdLPVYcVizMbndkVZhByD+E0vv7SqxbbfIhguN
         dSHw==
X-Gm-Message-State: AB4q+uE+8eZ1ApQFnQgoEyiXTMgUf2C4sLf0lQzzc0ov7n11VnD4zfn3
	FN+sFyDZASyasa0RFkgfQN46hrKm9eM4nkC6OXcTnMhM61DAdDX3Yqa9
X-Gm-Gg: AZFdTZdO2LEQL0RtwDMLySrnNtvyLIEuZ3mwadLQ0eRJWE3Q4cuXoQThgi1UYyMhiJo
	/05q+s60JgXkFi/ZJF1CQowHuA6tIxgcVhzw+nhfEt3IveUUog8XLrsbtKoTcTTc5R7JZ3sTHuv
	mD3BzYYHB3SjmqPCnyX0ReFXzvT1VwtI2JU148zT5zS/mz8oy86TxD9zC01EZsAhawjDQj1iDg1
	gd4Y2ApZQ/NYnWQXNPhYbLMuBGMsn/tHmrogMxLRdNDQ8GAoR07qlBbx83cXil38Lpm6HBmBOp3
	uBbxPwohkkhdBAjpujYDNfq7jMtl2xCspV+mqQVaPgaSu9iQMGZVtN2dc84EKdvJveWqsIH5/0k
	EI2lvub2XCC28VFbq6K92hDZJqN1lUll42WmU/mg0wX76CGVb+GVx8fGBitAXh0DCW1AI147LNV
	EFG9YDRn1LlOcCrWg4m7Me8hGWLoDGVbH+1QK2tD8aInlVb1pmVT/DIsKbso6unhHKJFcWZ4fTP
	m28PaTO1ll6L7HyXoCVRT087K041Ys3hRuaFr5X7fNFPm9HvHLk8DFVd5uXZjiXE7kZn6e6XwsL
	IaGszT0SIwAD1l8m8sMWLizN8I9mb8LASIw1FJSIxQ+DOHxJKyfOElHR+d/gz8ur3KiYt0dsyX9
	lkwta9vg894sIy64MhZbq2Yj3N5YwUp9fy/s=
X-Received: by 2002:a05:6a20:a10a:b0:42f:cdd0:a023 with SMTP id adf61e73a8af0-42fcdd0af1amr232474637.19.1797828620491;
        Sun, 20 Dec 2026 20:50:20 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm4322261a12.14.2026.12.20.20.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:50:20 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: coda: Check the payload size in coda_jpeg_check_buffer()
Date: Mon, 21 Dec 2026 13:50:06 +0900
Message-Id: <20261221045006.47263-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

coda_jpeg_check_buffer() looks for the EOI marker by reading backwards
from the end of the payload, up to 33 bytes from it, without checking
how large the payload is.

The OUTPUT queue sets allow_zero_bytesused and coda_buf_prepare() does
not check the payload, so userspace can queue a buffer with a payload
of 0 to 32 bytes. If the buffer starts with an SOI marker, the search
then reads up to 33 bytes before the start of the buffer. If those bytes
happen to match the EOI marker, the payload is also set to a value
derived from a negative length.

Reject payloads that are too short to hold both markers, and stop the
search before it reaches the SOI marker.

Fixes: edc16cb1159c ("[media] coda: drop JPEG buffers not framed by SOI and EOI markers")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
I do not have CODA hardware, so this is not tested on a device. The
function is only reached from the BIT processor JPEG decoder, which as
far as I can see is registered for CODA7541 only.

What I did check:
- A userspace model built from the unchanged function body with ASan
  reports a read before the start of the buffer for payloads of 0, 2, 3
  and 20 bytes, and none with this patch. Buffers that end with an EOI
  marker, with or without trailing bytes, give the same result before
  and after.
- Compile-tested on arm64 with COMPILE_TEST and W=1.

Found and fixed with the help of an LLM (Claude) while reading how media
drivers use the OUTPUT buffers they get from userspace. I went through
the code and the results myself before sending.

 drivers/media/platform/chips-media/coda/coda-jpeg.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-jpeg.c b/drivers/media/platform/chips-media/coda/coda-jpeg.c
index 835225383aa1..9d97f8bcd43e 100644
--- a/drivers/media/platform/chips-media/coda/coda-jpeg.c
+++ b/drivers/media/platform/chips-media/coda/coda-jpeg.c
@@ -244,13 +244,17 @@ bool coda_jpeg_check_buffer(struct coda_ctx *ctx, struct vb2_buffer *vb)
 	u16 soi, eoi;
 	int len, i;
 
+	len = vb2_get_plane_payload(vb, 0);
+	/* The buffer must at least hold the SOI and EOI markers */
+	if (len < 4)
+		return false;
+
 	soi = be16_to_cpup((__be16 *)vaddr);
 	if (soi != SOI_MARKER)
 		return false;
 
-	len = vb2_get_plane_payload(vb, 0);
 	vaddr += len - 2;
-	for (i = 0; i < 32; i++) {
+	for (i = 0; i < 32 && i <= len - 4; i++) {
 		eoi = be16_to_cpup((__be16 *)(vaddr - i));
 		if (eoi == EOI_MARKER) {
 			if (i > 0)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

