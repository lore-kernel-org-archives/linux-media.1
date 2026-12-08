Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743458;
	b=gXiNnvc4k/rMIvD4i8nX8h0aB7Unm4AW06Us8+/H6u6dez+9+DUX53wpIQ36/yJVWMIh
	 n/s7GVDc07FoakLrt04c/goSGwURXNakAYriOcyRdu0H3k90sfBapNNwhKpKzJcusw9kg
	 EUCeO3PKOITxCjqYBkil9NkobAXaWYknZeAjAihJQ/FqQ5REdyaY+5LXycq3yPcMSqFhu
	 rCWvj8C23l7GAazPNSxQjbpIPbYrze04RjxS/G5HDPJ4zrzUZ8a+zUqfTavPVdQrbs5CY
	 lUpviXMYjwjbd0TPLIkSB+Yb5HTVZ9gGDZkfTtW43Wc9wOpUp2y+P4SINP/OpZmmP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Wyo6bxoc+ZN+G+mE59pe6yHdLECpVEbyLt5YCjH1CYs=;
	b=GannO1gtGwYqkKY1+76jeTBZT41zV6QxtPTEPzPX/CrEOWeqhF6i2wbd7tIwHWll7zcL
	 sSEoCSkt/nxjDmhbCWtwU/2pv0JmfvuBdTt4pGBP3zNGDYuWaQ6WjgRMYdr257Jx31jjk
	 8b3zbzzXTa6r/xlnTW9EuaR/uyylveRTcl5G6AHOW3fQv6909k5Az7GQchBNWKt/2OJL3
	 NUaOT/dnpUo9lEQxPorfts4QtRkWUr1MqqC3VTs63cifstlvBWmJ1zTH4tFlyO/C8O8vd
	 uK1yu8KspHcJEfgF5ZZGJE6OQUWyiFNUXYl2FAdPazTV6eIKLvnfH3QO2OAnC28WFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra3W9+MI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5D7606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 15:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra3W9+MI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso44635855e9.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 07:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743456; x=1797348256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyo6bxoc+ZN+G+mE59pe6yHdLECpVEbyLt5YCjH1CYs=;
        b=ra3W9+MIB3jP8fDBiljW8h+Gk8lXLq8eiYxS+p6se1W+G+Lh1fYXdRc0mM44u02YXv
         pfM7thqORes1Q2fN0Wm4XmudhlK7YFOSWsGIVU7wHNIv+DZPrTvET51rC/7evVlFNMcF
         D7i2JabBj526T5+Z0orGW50vWQC+aylwQ0V5xi5ZrecLVnO0oWeCfXE20sMo36iBIRe4
         gSjPVv4lWfvxhMtvXwUB7cy+nMThsgufSA7o3o5l6su6bY8UiGumcEdOQNGKZzTaQ5py
         xCojjC/PAwDVNnAtuv/mB7FX+wt4gIvHt05gVYD7mlHR+lxu+4b9KRFTJyPn6UYrAkgv
         otuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743456; x=1797348256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyo6bxoc+ZN+G+mE59pe6yHdLECpVEbyLt5YCjH1CYs=;
        b=EVWpbFLxJi67TeJqP1MoiC45Jrq55uhrUfpJt8LBPGriBEHsbUuF0Eow54wq5rEaat
         H20omxpyveLsP9WFVYIcNIVYifOLLYIwOZpcwPzgBGyFkP788VG5z1PEuJuoNiaG4xNd
         KBn3icPJXiZouhCOtIx4TQq21KzfozWENCGX+6h5BqeGTFj66HMMBIaHC99as2cnQPgQ
         P6iTuAUdctE3ew+B9nwStfRfOAlVZh54y7q/OtqRvZSr20lCxwSOTmckeoZfypskpd+E
         7AqRxWJciYwePodBMyEV7eQJLBhXVyC8TMz7KQZINdJ5R9ARgXLb0hrA83icP7jBu5nw
         tiyA==
X-Gm-Message-State: APuU4Z+kGF0DYcnZiKZfdKlj8N+htEr+3LtSjrxMEyAL2+nVHRrkfaQU
	pKC60z+xNrkBPWxtbMNGwWRpz7qMZdlLHFU3J/+1zvRsNmil5PPVZu/xCyxdIm+P
