Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307187;
	b=zQpDbBY9LuW4Ri+Z2IdhH/Y2RZof3O+8w5uqcoboGyqDDOT/t9leub4134rXxibQ0LQz
	 +THXjR3Xw5wj0hPc1YkPptIg/6iuNuE47LXDXYhKnCHcbDmZwoC9MSoTyKTBREKbhWwYP
	 NYqTKcvM2qnhFxLm1shco1guz25LRvIwkPrPAXgYXku+hyc9/t5KIuoVPdJytyEkOACwy
	 KPacNqVnfA7dxiJHAJvwkzfl3P7AyjwRs0WjhwJClhEE1Z++/0856ex3v9cUsX9SU8XWX
	 sgiuXOykcuZSLwFsNEz4oHBMeUFYiRSFfCYFkphX4RJZ6dw+JwNp+Qeu8Uj/6pXhCQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qssur+tkpZuYKaxYnk7KT/t10UfDNJAorVpIDkzEDvA=;
	b=Mvdek0MZVh0F7WUx3xSyIyTebNsfiFZNvyqlKZAS+UT+waiU96WzPd7MiRwlMD60lEL0
	 kbKI09x5x5fk/rQWQuH6Pfxh+gv6peFM3OwRY45Zvh4LdjzZ9w78UDDlluqyL3YC7Y0q5
	 /bYbL5uNu9Iqvh5NShUOeV40mOBNl+j8S9y9xMytMv5lQuInAXYZnIt7a4S0ZjKY+U6/k
	 RYdyBUb3bxLUm6cwCfiKtyvJcFJZndHYqVB35TFmE+8LyVJxQUPbx2vIEgHuGk6AF6jtq
	 +EEPqHu/FXjqKjA9qdfJ/3mSYkH8ilnEk+fn/ego0TSOPekXgKZs/Eq26QM8u4kaKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ylv0/KaB";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD21F606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD21F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylv0/KaB
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49083b985d2so941832f8f.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 06:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307185; x=1796911985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qssur+tkpZuYKaxYnk7KT/t10UfDNJAorVpIDkzEDvA=;
        b=ylv0/KaBQYK9UO3/grlQELH7caRc4BNddxCxJidQKvCa+oDTi6iH+BSyhX6pwgfwsq
         TWIpboSaTUDmHVEDYXkEpPFuZs8UaXMYD5EbI+yNGR4kbdaRSDw3uCF22GbSIZ42mJGZ
         biPUvevPcGLWdQfg728Jh82TmbrPY7Q6Hg+wNntuDs+6vrG+K4iq8M/n743MqlhHQbcP
         QPfQ3K3GFQGqgKsBKy4BIDessl6n7E0Nf26rsGNJi6KhTGJCJn6u9rLONXXEYpn0xBRx
         wDLaAU3Yuvuh01PiKDlnRE14phY0qjDM6ww82dq1f+DL49JbzbntekZuZ3DBDBS7VWYB
         h0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307185; x=1796911985;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qssur+tkpZuYKaxYnk7KT/t10UfDNJAorVpIDkzEDvA=;
        b=Gv9FaeCFEc2dA+Q8VyVsj+7M50ezBit+EZnDNKLgUXArLr3bJum8FwNLHCT1I/suD2
         6a702h4NVinUF6ol1tEVCU7va+kLMoKM1Ipm9jnM7ryICpqtLmQIJPfAk9ID5ND+iZBM
         KeVAzcpkTxwdRjGlQjSyqrGsiH08NPxs3aVzcR22K1/lMsjKD0SbwvT7AIdpZW5OphoV
         s90siU4BB2Ir8Cas9aV7G76GQ6jLsnwnuwV75xmWCCwJJL1L6TToifufNEKD6dt7RoX3
         9kqISnP9Bti0D1yQS2LUN9ZBW8QhaPGymrpO0ZGsLr2kH4lTbNNOqkExE/MOVpqhWyGn
         fXlQ==
