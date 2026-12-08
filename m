Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736467;
	b=o76G4xjjxjf0plcyGhDiR3O2Mspi7xKzXEjfE9JPIrxlSs6M3U/iXfkKSb2XsWLoS/b+
	 VYJkkCnXQPXGYrRiBpv5f2aiu44eBbLqiVrwHHhhh/FH7Zcd6d0y0O4gM/EIHjMr744u6
	 5eG+hOh1eCvXj74ALBYwx7ycAI5fWKRhRzpWCVFjB6UHlQNvaFBrtOXp3CdslyWPdFZRc
	 W6nek5zXeijjgsortxgpshT2mbUzWp3GkwjYn8Rkr5gX26DZBgOpH8Zs4pFvtpqWxR6zJ
	 3ngeWZvazjwgeEGi4fKboyajvUAFKv/dG9a2v4uZaj8igJKgv+73E2ikk0MnUFyUVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736467;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Auwd+OfqGM8a/jlv5ZiuOlcGZQsAyZWHx2Vt5IxU/Mc=;
	b=rFJ+qJgXMCKGHPKjaROhbAjLQaAJ4krbj+ro4NG0aMPZDgoMpDXqra9svOXkYW6eMvQu
	 2cJS/eTDC3UEGk1NqWuK1dbegFecJp4oKa0YWvNgerPi+K4isg6z81M/+Il32ghLshLWM
	 IMb9gHraQzYUKKtvKf4i5gmWKfhfM4d8j3UWiTb6Ok2Ueg3V0a6SDOvrpPPD5wdmHkhEP
	 B8ry1oE69hZa45s90TZTwYNj32jhpK7Cf4ehST0O6kV+NkGlPUlqA7MVR7aYWLay5H9wc
	 Qu/DC8GH5YPvjM/9PkM9HJUIWQ2syfi95+goQH/Nh7pVOywH47iWzhQwj401h0yj6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=aaiOXbTh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=db3ry5mU;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4713F606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 13:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4713F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=aaiOXbTh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=db3ry5mU
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 5969BEC03D9
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 08:27:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 08:27:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796736465;
	 x=1796822865; bh=Auwd+OfqGM8a/jlv5ZiuOlcGZQsAyZWHx2Vt5IxU/Mc=; b=
	aaiOXbThCejeWcmkFBfXW4Wj/IPmmq0l09r2ra+OyR0BKctjxuruqSabqbnlg0Ci
	VHQBHmjOj2D67MLZ8Yx4g09ysshGtsZHDtzk3kqMBUbtI8b32Ff8UF2NGc33JBLw
	E20aDrTOcsvR8DlkON3IKVBfEAjUyHqKjHWtZjI/xVztxJHtaSsNNiXt441JqIa4
	X8DCw1lfG2/RAfQH7UYlYauGmo4nNl9TrSwfx6hKO5LjS1gSmUzMXVhZZXHpuKeH
	o0Wx+C42ASJWJDEJgjirl/8SQeXJ5g1shVUqtuEX5RY5zaiZEtYUw+1K2Xm5pJz5
	oa8rMOj3FHox1e/EtVlPJQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796736465; x=
	1796822865; bh=Auwd+OfqGM8a/jlv5ZiuOlcGZQsAyZWHx2Vt5IxU/Mc=; b=d
	b3ry5mUn1qi5UVbJjvz4CiJHCWOkvptWar8DgTf0Uk4A1EbDX+hgCjkraryJc0oi
	mwq+VvTxA/Czhv9IDo1ASpa9nOt8/nw/kaQLNIQPPYs/g7XCoTIXDLR7hAjT0EEd
	yPwmy7EI05lXTlagRGI8DkOyNx+liNkEhtmbsWRkVlYLvt0rAM9CpoqzYMLs86At
	fmixF7XX5P6UksoCJT6yW1wSyTsDSGd+4ypwZ9aVELPW6N1rvjQDA/lijxdlnaIO
	ETZ1nQW2QGGuEaklvf5Ido93/7ISKaskuwi6tguuDO8dVomGZ7xgNUifxJeWz+k3
	6HkGhbjJ2x0YCn10IDXhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796736465; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:aj21kgjKFp9On2ltdMGnRHDap9h1NPYrpRw+moHfdvY07aa
	XYySMozekXyDokZYMNa54fkgfdDewY9xonynZSsse2RTu5KfI5mxRGYkqh9IxsXD
	dYIu/LVvCuJ1E8928F2eoz/qc93lzxrh2Ums7kJsmrylQgHtLAO6UgByuTk7Nbr0
	Yede0sj4mT9z6d+llbkYYv2ZKteo8PTPQfLv4P3sAWIk/iydEN5J7UHbqrKQnibr
	4LXTXZ3zmHvFLkDSpmctup161IQJstcyDt5+5vHO09uO+DcTt0hTLeuhgBsW/BAz
	8ClRFCWFWknDDQHyHF0kL3/Q3AfOqqs+kC7vVCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uy1iSjwYsBfVN/i/F8f5pqM4cUI9x0wjs6RpUR+Db7M=:x0VgCBf1mkcMAp7UbVPVNopLNaG+Db+TknYZXcODM+A=;
