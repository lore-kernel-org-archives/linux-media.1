Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817069;
	b=KtJqE512RjVyrSnQo7hiGfrl2wLDG7Ta155VUvBIYDnEA8VBLWUIJrnQNL+yy80gFmg+
	 kdXcpSAMAyQbRrCZmys6ksdgo6Mz4Id7o7xdvFZSVNwpz14m9W22AJazjBsz97PhylvUL
	 YzKN9Fi7WCuwma7LGqZdasB+Wbp+nAPX4hEOA6EFbfRn1iNAkO3KKVzYShK4oLlLlb3S1
	 2o7BQ4/NVhBf7FEvhefGjdaxAwppizJQ5PLHYxl2bjMYeH1rDy/w1rTvJ0S5B5s8pR/Ug
	 XArjUO8M6O/HHb4mvtoemF7q4gSADVcvZK3FP72RuChek7WDlP/j5Eu6IKX9qlftizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tYOX7MlC5pk/OrreXqNuyL+OGDgFBGEzWaSlpXfU34E=;
	b=c23xcISSd+wpxQdHS3Xa5JamoV9QH4EQJcV7yfwTd9xTSb/2Q+EIm5FPXJNIoYrS1gMb
	 yRXriwJKPqgSOEeZY2V7fx9kfpoCnsIhm3mDoMyMyvNgaqrx7DixCfcAG/w3MIxrAkpcT
	 gWrvqS5pnFDNK1nbNwXYg9qMPGTCHQad3NqwklK4D+VwKRYT0HYyAlk2OWCXY8ecoow0L
	 RUcRBAMGuR5mtUYgV/hhDFGZ9f7K9UQZACPqgbXP6G88XwCGDYZ0Iet1YVOgMYPRtpvcN
	 uc1f9ePzZgoXrRwgV+GGk7uC2xKj+Wj7lqq1pmlHl6ksSOFBkrJfZbA52DSe147OG3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TcEGpS9J;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0956606A33E;
	Wed,  9 Dec 2026 11:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0956606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TcEGpS9J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796817069; x=1828353069;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tYOX7MlC5pk/OrreXqNuyL+OGDgFBGEzWaSlpXfU34E=;
  b=TcEGpS9Je4NO0ut1UXUeJaFLMtjY26p56xKkseMA+MNlqLplt1qecGU9
   x2brC+cR0xfedn0jehdT91Rf2Egl7lhnGNFyitbe1NvbiuNAWNscJeHUp
   ZoQlXkPXI59kSa+9nDvClF+TbRC5sHYxCZDgETJ3s4YTi8SzRr45cGNJp
   NCJeKVTnvJRqzwyWkvQ6urQW0ML6Hwxi+ZfL4bEPq7x0KyCKueEvLDAN4
   2JSikQ6oEhppVqPMqeMhapyIBn69g62SsSq2O7kklC2e75pWeVnI/QBys
   iUzu/gEkVonUKefET4yzOLmc5s3nJT76px5LmIS7Ta4k5eJy4pZh6musg
   A==;
X-CSE-ConnectionGUID: 64maV1gHQJGvrISbSKBF5Q==
X-CSE-MsgGUID: E5sKLmeHSVazRaLzyszYeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5789257"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5789257"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:51:09 -0800
X-CSE-ConnectionGUID: TLUg9CaGQcyRr3h2+g5T7g==
X-CSE-MsgGUID: 2bTOq2CHTry+NU2VwhzJxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15273142"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:51:07 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 3BED3121849;
	Wed, 09 Dec 2026 13:51:03 +0200 (EET)
Date: Wed, 9 Dec 2026 13:51:03 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Jai Luthra <jai.luthra@linux.dev>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Pratyush Yadav <p.yadav@ti.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Rishikesh Donadkar <r-donadkar@ti.com>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
Message-ID: <axlAp5kTxSwir8df@kekkonen.localdomain>
References: <20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org>
 <xhkdbzeuezsgo.fsf@mkorpers-koolstof.csb>
 <axk8wCmvNs-W7B6o@freya>
 <axk_hvHr7LwgxW9o@freya>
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
In-Reply-To: <axk_hvHr7LwgxW9o@freya>

Hi Jai,

On Wed, Dec 09, 2026 at 05:17:12PM +0530, Jai Luthra wrote:
> The logs are a bit too verbose for a commit message, but I guess the bug and
> fix are easy to understand without the log.
> 
> Sakari, could you drop those lines when applying, or should Mattijs repost a
> trimmed version?

I can trim it (if I remember to do that ;)).

-- 
Regards,

Sakari Ailus
