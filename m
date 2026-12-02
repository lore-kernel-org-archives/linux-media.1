Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=tBubwvcFP6/3e7KteNnNSF3Nlx5xZbaLGMevXTRcA4opBvn3hzHK6xUoqolkDeC184rJ
	 YN3Li58wucT2uWKq3DNKpebUw7dV0TBtNLCZUfem63BYR4fnRrM/kRXYhy12JfxPId1tq
	 hWAQDKm00QPBBc9ekMWlye/4rWRpr3T0kanEqwIWYmKd9a77IGjZKnr8haKoH6rTT9BoP
	 E0vUxz3rLJVzoPihIriB6i3yCvKSpbpqF49E3unyWWAalziPGPjw5TtQ7jNaozDzP8wlq
	 Y6v+/vwMmUO9s067sAYjzsZy9fg4Uz0sf5jrmNywsaeBbL8gBHsKgXl63kXUR5+L+YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=IDuuUiMzWU0gd7aBHAsttzdHMAqqcoF8DvduGhi0IylEUdoLr2g1T4Pmy816YOiRzsw9
	 2ynRlCCJcOttGSjAMwZ1HOo/qYhn5sFpfUC4jqJcisOeghk8TBE91+42iBnpexWPtpBDC
	 /aL5UurUq35WNjTOWrl41UFIr/OsIqLenC6ECi/3qUJ1ChlZNZtEcKMEW/lhGzuQQmNp1
	 aF9qMWpuUicZNpKkNfLrxLfpmUxP1AP1fwTMtKahdIrn+f/GVuy7nOwKKHgojFlu+GPPS
	 ipJZ64kvTg7UChIp7zu/o4C8DGAfbd6fZhl1Wd75pE1tVJ5ThCilbF6v8O3vjqi9c/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76C8606A327
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9496473b511so1541270085a.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
        d=google.com; s=arc-20260327;
        b=HBgniYNyNqtWxsVXbUTIwkcN7YQHrafLcecwPSomcOgrpw//XrAyB4OUlwH8hnPDWr
         Wr90PU5iTy6ngDCvWWa3QWQiomif7BZ5mkjxjN8h55SUNkhdT7HMIAL4KnKYKKEcOwce
         zBwe9+VhiSva+mu87ZVvJu2QOMtsJm3kr258SFOK4VlxNrxvrWGNaZXUIMXr94DpCv34
         j1Jxj2X8FopUWuEeXgO/FSEA+Xa1sLndiJ3b+1IfxtHZme64Jdj3YTXwmK3Bimxk2nNT
         rkVXiW3Xkx9qYa3QoJB6L9xKwnofMK6w8T8ectZGLQA87T8yr0WwXr1YVC7+NTV/Nu4+
         Iz+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=C8FcRz4tHZdEOVoP/gC5LbYTdMSNCYzlbK7X5SyoiSQ=;
        b=AA+hAjIA1Kc6CBCiGBVBuZGHIEt6hkF0NssR2JfVI2GwQBd/nmBBR6VFaH37m/NIB+
         SF5DOMNsCmrj0ILkH6m/YoB6v4HTQ/xbOq71Jzb1j5nboWgqIRFHGzOeLyesKE9ZVZCm
         aJFAMW7JrPB5m0pMOzOJpp7Zd5UAXM2QrCJ8reztdsEUVo09MqJPcLGcLLPZuF4bCPrq
         veSq8C/hYvaXk8ZBMXKxtDWFsU7yPvp8KxkD3rndfJXwShqNURri7RJ5sPkMvQg3tScj
         Y6rzmMdcVmIR4avM4awA7UOk0/UzeApgSSpRWfYHdTyzSsJZn+vGcwkS/lb2L7x9PLy/
         euJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=seC+HROm0IX7hzVZlPRwzR3Q3b2K2TCU4/BYKt2uvEUxo6qSziV2PFn8WHUsAWyO66
         mRM1CNy382mAtKivDGMaIKsYUeg/8h2tmD2E1TYccIEwyEnqwXrbo7ILce/JUyh7ZqSQ
         30lURA6xJyhHtpRk5Ze8YausoQyP70uIxA4ng1mRxNHe8HVdFmFLqN1TC8SGKaopH1Av
         h5B/HZSIxA4s8yTIK9rQam3UfBUTjezEOJEunE+b5rUs5uxNovo6INp6J6J1S4Pwj5XY
         ZJrU4Ph5JHRaiB5usxQCsNIgN2HW9Ulw72cuItSc7Uz4dlWNd5My9hMQKx2GkbTGEnUJ
         0EKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=SMnWTEl6lBoiHuT8lSFYrOBESx32SYLqvTq+a3nQBmSWOTeuoDS57DGgLuNcbxLYh2
         cNEGO7QKuRp7AAUVa3OJN0OBHGHu/i7dIhJTEYPw2FBt0vgLZPdWUsO8+yP5wUwgHQc3
         D4lKFl6MlDsikR+bDxDtk6FMGqUYa5jva+Rw6jz8HP8RDDKZk2HyLWMDQbkmy5NAPKud
         vhJYVVOgDhzqCymkG8fT2fV9+6ScVu+1qsxl4jxji7BXRcb3lPV0aT5jaikJFqSfW2eU
         4UXQB+/beVusqqKEb6DrQXh9kzEj/2jXTNgu1Q/b5tjPDAPsQNmil7NtsSkrirO+sERN
         RCTA==
X-Forwarded-Encrypted: i=1; AL+hErESvwZpGmBZNvxItJlPfVNEUOzHOynl/vZQalrxdko6CkH1Ac4uYY5vA1Ke6makzh9IR2IujXeg8dFmLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HPt36VJbhnP/X3vmwGsnCebAmjY4ePClTa+fWJHWLpkjyLgf3
	Z3IzZO9OyoYSPL/PL1mJfJgoPWuJiuTQ6cXGNZ3NzmMtrkfIwSSbdeuipMzC9c1XjMghfzh2zC2
	k8O7PFfwKrM/hw5P1tIs4w8KRlxJ+5Af6pkmQMAgNEw==
X-Gm-Gg: AZFdTZcnOXCHfCsVTBN7FPmS9EBr/RLDAKQXoC6ct5AeaiPWOAzm/j1TQhwuWmQvRLw
	pf+ZKK0xnBC/ZHthsKJCvijoBP2cSIHRtwVcG8KHupjBWF6ZLBukmJOpRzhH26Lmsh2UtLtY8Rv
	x8oqmFe20A52dba4nOiLgHG65cpc8XhE33FLuO/fuimdxe8jqW+B2uch3efJHvpuR3S82WEyZbn
	32QsRz0hCC2weEPOoNmBCvhbuANSVI9Da+/xrHmfcG4PZiH4gGzhFZP6y8rMqyGlKsPy7YpZN9s
	OzCdu5wnEldISfDXoi6BfJjyia1ikXh+k8KSlDye4Rc1GDgxiFNXT6JJkOOCgnCh5iV6hQMip4X
	kgSozpC6Coo1aqvDmpcypE42saT047sZeDG08U+7KcDzOkUFiQ1sSOykbNtJ0xDe9R/YuRw==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
