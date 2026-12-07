Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646555;
	b=x9p73DpbudsrxkDl+WYxcAZ7y8KYYbu3HOirjssVUzv6Npg2z3QZ19nMFI6DQMCEF1Lb
	 kCmCyeinKNjFgvp6+MgWDjFkRKgB5F7IgLKyAJSTHBFUGx6/d8lF5h+K/Q2oi3ty/7MLg
	 dW/e/F+c0Jsq7aYyG0I6RbAVD0CKdDR7EHd5HMwBJTpIfqvB9RvdGhdsirgC683Lo92TV
	 43XugPe4V8jQL1kEIm8yfNrg3lxAW32GQwLa+gZ0/I5uWoSt1J32wdwhMldf6ZDQX4fl1
	 BafSsyJzkUCmNqqzn3f2EDC4K0W/mReY6RiGxKZH1ABzHxF00rk/qjj7ZbzBE9ho6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646555;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Svmv4CNa+UvqYU+zo88CQH3w+PliAQ6BrSJqw4OxVJw=;
	b=tY20x9VzMCMo2bONx+ULVM3OxlU1B3QvjLnhjoNF4AWg8qtsk1RXGqQhEVq79trNevg0
	 nzbm8FRBw2uWiS4Dur4Mt1NguGAiVKLegr+E0aKbpndqjxTtOaGCu2AVcRtoKDWRoMY+E
	 NX3IIGfIeLq6YZJD//ECo0rfSllwpA2sD27v4jF38j2wDlEqiozHd5SAXba0FGvHfLLop
	 6f9BujHw+UjxrOdJtqE1zZA5OzaxKhMJPEvzdN39yapDyL6V+RnLD2Pp+ytzHNV0unVtH
	 +a4khmp6xHqm8+UDDiEjba19zjTPrLOqtjNTqcJlHKOq5OHxfRg7rCUwL4MH3bznHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=koJutgfT;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE04F606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE04F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=koJutgfT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646556; x=1828182556;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Svmv4CNa+UvqYU+zo88CQH3w+PliAQ6BrSJqw4OxVJw=;
  b=koJutgfTFSo7NPKVqZBnoCbUqzefN3787Mu/bsPifF/DUdAVwwCkpjt4
   rvWu/r7jwk/EGKfKEAWuTB4eyKNdVkBkQyq2GqYQ8uwULjGXVfjSwwByC
   S9jvY8zMkmZfFp4Tg3bTVilL1rCMjMKI93X0wREv6d6MhFxwK21yk6tB+
   Y9iFBRtMDvkOA40LC+jw7Dwj3jpoPqzeqcZNeFWdPdMkfK2CqGMvZ0w6E
   wC34NEX4LqedjQj1uNixrd56qsbTnq66a3wzGtVEE37p4PwvcWuCo30DU
   ZCLKhPWsWPaUQbF57eUNa8unikRnLoFR3W/lWoBTo+FPtBX0FZUDjuA9v
   g==;
X-CSE-ConnectionGUID: td9bEC06TD+ojWQnZLvl1w==
X-CSE-MsgGUID: JSndbBqCRWCbordeMERKTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5657003"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5657003"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:29:15 -0800
X-CSE-ConnectionGUID: MjZbZJHUS5GMuSZYmgAvUw==
X-CSE-MsgGUID: qLIP6wvQSZiBQGpsOSe7Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14706600"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:29:13 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id BD68111F8C5;
	Mon, 07 Dec 2026 14:29:11 +0200 (EET)
Date: Mon, 7 Dec 2026 14:29:11 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: "Yew, Chang Ching" <chang.ching.yew@intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	"Sapre, Sarang" <sarang.sapre@intel.com>,
	"Tripathi, Divyamani" <divyamani.tripathi@intel.com>,
	"Bajpai, Manik" <manik.bajpai@intel.com>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>
Subject: Re: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8
Message-ID: <axaml8bziIUkIWSO@kekkonen.localdomain>
References: <20261203054404.688784-1-chang.ching.yew@intel.com>
 <axKnoT-D-dxNs9ZQ@kekkonen.localdomain>
 <LV2PR11MB3279530012F1958B6BB84466BAAC572@LV2PR11MB327953.namprd11.prod.outlook.com>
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
In-Reply-To: <LV2PR11MB3279530012F1958B6BB84466BAAC572@LV2PR11MB327953.namprd11.prod.outlook.com>

Hi Chang Ching,

On Mon, Dec 07, 2026 at 12:25:58PM +0000, Yew, Chang Ching wrote:
> 
> 
> > -----Original Message-----
> > From: Sakari Ailus <sakari.ailus@linux.intel.com>
> > Sent: Friday, December 4, 2026 7:45 PM
> > To: Yew, Chang Ching <chang.ching.yew@intel.com>
> > Cc: Antti Laakso <antti.laakso@linux.intel.com>; Sapre, Sarang
> > <sarang.sapre@intel.com>; Tripathi, Divyamani
> > <divyamani.tripathi@intel.com>; Bajpai, Manik <manik.bajpai@intel.com>;
> > linux-media@vger.kernel.org
> > Subject: Re: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8
> > 
> > Hi Chang Ching,
> > 
> > On Thu, Dec 03, 2026 at 01:44:04PM +0800, Yew, Chang Ching wrote:
> > > Set the CSI-2 port count to three for IPU7.5 and IPU8 instead of four,
> > > so the driver registers only the available CSI-2 ports.
> > >
> > > Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
> > 
> > I'll add Fixes: and Cc: stable here, too.
> > 
> > Can you either add quotes around your name or remove the comma in the
> > future? At least b4 in Debian leaves just the tag there, removing everything
> > after semicolon.
> 
> Somehow checkpatch.pl cleared and did not flag the signed off. Will remove 
> comma in the future. 

This may be a b4 bug, which is possibly fixed in later versions. In
general, e-mail addresses are separated with commas so having a comma in
the name part without quotes is bound to cause issues in a number of
places.

-- 
Regards,

Sakari Ailus