X-Gm-Message-State: APuU4Z//mOcbLipvETiVcUReS1OA1Wj6OCgwATwWYwkwFxMsn+ecbnZ5
	GZp/eAgq63IWrkRqO6AO6NqrNLwpnq4TUKtiQ+6GR0gw0Bg4x+3kzvq1zi2cNJ3E
X-Gm-Gg: AZFdTZecRgjQmcVzymh/DS9i6OkCgFxn+nbQDMejylYiTpEhiqGXx0IuhgqZlvZIyjQ
	A4A0vZGB7ZtF2G28XMtthiJmYTj3ijtTPOJisr2W5EbsqoWi9HY/L/TIe8eEkO9eIJ6UY7rYwNO
	RxfMZw8qd2ZaZ0Hu7WX0fDW6pCyJqta+eDP2xxDrgGXr+CmzjdG3XkwAawJmRlFMJ+3vXaGhi53
	9swRmEsmqLd9gm+LeG+bXjD0GMGofY9hApftT0gCg0DZx2t0CqCy3nKqPMyVfjVYvs4FEtG66Zc
	+KX8pnLdx7WSnedSH+4Bs5mghynd5lyAbzJ22EQdZpCzVo/JfZ1bu19QuIR6XbhwECVnLpheecd
	g1EgisePJgy+9hK0M3ary2gryMdcsl/cBoCZP6dAw4w8xw5kDAXGclQ4bJC+1CEEHYIXMIzoWrl
	NzCc+GOcum+JNxK95r1CrWf+9mvbmuo0WAvN5QDWPx3cRWBejsgR/oWcxz4F1qhbkT7xi6m60Tz
	XKRwn/8Kh/3IAHz8z1KrXp5MF88WodZjE1FKoYFiz7XFgeDWWJJfzuUxq1h+5AcXK4T14WeXmPK
	lWeq6+902vvPYJdrHE6g21aCRSQDVV57fI7Eh3vJ1g4hS1QOa1htxkDnHkl23SXs9aQ=
X-Received: by 2002:a05:6000:290c:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4cfa9915e1bmr4039548f8f.4.1796307185113;
        Thu, 03 Dec 2026 06:13:05 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm6460162f8f.59.2026.12.03.06.13.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 06:13:04 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Antti Palosaari <crope@iki.fi>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] media: rtl28xxu: require both TDA18272 ID bytes when probing
Date: Thu,  3 Dec 2026 17:12:58 +0300
Message-ID: <20261203141258.37538-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The TDA18272 probe in rtl2832u_read_config() reads two bytes from I2C
address 0xc0, and the comment says the expected ID is 0xc760. The
check, however, accepts the tuner if either byte matches:

	if (ret == 0 && (buf[0] == 0xc7 || buf[1] == 0x60))

Tuners are probed in order and the first match ends the probe. The
TDA18272 check comes before the R820T, R828D and Si2157 checks, and
the Si2157 is later read at the same I2C address and register. A
device whose reply matches only one of the two bytes is therefore
taken for a TDA18272. The driver has no frontend or tuner support for
the TDA18272, so frontend attach fails with -ENODEV and the device is
unusable.

Require both bytes, as the two-byte TUA9001 check above already does.

I found this while reviewing the driver with Claude Code. Not
reproduced on hardware; compile tested only (W=1 and sparse).

Fixes: 5cf6631e52ac ("[media] rtl28xxu: support for the rtl2832 demod driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/usb/dvb-usb-v2/rtl28xxu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/dvb-usb-v2/rtl28xxu.c b/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
index d2957e4bf..b13a5ed0c 100644
--- a/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
+++ b/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
@@ -501,7 +501,7 @@ static int rtl2832u_read_config(struct dvb_usb_device *d)
 
 	/* check TDA18272 ID register; reg=00 val=c760  */
 	ret = rtl28xxu_ctrl_msg(d, &req_tda18272);
-	if (ret == 0 && (buf[0] == 0xc7 || buf[1] == 0x60)) {
+	if (ret == 0 && (buf[0] == 0xc7 && buf[1] == 0x60)) {
 		dev->tuner = TUNER_RTL2832_TDA18272;
 		dev->tuner_name = "TDA18272";
 		goto tuner_found;
-- 
2.56.0

