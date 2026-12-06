Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579173;
	b=lQGkr6q4Cie7rtbxiEMLDtjdsM5bDDPLKLmFuH1vbagrjLOxy9bfcyiPfnagTMdruiHG
	 5jSLOtlIRBqzjW+qPQxL1lFQ1i+iUpiC9PieBhDvm50CD7104ow+WrqFZqNLA2MoJpdZw
	 KHszkci4L1//T9C6moQVYW/DeBQltdIuyQ0BA9JNoswcyzPEP+Jyh0TOjqGwYN970DTJL
	 nlpGFSGkfs0JzjJqHS38pGSzkFpgjIr6Lz7MYsaUrcYwWOGF0fyNRQ9zfQyHi3fwp8KNV
	 IrcNOLvEzByWoSWsUaq5cjPJ9VBFv+wttnLFAjOJCB84e4n5Ja59WlWieclrmE8ErEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579173;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=IPc7dlMvU2TbuwczmycRJ/lcF3aB+UReQbE4/ua0BHo=;
	b=2qVkO6+x2+KtpPxIhWRJftcyMNAza6hnnK8BICbg/3Q4EaXA4HEn038CZa9veFttwdBT
	 J1zRHx7ckL0e3UCcIOtsv34PWJ86wA/XLs6H9rrp4NRs/yiVM7owCNV71zV4QXxIm6HSL
	 B/J5fhe4gcULWkQK4nK9C+cXDNoSYaqZ5d1mDZTYE/xOk2l8Kj9lveztSLAHW4h6I+PYs
	 Pz0ZJrzlYGMz34KzAdD1rwAcCQWuFd4wjVtb0kBRIkuZjmqlz2XwYz9hSdIvFSrloe4d8
	 /sowF/9UGmWzZhN7tPYsxfV2cLHxluhChDVGd54o343ieFxxKGlP2oGcq6TFyKceuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=17QfMP2O;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=osgCVu3M;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CA4606A322
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 17:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=17QfMP2O;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=osgCVu3M
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id A4DF11D00153
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 12:46:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 12:46:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796579171;
	 x=1796665571; bh=IPc7dlMvU2TbuwczmycRJ/lcF3aB+UReQbE4/ua0BHo=; b=
	17QfMP2O20Eqvoiw8LD0c8MYDFibudMvBFfUDfLrNKuO7HeONMZj7gaOzC1Ibv/Y
	7h7qRQegGsyJtKX6ZYAwyLQdmpkrmGcrmelXBPE1cLCrQ/coQRkXncOzN9ZIo6oc
	cCPKpfqqvSdOdOC1OGf3EIspwjjq1XpKeyDTUWHmxByOhHNViPcAmMZrdzUjw436
	60fwq6u/h1XKsj60sAVW1tLZ3/tBH9s3UcZOVsNuxvkVUb0a/cctoytARlHV/wrT
	2LUzjUfFpfhYAqo82lAaKVyqbmFli6N+7eoC8yZNtT4Y+nzmMmKgGYCluIhHfpTY
	91Mu+MBeiZHxB+SIkeNR+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796579171; x=
	1796665571; bh=IPc7dlMvU2TbuwczmycRJ/lcF3aB+UReQbE4/ua0BHo=; b=o
	sgCVu3MdjHgUz72UKg/qEvo6CxE8eJPoj0ws7UziQfRUozwmamVEfdnoda2FOmOx
	CJ5L9N8lnEMnAxdPjJtrNd0tDan8PtDaLqNImd/JJ+nEX+PB43XT3p5/mwP5fTA3
	qc43RJNaDE4AoJpM9IJwHkq0C3gE6/u3zfiMgYv+droNyOjROE8/oKypvsESQBB1
	O2A6JxytNtPyzeh5euIVYATEomBTea+vecheXCwl0tTj5aPY0BngyovAfhAUFj0T
	mh15ZB5qNqS4tDWteiNFxsXQiOHIvlh64I0Tfa6KA1rtiLMijTUK4GGvdRlCd2NQ
	kZ0g7D3DUZPn/YTBcvPqA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796579171; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:1kTqJ6Hy/sAvxNOnSzmeNqyWfLTr/VJONDfI+YEnY9CiVOE
	1lKlcE2ngOA8rg5y6DB2BD+e/EWf0C//H/SBi5j2LLs347HEGS2aNS7E/5Ar9jyR
	IEpXDIZa67j2SzfKm5WmnKOd9dtGjPP643Ks4va8ZiqKhAtZ74MX+xU80PwxuBDX
	s6lXNgw5VOjGA/fZvwC5wr8CNP9MWjMN89lb1tqHtIjT0HgyvAxx5AmdJEbq+VkT
	AFEE4ksE4fByzT47FfKmwhzh+k+31r5h9GTB+mcD14gytSO4dq6YuvO2WoYemo9n
	KEkSRaVp0lFDg3rRmp7Iytuzwm9YYMSnjZHb+5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HMLCmxHpK3+nihMltMtjUOQQ4OuAeeUr7866Udbiht0=:8pg+VcB/neJv+5ooHfkr+p/rDO9k8N1sNWaZMGc0gEU=;
