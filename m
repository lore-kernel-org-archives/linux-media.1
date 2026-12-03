Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304890;
	b=vAtRIXY/Kiy26B+blhPCSXVRzwaGMPoHk0V9XP8N2wzTweZlw1y+pYG73nc4Kq2QbuBS
	 91b8jCM2H2jukN1PYx5k7BSFcBzQUS8t7MeRNXu+MIgQQMAkVv/wXipszjEhtNhRP+cW6
	 8NCM+P9/v8CRDRmC/5VVqZqeTor7U3+GFFt8rEdHIE2B1qgBVwbwAj1S85rbEiNQOelxb
	 XJIKIp/7Gk/vPWPh0KR3EWAUjIBwCyLiDkBGCgKsAXDOPePi4WfoIK0thQGtsP7/1m15Y
	 PCFaOlc7HQIB6n7rR16Zd6pbTYgwvapqyov5Kamltdvy3BOhBrZyBScs8TAe+Mawasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304890;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+oN4VbTjiJCQetda9qlYZK7ttzQ24YXfw5diaeTqCnY=;
	b=PMEUmDnYx0wWfTQfPgHoivt9T1qltnMrh8J5CXJ6/ocWnFlJBg7h3ZswszzOXvfASa7u
	 55Gc+XryHFjbSVAX+YeXacY+S4rjLemR0qXxNvBnyLUGOO5BaNPdR2agi/d9fBPL5Yi/A
	 WF9c1VmbplNVXkg0i8QoxCiuBRU5QXso+7zLtlne3ziKxgcOto49o8HpS88we65dMgWHB
	 0C/ZrVIEJFN+7k4ef1bPlDpYDlN1m8c4PMyq6ncFYjSSsLFHoCthWq5ZEn2lBOrgCrAmg
	 /EtH86l+DEId7y0QoZzDk2csG7wxZFb1XF3/kU1vTbmv71xXAZQucHwa1lNl4tNZuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VHKeY7HS;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7331F606A322;
	Thu,  3 Dec 2026 13:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7331F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VHKeY7HS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796304890; x=1827840890;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+oN4VbTjiJCQetda9qlYZK7ttzQ24YXfw5diaeTqCnY=;
  b=VHKeY7HSOiHuuGfXUBYTD4ajuYlS/nBuiyEx7OYvBoVL44+k7uUBmpF/
   RRA9QKUQzg8NeFTCdOdlk0p740hHngveGxRpOjinXVf/LOF91rdBeupya
   6ObF7TG9zmL2WV3/zHqEC4OYEWhH/tzgG4VV0Gc/pIGe1qXK4AfMaKPjf
   2V03fyqf8aDTpHgFTMWExG6jbmNVl+zwrx2oLCRzN8Y2G1tTJn05f+WvJ
   nINHc/I/TXiaNzx6pmydyk5NjfTJvlhKJdPgxiNWMnrNUUuCi5Ua7ceVy
   nYKZwOJ5boEowEyCQKGq2MKWPj9bgQwGkyyq4CpiRdYKbPVfwgyc0+2nI
   A==;
X-CSE-ConnectionGUID: /Uma77F4SsS6z3Q2gsSlLA==
X-CSE-MsgGUID: 462Ofu5mS0SaZd2YXO2ikA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5201507"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5201507"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:34:49 -0800
X-CSE-ConnectionGUID: 8/hY2DHoT/WnYDtCELk6ng==
X-CSE-MsgGUID: CmFK4rCFTFKfWOJMJqe5Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13650444"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.74])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:34:47 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 2D2481225B3;
	Thu, 03 Dec 2026 15:34:45 +0200 (EET)
Date: Thu, 3 Dec 2026 15:34:45 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Jake Steinman <j@metarealtyinc.ca>
Cc: bingbu.cao@intel.com, antti.laakso@linux.intel.com, mchehab@kernel.org,
	hansg@kernel.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ipu6: Don't stop or close a stream that failed to
 start
Message-ID: <axFv9Yg4IcDvwiO_@kekkonen.localdomain>
References: <20261106121905.42571-1-j@metarealtyinc.ca>
 <avLwlhbOg-9EJo7g@kekkonen.localdomain>
 <20261110192341.1305587-1-j@metarealtyinc.ca>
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
In-Reply-To: <20261110192341.1305587-1-j@metarealtyinc.ca>

Hi Jake,

On Tue, Nov 10, 2026 at 02:23:41PM -0500, Jake Steinman wrote:
> Hi Sakari,
> 
> On Tue, Nov 10, 2026 at 12:23:18PM +0200, Sakari Ailus wrote:
> > Please be careful with git send-email arguments in the future.
> 
> Sorry, that was a quoting mistake in my Cc list. It's fixed for future
> sends.
> 
> > I wonder if any firmware communication failure, a timeout or other error
> > should trigger the IPU reset (once the users are gone). The functions
> > communicating with the firmware should also probably check that condition.
> > I just sent a PR on IPU reset changes, they probably don't address this
> > problem though.
> 
> Agreed. This patch also applies cleanly on top of your ipu6 branch. With
> "media: ipu6: Return errors from stream stop and close" there, a failed
> start already marks need_reset in ipu6_isys_start_stream_firmware(), and
> this patch only skips the stop and close calls that can't succeed.
> 
> One thing I've seen on Panther Lake: the PSYS is a child of the ISYS, and
> as far as I can tell the ISYS isn't runtime suspended while the PSYS is in
> use. So need_reset can stay set until the last PSYS user goes away, which
> in practice means restarting PipeWire.
> 
> "media: ipu6: Don't mark need_reset based on returned buffers" covers the
> IPU7 case from my need_reset RFC, so please drop that one. I'll test your
> ipu6 branch on Panther Lake and report back.

Can you resend this so everyone gets to be cc'd? The process effectively
requires the patch to reach LMML as well.

-- 
Regards,

Sakari Ailus
