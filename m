Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642124;
	b=1RnxyLXfpBr5hthhxPdrmiBTkE/Bb2GIH+vzDM0Gqnw5JsGCIx2yq/HgFGTgZvVXVKm+
	 QqpuXYojail0F2REfhtzcgtKAk2HQ5IYqdUs6+6TjknkRJjOI+qixhwAkVxSuJA18rs3t
	 LN3y9nTXjrFEjjs0YhtOqzTdp7c0FLEqADlVR/l6tQ+F75KoHI2ErIzq6QZFVnvxFt+SD
	 kWQ+QeECBdXCWGb5eDFBHeUW95jnpXkwPhmvZJXftPpcwLGh0X6qBJLHchxLpoCDyjBU6
	 DSn1YRLTTzAG6uuEET2nql1mcTlDoOFuORW5xk2D3ZGmKzyCSGdzjlLvZm3iyq++EUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642124;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=FyTKKP/D2caV2OV6sAareavoCCZNyQbEjAbUAU51XUo=;
	b=V3dcTjZ5USF0SEoyyOi+vgQDQaK8yRWJ1vUm306BtITNaT308BXPbcIeP1E/YhqwPaEU
	 7/6XV5rXpzWttuRBTCrvIpQwv5EsPihcqvRk4je+KPNK/Xs3AGZkcXXlivQ/6oZH3WDD1
	 SFr7gvvSHWteFFFcnpqhiRzJ7e/ixAFWmovhUPQMnD54ZZcHC0LQQQT7saRMxbBY1xuNZ
	 HnoavF/lU9m/d7xqfkW2SQHIriox3csVyYFEF1GgOeO3HbfsiNTwsjO0nCM9dgCGgMyif
	 p/VSlmVKbdICb3rCKGV4wUjLPFmpCiJc1CQG38stGLMjJL4x8jCn/9eCWOqmrdxDFmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=dSwjkBw0;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C835E606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C835E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=dSwjkBw0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1798642122; bh=fzohh1YNPnHJC7FtwrOYNzcmm5ektVgHaDNHfNHo6vY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dSwjkBw0eHnqvT/W+KkpAvclwTAW243j4YDxdanFPvLgikzn4Ip6jVtAD7Mz3S2ir
	 6oVkD6rr/ltOX4V08JsuJzNq5sIIAJuaKklbxrWTw7ueY/fUeVSfUUlU9CMhXrliq9
	 wCzHV2rv2WK0MWtDWxOR4F3GGqYL4nPfq04Y1bqp8MYfZJnBYx5eGG37JFnpXMLM/B
	 xQRNwgM2y/8s+NbAK/Eree+9QEJZ2ic14E2NeSA15PhTIbIrubjzLNwh3zK8MOwmgz
	 WZra8CzAB2j6CpS+fo+OlCWZCoJLhUtPcufbBKBNa5uhuzdN9nRJYQTPs3XxmJx1tI
	 D6040EjeJEqeg==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id 1670440B2C; Wed, 30 Dec 2026 14:48:42 +0000 (GMT)
Date: Wed, 30 Dec 2026 14:48:42 +0000
From: Sean Young <sean@mess.org>
To: Jose Luu <jose.luu@gmail.com>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH v4l-utils 0/3] keytable: add samsung33 decoder and
 Samsung keymaps
Message-ID: <azUZyvHFWNJJ7ouK@extorris.mess.org>
References: <20261229134421.15170-1-jose.luu@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229134421.15170-1-jose.luu@gmail.com>

On Tue, Dec 29, 2026 at 02:44:18PM +0100, Jose Luu wrote:
> Recent Samsung TV remotes send most of their buttons in a short 33 bit
> format, for which there is no decoder in the kernel or in v4l-utils. Only a
> few buttons, like volume and mute, still use the classic format (necx).
> This series adds a bpf decoder for it, and keymaps for two Samsung remotes.
> 
> I could not find any documentation for this format, so it was worked out
> from captures of a BN59-01385B. The name samsung33 is only a suggestion,
> after samsung36.
> 
> Testing:
>  - On real hardware with gpio-ir-recv on linux 6.12 (arm): all buttons of
>    both remotes, and for samsung33 also held buttons and quick presses.
>  - Replayed the raw signals of the public Flipper-IRDB collection: 64 signals
>    from Samsung remotes decode, and there are no false key presses in more
>    than 130000 other signals. There are 8 spurious repeats, all in one file
>    for a cable box; these do nothing unless a key is already held.

Looks good, some minor nits.

> One thing I would like advice on: a held button repeats every 200ms, but the
> kernel releases the key 100ms plus the receiver timeout after the last
> message. The default timeout of 125ms is fine, but enabling the nec decoder
> for the necx buttons lowers it to about 16ms, so a held button is released
> too early unless "ir-ctl --timeout 125000" is used after loading the keymap.
> This is documented in the man page. Would it be better to describe the necx
> buttons with pulse_distance, like samsung_ak59_00125a.toml does? The timeout
> then stays at 125ms.

You're right, this is an issue. I think it's better to switch it to
pulse_distance for this.

Thanks

Sean

> 
> The decoder was developed with the help of an AI assistant (Claude).
> 
> Jose Luu (3):
>   keytable: new samsung33 bpf decoder
>   keytable: add keymap for Samsung BN59-01385B remote
>   keytable: add keymap for Samsung AH59-02710A soundbar remote
> 
>  utils/keytable/bpf_protocols/meson.build      |   1 +
>  utils/keytable/bpf_protocols/samsung33.c      | 221 ++++++++++++++++++
>  utils/keytable/rc_keymap.5.in                 |  13 ++
>  utils/keytable/rc_keymaps/meson.build         |   2 +
>  .../rc_keymaps/samsung_ah59_02710a.toml       |  22 ++
>  .../rc_keymaps/samsung_bn59_01385b.toml       |  36 +++
>  .../samsung_ah59_02710a.toml                  |  22 ++
>  .../samsung_bn59_01385b.toml                  |  36 +++
>  8 files changed, 353 insertions(+)
>  create mode 100644 utils/keytable/bpf_protocols/samsung33.c
>  create mode 100644 utils/keytable/rc_keymaps/samsung_ah59_02710a.toml
>  create mode 100644 utils/keytable/rc_keymaps/samsung_bn59_01385b.toml
>  create mode 100644 utils/keytable/rc_keymaps_userspace/samsung_ah59_02710a.toml
>  create mode 100644 utils/keytable/rc_keymaps_userspace/samsung_bn59_01385b.toml
> 
> -- 
> 2.43.0
