Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916305;
	b=nASSsiUyv/gi+1TibBaQ6AJSxd2OJhDbiBno9B4AuzFFxHsftp/Lofq81JKHsxsR0zAG
	 fExJolAq/g1OI78sypJHJcvULHU6WngPHDuJ96NX6hevHkAjNjnN+/zgbO6DHWUzcBW7z
	 pqeqEqjoBrYx4Ju+EfvdJ7sMFsX9Dvd7JMDL2uHTuImOIegnKqup+RBncHFGI7TvYTTrA
	 KUTqNaZOoOPj5nRM3A+g7xgBZyJvoIbhKm+bgxvXAfwy5zJqssAQoHac1PNgAa9+zTNXQ
	 GISXZowTVRFZ4dMERFni4Hr/ak4hi0YT3mnw2BtUHfIaC1f4ZKNlgIrPzHUcCXQYpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916305;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=TCwgARPRHrTfsD/YzQyKTmUksZ1FqXFWbBvL0DK5RAQ=;
	b=TBYDa//zAoM/8tvxfimAYuCgMugvLsj8iYmsDH8hK043xHhGce/ZtResQy/sTKeK3ny1
	 Q92QedJ1dYqR7BNCR3G6uABcVdNp5UfXcNdA4Tc65ooPxSqyMGi7+2JWUqWSAhp4LyfPY
	 nzECr9fiAl+NIar3D8i8s8Pj+LapK6hneApLMcZRS93mYL7IR36GGSy0e5n0gjwpwGM0B
	 rpVHWRzqpj+qej0n/Q9fmXCKO3F5HZgmM3+uTamCUtkIBRAI1eyg3Et380ey8tgT0mT6Z
	 Kwdcfn9NgdawcUnGlGEzfTU7NPbjqSDHletku/KFYjL9dPNEHLA8yrDjznAoVD3mB4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=F3zoIToq;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7F3606A334;
	Thu, 10 Dec 2026 15:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7F3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=F3zoIToq
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 94A70289;
	Thu, 10 Dec 2026 16:22:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796916138;
	bh=LueLdRJjwBci/51n40XAUhpeZH7/lJ/PhdU3b5B7fyU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=F3zoIToqijHR1/ZdEa/YcRKRvL8DyXT96zewhPtsAaAGL2vHMaTmuHCLkibX40ELS
	 lj3XnBgMpcamaMYqqU2HLvdfKEjEddz0Ik+EpoabAiqm12COArAzmJbkrKMVilHIBq
	 K6hBNCg8VRHmjZ3/Y28vXRq3kIAHdCI9z/EbCN9M=
Date: Fri, 11 Dec 2026 00:24:58 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: kieran.bingham+renesas@ideasonboard.com, mchehab@kernel.org,
	linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media-vsp1: Fix resource lifetime and error-unwind
 issues
Message-ID: <20261210152458.GA2111496@killaraus.ideasonboard.com>
References: <20261210152236.445219-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261210152236.445219-1-202300460064@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 11:22:33PM +0800, Tian Xuechen wrote:
> Fix the resource lifetime and error-unwind issues described in the
> individual patches.
> 
> The changes were statically audited against Linux 7.3-rc7 (24a19b953e2a).
> Target object build results and limitations are recorded in the accompanying
> review manifest; no runtime or hardware test is claimed.

Stop wasting maintainers' time with untested patches.

> Guangshuo Li (2):
>   media: vsp1: Fix potential LUT entity leak on pool failure
>   media: vsp1: Fix potential CLU entity leak on pool failure
> 
>  drivers/media/platform/renesas/vsp1/vsp1_clu.c | 4 +++-
>  drivers/media/platform/renesas/vsp1/vsp1_lut.c | 4 +++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> 
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907

-- 
Regards,

Laurent Pinchart