X-ME-Sender: <xms:0AUYayxeSpWM343JSuk7EPgdIWaCpFWFrBs-rETsn0h0uV-G3uw3-Q>
    <xme:0AUYa51KDWiGFcVhGVRIU5GrJENq4da2DbsVaKR1_6Y-jwB3xKxgKKwEK2ImKEwy-
    iMWmJOAZDlznzuJN8sj1bPgYA_yfbzZbD4D11p9JPiV1OJZ3iBLRp-N>
X-ME-Received: <xmr:0AUYa7kcPWII8dK_VNbpoKHc5KRRg1-9Zvmjbzm-J9xtbLmu9S6KKluO3djjrDpEa7kYtOIIDk9_sD7fduqogubEDMp5UcE>
X-ME-Proxy-Cause: dmFkZTFJAL6nJMJw2fPlW695h/dwuVyrcIRhl9bQckfFn69iEnuEPRan0dNYOl5pZizvI9
    nxSu38nvHWgg+4BpRAT5fESFZP85t/O0G32NslF3GEYBHxYTW2pk2hko713WxTc+vYA2W8
    M9Q8o84jkjtuUU/kTQ8byP6A9GCHMR0jw4lunXi06lpeMpHg85x2fW/lBzqq+r8RFsEjND
    N2yKvu2CwxP63gy93x9YmU3A8rIFCvlrRcKYkRpzoGAlDUbEYxg8QggubA46O8zBvrEfRM
    /3cMeQyQD2wO6Z0ttUj9vKgHwHaXZhO5kI4aLDFDWot2BlDE3s+Q5AQw68k7WgNW+FqAp7
    5rj7gXh0hs7Ewkf4OAyqIAVIVxDAVHy7rpl2K8qHu8k+0xESjD9UM9x43T+1pI0Y79tu5F
    WRXfb1v6vpskSmclECTA26Dbq9K5iqjWG9pHM/giZ3BqVZadTNrBU8XjX5YFRC6cU7PkID
    g8PnbWPazLV5y94d0/xKFWHWlMccud9tsyAGYOW/KkjrMI0uJc2LvaX6HMmJkLKHh+jhds
    aZdGStbYz1KBEIPNUfmzVvtXojZ4HhVrYkQdvQtNokUPd8OJjLThlVKLy3J1DRasyeb7O5
    EsN3VxYAoC3JXP4Th75QiPPWSSL1jIJao23A6cp0IJWHo/oetlT6WucDQ66g
X-ME-Proxy: <xmx:0AUYaw60M_R9pU6xUJyvRlFMMcqsY0NeQXrwVJSQZ0OkIzZeBWtvYg>
    <xmx:0AUYa_xDhQfDRcxtU4TofRG7QsKCaukN6XUU-1hw3ffF5UJUt7nPiQ>
    <xmx:0AUYa4jO987zPTyfLtM7fp8GGR5DhHAXT2dmKNbjU-YW1144lYGeXg>
    <xmx:0AUYa2Z9g7NOhk6tE2GMHcKQ-55juBI4HyAQhIlghfLT9DAupctLqw>
    <xmx:0QUYa7yy2oBz64zYzZxaKrgaAhl7UmpvLf30CHuRDweaaEJM9ThNQmXw>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 08:27:43 -0500 (EST)
Date: Tue, 8 Dec 2026 14:27:41 +0100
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
Message-ID: <20261208132741.GD1344126@ragnatech.se>
References: <20261007204135.782415-1-sakari.ailus@linux.intel.com>
 <20261007204135.782415-3-sakari.ailus@linux.intel.com>
 <a2d805e4-71bb-4e05-9bd2-53d5f439274e@kernel.org>
 <asdLdp-Jiba_vc2r@kekkonen.localdomain>
 <20261206174605.GA568930@ragnatech.se>
 <axfd_1pTnlXzpc67@kekkonen.localdomain>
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
In-Reply-To: <axfd_1pTnlXzpc67@kekkonen.localdomain>

Hi Sakari,

On 2026-12-08 12:37:51 +0200, Sakari Ailus wrote:
> Hej, Niklas!
> 
> On Sun, Dec 06, 2026 at 06:46:05PM +0100, Niklas Söderlund wrote:
> > > > That way it is actually recorded in the source why the tpg pad is currently
> > > > not added and what to do to add it back.
> > > 
> > > I'm adding the reverts of the two patches to my metadata series. I can add
> > > a comment here, too, if you wish.
> > 
> > Just checking what the status of the metadata series is, and where to 
> > find it. The TPG was the only function the staging driver provided and 
> > this driver replaced. I need the TPG for my CI! ;-)
> 
> I thought I had cc'd you but it turns I had not. I just posted v14, after
> (hopefully) addressing Hans's comments
> <URL:https://lore.kernel.org/linux-media/20261207124606.304453-1-sakari.ailus@linux.intel.com/T/#t>.
> 
> I'll also include reverts for these.

Super, thanks for the pointer!

> 
> -- 
> Regards,
> 
> Sakari Ailus

-- 
Kind Regards,
Niklas Söderlund
