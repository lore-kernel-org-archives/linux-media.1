Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216309;
	b=SAj13jX7yCKI9vmfhFxOInBrHPmYYrWTb0/nBVf7UegvPXC6hH9jsC26wLnEHy+o4V9u
	 mYb3FvyM+cmnYDL1sqgsasauaZayOuZ2w9vJD0flbXcaV6ceNJkBkxNoM2sXzTdoPbisI
	 gR5yo9DkgfJUs0Spt/mmCUYPA836BzSRNGVJW6vwtOq+Xv/c/4aVCpzdOFOl6DJZ0nGb6
	 Yt0TxeglFkOlTt05lH6oKUooSA5RqyUM3yKv+d1gl6h/1qCLITvf4zzuYOTwnZcs8nceK
	 5tAk/xx0nTODHxRPTLsM17OeJE3yD7PuvcIkzGfA3LKG2g2S/DB4OCUI5KK/dwOBrcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216309;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=w6uUJEiBcRuZx60ILPufza60h3j6YUT0O0LBgV3KApU=;
	b=0bKFLyoMtcA8Bb6gfqtVifpuhWkE8OBkmmsCkweIu4t0/iSZJZR3UGFJohOtmkJLCKAc
	 VeXu+ABYal28+cxdKDkAOR68JTg1xhmRVdEoE4IAuHim8jL3AABNWjY8B7W8ACg9/C5SU
	 lDOsrf4qMdZv818YdW2hAUzYwY7EdlNmn5h2JlFKB48Kl4vFtjQoGicR01GMvsGLM2OfI
	 jtf0XnoETDa3M60kMVykeJqChP+HiTW6xq21MDI7JPRHcWqLNDJQ6jPUu7RHE2srcFFJ0
	 X/UtGeSCj/y5LFaFQldYZ9Fyfmg1NGgDBJy24pDDfrXEqiMa0vwuFgbz3CTtbrxTReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jW1UtXbj;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE7E606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 12:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jW1UtXbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796216308; x=1827752308;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=w6uUJEiBcRuZx60ILPufza60h3j6YUT0O0LBgV3KApU=;
  b=jW1UtXbjkTJm049b2V5uY6dyBsZLZ8NurBfqqpWdmSaR3IPLptWXXsdV
   a0BcC9j+8Ho5EhE9U5ndtElIQ02bSxC09S2OC6CP2IltX4C4QDDp4vux7
   emhiS6nPjaXciJiSoe77cWTtXbIV/ljQp/+FKP+pNsC+lrBGE+W0hOOQz
   u0p+Xr0/bloKe/SfplgvozG5p+QoNEJtYBpdDeZ3kaZNy14V84EEbHMQ3
   cLsz6JXLGsXnD2K4qqJpXw6YMrMIrKuG0d5HgvTq300AudWff57uZPwbt
   bRJUI8fuTGJhsCiuCCAFR+hfHQRFmptSyOGQwbqEtE0L61Q8O8grPe5ZR
   w==;
X-CSE-ConnectionGUID: aZx1zdNCSGm9IEw042SVVQ==
X-CSE-MsgGUID: Ek+h8+NzSPO2BTVSaXaNzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5145070"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5145070"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:58:27 -0800
X-CSE-ConnectionGUID: I2pk0ViKSB604TNzpNMdiA==
X-CSE-MsgGUID: CKKs2qSCREa7OUIxfW84hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15487883"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.138])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:58:21 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 5898911F92C;
	Wed, 02 Dec 2026 14:58:19 +0200 (EET)
Date: Wed, 2 Dec 2026 14:58:19 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, laurent.pinchart@ideasonboard.com,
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
	"Bajpai, Manik" <manik.bajpai@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>
Subject: Re: [PATCH v13 05/73] media: uapi: Add V4L2_CID_CONFIG_MODEL control
Message-ID: <axAV673FGR5paSAm@kekkonen.localdomain>
References: <20261118132819.213473-1-sakari.ailus@linux.intel.com>
 <20261118132819.213473-6-sakari.ailus@linux.intel.com>
 <213fafaa-754b-411d-8080-7741f747ce24@kernel.org>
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
In-Reply-To: <213fafaa-754b-411d-8080-7741f747ce24@kernel.org>

Hi Hans,

On Fri, Nov 27, 2026 at 12:29:31PM +0100, Hans Verkuil wrote:
> On 18/11/2026 14:27, Sakari Ailus wrote:
> > Add the V4L2_CID_CONFIG_MODEL control for the configuration model.
> > 
> > Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> > Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> > Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> > ---
> >  .../userspace-api/media/v4l/ext-ctrls-image-process.rst      | 4 ++++
> >  drivers/media/v4l2-core/v4l2-ctrls-defs.c                    | 5 +++++
> >  include/uapi/linux/v4l2-controls.h                           | 3 +++
> >  3 files changed, 12 insertions(+)
> > 
> > diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-image-process.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-image-process.rst
> > index 57c2baf34acf..15566f409ca5 100644
> > --- a/Documentation/userspace-api/media/v4l/ext-ctrls-image-process.rst
> > +++ b/Documentation/userspace-api/media/v4l/ext-ctrls-image-process.rst
> > @@ -59,3 +59,7 @@ Image Process Control IDs
> >      control value divided by e.g. 0x100, meaning that to get no
> >      digital gain the control value needs to be 0x100. The no-gain
> >      configuration is also typically the default.
> > +
> > +``V4L2_CID_CONFIG_MODEL (bitmask)``
> > +    Which configuration models the sub-device supports. Please see
> > +    :ref:`media_subdev_config_model`. This is a read-only control.
> 
> The reference is to media_subdev_config_model, but that isn't added until patch 23/73.

I'll squash this to the patch adding the Common Raw Sensor Model. It's
already big but this won't make it much bigger.

-- 
Regards,

Sakari Ailus
