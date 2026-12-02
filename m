Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198546;
	b=llX9EU61CGOXj2Q51mNWmIFCxJiFc2Ms72p6g2F+93YiXbKDEB9UdFgpxugRIpyZUd3m
	 aF3/lxz51h/yIkFDwwEgF/wFgBDmlo1n+U3die7El5SbVGAWnrDaJyb9pNg6QiQAJa0Do
	 KLu/MGQK3TkJghhQkguf1KYZHZs2+3gRRhoNi/PqFtMVtbbUgi46qfl2UZxFJAxRX+BJf
	 gOzK+5wp8oN8d0iRDCQvZMTAH85wOuhKQV8nCqQSzGOQpqw30RCmRdbHGuO0AFAHRSByc
	 SJ/yp3viXkFb+43qZzIXvJ8b//3t1KwfMFqzMTkfW1KxGT5xjqeCXPIOTuJUevfihKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198546;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
	b=dn+jW0KI9iI218UHAtDDw59pFhRcZgyb8IE/4fSrujFT7QnP9F68i3nBOwhkqkyDaVhO
	 essmVzwJMIAdI8G0nXA2kkw0ID3uT/apVXXYC0Hm+L2+ckV7CXdEwUTKVgUEZvV5mRZrh
	 +EfRpSBPzI64SAh5chuv/WHfA/7DdYNdKKqrKfRQ5S29+oLyvR1IXYDsrolrnY89Y8FOf
	 YHvcayjSDUp3uttuZoQ5RvsdsYNo5tCWeI0EESo3Rv/bhslEsHg3WqQyPad/B8HBvlqps
	 ZbxOQu0Mk6nBpwg87huj/Fm586PjSsgZn+wmDAaSKWeRS33ZkX65vkUXkHJmxzfDFnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733F9606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 08:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d360ca878so108259991cf.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 00:02:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198545; x=1796803345;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
        b=tpmVWgzruntWz7l7O8KrqT0GroYhH6sKZTBQedxoKL7TdMDvI2ZrNfF8Ep3lvvDtFd
         6pHZSiVrcJSu56oBo3TWsBztETzCcMRrcRqLL1YEsu1CPlE38U9LUGA0r9VzgaLfMp0s
         ZbXDiNQ66YkFRJD/EYN2p7SJa2f1naUiBAsUTM/2oTVPVleQv+2cgA6/GwQaGeEFD5qO
         bVVYaF//WNm8nC2T4NucJRkCO+r5n2/xnF1dx0qaf8XxPODY6vCc2j/592R7Bop/eGAC
         WvAxBRpZTiS9goc9PwkazeBQB++sNSBIFbO5IUoj9GyLSV1oXJz3JzYNfwm27o4EOaCh
         7tDw==
X-Forwarded-Encrypted: i=1; AL+hErFHKa6/ZSWi3MxMgoWXKG4wNMjIEkgenLoiM1KIhJJOZxMrx0mKhqGFx30pYlzYlefi+5RGbpvnpaEgvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z857f2uBRk7oUGYfrTi2s47QeiYvkcAlqfq8B1t1ASHSJLOYqMd
	sy9xMVM0YbmMCnx3Qxy9t6Acuu7vdO8cJuSu7sW8z3A4VB9HejDmEn6ACysH60gQ
X-Gm-Gg: AZFdTZe6vdVsYch5nk1EF/43CDEO1vtftMi6HfhCswjhM9VjCW4pMU0G8loRRlSCj3r
	A6kQlqsqwjtt7MZoMk0lQv8/UZ+MlV3AoZtSA6MKFHhAOye6+fWCp5uplUAtpWC2V3zHbbdScVY
	DnlpbEshM3HNHcIrliGOAr80GmDujk9h1SaODMyCEPnxDKfkzSL9ATy3GPgQVsU4xNcP7a5EA/Y
	6vldMrLN2x6yxQgkXpnFuwSCAFUvFdUjHbBK3StSygXZ1OYl9F4a4S6lpsqu3dnH+vSgp5ZZHT0
	wYqeMcvfKDfq7ImUpsymN22OkAj5zf85y/yRBDnbRGkBbQrxBSpDr9DLver3MDpmsPJUBLzotTc
	GOpJhK51s0PAEzo8vqa+Gf6unorhLOBzLqDVyu+nSVB9oZXb+5VEjxZbcseJxDCpDsKIjwdnrOv
	vA+82zhdaV/Ah939jxDh32mFKNH9rmsSwr695MabTYaQN1572JnqDdGdmD7IPtV+oss+1E15thj
	I9Z2DjBe9TKrBMuapK856t4dfU/Ht/enYLEW5SWBcM5gq3RHdsZhr33EdpMZ5aeyHnxz/lWG4VJ
	Xhx5H82pc9/qgkh/nhD64Ao4PAI01I49Y/pI5cXIIZQRgwtz8a2ncGLXa2wDyB3WPA==