X-ME-Sender: <xms:YJ8VazGn4kylpv5SsfnG1ZLHz2xY1m_CaY3-9hlOLVdxvsS3g9psHA>
    <xme:YJ8Va77fGgxRfHFUkpwPdTKg_o9y2nkkyrQKVsiiSY5426uBQib2Mz7HWHPvK5yRm
    bzNMsXmqdpOPOx6RXaZmhkXh7ljDCyHibQ908E1tvK5YQQV3hWZLau3>
X-ME-Received: <xmr:YJ8Va8ZBbYgsCs5JdTXqv-vbfPX_j55NzhUt9kaflDIjx7exgXK3yGE8UZSGj28kgMYDsCdWuT0vuPBu--8B_0-UMXosv3g>
X-ME-Proxy-Cause: dmFkZTGx35F96na5jwNlhKhlQlmsRvMVBKEXJ5badvwFnAtX1/RakoGtvesZPgq26W/uPU
    XUNOyY2r2JVB5btm5McEQ3s72Ph3AHgbG6togZfV5d8qprFqlnf4OBOHB1pILYL05vuq2l
    QIAoPpzw/DgqvzvaEqTCcn8aecafoPIz9abt7YQB+HzHDsW9i4oe2Vtx29ycvSWD4V/BTI
    Qtb8G//lce9Bx5zRm/KsS3xJXwvsBAjVPofBrYTPTKTAkHRIkpuWBxKk/dpM39IQHmQKA/
    QLkPtlDRc2GtKnRY5x29vnicX+L8EgARMWMFnP2rVqMmv/0fN5K5yakSY/e04PwFeGkfNq
    LdrG1iJq8TXvJwaML0CVyF4KqOu2yP6HOCBmWAfkDttYrqXRgm7V3ynJz9IEdmGDphI2iP
    lmN0WMy3osjUxEPFvbFYOox2SuFGboHxLKenHcsbHWTk21iJQ/bBowYEnrreFWCF8IUZuH
    0sSTR0FRpOyy0TMTUJWLIWjLmoDCzgIrToqCCCqGcQ3MlsRjZHTr/hOPX9aQzaYtyMrGjG
    4G2gGlwWpFBflWwVS/ygQJrG7A+KzEENNvah8lRei84uo1aTaRysTPHjws9W9As9bcn/iq
    T24ZMHrmgzXN3+w8Qi1PQkZqYco+B3V0YIkr6JX9RlTqyHkV9e6kuomcU0gw
X-ME-Proxy: <xmx:YJ8Va5co-eX2J8bJNq-8vQBC8OeEC_urKeotpjKHPUbSHoHY3olgZg>
    <xmx:YJ8Va1H4lpvugENtbU7XHviIIQdGwwhLMY4H0ZfDjyAeMgXdKPriMg>
    <xmx:YJ8Va7n04ba-1M5dVGSLm8NPoBr8CrksQ3KfmuM68yamWbCXcP4OTQ>
    <xmx:YJ8Va0PGsYNTiKt8vWaOFWKOzkNuvhKg20b_QQ_Q50jKjVviPYaBPw>
    <xmx:Y58Va03hPqgNka1YlVLkJvQmMk3ao4ParDN1atuhi946A1fEqqffavdN>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 12:46:07 -0500 (EST)
