Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034761;
	b=j/DxCjOaea7P18DAaqTP6zwMFKlEYviG+P8e4Gb3J9WTWTAFMAqSvKvSl3JlTXmENMyn
	 7qYbym6HYLwzjDsQD4u52MF5kjgioyPxOiqjt6DvAkT1VbvgmOaxjQoHBjPS9X11vPGDe
	 OCO2ntuJOvQ2oJfyzcearBXen4AS9v47GAxGGM1El3LqoZH2I+/PG9PrJz1vcjreg+umZ
	 ASyzpuieSDfVhb16ww9iQQ9ZeMe+3DLE+pszQjYp9WbdtqP4YDBN2pN7pU/LzQlv2S5yf
	 PBNiiNHoqR/jPhPEG1r2IqybO+IesEFgscqV3EUoeWr15UqS19lD6gAIFWs9Yseo6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034761;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=k9y4bsqFOTcN+KDCbgN5C67Ov8/970Sim6J0cLNdkf0=;
	b=0DzLRJtMqShwB4UWq35S4f2EqhFE/xEASmp96aZ99Bl9mug//weXI1e7/iMvuBow0MwG
	 U8nV3a8GnF16zlKkl3D+daM/LttZBmeZKszxqMvLvnKmk7JgLtducLqubwQaOJAeCDxn2
	 l4W+hRazbRVVMZ4EcpiGOkNLuJl7B2rsA8kiTLztZcXE8MhniVPvAxJEofGlQABOpA6io
	 rY/GVQjg2ZVMJISdRUr3zODabsZk0eSAp58aoNAIZ8HorwLGrJzQeOQ8eQ4OMOhx3j5RL
	 sTOabHByz0p/aME4OUXt5E1V9njSClMeeZ+SYkErKWk8GfXRTJX27CM4ilOr3pMv5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ryangregg.com;
	spf=pass smtp.mailfrom=ryangregg.com;
	dkim=pass header.d=ryangregg.com header.i=@ryangregg.com header.a=rsa-sha256 header.s=fm1 header.b=PMoFwNJl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z8HQhr9X;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D2C606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 00:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ryangregg.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ryangregg.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ryangregg.com header.i=@ryangregg.com header.a=rsa-sha256 header.s=fm1 header.b=PMoFwNJl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z8HQhr9X
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 10AA2EC02E2
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:19:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 19:19:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ryangregg.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797034760; x=
	1797121160; bh=k9y4bsqFOTcN+KDCbgN5C67Ov8/970Sim6J0cLNdkf0=; b=P
	MoFwNJlmMfMhfHStqDh8sZ3aGw4jcX88CeFNMKHJSVOP1WxHZRf5/7pZ6YfQKcG6
	sVf0JvScJWfHd2HeLxpUaUe0eToH+Bj0DAFjeWOenIB4mLK81BlLmJQoiZgTDOyk
	DDYU5pgiskRwpV//LThv9NvpsILVwmeh8CYy7tM1eNe7TrJ18LYuMrzRPFaQTHRG
	sRtdvlXA8YLtGkiK557v9ZtOWY1M36Lu4WJQI3yTlaKTtG6tcMg7Xgl/vznyGuPL
	tGAUntL85SUJyIysMA82nhRD84oOGT49qffg9EeKYDvJkHPb6U9o4h9vJv0XZ2rP
	bdh0mhvp+MAbtnGyOSxNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797034760; x=1797121160; bh=k
	9y4bsqFOTcN+KDCbgN5C67Ov8/970Sim6J0cLNdkf0=; b=Z8HQhr9XSgIr67ODu
	xcIQ3kx6a/kvTcxRDs1zXsvKM0g55npc3WoCD5EK7b16zsrICRA+4rptiha0LsCC
	JN+dagbp+u0Cvup+9BjdP4yIUfj2r6kFDSSQS1RgIxriYJ14J2quVcB2dZeEY4el
	IOznzzIkWh9LWiS1NJ7Bg/icSfhCvMRe1NaXXD5zsnQaMppvzpY08ychgdkf4WIr
	VUVdaTuY+/wRml7DHqS96+lNyVhIUes5HsgMcWD6e/+tM/skL4U9NZsXJal/+3cV
	ueCGHLnVA5j70rUC2aW+JS/ctSLGtv7UIa68KG9G+J7KhIZkYGHrbfViAThbmOFB
	tJ8gQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ryangregg.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797034760; d=ryangregg.com;
	mf=PGRldkByeWFuZ3JlZ2cuY29tPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Xb/yGJNc1BgRbUCvjcwvw4OVsey5MRj3wuI83mVAaTeelCI
	+1gUNa2J+ABXYQEcV6h8KOLBWvcUsDgISTW0Mwo0PF+K/MVybEhvkBjCjFvVaE+E
	ysXEqi25cZsoSzu/bw8pjPhW6rF6uQYLb+cUnX7UQjUnQOjg5aCWLKgrKwV2gjTt
	PFfvOKk51efUzKw00sMQmCeNQCmuNdaqjYgIPzqstGsvLXwaplU7mT3JJl55TgfZ
	BoyZys7wEjhw1roWhnEKnFfoOUR3bAZdSaM+NaPZo6XCIcYS7IXFt98zcDO4Qqw4
	RKpLnt1hmIq0UVjIaZs5AdIsQrJOjF+AMYnKAxw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tljr4vj/MvFPhybdMthviF4OwyjQ3ay8IPWBGgw6JfE=:CZdbVIK2OJ0aSbGz34SSOLI+D3+sHFlKLZoLCYoAOXQ=;
