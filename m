Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655668;
	b=xGAMR9Kg3BUiQ6JzW64jdeBhqyuC582eePCh8j7UnJEJ3qRT7RYAAdMyddVm4/FREDzz
	 tZW+ylULv49de6oCbIlD6S6CkuXmHlbGHWaiwgr09fzqv3nXsHRkEIDQFFryysyPcut0e
	 II3ux2qrhWzy5h68kQjG4adq0jKiz6jmRF2/2N9arq9r7jG7s0vUd4gVBVRRs/tWhnOtZ
	 79AE803PbgtWl6GzQf2iU5rGW4Z29PMGh8seJkaA3usGHjO5/z5KZOHA6kZWsuQi3AI8+
	 NPpSwqdFUkCS7GfNLVIIrDg7ZLB3RR4ExOlHifmslxNuPR+MJuMFCBgorDFP8hvE1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vSzDMrXSZU0+/xCh9lTwEikFypNT7/exM+a/PdUtv0c=;
	b=rZw8pzDNS1V9OHCCZviEv42YWDdpcRBl1vFy9qF2ORKuhmfzuomsu8+q1SAhF3XEgJKR
	 usNLUZIGEUR4ak3Ll0qBJ8E+z3mle1V2Mg7B65TRT+fIv2WZmGB/bUIrlCaIRnpckzxv6
	 FVp2LVmEM7Gj2lHwpeuicStqgUwBSLGeXeQQbjpq+WpMaiO5oyYyMiLNgHnZHqzozHCfG
	 oEvRD8F59ijM5O2YUwh0704OukGy2TNWE0grY3Z/jPeRqAweqkZFsfveOIIPB1oQ9cwB3
	 dTodx0rWuyMR4ddeerovWZpSzqABGZdM3gwWaOSsxOB9IVJReKzFNh4lNnEDuh+SUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg2gYdGS;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E57606A68C
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 15:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E57606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg2gYdGS
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03eeda984so19612345ad.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 07:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655667; x=1797260467; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vSzDMrXSZU0+/xCh9lTwEikFypNT7/exM+a/PdUtv0c=;
        b=cg2gYdGSeSwztPz8NxPe67J+B77m0AgMMQ6/uF7GRPi47kYf+3e8GZ/OinPcgwZKLX
         chkTMCxr5pP2TGkTwcDqZAxLJ+vQZxQl2sdJwykDu4ERbSbh12Y7Ans/rddtvu5Xv76e
         zvIOaWNB0ORovzkW0Yi50JNcBR33VrB9wugP3uAH4Au03s4N34j7fhdAzcTj2l8lHnZ8
         RZ9hLM3zEIxE8CYX7Zzs01ZjM2X5nu0cw9VsJcprChfbR6SXk6cpClW5f+rIZC32iwH1
         In0VGX2sQ89cLguJxJIx48R5sWY7L0es93KzakIZktrvoCtzQkBsUWZQ4gmkCzfqHZJV
         y2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655667; x=1797260467;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSzDMrXSZU0+/xCh9lTwEikFypNT7/exM+a/PdUtv0c=;
        b=VH1OznP6aceGYApHJlczdcEsRw5pfgDNHpBJVCe0VMmqo3qpc9NuMQOhpVbNfmvpOQ
         0MYUYP1dFTdsN0v4/QVKh676auaMLPdr5YsM9H5bZiHZPjzmAzqmvYFbEbZbd0t8jJVR
         KViWvtT5h1ZOnNh/TwT9He5BteQ6Yy9mPIP/YzM/iXwiSZoGXCYKt2+U5jVe/kCFFT33
         AGzt9WOoZo8OKAgU2ikRypiJtZN5lGNGi+uOe81o/DeifUVqYh+fjd89Zkv8elfjz5Aq
         Ez8zo1pvzl4BNCHh0z5CeWzSOBsFSAYbu5S6yO104z57L1qQcCNkSaNVgV8Kp9262wr9
         daMw==
X-Forwarded-Encrypted: i=1; AL+hErHQlrQPWDUfAqqRvOaxoI7h88MO+ix4mPsOHV4BI4e13XNukq2vtMQxCpSNpK2hi1t0PY9eUhyQ4oM1mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG61LmZvn4yxnaBa60ykSt/JlWQzI9PVnk2puC6o+R+Gk3N4AeQ
	fLn/A6DXFTnIWeKum/osWLCN+a84QEvFk6D1vEIAd4GNIkL6qSBoIRaN
X-Gm-Gg: AZFdTZfkX0Ix8h8/qGgnfuEcvMRx8He1obOq4yWPhNbvK3emL6dNrCRreQatTVRoM1M
	zBhQ9op1FfRz++QO9TcYrFQuna+Lb3/SdWs43XcT6vMNJQU9kvkyFYRVvSoupJ58JwoOo+Ocpm2
	IHMJ2N/G2lJGsTlB4agNkw2JVy6ZaQXhkBDTa9rTLfDbqnj/5VCmD2zMYYbh1z+b/XR+EiHcSPT
	tgZexKxEKBzTaOwuYaTO5FIs5xeO6DShBUmDryThzWoHREIUQP9hpzFfJpTKczXM2NjtQVzaBAS
	CWiyLaDknh5Myz3R9Ir03D35UxH7WsfxHkGBtTinY/1rZH/zajU4crUUB+1Qnibkxtm64mfHDbZ
	AnDjQbGaucLDSIj683auLU5JNEhVvFwmVssr70mjmkNUyAt7prBWYhVk2fxWw62WVZuBv8mi0Ps
	MtNK3nLMSJV8qMZtdy9PEF5MYoSwm9+KcNWWE+0G6MxvHqQ7sl2RXkUJGUHW2cky3OBN6015zl8
	SHEMLFbOpXSfYzOpwMFRfNIy2o50d/dO4IKa4JXpjqJx+YWNkldsj6Haa0up0pWDSGwQ4dZjGOT
	uadVtxxHqZ3dYuJTs3cPRLnxr0+qn9xZ24uYIw0GJ8eywmLVByk5co+i4TNmCTpfuGc6R18jDtn
	qbIftI2YzQaaU3BDMNTzzlbNrMI6vh3W1FJybnQ==
X-Received: by 2002:a17:903:19cb:b0:2f1:6bb:55e4 with SMTP id d9443c01a7336-2f1ba1e5ce3mr93735725ad.44.1796655666878;
        Mon, 07 Dec 2026 07:01:06 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm51591895ad.64.2026.12.07.07.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:01:06 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: Re: [PATCH] media: ov2740: release OTP buffer after NVMEM removal
Date: Mon, 07 Dec 2026 15:01:05 +0000
Message-ID: <179665566584.123156.61636398182335343@gmail.com>
In-Reply-To: <axauMmPpvliIKysF@kekkonen.localdomain>
References: <179646974929.118577.2587417512317364517@gmail.com>
 <axauMmPpvliIKysF@kekkonen.localdomain>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sakari,

On Mon, Dec 07, 2026 at 15:01:38 +0200, Sakari Ailus wrote:
> You'll also need to review the output before posting a patch.

Thanks. I reviewed the change before sending; it is build-tested only
(W=1, checkpatch --strict), not tested on hardware.

> Is that how your name is spelled?

Yes, yusuhao is my name.

I'll send v2 with the changelog corrected.

Thanks,
yusuhao