Date: Sun, 6 Dec 2026 18:46:05 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
	laurent.pinchart@ideasonboard.com,
	Prabhakar <prabhakar.csengg@gmail.com>, Kate Hsuan <hpa@redhat.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Tommaso Merciai <tomm.merciai@gmail.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Julien Massot <julien.massot@collabora.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	"Yan, Dongcheng" <dongcheng.yan@intel.com>,
	Stefan Klug <stefan.klug@ideasonboard.com>,
	Mirela Rabulea <mirela.rabulea@nxp.com>,
	=?utf-8?B?QW5kcsOp?= Apitzsch <git@apitzsch.eu>,
	Heimir Thor Sverrisson <heimir.sverrisson@gmail.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Ricardo Ribalda Delgado <ribalda@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	David Plowman <david.plowman@raspberrypi.com>,
	"Yu, Ong Hock" <ong.hock.yu@intel.com>,
	"Ng, Khai Wen" <khai.wen.ng@intel.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Rishikesh Donadkar <r-donadkar@ti.com>,
	Mattijs Korpershoek <mkorpershoek@kernel.org>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	Martin Hecht <Martin.Hecht@avnet.eu>,
	Andrian Suciu <Adrian.Suciu@analog.com>,
	Martin Hecht <mhecht73@gmail.com>,
	Cosmin Tanislav <demonsingur@gmail.com>,
	Vivekananda Dayananda <vivekana@amd.com>,
	Quentin Freimanis <quentin@q-lab.dev>,
	Cory Keitz <ckeitz@amazon.com>
Subject: Re: [PATCH 2/2] media: maxim-serdes: Disable test pattern generator
 for now
Message-ID: <20261206174605.GA568930@ragnatech.se>
References: <20261007204135.782415-1-sakari.ailus@linux.intel.com>
 <20261007204135.782415-3-sakari.ailus@linux.intel.com>
 <a2d805e4-71bb-4e05-9bd2-53d5f439274e@kernel.org>
 <asdLdp-Jiba_vc2r@kekkonen.localdomain>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <asdLdp-Jiba_vc2r@kekkonen.localdomain>

Hi Sakari,

On 2026-10-08 10:51:18 +0300, Sakari Ailus wrote:
> Hi Hans,
> 
> On Thu, Oct 08, 2026 at 08:58:20AM +0200, Hans Verkuil wrote:
> > On 07/10/2026 22:41, Sakari Ailus wrote:
> > > Disable the test pattern generator that uses the INTERNAL pad flags for
> > > now.
> > > 
> > > Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> > > ---
> > >  drivers/media/i2c/maxim-serdes/max_des.c | 3 +--
> > >  drivers/media/i2c/maxim-serdes/max_ser.c | 3 +--
> > >  2 files changed, 2 insertions(+), 4 deletions(-)
> > > 
> > > diff --git a/drivers/media/i2c/maxim-serdes/max_des.c b/drivers/media/i2c/maxim-serdes/max_des.c
> > > index 1cbe4c3a3233..cb43edf7a9ae 100644
> > > --- a/drivers/media/i2c/maxim-serdes/max_des.c
> > > +++ b/drivers/media/i2c/maxim-serdes/max_des.c
> > > @@ -137,8 +137,7 @@ static inline unsigned int max_des_phy_to_pad(struct max_des *des,
> > >  
> > >  static inline unsigned int max_des_num_pads(struct max_des *des)
> > >  {
> > > -	return des->info->num_links + des->info->num_phys +
> > > -	       (des->ops->set_tpg ? 1 : 0);
> > > +	return des->info->num_links + des->info->num_phys;
> > 
> > I think you need to add a comment here and also in max_ser.c.
> > 
> > E.g. something like this:
> > 
> > static inline unsigned int max_des_num_pads(struct max_des *des)
> > {
> > 	return des->info->num_links + des->info->num_phys;
> > 	/*
> > 	 * TODO: once MEDIA_PAD_FL_INTERNAL is enabled in the uAPI we
> > 	 * can add the TPG pad:
> > 	 * return des->info->num_links + des->info->num_phys +
> > 	 *       (des->ops->set_tpg ? 1 : 0);
> > 	 */
> > }
> > 
> > That way it is actually recorded in the source why the tpg pad is currently
> > not added and what to do to add it back.
> 
> I'm adding the reverts of the two patches to my metadata series. I can add
> a comment here, too, if you wish.

Just checking what the status of the metadata series is, and where to 
find it. The TPG was the only function the staging driver provided and 
this driver replaced. I need the TPG for my CI! ;-)

> 
> -- 
> Regards,
> 
> Sakari Ailus
> 

-- 
Kind Regards,
Niklas Söderlund
