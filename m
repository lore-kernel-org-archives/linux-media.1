Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285517;
	b=JK9HtBnojzarFQWUCMW142B5eAL4uf+FcD2YJ6luJdUZkbgdUr4m65eP+E54iG9Ol7PD
	 pqzLZdDHc99hBtT57ywrlr2jsBIkdx7HfG3WXcOtTwKRjYKd79AjJnAsAS4qSzyEEljtM
	 xsfxJqfCKMztndZjz6wi7G9E+pIDqMSMXbEQg5U5LAug1cbLPLmNrRoDY6LpFpxk9En6z
	 S70jntHbV+eL43S30rxsvIoQ6lV4lzfBaL6/NevgQ3b8k1fr5tgApdjOY8m+U7atFUO5Y
	 BEpNzNpOUVSVcUOZjJu5VD7UlQgPwbXJh2b+le7Q+on3rNtham+UNLlq3IklI2wHXlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
	b=x654GzcuJD0tAbbEYBF4eW0V0vfT6tHAZb2jKDlor5NZFregLmtgEXeUy4TjAJ88bGhI
	 BJzHEuiAafo8ofse/VDVKfajsLnf1oLvqs6HakjbYi+xgSlf2A5jzzKbTDTRgBVE5jAP8
	 8M694zP2i43i5nkztebPie/WhGW9WN3F6EtrXaiz9jui0gcnjePXYhRRzbHTtuBtOjEs3
	 ev72F8qU5norXu2fvcQB77MQutppGL4NlKsNl5tktATxaSPm5oNWm9QD6sL+BAbdVeJIY
	 Ku+NOACSFqoe+XLhQLOhSyvhsDmqgkwFg0aAww+wxnKbgPBnQVGv6B4W+o5hw7Fwy1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfiD+7d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DF5606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 21:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfiD+7d
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso1107531fa.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:58:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285515; cv=none;
        d=google.com; s=arc-20260327;
        b=SRkrq1PF9xaCsxMDqFEqXkfuEHdajnGY7jy8t8rq/tbB+V1GuHEHYvWuWC1jd5qkt8
         2lshnv3+1rGQOO7macuPQ9LrS0Pz/9K8b78/XMnpomwdSxdPOgwPNLFh/kpJG366apek
         mAoxeEjWi9sSgDfI9S/fPlA4fGHwa8OSyRqCVb7nwaLYTf0ZH7CSNdnAqmJlwkzEMx3c
         1yUXEcbbuZloI9CtHKI5uXBiIKUArQWrGLT8ZLmZxxDXqYyFv+z+xT0Yrx/72GQacjH6
         3d9/5stjhMQr8Sre5rjoVSqF5IIJvqJS72bRPnZhTV+eMPjf/sIht8S8qLJMKM4xNhfg
         ACpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        fh=7yi+IuacBzdh/PGKcsB2Zbj3ckk7INBlu3LmqAX/Cno=;
        b=o8APRkaNUW1ww4WqAXglDdFsfHyy3IR/Qho3Syy+tgrMlhh9o/+0uxCfppe9/S2Qie
         DmwpmTOAR5B4xVb7nHLPNWLavwkmlv1uJ/V9ke5EfyI6xazNFPL9ikpbQetRfPvM5DwN
         QeachVisb/7UGTJESYvze4bhzojU52dsEXt1AG7O78hRFMeKWZyYmMCTt9+p8h3RsJfv
         UFvzbIs1j9UlWd3iHf9xdx39AUkLn2dCkPzZpoFM83oBKS1uTR9+5g6SdCyvDF7xdXxV
         eNEo0UaQ/3jdf+B6O5WEhCwif1qkg4ZGwvEzZIuyWdjexC4C//w7oarce1w4Zgp1iAMx
         6Yqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285515; x=1797890315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        b=DCfiD+7dAbbEHlzTvhAkwqUr8dDgB2OcvMLlF+GrxlYE49lC7Dn5fYyWTcNQI4iFnC
         vzzPEhvYX2mZzMkR42lDqw7ZSVzUBg8ok42V74PFulr13f8U9IBoLsNjagPt42WnvXvv
         avm41E9sd4VC+PyzgntUTAUNh8nAubcbQtAZMSgoQU0BYwTSXCUWPVH0w0lD5ikv+pHC
         OmJIRb7Sa6ulevTuTPJcwpPvP/KrkiN+zVX2gKIMmL7LDTuSd0NauYFjUvMmyGXDB5sJ
         xoRIommpiO4oivP1AsPaF0PsaR2koOgvJtjdMGPNQlFOwwHl36zCDNfUujx8S3DQK9Bf
         sLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285515; x=1797890315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        b=mJrJBQpddYLgEh4KLzg/ega4mh8VBm6gTmRwqLLPwXPpqGNNbLwKiCV/fmDK8/9/hD
         +BRRSCg5xtfBuoLBaKTu+jPGJvFhunwZl0qWezXEiih29c/1dvWk7QxaaS+ZjaRKbrSW
         DctyyqO0DbDtuiOA23gwf32qL0tFA/8Ibsnl2PG1aGBTIwMP/UlOMWWOUjU02bAdKGp9
         ZdVvFuowj2+JcYr2BBamNeuznKqocuf1enF6t6h6laUFYPmtm0V8DvaDPCVxeh6jKKyL
         b1vu4AjwG7mxgtu5yWqqrYlXNjIXvwYYe7KAenuAM1kQf2TXleY07CejQqzVRasgbH/l
         B/2w==
