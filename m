Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039478;
	b=cpTRkKR7mam2Z4xxCLgVubWVQG627NotZDlO5JnMm3Hu5/GPteE8tuz8VsEXh606gC9T
	 R/DHO/ihmPA0zXXdlQBc6m0k10C5y4xsFfnjCTUzz39EmC1c7BD9f1aBt5QQG0NXV6c/K
	 ecvGctQ1x+fYhLK8BtHOAYv45no/1lfJMS/r5tLBLz1SWfK/oykEjwGxDJXpMq/tkygkM
	 t8acgk+M8hXKbrCEeyLwlRhJ8pMUcEQR9KmD3GGDZWl9tXAh1NRLEDf0cpvxbbtAvNDZ3
	 Nv65TxUOlnI/BbIPzXiWxLsIqztqqW9K59UDqCxRi7my0zqN+HGS8ESxz4MYuXdMFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
	b=kCzIQaoevqLc2yo1txsyFGL0/XDXGeju+tvv29FgYscTlZzmPKsjpUuH1O23R3QGrRGP
	 N+XZYivFzVvPT/p5JJw2ARNkSnoBo8kolSx9Xf9feEk42t+DqhKC9xlxzkgW6dpYPrpLy
	 wyxl0nMOe4cCzLGmraN9u7eEvfsHKwvnSBMA4B1uS56RgdMXUyxS0MPdn5kKc6JAJdoIC
	 6up7jUVI+59f/QGB2mAVBdyjUZomNLiaVOkC1AClHc5702fV/DsTgHxRSqD+i4gRzYTmr
	 T+rYXzgFbqEvUCq0K12ZSKbpX1KZN8gH919mFKbhWGv2YpsOE4nHtuQhW3ZMomzxjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyV9y+ka;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7BC606A31D
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 01:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyV9y+ka
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso966282c88.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 17:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039477; x=1797644277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
        b=MyV9y+kaNwY2QmQM6mGOzehJD7ZC3DPYuyiGAF1OkUDRzqW4knaQeCSsT03yokCxN4
         j+EqPXezz6bqB6BAqzqAB/TgqLT81K6asNMZNC7tWy07QBnns1moDmMpV0OM87kHJif6
         72SXtC1TojCmJOm4HTFnV3zzM0a7ZvuWN4WSuEXPeuvL/+HuV48a4lrHMaBNK+wL52Po
         L1UsLdwVS2CIJtdXbqKLIXTg8WLAWB0dT1V+96aw2j/RoCaA7KfaOnq03izifubET08o
         uK/ZkzK93QrXZDLmGWtmjNahDMrut9HPHdnJGj50mlYncOkP0oeBiHthTq+d7QimP/JE
         /3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039477; x=1797644277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
        b=JjtAZtnqVdiRFy6+HfGoLfjX+ZV7vBuoEOqGexNHmNxGBmdYaB3tSr1b8wyebSEby9
         zkCZfBh6S3FLbG5/75m0zizTLZHDevYwgUFxkpRzM7GW+N3WnghbTCl6/cNwD0raa2mw
         QXNlMx+KFdLFLzdsk7z6+h060vkwv9Io9bKD4rmA6YEotZwj2p+f+sSJxdkvrE3hk4BR
         C1M9F3wHTxmDTLVkBoXNuAhG14WVEWNUWYgRbk+0mIL/4BpytKe5NUwgWdkRfHyfX+IK
         ieqt3IV1BDs6rO3BwvfdSTyCMMkzfmLJKG2uWJ5TNJofqrHlW/QjJw+Xq1grMlFST0nK
         4IrQ==
X-Forwarded-Encrypted: i=1; AL+hErECcamk26KcEBtzkzG4CUUSa6l76XU77C9aAbPl4Ji7KLhWK7MnotObyxnL248vZtLgCLR2F1S95OY7Qg==@vger.kernel.org
X-Gm-Message-State: APuU4Z//VzuwK0B+jI1fKpb8CUyhNdLDMeCkQLqUaITlAQRaPvj5jxUE
	5lgt+4k9H1YSHGYOejtPKJ5KVnYpF6tFc36GqCWwHePHVtPs1CqaNbAOAcZU2M5a