X-Received: by 2002:a05:622a:17c9:b0:55d:6e81:2034 with SMTP id d75a77b69052e-55d76ae21f0mr742542261cf.44.1796198545334;
        Wed, 02 Dec 2026 00:02:25 -0800 (PST)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com. [209.85.219.46])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm325266131cf.5.2026.12.02.00.02.25
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:02:25 -0800 (PST)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92182125ec0so70881036d6.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 00:02:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3q2GHZwNZL5ExrJsq+e1PiNXRZ50x36UWk5/TiHeB40Ru2agrfDyjsY+sPmYDNbimIF8HyOq0jAeiRg==@vger.kernel.org
X-Received: by 2002:a05:6102:374c:b0:7c1:75c5:c4c with SMTP id
 ada2fe7eead31-7d739570939mr23187905137.25.1796198115011; Tue, 01 Dec 2026
 23:55:15 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVeX=6DCLv5GZo1UFU2Nn1Y4zGxCMovxyQGefO+JpuZ8w@mail.gmail.com> <20261202022652.GA372687@killaraus.ideasonboard.com>
In-Reply-To: <20261202022652.GA372687@killaraus.ideasonboard.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 08:55:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
X-Gm-Features: Aa3M54pL7IFZRuvhqLJsMOP67ofSpFMM75sedAKRQJa5CoFs3Cv0mlTLf6YJLjY
Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
Subject: Re: [PATCH v4 00/13] media: rcar-fcp, vsp1: Enable on R-Car X5H
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Elder <paul.elder+renesas@ideasonboard.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-media@vger.kernel.org, Phong Hoang <phong.hoang.wz@renesas.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

On Wed, 2 Dec 2026 at 03:27, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Thu, Nov 12, 2026 at 02:37:46PM +0100, Geert Uytterhoeven wrote:
> > On Mon, 9 Nov 2026 at 14:34, Paul Elder wrote:
> > > This series is based on Geert's
> > > "topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased" branch [0].
> > > A branch including this series is available here [1].
> > >
> > > This series enables the FCPV{B,I,D} and the VSP{B,I,D} blocks on the Renesas
> > > R-Car X5H SoC.
> > >
> > > This has been tested on an Ironhide with the vsp-tests test suite [2].
> > >
> > > Full summary:
> > > /dev/media0 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media1 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media10 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media11 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media12 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media13 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media14 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media15 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media16 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media17 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media18 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media2 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media3 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media4 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media5 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media6 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media7 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media8 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media9 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > >
> > > The last patch checks the device revision and prints it, which is useful
> > > for debugging but is unnecessary processing for driver operation so it
> > > is marked as DNI as well.
> > >
> > > In v3, most of the patches have become DNI because they depend on wip
> > > cpg and mdlc driver work. The non-DNI patches are targets for immediate
> > > upstreaming though.
> > >
> > > In v4, thanks to Geert's new rebased branch, all the clocks and power
> > > domains that were in DNI limbo have now graduated from DNI status.
> > >
> > > [0] https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git/log/?h=topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased
> > > [1] https://git.ideasonboard.com/epaul/linux/src/branch/epaul/v7.4-rc1/x5h/vsp/fcp
> > > [2] https://git.ideasonboard.com/renesas/vsp-tests/src/branch/epaul/fix
> > >
> > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> >
> > Thanks for the update!
> >
> > > Changes in v4:
> > > - Change the clocks in the dt nodes to use SGD1 instead of SGD4. (see
> > >   patch 1 for details)
> > > - Removed "clk: renesas: r8a78000: Add clock for FCPV and VSP for SCP FW SDKv4.36"
> >
> > And it still works without providing these clocks because the fcpv
> > and vsp2 drivers do not manage clocks, right?
>
> That patch added the SGD4 clocks as fixed clocks.
>
> On X5H, the FCPV uses both the SGD1 and SGD4 clocks. The documentation
> doesn't tell what each clock is used for, but the FCPC documentation
> indicates that SGD1 is the AXI clock and SGD2 (FCPC uses SGD2 while FCPV
> uses SGD4) the APB clock. I assume SGD1 is the AXI clock for FCPV as
> well, and SGD4 the APB clock (for register acceess).
>
> On previous generations, we only listed the MSTP clock in DT, as
> documentation didn't mention any other clock. It may be that the
> functional clock was used for both AXI and APB, but it may also be that
> the APB interface used a different clock that can't be gated separately
> from the AXI clock.
>
> So for X5H, we decided to keep a single clock in DT, and list the SGD1
> (AXI) clock there. SGD1 and SGD4 can't be controlled separately, so
> listing both SGD1 and SGD4 would create complexity for no gain (as far
> as I can tell). It would also cause failures with current SCP firmware,
> which reference-counts those clocks separately. The SGD4 clock is
> therefore not used in DT any more.

How can it cause failures if no driver actually manages the
clock(s)? ;-)
This is now purely (unused) hardware description in DTS.

> The situation is similar for VSP.
>
> What's your opinion on this design ?

OK.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