X-Forwarded-Encrypted: i=1; AL+hErFSLoQFaVqr3mc5rz5SRMOZHPm/VQ2cODEdrXhkTa5xDKKl8EVLWlRWRuL2rpeZd4GO5m6ag0/PVoEtMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjgNpb3JcbyfWb9mmc/OucGJYu7+mv9xJM5XrrDp2dM51S0YUZ
	gAZVwOFW/0xPMbH7WTS8TJeiMUhP4CGexa0LohMoQbzytu3IRgdQj4W0a/GJGG3yK+0ZO1Dk4SX
	Q9MELbm86a7KZiAC1A3buYGjdwnf/ja0=
X-Gm-Gg: AZFdTZcrGf4Bze+sVFYX7MlfcPthG70Pfen25L19WXQ7jSQ0rOX7Po4ESO4RhnYfM0+
	JGOPeyt4QytxAX5Vd2TwshUOG/50NNKHTHfImGNxiqSLyZ0i1ZXutrvt5qN6rwQyk+XB2cURtiC
	iKdYnsqKOTpjKILtT4M16iyYElHtqPLfbDOQCzhX16TFaGfsQzstNBBywb6y9SIlaHVLSInUEPD
	hO8j6QW+J/SfwKm3yr3EqIiJEltefkVRnD63FO3Gw1oLHYorkUht8VX2Sl4SEX4dwQMjcDkjJDv
	kI0kEqRf6gS/Mu/4rtVADkeS0R1qWun+1XvQjs88Zz1AMciG+VLRjCLH6dVlMSKx8pABEPJzeKe
	okn0Lb9fdHx13v+NZoZ338VPdmn6McE7essvChVL+yQq8azP69Uo/sheQeoor7K2tVYdKX0p4UH
	zHh66PzJjWfR797WPQWt5K94omVOdNZFYUSRAXQCEzMAzNEoJrJ5Slqvb6ofutuC35Brqt0ts/S
	Q==
X-Received: by 2002:a05:651c:1613:b0:3b0:2469:5b1b with SMTP id
 38308e7fff4ca-3b4c294c61emr20219281fa.15.1797285515099; Mon, 14 Dec 2026
 13:58:35 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
 <179661713395.531324.11436943405336457859.b4-reply@b4> <axZtVMqVskdNNgfd@kekkonen.localdomain>
In-Reply-To: <axZtVMqVskdNNgfd@kekkonen.localdomain>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:58:23 +0100
X-Gm-Features: Aa3M54ofJCsc8viqNjLc1yV5G1Ovy1DTV-c3TplXXC7q8Icc7JUsFmguknH6a2c
Message-ID: <CAPcTEm_yE-YFAn7OoLJ2svnMQTyYmYsWA9o_uzoYMyTBNhH5rg@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
	Daniel Scally <djrscally@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Antoine Pichot <antoine.pichot@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sakari,

Thanks for explaining. I dropped this patch from v5 after Krzysztof's
comment. If the convention is to list the properties that matter for
the sensor in its own binding, I'm happy to bring it back in the next
version. I'll wait for Krzysztof's take on that.

Thanks,
Robert
