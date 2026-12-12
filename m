Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091389;
	b=FIA8Re9ZA+Ut+943aJoSms7QtEs0quZJ4RCH1GnsLuuTf0ShJakyXRtPrfv6PR68tY40
	 7bhJcdU/3T/z/91GgPvevgWWDPnwmeViZKaIzHEQT9d+mUfk6FZgevqCsl8zoozEFwLsQ
	 2TKey33q5nf8mdSYw/xFa+MZONBCrWj8nfv+OTo3W2JiqUehpRD6lUQGYLBu4zJx61X2w
	 INAJA54FYpjXkfhj3bEBrlMZT9nnbMJ5ywyTEAb/Sg0G5PvsYeHREwfA+w0VvQEIb9JHy
	 qU/I+zlFwor2r53za+6XfzmZdur7Twv1G1A5jaEoLw4RhV+MgGX9NfGpeBrFLjeE/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091389;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yIgGOzhUTfM+F/w7cevYCtsfU5SvdMxchQA1lEo3lw4=;
	b=XauADfBBUw8PsxzZARahT5w76X6iuhKOotG7f22qUCj4gRrCwtW07ayvMa9WGMOch7W+
	 rGL4v8eqWaceglvB5Uweru3HWaBDgeyjx+1Ap8MEBsgA2+hSVmZiDhi7e9S2VXNDfqEHc
	 eNkDusH+T97jkq+ZH+9t7GjIEeh0tp08QYJcq28D6Aqrp9BPrlqmlHolAXdwd9VUPinWC
	 /CrHfq/ZO/PMthxq5wbhUmCxExiRLtmKds+4sK5CV+6jz7Sslcijs2vd3qR7QnxoLseyT
	 ZQdHkZ1Id7xD37ckP1JQ9nBjdSr78z+5OqvpZwELnrRyr3Yp/QMlcbmPvQCY3JW+4jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA34606A31A;
	Sat, 12 Dec 2026 16:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNxt-000000005Mk-2FCT;
	Sat, 12 Dec 2026 16:03:01 +0000
Date: Sat, 12 Dec 2026 16:02:55 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] media: rockchip: rkcif: mask MIPI interrupts when
 powered
Message-ID: <ax1wL4ZoFYDl99yg@makrotopia.org>
References: <cover.1793702189.git.daniel@makrotopia.org>
 <24332831989fde000959b3d3037333f511b95ece.1793702189.git.daniel@makrotopia.org>
 <2e3ca852-03c1-4825-87ea-0a3decad8d6c@collabora.com>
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
In-Reply-To: <2e3ca852-03c1-4825-87ea-0a3decad8d6c@collabora.com>

Hi Michael,

On Tue, Nov 03, 2026 at 02:04:34PM +0100, Michael Riesch wrote:
> On 11/3/26 11:45, Daniel Golle wrote:
> > The MIPI interrupt enable register comes out of every reset with all
> > 27 sources enabled. Of those only the frame end bits are handled, so
>
> That seems highly unusual. How did you analyze this behavior? Feel free
> to throw any patch over the fence that reproduces/displays it.

I read the register back on the RV1126 at two places where nothing has
written it yet: right after reset_control_deassert() in
rkcif_runtime_suspend(), and right after the clocks are enabled in
rkcif_runtime_resume(). Both read INTEN 0x07ffffff with INTSTAT 0,
the resume one also when the VI power domain had been off before. In
the vendor's naming that is frame start 0-7, frame end 8-15, the
FIFO/bandwidth errors 16-20, the line counter interrupts 21-24 and the
LVDS FIFO overflows 25-26.

On mainline the simplest way to see it is the print below: nothing
touches INTEN between the runtime resume and the first stream start,
so it shows the reset value there.

With the enable register left like that and one stream at 30 fps, the
board took 10827 interrupts in 10 seconds, 10526 of them returning
IRQ_NONE. The ID0 line counter interrupt (bit 21, every 64 lines with
the reset LINE_INT_NUM) alone accounted for 10226 of them. That stays
below what note_interrupt() needs to give up on the line, but when I
first ran into it write FIFO overflow interrupts (bit 16) came on top
under memory load and the kernel disabled the interrupt ("nobody
cared"); frames then only completed from the spurious interrupt poll.

> > the line stays asserted at about a thousand interrupts per second
> > while the block is powered. The kernel then reports the interrupt as
> > unhandled and disables it, after which frame completion only happens
> > from the spurious interrupt poll. The poll can also call the handler
> > while the block is clock gated.
> >
> > Clear the enable register and the status bits after the block has been
> > reset and clocked, and after the reset in runtime suspend. Treat any
> > status bit that the handler has read and cleared as handled.
>
> Can we configure the interrupt in rkcif_mipi_start_streaming instead?
> This feels a bit more natural IMHO.

Yes. In v2 the interface keeps the sources its streams have enabled in
a mask, and rkcif_mipi_start_streaming() and
rkcif_mipi_stop_streaming() write INTEN from it under the register
lock, so the runtime PM callbacks are left alone (which also keeps
clear of Mehdi's patch that drops the reset from
rkcif_runtime_suspend()).

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258c..e9c30d6f0e55d 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -924,6 +924,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
 	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
+	dev_info(stream->rkcif->dev, "%s: INTEN 0x%08x before stream start\n",
+		 interface->sd.name, int_temp);
 	int_temp |= int_mask;
 	rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
 