X-ME-Sender: <xms:B5Mca_rHlo3zhLOseWxx-ISF6WMh0TOB0IAbIQ37hhg2nUaGz6dlEQ>
    <xme:B5Mca0XHAsZoYKqNCSLR9JJL7YS3d8ygA8aWa1wvUHQZRyynHDboycTWQ54X2al-3
    _LfmYehkEgq3aLMEREQ1n7Wv46iDj9zbMAG0ZRWnheqB1CvdJVAGwzi>
X-ME-Received: <xmr:B5Mca06gVAUI1eDXB2Ltmua56eM1I9C-qx3ElKnL4XJVItVZx1cEVnFHZtyKp9-fN5ZzNEd21ejVOq2puFFBx_x2acvAvzg>
X-ME-Proxy-Cause: dmFkZTEElGL+Xzg+09+bZKQKX8ECtOot3CMlYMPSC1+JObOFonShWf3AfKvFpxzCeH4T1p
    QxTwi5+6Cpu1pzkDuOjbsTIJmnuZoUdf72lVqEgJhLy7c7p7+xwBVgmprtyjiAie2N/6ui
    quljekBIso/nwJXCtAjoCwd1hiqxOOM3uNG2sjPPoLA4/tlK2rvnBtDm74EVfU2q/fiIjj
    D9j+5KIMjH7nDkQ9aAoCwGc3Vnh2a7j/0+KBXZuUG1pwa41r9fcVPCEncok0oU7Uy6yixP
    n549njyq7Iydm2V8XQXDzl2F6ZblAS2uq8k+N6+eTSmAe6ybc4X2uYvEtWNAtggMXvNFOM
    lGP3lBgpuCNrzv4i7dxxJWXOZiJ0xuAdOErj0DO37Rv7fh4RshVqkyC+nP33jVAhtcN30b
    ZRw5YrhohHKOlHlBi53nSCsq82n1DqquVGMoZ9ZPbM/9wj8C6BD+pVLY/2iCxBriI9okJV
    OT21o4erJeFNBZp7yGMTKL8r0RgoYkeKmj51DiMhkThsHhwM3q2p0RFzt+GSEfJsMoevFm
    mSPJTZ1hZOpgbBe7vyGpXiQ0yyfTXlNFwIRReMkHHDTUoBe7c4a/UpiQFtm4A1MRdBzWtd
    nwYdpguzdOUFP6mjVW+drXrE1Hv/IGaliPyCjS1/Z8AyXSz0tqtUuL+KI5DQ
X-ME-Proxy: <xmx:B5Mca6D363JnaXYc45cknMl_MaPasjWmGBkqlocmK26Zy4VIrQAjug>
    <xmx:B5Mcawfutj9yH8XJzbYnyp17C-qslYZ7wXVWFUzTOkxk2NMRFgAfVA>
    <xmx:B5Mcazs_E76jiivtDF07IrAiFFIN_1Dc5el6RtqldX8XUXBZdmKTfA>
    <xmx:B5Mca_LGCtCS45YHZVBQxiF6WS2aAqKwfv_rwrzpH2YHVX_jkWYZgA>
    <xmx:CJMca6ihfKaX2LGVao1kPFvSJHUoRvimvC3rkaC9o7YrpHE2xHDev3kO>
