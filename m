Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630619;
	b=KM5PCt3OjjJnQH70wo3gV5g4uCJeHNakYnXunObMftryLOiPiOxOVrbLhd2//gv+liOu
	 mLvUH1V6SFwlJ96E60cIgefs5GQz44ENEUcgQdpboszeyjoOLniiAAzrx3gNV1cPQM03g
	 cTHoLMbVN2+YDRBGyzbz43uwCjD+5mGByxMGL/IlO1/ARQgdr3rQmRs3LFEdliCH3sD4B
	 lK4JTDTw8IKI4J2+PwPdJ/NM503i0XHxzMY3ge8N3HHVSae/sArgX7Al6Vdnuz4kY4bhq
	 cFWkmSRhCSJo6m+D7BHbIeWDmTt3iBxIsjvguYVLfJLi5nbqgFWb7lLPo7zmggoYm6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fvrUfP8JunZzuziY7nBUEwqkeACwYaWtBAJ/evzXjAE=;
	b=WmnKhVEVvZegjEhbUPX8bOd83SjMJpimmkQ5AYIBOsaBpcHK921UGQFgmqi/U7Wo8kgN
	 6YWjQAmwWKrEywr1Mo89iktLjR8dyBDwdsS7/XVpALCgwnu4QMGYAF0gJQgNShOEncfRO
	 u0Nex8G2d91PEgT9S6dB4EoCws2k8MiNtn/VSaly5NgRisZpQnr55Bt2GjRt4hrlNHmVt
	 ug36w1BOwtVxZdBHXWMbVggIJ81MzbYJoGI9tCATucCHN4gPaMYwmV6djDJbwAjeaPu0N
	 JZniipJmiTwK3cWpmJ349fWAkvA4njNx/+TvKTrSfJBT3ZeJuuf4UsCuPIOCKgv9Y3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TH0WYj85;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC32606A687
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC32606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TH0WYj85
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso5138926f8f.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630617; x=1799235417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvrUfP8JunZzuziY7nBUEwqkeACwYaWtBAJ/evzXjAE=;
        b=TH0WYj85qj07lx0rMwWnoA4uttQ4/oFHrKar79WarMmDhol/oYPpcH02wjTlth+Tkk
         hSNWIBercvNo5g6+I3Sc5TL1T+b0GXAkkjVNaAeP4IddTtPW27sl6Zmm/xs8tvoyTZcG
         Q0lIcZHGALyVD9e/gvGgEeqPrAwnBmbXwxoUvpfEgnSZ8Oe6ve39Buq2XM8mBl08I38x
         lyKchI7RzCYtszmLyGAtaWn8HE1lKeWsGtHwInVxEN2jAJ7Z8jguZ7xYuxVOv1jQQqsH
         QF631A4YGDImaUPMWqnQm1HRACFnVlhGi0qg2kLy3QxgAdYqYkAizIHaUTtSO3+NGB6v
         y8zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630617; x=1799235417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fvrUfP8JunZzuziY7nBUEwqkeACwYaWtBAJ/evzXjAE=;
        b=LOpLTr/I3G6iWZuTy/oMQc1GppyEMuOjavALpS/qRB7xw/P1ko11Nrgwy8N+0TqjVJ
         zjvt5MgLesd0CJ9um3CKWEXh8d2TaD4TAxlimOtfEfG55mU/krjF7ThYjlClBge9qkO2
         Dx40El+0xrIejH7dUXWNn/98egbkdPgYabyM3FRVgqyFW0WmmvCLjji+2WYOnG4ud0D+
         EV1I5/qzAsPx1r+BIp0X9yYQWGmIYpsbKCADfpl4eCPBTDs/OuvSMgB0i6uRP+ibpR+O
         4Bgxv0pn/d7hAiFRWUbhJqbVvxMiWdloqy3sE+RPaDruRKl9Ngi48ypgZjCzi4n8n7mV
         Nrgg==
X-Gm-Message-State: AB4q+uEZh7cVS4vH6Dd76RYsxDzwYre18RxySERJ69MeT6zaf/hvkMx9
	Gs4y54hipd4dZzAaUDZXFPpr8SA+xcjScxfMdVdFVpLBtc+7yuUPK5jT
