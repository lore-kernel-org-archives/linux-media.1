Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211132;
	b=whXQ6ThEQd0aTM2cyPSTNBu93FGZlFEx/mMgNVI7ZaXbVgWRbMPq4Yd0wTtrsFFLSaYr
	 5plZkFq7b0ydKuLkcyZTI03pXVH8rL/FBCwClEAgG/d/FGuvYaXrwstqUaJ6ZsLg3zw6A
	 650D+uCp+CiSNAZqERx8otLS0JZiE90MMQAQmx3TBO/WaWDcj658zh9+pXyw+YnrZu5fi
	 1RKylMFG51TPY6BglH752jjzVwsAixVVaOCVqG7HhmkTRd0UUUCEoVNBhKjiEn5C7itNi
	 SJF6UG1VcYNc25NPte3t0jru+JYkxeWjN1FMMwHSGM3Lo4BqTS3AxAXFgn8HekKLUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jfF2e7cdP+4tCqvkp1Q8eJzZKqClJhq9BtiebETB9DM=;
	b=gkM66+81ck8aonvmpJa9YjcUl9h31Aj+lqIpGTwAdUwQ2/Bd4/xxqQcVnFQmTGPiTh7n
	 rj8LJ+lRDWgeRYR34bjJFbmt9USoQsS8SsoKvCW5Y21ozI+CLj1U2Z5Fsn4HaDKLM7kGK
	 haQ9eg3GLY6RejEMzghXS/SVmmXHb9N82R9+f1AavjyA5I90wK+IwIDXgoEDnakCKGSwY
	 lmOxftitCAP5brW9dVG09Wr5MBdG5mJ+hqNfVkhzhhPQIC3x6Zg3Ldj7xcaW0Shljye9H
	 OIewlui3Mg3xX0bjKpTY6UoOjO4G/qo9L06D9NDW2dx+kNoRES5bCJSb1MKJwfj+VYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UCQ5Csxx;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47760606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47760606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UCQ5Csxx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211131; x=1827747131;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jfF2e7cdP+4tCqvkp1Q8eJzZKqClJhq9BtiebETB9DM=;
  b=UCQ5CsxxKWvpDsmGcsXVygn7i9WxZ00KTh88Gyh5uS+kFZuHzDolEnSY
   Y4/E8nHbvAP9kBD86109WvkFCT1Q1Bvlmi77Fy0cq99BG13EFSA57tStb
   o7a5RvIhmbn4xb5RIPzOMYRsJuVvV7OX9yhi/U5i86H90IWe3BSMUovj9
   jynV0ECmatghHeSY9SBDnwypRf5VP/HdFzvqyCOu0z0vyAXyLbDtB0ZEg
   pEAcx36KRALw6KqHr7vvAyt5LEA3XBx4nwVVgxLrN8kfiQEysUR9Y1VZ2
   JvMt/R8MKfIVOtnXa+Hsp+SVDMOh1v6KtBIvX2OQbi6Mdgf4HNqwS9zjv
   g==;
X-CSE-ConnectionGUID: +GvdFZgXRBOMxyVTBxc24g==
X-CSE-MsgGUID: qHurzJBeT66uQ8BaH1sikw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5045071"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5045071"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:32:11 -0800
X-CSE-ConnectionGUID: keJdbJApS7GZNAjoQpX0Dg==
X-CSE-MsgGUID: XhO4qnP1RiqDjXxXeI12yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13719397"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.138])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:32:04 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 1E82B11F92C;
	Wed, 02 Dec 2026 13:32:02 +0200 (EET)
Date: Wed, 2 Dec 2026 13:32:02 +0200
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
Subject: Re: [PATCH v13 02/73] Revert "media: mc: Keep INTERNAL pad flags
 just for the kernel, for now"
Message-ID: <axABspt_BqfzhhOV@kekkonen.localdomain>
References: <20261118132819.213473-1-sakari.ailus@linux.intel.com>
 <20261118132819.213473-3-sakari.ailus@linux.intel.com>
 <8a16f246-afa7-44ca-b60e-a9d420bdf6fd@kernel.org>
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
In-Reply-To: <8a16f246-afa7-44ca-b60e-a9d420bdf6fd@kernel.org>

Hi Hans,

On Fri, Nov 27, 2026 at 12:13:25PM +0100, Hans Verkuil wrote:
> On 18/11/2026 14:27, Sakari Ailus wrote:
> > This reverts commit 77a10651b2f23b6a56d27570fa9a870f8e977125.
> > 
> > The INTERNAL pads can now be made visible to the userspace so revert the
> > patch that made them kernel-only.
> 
> Please explain in the commit log WHY it now can be made visible.

I can add that.

> 
> I'm not convinced this patch belongs to this series, to be honest.

What do you suggest? The internal sink pads are needed by the Common Raw
Sensor Model found later in the set.

-- 
Regards,

Sakari Ailus
