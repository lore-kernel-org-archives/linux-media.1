Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726283;
	b=x8QCtqP0+NOLz2BNVXLb0UxUdMXT4raz1vxa2KaG54tjfcTej7scrEgibJyqa/b0da5F
	 FMp81hGkRtWEqtvJ4cHubJXAOckwY4b57kKmMAnG7PffR8Pzky6BjyoZKMROJNn0V6BWq
	 sjyOY+TaPIegIyA8/JlW1gv/7O5KBuUWkBYuQEceKzVBrZMmHAxaSkFm0pBPmUY1xjDrf
	 CzGxTwuhKvfG9p+MDGju28aF48xvviI3toiij0QhagtJs3eN5Do+d1BdP6QbX9GHLtj+y
	 af76C+Se76W8XC9PsCkEiux+f0DSbGViHM673+MoRJ4lFPBdH3CKU7Vc+hm37FV5K2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726283;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CswKca9O1p+pBRcHgsK4iXyHvmsZ/pV9O5ihIkTN1dE=;
	b=pcpbSIRj4qlulHLEUcDtPeQ4hVfrO3HnXBc+RjfYVF2rsbaPrTwSyCkmOPxnomN2S2ss
	 qZ5DaSCkpVVAgAre8k9FY/QX57S0rOKIrIad1IgmyOyat6amu4ypifRmufp5JeoAiAKYY
	 ijeRN0vTvyQL3pKQ3TiAHmMaeKami+vXOiWD3tAiqRguHs1kpC923erjeySpYwNzVGUrm
	 NxMcd9hrZPe1DuFRXb5gcRAGTUv4/B//td3u+zOz92vmOu4mLyLCfuHEltXT5GLkaVNzO
	 9Ks+Br+l6s2GpwSC0OfGVc4V7+Tg32e9YaYrRyuURHaLYjvGRQL0PYp1nN7cxY/tDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g1FDL3y2;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D0E606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 10:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g1FDL3y2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796726283; x=1828262283;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=CswKca9O1p+pBRcHgsK4iXyHvmsZ/pV9O5ihIkTN1dE=;
  b=g1FDL3y2PBIBHKC7eBH3ULvc010lFm2vDzlB6D7Z5AudX7a8eD3Agskr
   Pt18pV7No49A19tLA9Y1CX9mhJhQkk0HuIgLXyj8a5VjTKK3nZ8SLbbnU
   JKpqNx36kb3JGMkxJcEUem8f4XOfphKUS11cercYaBHKydh/fvrrTANJt
   WW07u7iH4rExwpHxu36MsKmv2o4bkntm03Mpr1kNtqITkVHKQh0olFeq8
   scinE2i47MYVflpkSf+XTO6pbWrnWQ/Gerb3lEgbCxwDFelxY+T3QqAdP
   hTOATdHy3varSzkUhC12tKYVptDcw94o8S/HZRXl56Ci2jP+PKMXksMoN
   w==;
X-CSE-ConnectionGUID: K/FSLsqSSEWneR3IFbLsLQ==
X-CSE-MsgGUID: 9xEGRc1OQp6L+6LE67oHNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5667123"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5667123"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 02:38:01 -0800
X-CSE-ConnectionGUID: kuhYL42nTt2BWlAFZNzOlg==
X-CSE-MsgGUID: yBGed5RTSw+jnrjTwiEEEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14742815"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.180])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 02:37:52 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 6BD1F121B3C;
	Tue, 08 Dec 2026 12:37:51 +0200 (EET)
Date: Tue, 8 Dec 2026 12:37:51 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund@ragnatech.se>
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
	=?iso-8859-1?Q?Andr=E9?= Apitzsch <git@apitzsch.eu>,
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
Message-ID: <axfd_1pTnlXzpc67@kekkonen.localdomain>
References: <20261007204135.782415-1-sakari.ailus@linux.intel.com>
 <20261007204135.782415-3-sakari.ailus@linux.intel.com>
 <a2d805e4-71bb-4e05-9bd2-53d5f439274e@kernel.org>
 <asdLdp-Jiba_vc2r@kekkonen.localdomain>
 <20261206174605.GA568930@ragnatech.se>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206174605.GA568930@ragnatech.se>

Hej, Niklas!

On Sun, Dec 06, 2026 at 06:46:05PM +0100, Niklas Söderlund wrote:
> > > That way it is actually recorded in the source why the tpg pad is currently
> > > not added and what to do to add it back.
> > 
> > I'm adding the reverts of the two patches to my metadata series. I can add
> > a comment here, too, if you wish.
> 
> Just checking what the status of the metadata series is, and where to 
> find it. The TPG was the only function the staging driver provided and 
> this driver replaced. I need the TPG for my CI! ;-)

I thought I had cc'd you but it turns I had not. I just posted v14, after
(hopefully) addressing Hans's comments
<URL:https://lore.kernel.org/linux-media/20261207124606.304453-1-sakari.ailus@linux.intel.com/T/#t>.

I'll also include reverts for these.

-- 
Regards,

Sakari Ailus
