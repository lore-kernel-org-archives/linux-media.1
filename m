Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=195.140.195.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980592;
	b=IbnFmoIMVj2NfUrkW5LKBukOxpiklwftBCqfP30lN7rWDG9tK/KnQ9WKDUnnE0uT3iP+
	 NwWg231JkauIi1y7b7ZWnQtQitPDJL0maWqxwET9ca/oDLxKiIpxXiBFtaRtLq6wp9Ue4
	 erPDhTOJdh8tsdaKt5hFt3CBL0ckjIsZ6WJ8RNhBjIw4jYSjja/JYZbMFCQ7WfZZV66ec
	 lYaFq7eKyJXxx7cM+ZhHQg7CuXB+cepWcYWZzNqZo0jAWNLQi4EaRCu/dYlgUf3tbSP85
	 8Yh0rYkdTV26fzQETFxk2T3ZOhqBmDMbOKB5H2LFhAF0UNZybxc7wYssofgnqQi9t6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=78r5LrPZKWZ9eSy+tpTi0hrLdOqNt6oiC7MYJ4aZdMA=;
	b=h5vl0WZ/mipg7ssNI20h/OH00l+UfiLtvhNRY/hRX/g4/WoJuw3Qc2YrbpCivzn/8+1m
	 tRa6SLG+2EkUk1n//ybMaMOwJ9IrPOrEIEKqsMPO8/exCIt7tc9kpgZobX7qFODt5Z4Qi
	 sMfJxhip7Qiix9H4tCWiloBIHh7AThjRWQvqQqynkVzzVyRFw4Z8kEtapOvMCH+qIaCeC
	 Zdub2VClqmabYHtkcUvbSAk87yXX+WlHS4g+DFVr1y7a1JaqJN/Wbi+ezpZq8q4dsLRbW
	 aTXm8KCBAguV3jqIYqDSnWpq1zaVdrBLXIJfWXCVUhc86k+JLgeRPtJ4vZQx0roRkCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=meesny header.b=VfY4jHuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=195.140.195.201
Received: from meesny.iki.fi (meesny.iki.fi [195.140.195.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB44606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=meesny header.b=VfY4jHuF
Received: from hillosipuli.retiisi.eu (n18ws8cotq5gnfn8-1.v6.elisa-laajakaista.fi [IPv6:2001:99a:0:19f:4ce7:0:938c:d2f4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sailus)
	by meesny.iki.fi (Postfix) with ESMTPSA id 4jm3pv2mHRzyXt;
	Fri, 11 Dec 2026 11:16:22 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=meesny;
	t=1796980583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=78r5LrPZKWZ9eSy+tpTi0hrLdOqNt6oiC7MYJ4aZdMA=;
	b=VfY4jHuFXTGCCCNpExE3j000Ibh+B0d412gtlTSCKieCy0pQj97LGuReUIj6ANcWOFM5+8
	WnayKSrKdVsBA3fOlLFlM9yF57CiPh9qiEeL8C7/nV1pIkLpytZZyHqh66LyIlRt6HCXPj
	dl+KRAlCTbo4h/lWZ0H8Pi0wWIwiiiU=
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=meesny; cv=none; t=1796980583;
	b=BPsYzK6rvj3tuqCbfGyxvEUTPQATdjw+IAC/6SOOJ/CYcDx3Mw4t96IR11GTOmfDf6Vw5Y
	xLWW5AKJbYxfaZEAVirFNsbMOZruLrFTx9zG+R87llr0wkmpnXmfie9qu8IY7EhA2WatoZ
	LToiMNLUvjYXzbKUU37xYnQf+Bj3uAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=meesny; t=1796980583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=78r5LrPZKWZ9eSy+tpTi0hrLdOqNt6oiC7MYJ4aZdMA=;
	b=Dxe+OG9sh4HCNChqkXlXoMSwajsnaa/Bzzqu304JOESu0UHqVCGDFICnZ2KflkEzVR06ho
	a3/ukO/L1xhjvsKVS8VKzSl/ULUbsmE25TZ6pX3/e+Yb4e5JfJhva39bcWv5TnzSoKWQ8V
	rGJo3jlCVGFxIdToKGKxeRRniA4Rrig=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sailus smtp.mailfrom=sakari.ailus@iki.fi
Received: from valkosipuli.retiisi.eu (valkosipuli.local [192.168.4.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hillosipuli.retiisi.eu (Postfix) with ESMTPS id 21BFB634C53;
	Fri, 11 Dec 2026 11:16:22 +0200 (EET)
Date: Fri, 11 Dec 2026 11:16:22 +0200
From: Sakari Ailus <sakari.ailus@iki.fi>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Elder <paul.elder@ideasonboard.com>, linux-media@vger.kernel.org,
	niklas.soderlund@ragnatech.se,
	giulio.benetti@benettiengineering.com
Subject: Re: [raw2rgbpnm] [PATCH v2] Fix sign compare error when checking
 file size
Message-ID: <axu_Zvise2Z5z527@valkosipuli.retiisi.eu>
References: <20261211020134.1164453-1-paul.elder@ideasonboard.com>
 <20261211063123.GA2180460@killaraus.ideasonboard.com>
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
In-Reply-To: <20261211063123.GA2180460@killaraus.ideasonboard.com>

Hi Laurent, Paul,

On Fri, Dec 11, 2026 at 03:31:23PM +0900, Laurent Pinchart wrote:
> On Fri, Dec 11, 2026 at 11:01:08AM +0900, Paul Elder wrote:
> > Fix the sign compare error when checking file size by casting the file
> > size returned by ftell to unsigned int, as it is a signed long being
> > compared against UINT_MAX.
> > 
> > This fixes the following compiler error:
> > 
> > FAILED: [code=1] raw2rgbpnm.p/raw2rgbpnm.c.o
> > /home/autobuild/autobuild/instance-5/output-1/host/bin/arm-buildroot-linux-gnueabi-gcc -Iraw2rgbpnm.p -I. -I.. -I../include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Werror -O3 -Wno-missing-field-initializers -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -Os -g0 -D_FORTIFY_SOURCE=1 -MD -MQ raw2rgbpnm.p/raw2rgbpnm.c.o -MF raw2rgbpnm.p/raw2rgbpnm.c.o.d -o raw2rgbpnm.p/raw2rgbpnm.c.o -c ../raw2rgbpnm.c
> > ../raw2rgbpnm.c: In function 'get_file_size':
> > ../raw2rgbpnm.c:78:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
> >   185 |         if (file_size > UINT_MAX)
> >       |                       ^
> > 
> > Signed-off-by: Paul Elder <paul.elder@ideasonboard.com>
> > 
> > ---
> > v2 is rebased on Niklas's series that got merged recently.
> > ---
> >  raw2rgbpnm.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
> > index d90d4b5ccc91..e1d31711f41e 100644
> > --- a/raw2rgbpnm.c
> > +++ b/raw2rgbpnm.c
> > @@ -78,7 +78,7 @@ static unsigned int get_file_size(FILE *f)
> >  	if (fseek(f, 0, SEEK_SET))
> >  		error("fseek");
> >  
> > -	if (file_size > UINT_MAX)
> > +	if ((unsigned long)file_size > UINT_MAX)
> 
> Looks fine. One day all of this should be rewritten. For now,
> 
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Thanks!

Applied with s/int/long/ in the commit message.

-- 
Regards,

Sakari Ailus