X-Gm-Gg: AZFdTZcYU3zl8gTEOrA0bGlDEsHv0wb4bTRKRs/QYpTSvqN2p534xvT4IyzAUesPhO9
	FErmQ77ZkNLDJUayhFMXFuDWA1E0CPEFmOnr6O7iSKsll3IHsxg58jHo8ssUtssJpWevgv2vPhp
	/S6tcmGDFystsmc54MAl+Xqdd/XwW4pr439FMgplni4HEzc+jyQ+ZZPOIZEAztz9I9ypLjUkkfg
	Wb7nJBzT6KbLcMhTk8J3VvQitqqtLH1jCgno1+90+tHqeICpmJ00PDokS6Dzz/lY4FcODo9DbtZ
	OAFpn3xGHIG55NpHGfZ00FcGEcyYtqEvp9DXn1P3JZw6XbpiQo65lLrfAYpAGvwzzVuBt4wf2y0
	aeDFvgaqFQZND4Ypj5ehbHZACYPyxNLK2U3IwQdn7/2dzAzFWSumZ9rSxUkF74D7CUkNW1tZa8Z
	gdUQVoJA0QeQWyJ8sv43FdhVx3yN9NKapFXmh2iERCnKFLcQcnF0pEdMJ6wklyKSPhAv4SCVIh+
	xKauiAmch8gNvUszerIETigsdbhV0lTHbbVUsypauB/zRyb3sra0DvG9HIHNTHsFuKFdbAwaW5m
	bIp3oMfUX1ykvaZzaBA2oogruV3REs3LY7DEL6mnMEdzu4B4MtCPp+7mpnBpTgvboxCmSgm/Tns
	=
X-Received: by 2002:a05:701a:cc03:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b621657455mr421735c88.7.1797039477288;
        Fri, 11 Dec 2026 17:37:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm1119983c88.3.2026.12.11.17.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:37:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] media: rkvdec: vdpu381: refuse HEVC jobs without RPS sets
Date: Sat, 12 Dec 2026 01:37:40 +0000
Message-ID: <20261212013742.1736179-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172839.1695733-1-weihong.guan@gmail.com>
References: <cover.1795217229.git.daniel@makrotopia.org> <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org> <20261211172839.1695733-1-weihong.guan@gmail.com>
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

Hi Daniel,

A follow-up on the nine streams, with what I found since.

The difference from GStreamer is use_delta_flag. GStreamer sets it to
0xffff in every set (7.4.8 infers 1 for an absent flag); my FFmpeg
patch left it at 0, so an empty, explicitly coded
set from FFmpeg was all zeros, the control's initial value. I'll
change FFmpeg to match. With that, JCT-VC-HEVC_V1 is at 143/147 here
on next, on next with your series, and on plain 7.4-rc6
(DELTAQP_A_BRCM_4 included: its set 0 no longer matches the zeroed
cache, the case your 6/7 fixes).

An all-zero set is still valid input, though: the uAPI doesn't ask
userspace to fill use_delta_flag for an explicitly coded set. So I
tried V4L2_CTRL_FLAG_EXECUTE_ON_WRITE on the two RPS controls:
cluster_changed() then marks them changed on every write, whatever the
value, so rkvdec_s_ctrl() sets has_sps_*_rps. It has to be set after
creation, as v4l2_ctrl_fill() clears cfg->flags for these controls. On
top of your series:

--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1261,10 +1261,16 @@ static int rkvdec_add_ctrls(struct rkvdec_ctx *ctx,
 
 	for (i = 0; i < ctrls->num_ctrls; i++) {
 		const struct v4l2_ctrl_config *cfg = &ctrls->ctrls[i].cfg;
+		struct v4l2_ctrl *ctrl;
 
-		v4l2_ctrl_new_custom(&ctx->ctrl_hdl, cfg, ctx);
+		ctrl = v4l2_ctrl_new_custom(&ctx->ctrl_hdl, cfg, ctx);
 		if (ctx->ctrl_hdl.error)
 			return ctx->ctrl_hdl.error;
+
+		/* Count them as set even when written with their current value */
+		if (cfg->id == V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS ||
+		    cfg->id == V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS)
+			ctrl->flags |= V4L2_CTRL_FLAG_EXECUTE_ON_WRITE;
 	}
 
 	return 0;

With that, and FFmpeg still sending all-zero sets:

- JCT-VC-HEVC_V1 143/147: the nine pass again, and DELTAQP_A_BRCM_4
  still passes.
- Without the RPS controls: 3/147, the other jobs refused, no
  "Frame processing timed out!".
- RPS_A_docomo_5 with / without / with / with the controls: 0, 44
  (refused), 0, 0 of 44 frames differ.
- GStreamer: 146/147, the same as on next.

The four streams FFmpeg still fails are NUT_A_ericsson_5,
RPS_D_ericsson_6 and VPSSPSPPS_A_MainConcept_1, which pass with
GStreamer on the same kernel, so I take them to be FFmpeg-side, and
TSUNEQBD_A_MAIN10_Technicolor_2, which GStreamer fails too.

I also tried counting the controls as set when the request carries
them (v4l2_ctrl_request_hdl_ctrl_find() in the HEVC run preamble),
with the same results; the flag is smaller and also covers controls
set outside a request. It does show in QUERY_EXT_CTRL and sends a
value-change event on each write. Fold it in or do it differently,
as you prefer. With the FFmpeg fix the series is a net gain here (143
vs 142 on next), so I'm fine with v2 as is; I'll send my Tested-by on
v3, with or without the flag.

The snippet was written with an AI assistant (Claude:claude-opus-5.5).

Thanks,
Weihong