Feedback-ID: ie67e4b3d:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 19:19:17 -0500 (EST)
From: Ryan Gregg <dev@ryangregg.com>
To: Ruslan Bay <ruslanbey@proton.me>
Cc: linux-media@vger.kernel.org,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Ricardo Ribalda <ribalda@chromium.org>,
	Andreas Helbech Kleist <andreaskleist@gmail.com>,
	ilpo.jarvinen@linux.intel.com,
	tfiga@chromium.org,
	senozhatsky@chromium.org,
	claus.stovgaard@gmail.com,
	andriy.shevchenko@linux.intel.com,
	tomi.valkeinen@ideasonboard.com,
	kieran.bingham@ideasonboard.com,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	johannes.goede@oss.qualcomm.com,
	Ryan Gregg <dev@ryangregg.com>
Subject: Re: [RFC PATCH v2 00/12] media: ipu6: Add support for IPU4P hardware
Date: Fri, 11 Dec 2026 16:19:14 -0800
Message-ID: <20261212001916.12054-1-dev@ryangregg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2MQDQgaaKZ4HAu3U6zhMj_Muf_H8tsVGLh_CSXM_kxcTL51pE14U9-brGqLYwPPJfDXHog_jWWWOTgToPYLMVZN-KW80t9sDIlEw1uwg-FA=@proton.me>
References: <2MQDQgaaKZ4HAu3U6zhMj_Muf_H8tsVGLh_CSXM_kxcTL51pE14U9-brGqLYwPPJfDXHog_jWWWOTgToPYLMVZN-KW80t9sDIlEw1uwg-FA=@proton.me>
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

Hi Ruslan,

I tested v2 on a Surface Book 3 (IPU4P 8086:8a19; rear OV8865 on CSI-2
port 0; front OV5693 on port 2, 2 lanes), applied on media-committers
next at 27285b099fbc. Two follow-up patches are in reply to this mail.

Rear camera worked as posted. Sequence numbers are contiguous and every
PIN_DATA_READY timestamp matched a recorded SOF.

Front camera (11/12): the timing quirk only matches "Surface Pro 7" and
thus weren't enabled initially. Without a match, the front camera fails
with "DPHY non-recoverable synchronization error", "Frame sync error"
and FW error 8/1, and delivers no usable frames. Patch 1/2 adds a
"Surface Book 3" DMI entry.

With it I get 0 CSI-2 errors, contiguous sequence numbers, 34.9 ms
frame spacing and correct images. The OV5693 driver exposes a 419.2 MHz
link frequency, so the formula in the comment gives
1360 - 32000/419 = 1284, not 1269 (350 MHz). On the SB3, 1284, 1269,
1200, 1340 and even 661 all work equally well, so the exact value is
not critical here. What matters seems to be that the quirk path programs
registers 0x3c/0x44 (the data-settle registers in this port's narrow
layout) and skips the generic termen/settle writes, which put 0 there.

Two suggestions:
 - match on port and lane count (or IPU4P in general) instead of
   per-model DMI, or at least share one entry between SP7 and SB3;
 - if a per-frequency value is wanted, derive it from the sensor's link
   frequency at stream start.

I can test either.

Buffer timestamps (03/12): ipu6_buttress_init() takes the TSC reference
clock for IPU4P from the BTRS_CTRL REF_CLK_IND field. On the SB3 that
gives 24 MHz, but the TSC runs at 38.4 MHz: the firmware SOF timestamps
of the rear stream advance by about 2,560,900 ticks per 66.69 ms frame.

Frame spacing is still right, but every buffer timestamp is pushed 1.6
times the SOF-to-completion latency into the past. The rear camera's
buffers complete 66.6 ms after SOF but are stamped 106.6 ms before
completion; on the front camera, 32.5 ms becomes 52.5 ms. Patch 2/2
uses 38.4 MHz on IPU4P instead of reading BTRS_CTRL. With this patch
applied, buffers are stamped 66.6 ms (rear) and 32.8 ms (front) before
completion, i.e. one frame readout, as expected.

Feel free to fold both patches into 03/12 and 11/12.

Tested-by: Ryan Gregg <dev@ryangregg.com> # Surface Book 3

Thanks,
Ryan