X-Gm-Gg: AZFdTZeUZ4251J9i2TNjYfwvEOTf//0ATbhlrJsenGEcIKvQPQf9kx2X3DiHJJ038Yc
	u1NUchLW5OSnbsEjnzCJjGhqHZb4HP62Xj1O+Id/A7i7IIto4J71aOrpwsznoCLQNZQZOICeZbd
	gzmy4rlCbFf7anb85G7ktI0FDm4YVXmXBeIz9FygnwWsNbzOew75KU78S4l8mTLMNyYO99MGm5X
	PkpGGIOHkvp/iasNmvuHZ4Y7tPlt/c+GpEPLFytvSn5sN1E04Ph6WVQIKuIiC1vDRrsGMohzp4d
	34N4RC3i32CWeOwhYp5lbEPreHAEWFrlv9jr53rIfkFoZ3rqy41g52X0PshQ3GeW29aTztOJnJY
	izex/0IuuaR4/4kguSmnbQy+cKPFC8N3iW8nVpuEc3nbc7cQstGUVYwmMnzT+y5qXek5dKOVT5A
	dJ6CEdr+VEL2L6x3NnQwGaukO0V4XLZzKCZ9ZTNQE8iiEbV2OU22uzMg2zc7aStGxSnD+zS/MfX
	XiovjP3GoKn8B3B/vJuo0lm9m0I4IT0+iBKKtwzmaj78+kmjkeU5u42PHmpXSU94a5OUR0Tdzu8
	zl5DHJtkWxTvlzKHOlfEuQ1U+s/hxxBvkWvjsnZzy5lqmz1JQBQbbFQJDz08W1Vl
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr285999005e9.18.1796743455770;
        Tue, 08 Dec 2026 07:24:15 -0800 (PST)
Received: from andrey-NucBox-M7.lan ([41.249.11.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm32259410f8f.25.2026.12.08.07.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:24:15 -0800 (PST)
From: Andrei Koshkosh <andreykoshkosh@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	stable@vger.kernel.org,
	Andrei Koshkosh <andreykoshkosh@gmail.com>
Subject: [PATCH] media: dvb-frontends: m88ds3103: re-enable TS output on warm init
Date: Tue,  8 Dec 2026 15:24:05 +0000
Message-ID: <20261208152408.65796-1-andreykoshkosh@gmail.com>
X-Mailer: git-send-email 2.53.0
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

m88ds3103_sleep() sets the MPEG output pins to high impedance
(CTRL_14, register 0x27, bit 0 MPEG_HIMP = 0; datasheet: "MPEG Output
High Impedance: 0: MPEG pins outputs high impedance; 1: MPEG pins are
in normal operation").

The warm init path of m88ds3103_init() wakes the demod from sleep
(registers 0x08/0x04/0x23) but never restores MPEG_HIMP. After the
demod has been put to sleep (e.g. USB autosuspend calling
dvb_usbv2_suspend() -> dvb_frontend_suspend() -> ops.sleep) the chip
locks again on the next tune and reports good SNR, but never outputs
any TS data. Only a cold re-init (module reload / USB replug, which
re-downloads the firmware and lets it re-enable the TS output) makes
the device work again.

Fix it by setting MPEG_HIMP back to 1 in the warm init path. The
M88RS6000 uses register 0x29 and the M88DS3103C configures its TS
interface differently, so only the plain M88DS3103/3103B case (0x27)
is handled here.

Tested on DVBSky S960 (plain M88DS3103, dvb-usb-v2, kernel 6.12): with
this change dvblast stop/start cycles keep streaming without a module
reload, on a MIPS OpenWrt router.

Signed-off-by: Andrei Koshkosh <andreykoshkosh@gmail.com>
---
 drivers/media/dvb-frontends/m88ds3103.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/dvb-frontends/m88ds3103.c b/drivers/media/dvb-frontends/m88ds3103.c
index d79b88848a8c..b639088bbd8e 100644
--- a/drivers/media/dvb-frontends/m88ds3103.c
+++ b/drivers/media/dvb-frontends/m88ds3103.c
@@ -1375,6 +1375,22 @@ static int m88ds3103_init(struct dvb_frontend *fe)
 	/* warm state */
 	dev->warm = true;
 
+	/* Re-enable TS output: m88ds3103_sleep() sets the MPEG output pins to
+	 * high impedance (CTRL_14, register 0x27, bit 0 MPEG_HIMP = 0) and the
+	 * warm init path never restores them. After a suspend/sleep cycle the
+	 * demod locks again but delivers no TS until a cold re-init (module
+	 * reload / USB replug) boots the firmware anew.
+	 * M88RS6000 uses register 0x29 and M88DS3103C configures its TS
+	 * interface differently, so only touch 0x27 on the plain M88DS3103(B)
+	 */
+
+	if (dev->chip_id != M88RS6000_CHIP_ID &&
+	    dev->chip_id != M88DS3103C_CHIP_ID) {
+		ret = m88ds3103_update_bits(dev, 0x27, 0x01, 0x01);
+		if (ret)
+			goto err;
+	}
+
 	/* init stats here in order signal app which stats are supported */
 	c->cnr.len = 1;
 	c->cnr.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
-- 
2.53.0