X-Gm-Gg: AZFdTZdOXTaMtJKITs6RKohPoCCTNANml+Um2LzjleuhPwgU7an0GxBUTRjdpaBOFtw
	KvUEbR5xS/G37HU+swGSHbeXEN5qp1K/ERySUYzEgyWJOIDA6gyFE1Iix2triT6We5Jh8ekhRBS
	gB138NvRItdfGWAEs36RZ65TNFv7yBD/Zs6zldRj8abpBUoqoiSxmixWtvCjZFIGzLTLkDZphS5
	xxbKPojP4GHRMzyWnBjpx965mco0ejRvg6BGofzWb1dP2K+LUz7xgJKyIeId3vbdj2g5XVClsdh
	ZXJcqnk3nc9kr/VCwFO+F1I0HCzuBiGWJr0a5Es3EdbM/RTpqsWFV5HDPorL4Y86giar2eNZHji
	edee+GppPZugtkvhLACQ3dmyzkCdMMZsbjCzD0HG/x1s7mCWVDiANTFJJ+Qtttydndt9hOr0ADq
	tp4766oU7HpWxWpIqlQdoSgfgHgjdbZxFtBppYoSrk//PZTtHaoEeujzdvJCbamKQKRH6NkJLtx
	7Nk54S92cgpAoXJSgGfklev+DcO8Q5LNSg+vDZHfB7wCRY2RH95qrrN0Eh2hO0vzMA9NCuOcd0e
	sp/xE6PUP3NGibud3vwxZrTRPRVasLl+6aBsUPMSbhA76ghbC6TlLY1mZ35IBqKQIRlGad6nkR6
	DBB/rI8HrknnCQtFgKFvtnyo/Wzv0iIBvhVqAxIYX9gPzbT2ysx1/5qmjiSR0PI8ai/p0sTss
X-Received: by 2002:a05:6000:25c8:b0:4f1:6f40:960a with SMTP id ffacd0b85a97d-4f16f409753mr12665460f8f.6.1798630617218;
        Wed, 30 Dec 2026 03:36:57 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:56 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 1/3] media: tc358743: Limit the FIFO trigger level to one line
Date: Wed, 30 Dec 2026 12:36:52 +0100
Message-ID: <20261230113654.1816893-2-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113654.1816893-1-b2rancourt@gmail.com>
References: <20261230113654.1816893-1-b2rancourt@gmail.com>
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

Since the FIFO trigger level was raised to 374, the bridge loses one line
per frame at 640x480 in UYVY. FIFOCTL counts 32-bit words, and a line of
640 UYVY pixels is only 320 words long.

With a receiver that counts lines to delimit the frames, such as the
RK3568 VICAP, the picture then scrolls by one line per frame. On a
Raspberry Pi Zero 2 W, the last line of the picture is not updated.

The limit was measured at 972 Mbps per lane by changing the level while
streaming. The picture is stable with a level equal to the line length,
and breaks with one more word:

  640x480  UYVY   320 good, 321 bad
  800x600  UYVY   400 good, 401 bad
  832x624  UYVY   416 good, 417 bad
  640x480  RGB24  480 good, 481 bad

Cap the level at the length of one line. As this depends on the timings and
on the media bus format, program it with the rest of the CSI-2
transmitter configuration, which is redone when either changes. The level
is unchanged for UYVY lines of 748 pixels or more, and for RGB24 lines of
499 pixels or more.

Fixes: 86addd25314a ("media: tc358743: Increase FIFO trigger level to 374")
Cc: stable@vger.kernel.org
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/i2c/tc358743.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/tc358743.c b/drivers/media/i2c/tc358743.c
index a3adb0898..8c33212c0 100644
--- a/drivers/media/i2c/tc358743.c
+++ b/drivers/media/i2c/tc358743.c
@@ -812,6 +812,20 @@ static unsigned tc358743_num_csi_lanes_needed(struct v4l2_subdev *sd)
 	return DIV_ROUND_UP(bps, bps_pr_lane);
 }
 
+static u16 tc358743_fifo_level(struct v4l2_subdev *sd)
+{
+	struct tc358743_state *state = to_state(sd);
+	u32 bits_pr_pixel =
+		(state->mbus_fmt_code == MEDIA_BUS_FMT_UYVY8_1X16) ? 16 : 24;
+
+	/*
+	 * FIFOCTL counts 32-bit words. The bridge loses one line per frame
+	 * when the trigger level is larger than a line.
+	 */
+	return min(state->pdata.fifo_level,
+		   state->timings.bt.width * bits_pr_pixel / 32);
+}
+
 static void tc358743_set_csi(struct v4l2_subdev *sd)
 {
 	struct tc358743_state *state = to_state(sd);
@@ -824,6 +838,8 @@ static void tc358743_set_csi(struct v4l2_subdev *sd)
 
 	tc358743_reset(sd, MASK_CTXRST);
 
+	i2c_wr16(sd, FIFOCTL, tc358743_fifo_level(sd));
+
 	if (lanes < 1)
 		i2c_wr32(sd, CLW_CNTRL, MASK_CLW_LANEDISABLE);
 	if (lanes < 1)
@@ -964,8 +980,6 @@ static void tc358743_initial_setup(struct v4l2_subdev *sd)
 #endif
 	tc358743_sleep_mode(sd, false);
 
-	i2c_wr16(sd, FIFOCTL, pdata->fifo_level);
-
 	tc358743_set_ref_clk(sd);
 
 	i2c_wr8_and_or(sd, DDC_CTL, ~MASK_DDC5V_MODE,
-- 
2.98.0

