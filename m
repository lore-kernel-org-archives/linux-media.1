Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631916;
	b=QQ5PVeyzvgUHoaQV7c87RasLfpSdSxjwqF+i/JK/OUyucppDXjdtK5o+yGpt3F9aOZlo
	 YkU8RbL8YwAN7drsB6xwQ5OxGNo9Wc3MhQtSwnpwFPlKquXtrsZQnCo4jo7wstPGVzIYx
	 9kuzbYf9wo/7jCha3mbvTt/Xag1zEtQVlW3f9Jc9tWxyxoVHcLsRWFGlaWmCB5tNJFBzH
	 4Yk3RGJc52/kaXK55Osi7+FD2qvGYSLt/s4loxzDN16Ge2BZ5ZkokmijQzueUIcb3hCn9
	 KR/Ppys4xXk15RvvZlrHVtKEo/059Y5c+HdqfxCIq8Kb6G9Xhw5kHe/dkxk7fwMzdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631916;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zKWuame6rI33NP9eQuzPXMoLuh9e4MaKJeVZt6rAUG8=;
	b=rns9fbWLkG1rZ3AgjbqG751TJKRX7xrKkXdXUeF6CL/sZb6FgkYXpgLGZEbzQvGtlf1n
	 VL3nLXorVxFkIIzhORoMbamjkKxgP8GmC7F2sbCRbtCXMzAiuz9EA3QqIk4lZZ8HTzVEH
	 jFGstr2rp1l2g2ynW1LAasVod7uLLq4etfmtEzFS7L5eBoaptu8fcWx9dMov/a2HM6KRI
	 8eE9kmAN74cHfKPT10kXJir2T+e3d4W8l6Z1XQ8cwS1MgpdIf95vkP2emp2YlS2BLoCPh
	 z3/7e/KM10mntfAjchZBBQJgZn83aLRGlpvawt+VeNcPNfoyoCF2F6XM1d8VRi/1+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mid14BNY;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AAF606A31D;
	Mon,  7 Dec 2026 08:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mid14BNY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631915; x=1828167915;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zKWuame6rI33NP9eQuzPXMoLuh9e4MaKJeVZt6rAUG8=;
  b=Mid14BNYHJr6CYbaqj4LRwT9+Y3vE7I16Ws7bKbjMV0+snqBeiaXCPK8
   UbWPWRSAdQblmmNWl6wQtTD+0VdHVCbSekZJvetV8u1RziDXgtj4F3DV0
   qmpMXPqeDfsJVN2mn+M3W2EhojszLOSrt4neX+qGstbachIKD4flFJhTo
   8c66B4M/Mu1jna3se+BMb0CviZjdSdDlvMx4rYQHPODt/UTHVKJR1Owpx
   SQeEg+gTne/RUuwvSPFg0Q0i0b1fjklB9zTJzXeLUgPwMTu/VJ8wRbsjP
   lR8iOq6qMBLINjvsqOgTyc2OMi7yke4aeRi8Y/YwpAy2hee7LWJHn6xUw
   g==;
X-CSE-ConnectionGUID: CITfvRUrT4WhV2UZUddoKQ==
X-CSE-MsgGUID: xtZx3LOOT0mhZ23pTGljJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5457830"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5457830"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:24:57 -0800
X-CSE-ConnectionGUID: cgTiFto1R5ycAUyk9+D9IQ==
X-CSE-MsgGUID: g0PPSU25SfqP8Nq3FCYuQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14984517"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:24:53 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id AE30511F8C5;
	Mon, 07 Dec 2026 10:24:52 +0200 (EET)
Date: Mon, 7 Dec 2026 10:24:52 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Robert Ijtsma <robertijtsma@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>,
	Daniel Scally <djrscally@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Antoine Pichot <antoine.pichot@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow
 clock-noncontinuous
Message-ID: <axZtVMqVskdNNgfd@kekkonen.localdomain>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
 <179661713395.531324.11436943405336457859.b4-reply@b4>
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
In-Reply-To: <179661713395.531324.11436943405336457859.b4-reply@b4>

Hi Krzysztof,

On Mon, Dec 07, 2026 at 05:18:53AM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-06 20:31 +0100, Robert Ijtsma wrote:
> > The OV7251 supports gating its MIPI CSI-2 clock lane in LP-11 during
> > blanking intervals, which is required by CSI-2 receivers such as
> > Qualcomm CAMSS on SC8180X.
> > 
> > Allow the standard clock-noncontinuous property on the sensor's CSI-2
> > endpoint.
> > 
> > Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
> > index 922996da59b2..8aee4c9799ae 100644
> > --- a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
> > +++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
> > @@ -60,6 +60,8 @@ properties:
> >            clock-lanes:
> >              maximum: 1
> >  
> > +          clock-noncontinuous: true
> 
> It's already there through $ref, no?

It is documented, but the device bindings also should say the property is
relevant for the device. A lot of what's in video-interfaces.yaml isn't.

The bindings for ov7251 also use "additionalProperties: false" for both
device and endpoint nodes, so AFAIU the above line is needed.

-- 
Kind regards,

Sakari Ailus
