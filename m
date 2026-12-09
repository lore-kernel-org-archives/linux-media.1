Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808559;
	b=zS62iYjY6ZtbsgaWTGUpQ+MpvH2j3LmHK7svXj9kYb8YUx7swI8enpTWfyzX8AWGDyal
	 RZ8f9xeqCFCdjv4k56kg3NxgkP+YzgCKIsnhv0zbNsa+B+N2qfU9KkL+fEvSIbuTtfa+k
	 H7H6Ro3TllYcSmOfATmVQDNnS+wMenbybFQGicA3jTvQbM1mlarXPR4BiZE032y4fVC+E
	 Zx+EUsml9ss9JDA5oIJNtYemd2s++Sn77v3hZFGd2sUnUEtvV4ynzfXs9utj6a9H03axh
	 SM5XKC8+z3SKU/n3GFDN4g5fChuMroZEO1pWouoDgDjiycWmIpmk+/Hva0d77yv1y8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808559;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=z8HEEVtJs9s47fhoJA3puAG1jvZ8YwDKI88DOcoL/0U=;
	b=n+LsC0aclpwiF/cRGnuAvN6WbLSUz8gEX9u74uwOHBc3Q+Z1eZQi4CI3KusU4aE1k2Jj
	 TnGIYrn9H4Z+ZjGoWkWld4hl/x1IVYHe40uCLOxpHAUZfhuPV5lKPFNJ1eHcDT2tOSydS
	 wC5fGNes7CaKvDAGyzPbfFmKoE+ssJLNWNMNQeTPUQPE0wCeuBRKQLAEgcyNAtp+8zZVR
	 FET5AFSy/wG900XDaGLnap2ftHB57/0gej3MKERuKmjkaxVFV+Ib9KJn+tsHmRIbom/YE
	 vYriZMgMvzgQzTK6QKLzXhQFQuF31Gq7aHa8XTGW7oxjbouIMz6dMQxg5egXbSx6lkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Dh91ANlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FD5606A32F;
	Wed,  9 Dec 2026 09:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FD5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Dh91ANlw
ARC-Seal: i=1; a=rsa-sha256; t=1796808529; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VZIGkaTGdKVOXjGyuIsIMYyKG72SIv9maMMaMMdxwUZ56xzJnf76Kqj/CvI31sf/nH8aUdC7oZDUjNcmrG3aLp1AYZOJGhan6C26L8h/3SxUW253RHaIsX2ovAkZzw5h6j2AaAR9/JXSZMey5WVZEl8Y21gx1Z8lyK5pK7XunEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796808529; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z8HEEVtJs9s47fhoJA3puAG1jvZ8YwDKI88DOcoL/0U=; 
	b=MYs7EZ1qeqMRQwm9NuiYb6mNidSGEqj0rQmaoe0jrZhHv/01VVS6Cv21qfd604REor2xNNDTFZNwHRhydVwUGuTRNfph+QFPCSfsm+uhwuaNUvb9dnkWfqBlRi6UBg4NPHWHPId3K2L2Pzf1EWIce/rAYKxTuTnBUQMknTYMuu0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Dh91ANlwzNuSsWAELjGu1LYu22P3OufDmrUB7O2sYe1E4N3PvSoicIL/QcXXWGTisXIDEeg59cIt9yzKOMbCiNSICFs87i869jq10eHW/dgRHeQvL3wUd1pbBsxvDlHJSRFJzXI/YQw11M+ccGIQ3W5FSwOa2YFHAkTdEozV6ts=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=z8HEEVtJs9s47fhoJA3puAG1jvZ8YwDKI88DOcoL/0U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796808525094280.8349804921828;
	Wed, 9 Dec 2026 01:28:45 -0800 (PST)
Message-ID: <840b5ec3-e4f3-48fe-9bd6-12e9d3a00bc7@collabora.com>
Date: Wed, 9 Dec 2026 10:28:41 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] media: rockchip: rkcif: remove unused subdev state
 lock in rkcif_mipi_stop_streaming()
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
 <20261209075211.77450-2-minimumlaw@rambler.ru>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261209075211.77450-2-minimumlaw@rambler.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

Hi Alex,

Thanks for the patch, but it seems incomplete.

On 12/9/26 08:52, Alex A. Mihaylov wrote:
> rkcif_mipi_stop_streaming() is called directly from the hard IRQ handler rkcif_mipi_isr().
> Calling v4l2_subdev_lock_and_get_active_state() inside it acquires a mutex in interrupt
> context, causing a deadlock on stream stop. Remove the unused state lock.
> 
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
> ---
>  drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 -----
>  1 file changed, 5 deletions(-)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> index bc9518f8db5..7619a0405d3 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> @@ -779,11 +779,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
>  {
>  	struct rkcif_interface *interface = stream->interface;
> -	struct v4l2_subdev_state *state;
>  	u32 int_temp = 0, int_mask = 0;
>  
> -	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
> -
>  	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
>  
>  	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
> @@ -798,8 +795,6 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
>  	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
>  
>  	stream->stopping = false;
> -
> -	v4l2_subdev_unlock_state(state);
>  }
>  
>  static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)

While the state is not used (admittedly strange and maybe caused by some
mindless refactoring during the five year long journey of this driver to
mainline), the (admittedly wrong) idea was to protect the interrupt
registers. So you cannot simply remove this.

Also, please note that there is prior art in that direction [0]. Please
have a look at this patch and kindly report whether this fixes the issue
for you.

Best regards,
Michael

[0]
https://lore.kernel.org/linux-media/744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org/
