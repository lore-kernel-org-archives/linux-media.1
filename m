Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416339;
	b=niZGv93L2yMeY8AalM9gSxufvGItIGYono3UYjbya6Cgw5PKpu0qbHJC4UPeX8R+uFIc
	 m4KK2F9ZEk11Je0nn1h6Cck70O7p8g+t7ut9dcG4amxqJwSs/TxkfZfxPKin+avHlbRqs
	 t2t4SZxllhfIjW8b6/k6USlQeAQT9gpzYs3xvxJcB+VbKTrU4nNL2v3vRgblZhN3mhtEG
	 lPIyCk3XYvPzTbbgEe2dkqV2Xy64vQyd8+P5WbNDYxL2dCt0Y7hUtRvJZOFhu5n/fwc/l
	 ta5GJZYpmMQsp2qYHBjOeT8uyscXNvLIUxHxKEXWKnh5UdllFIe7tC4n+xkwD2iQfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416339;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=8EGMe4mZSUwoeF9dHnq4Qy5tI+OhZ/b8hq8lVStYTzs=;
	b=PmRHNnxfhK3WbP4SKn0BVctpYtkzCA+vD1L/wfzVZNaZvX4LPNx1h9toD99xu7cKcwQH
	 b+2Onuf4x+Lk//QCwyPq0luzpfpJJRvT9IwBwEHGF7T/ymk6myxTua0F9qN1XYIfY0pN/
	 gNgDj/KZRsA+S8NhupLfuZeLMdJR3+kHW8BqemA51EnmygIJytGvqCadRbmAHMU02asjQ
	 o0Ze8/F8PgLhrZ6rHB2DGBUCEO2+LEt50A9TpzOPgQ3aUbVlXSV3o3ZjuOHJ5VUgP1iv9
	 /+PiCcdqN5n1whma6MBK2lqFpfc7RO2WO/NSZTn4yNdHeBPgQMIt5D8MzIafnFKCbMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BV206QaB;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A090606A31F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A090606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BV206QaB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416339; x=1828952339;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=MeldxRw/VpKa8KYy/x3gEEjnE34E97kI4G35ZpvPtQo=;
  b=BV206QaBM+v/3HmxHf7AY1hPIVdgHrRHIcEvGMcQ2/AObSN7kME5iIvy
   JIbTYekjlqXuN0ghPKfWIDIlDXu1deQkVqCKCtENJrlu1/xT+BS/GxUXc
   jogWMzp4db2Wlesxzk7C6NfbSY2yaoIGiPxwqVW4Jh6nAAKJKW7kFJhl9
   1cMsx2njajMYYKLxprkRl9e8gHRMQCkSFJbGLQAL5rvapcWOHVWdol8Wn
   EgzEK6kwxTnJPE+XyvDfO8ZMh3/SkxyorqUbE3MzUQs7d3rQyt05IQko9
   l0Pr2X1cAeSWE4gTnxFKoG2aNdne+a7x2MDFGPX7rThdNxtKyqG+72CKB
   Q==;
X-CSE-ConnectionGUID: dKf76pEJRw2dWKK0ObvWoQ==
X-CSE-MsgGUID: CQL9OaHZTa60xy66gzm7Iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="711954"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="711954"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:18:58 -0800
X-CSE-ConnectionGUID: UZAoVfufQ7mzKrILAGOK7g==
X-CSE-MsgGUID: r5VCoE60QSSA1+0x1//uMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17544930"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.238])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:18:57 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 53FCD1205E3;
	Wed, 16 Dec 2026 12:18:54 +0200 (EET)
Date: Wed, 16 Dec 2026 12:18:54 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	linux-media@vger.kernel.org
Subject: Re: [raw2rgbpnm PATCH 0/4] Fix stride handling
Message-ID: <ayJljia6jOf0lb6b@kekkonen.localdomain>
References: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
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
In-Reply-To: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>

Hej Niklas,

On Tue, Dec 15, 2026 at 10:26:23PM +0100, Niklas Söderlund wrote:
> Update all pixel readers to allow for a strictly set line stride (data +
> padding) together with a specified size. If the input frame is larger
> then stride * height it is assumed there are padding at the end of the
> frame.

Tack, tack!

Jag har klistrat dem in!

-- 
Med trevliga hälsningar,

Sakari Ailus
