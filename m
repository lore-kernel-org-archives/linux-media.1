Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210567;
	b=EwHI7OWiXiG0ZEiSqJk1hGNLEgFQybTjGykmfVyhLV2mjntvLQhqW3re1+eAnjzzzy71
	 58cF7jSh4/PbfGqO38n7uRSG+H3AomPWxHcZZYNX6sFz3jypxF+fDGU8z4LdhvNk1VHpJ
	 6MK3okcCgL+BUdu92Jh8Z3L42jJs8VovCKNO/U1lUXEWpJVFdd30GNnRDrUqXHxnn1nuR
	 CgGW7/PqEuhKWBuSyyHo7+NB/aUOongD+1JhDpIvMKWM5/GCgulrrw3sRxc8JCli+brF+
	 N3N39Wixe/Y9CFE4+drGWdfRqS9nT9ZSJP8pXEqbbXsO7estc3TyFBW+hKHxKvcin1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
	b=DUsSSNam1E3u6Bn3+A2SCXZDno+8nX45LdQg4RmyhYERFsuxO9lFrdUwlTxLy0tP8BQA
	 VSk5qVO77n4MTIaBc3Dh/5lryccEx4SaePCtPz9O9WXU81qFz7QidLSaL+LK84r3s5FNB
	 I8OAZ42gipsVgO0Lb6icnk2zh0aKp/jNiTjTDr5haLNNNVjanrpKBuMN3guEkOV8qiv6I
	 q+2IejKZ2hE+oO3RizXK6D6WbsnmX3lt7haUpdSSk/6RiUNT0Tznt9NUEGGQPeZO97Wkf
	 zu1N+IIkfZhG9CeIjzuIRdiCHXB7OaSEhDKHvpedfewRCBZMY01qHlqCchsjYQY5gvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v+YoMT/5";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C77606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C77606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+YoMT/5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso9141597a12.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210565; x=1796815365; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
        b=v+YoMT/58727bahYaMN5IFYtyidslIhFrLpvfOCsxP3cJifqSdlnqiQ+HGraMrq0/k
         2AbBXMi5xaFIuI2l4jXHkTn6BfDvkSP6JDzIfPywFlX/tOYn3MPjIoBAxnUIt+BzSxKw
         SP22Ko34fJP2o6Ghfzu0B/ghX6/caj0aA32uP/k0MaEMlYQmeBWiECI5/FFBBeYyIprx
         g3JryNBsvSO0a6FKi6kd4RAomE6DR/U64uOYpvwiePc2GeNuJciHzyUhOo7usEkD5MKY
         nlj1DqV5PD/GJczBh85B5HVm3o/sJYV36D9NySrTiUl8d0oMPhcTNYluMvpeik+WnCd+
         a+KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210565; x=1796815365;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
        b=rFOQZmOPz3NdhVaY5kn0QFwtaHBpztq23KTUNrAe0vh9y/FsOujSHwbM4BDMNpep0B
         cdCLHuPurr8OfUQYW2xVof14yrba88f4M9n9mlBa/WOeBB01oFQCziV0SO7hWEX4TQWr
         SPeHXkjCtoCVx6ufuJHEdNBLdwbkTzvBEQGnKDWikpKoQxszGBSnd1iocSf9bkOCRlA8
         SmnLKvSgRG/sQD8i4BiLKlvO1zoF0nH6N7YOzUJv+Cr6ynXDO/WpdIx+nOvHbxEDt2sE
         SkqQ+eKovTp/qxKMfX+duBRMYH4u2vqBvGoOmzP+O7F3DOuHYFeWLMkK5M6KHWG+8w+n
         vkuw==
X-Gm-Message-State: APuU4Z/bmOlPHGR7clUF6WHujBfgUjY6A/4gC0+/ometerhkn7TcdbR6
	coe/D6B6K6PzXjlITC9A5yGBCa7q4JoV4fjXUJqCiSboaJuVtyPqxDgqv0+IriQ7
X-Gm-Gg: AZFdTZe94RiDJdfyiER4BKk3KbHaTpprYbTdSeCn0rUGXXwFWUfN/ogC/ggdT5eeF4X
	bnARkk3ICyz94vAcONeyylD0P12XEV40d/6RVOK3GaKpJoK4PpcLI2XfQ02v4nxSWpBlZZOeNj8
	ZQNm6ZitxyqswbF2AVRkuyxkYpYv+CqkrTS8SXQrtgDkbkmxJQj08XE7MewUgOUnggr4mZHzdjw
	WAa3aw3LvllSmBpFy5hS8jtTvzoLK2x1F8k/BN4zExJSJLwZOoZ/I3MGOipYy0cHxW7TYfNMkBW
	U2JOXM+rFhou6gCrtBNxGEKRuzKuSBg9pMYn6YMZa0Ak9UvNob0pwW1OIaiTb3lSOMjJzfStn/j
	F4D/VBmt0OEuLRdutKozLhaPUA5ILvy0TBYVbedpXg7sNaE3Zqdkwoj9tG/ffbElwvrqg2n61YD
	8w0axaJ+8TCcNaNMS9rbaoYbtjb7X3bUMuieyOoJSbwY7iOXyea89eNcx/tbJbhoVD98H2Ht0n+
	1Xwt98mBTbAulVSFSnW8hjqv0aIruCSS6RQy634Phg9a2b4dCCyUBBz1wNVkUAi0EopMyFbZvtM
	1n3CyId+C/HlV/3CAsV/KoyMR9dHbOhy/FlQZNq8xkX+XnUV
X-Received: by 2002:a05:6402:1d4d:b0:6ba:860b:b544 with SMTP id 4fb4d7f45d1cf-6ba860bb7fbmr25312435a12.15.1796210564992;
        Wed, 02 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm16900091a12.22.2026.12.02.03.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:22:44 -0800 (PST)
Date: Wed, 2 Dec 2026 12:22:43 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, mkrufky@linuxtv.org
Cc: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3] media: mxl111sf: initialize state->d and fe_lock in
 probe
Message-ID: <jufxprtxlzwt32ve4px4w62f2pxezn62cehnrdrfzzq7yiad3s@4wyzko6bbglm>
References: <xbzvgut6eavjeo3q5cpysxdirlvgatcr7qjkyadz4eolcchfeo@rjhvhba7lvdh>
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
In-Reply-To: <xbzvgut6eavjeo3q5cpysxdirlvgatcr7qjkyadz4eolcchfeo@rjhvhba7lvdh>

Hi Mauro, Michael,

Could you please review this v3 for the media tree?

Syzbot is still reporting the mxl111sf probe-ordering crash on mainline.
A report from 28 November is at 7cd8495c0f16 [1].

In testing on 30 October at c03c1a14507d, the compat C reproducer
crashed 4/4 unpatched VMs. With the patch, it caused no target crash in
4 VMs over 240 seconds. Syzbot also reported no crash for the same code
on 11 November [2]. The code diff in v3 is unchanged. These patched
results are on that older base; I do not have a matched patched run for
the 28 November kernel.

[1] https://syzkaller.appspot.com/x/report.txt?x=175012bd580000
[2] https://syzkaller.appspot.com/x/bisect.txt?x=162d05a1580000

Kind Regards,
BART CHRONOWSKI
