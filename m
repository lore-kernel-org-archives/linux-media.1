Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075305;
	b=KgTgphn9yn4CffjnaYL0c2CRN1XuvmtELpgnW32gDtL/Zx5CeIseFlU91oLfuN6z4mpC
	 cU2zPKXrHr7xYYda/2VqNCI19GKqyPApAqh/B9ErnBDmsMOmQsOzw0z8XxcbIxm3abuy4
	 q+B6aXOopOwhwb9aEqw9HEQOvqSxa3lj6RCsk9IBa7XLWTQll85Mgqf2ZNa4qIAVHLS0N
	 WSchSeUNLXB7YzhC5+E/YRyweDxajM6dW6sWlcj2DGpH/j0jzyNPjqOMSENioeJYFrIjt
	 674n7Dwob57yaVRzHml85Vvq8eAiO4kBpaR8sCfJ4EsPPCZQtWicnpINI/v4DRNtmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075305;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=iUCpB5JmOy3d6GxjVwA/c9q94zrg6y1GnZGX2I0UX3s=;
	b=SJTt3aPXqM9s2AwSPKASI4Og91fl9jkHk0NmvAPy0Gxk093308P392FzolPyrRp3+Wbt
	 0jtdDpA4EZiVzQqzFTN6koNynOXVpQj4hQS1FYDW1FGthuzRR84LxJzud91l5viRy/Mbl
	 uZpK2bjAtJrHIBSN9LmhKJpthmHQ72b6iwkCeKKi7VZx1Ssf2t1oSisuzEMz1IyOhthaZ
	 VXcdyu40hDCb8zUcC4EW5Z1lJNqDRaZ4HVsEsoiWEsB1wfbJcRkhy0VNlAJN4d78hMxdQ
	 HU88SVX/EFKYp8ge/7gF4xVPz5DNY2+6lIwyISyuWHTzK5b8annPv61yrJP+NKgN0Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJI4nzGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52741606A320;
	Mon, 30 Nov 2026 21:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJI4nzGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041951F0089A;
	Mon, 30 Nov 2026 21:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075304;
	bh=iUCpB5JmOy3d6GxjVwA/c9q94zrg6y1GnZGX2I0UX3s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jJI4nzGLyx2iKYKDn0mt+x9zImpE5toBVkduuXWDGG+1VfBFDff2vX+hPWUlv4ZPN
	 kX7Zpb01ddq07Zbj8UCaQ44Bn2nJ3Oe179TpDGCatdqbEcOuUZnpPKq45WFOPg+VHV
	 qZwezLmXlXWBoOaZorEhhliU6ew96+utmVOjZ97yi5d2RwN6fr2F/P+VBWpxsJD1Sk
	 6v4gjjICg2lusBZ+phflezMMy9OYQiUtd2i0IjZP8TorzdH1Dnt56PVuRJFY5rZa5L
	 GoQRmKAGKrMjSIAsO4uRNSCs2oFBejXP9dDKX8x5LWEL4ENK+D7Bxz783sKkeGLwbX
	 j0K7iVO5aAY1g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 346B11980047;
	Mon, 30 Nov 2026 16:48:22 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 16:48:22 -0500
X-ME-Sender: <xms:I-8Na7REpW6MJrKc3lDIH0TFKphjjm5ZNrQIUzfng9KXXMncTrfpdA>
    <xme:I-8Na3nMluGHtKKQvV09VxPo8pWAtaoMl5PRsoCaLM4Nac9LUS41WjP08oSzhRnvn
    Ml2NjDukNOsKl9ycjsWMsJb5vqxzm90vKgD7IRFjRdVY024rfFIdrE->
X-ME-Proxy-Cause: dmFkZTEaqBb/5j+fiucv4EghdJinb+rt3ytnT74tYxCh0qqY0Ohsfq2pL0kbBUz1fDp1A2
    zHsUzyYwWg8CTqiR8Bo25RGF3ALzHpPkT+RnuOipj4oEaPAP2h1ldvPxDUE4b6swDE3BXn
    aZ6PNx4dqFNUsAuosF1uvkEn0Ru7ku791YpoqgkiUti9TFm1GrOXAYZ5FZrdoRWSsFIPKE
    Pyj7UODDUL+/VNZFtOT8iLbszwj70p9j8MI/Xx93Um3NFpZj2QzM9tVNmPMVlyu1Zbp+96
    ElPpi1y0K6LXoo9j3OE9tZp96h/ShQ9mnazSn/GT++IgJqS1uc8zI97TREJrndYpMCHeCM
    wi2zbGMPOlNJJjfTZGwmjUMKIhtpHcaUlHD2qjNTnf6jRaWb3RFoX7t2LdWL+F9HwpEIl6
    +sw5ZmYx5hD6fKA1B4ql2p039IpUKh/rZEYC/Oyxwun9yUliERJ58j8xsSlv705iwjqqVX
    hM6K8LHrp/BEwNbLXgQ5+bvOffqKyRLvwNNKI+gEENfsXQFSgx9t7/hj6ojmLb3irVDL4X
    aQq2jKxrwZ2nhjkn3E1wID2/iPSiqPv3CQciv/ijpHjnDOAHWV767hsh+fjRu49Ha07ojR
    DNNHtjRPmxxGKaoQHdaRMjDiFxdr0zHSHlunk1QeI+zApKb7aZpIa7krTvDA
X-ME-Proxy: <xmx:Ju8Na80JFSkgmdMX1zhV5tmmtTK4HBZbQUSmLjOE98HW8sgdnmUU6w>
    <xmx:Ju8NawemJQU26JiW7eIJ4ielJgftEQJ8fLSsOy3G44xa3XpdWEJ-Vg>
    <xmx:Ju8Na9Y4pfS5QrIkUXzt2nLFmjJrkMEQa90BPB4IVBPXuwqrD7BegQ>
    <xmx:Ju8Na1X16dDLVknWjSOhOYkXkO_Np1wtIPueTMFL08YC308dKTpNtw>
    <xmx:Ju8NawTZEOXN-pK9FF80BBDIs6nEjL0WmeB8FSkNN4lZ45kSkwg2fjIG>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CB25432A0099; Mon, 30 Nov 2026 16:48:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALll4xLUewT-
Date: Mon, 30 Nov 2026 22:47:34 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: TriplEight <pisarevden@gmail.com>
Cc: "Lee Jones" <lee@kernel.org>, "Mark Brown" <broonie@kernel.org>,
 "Shengjiu Wang" <shengjiu.wang@gmail.com>,
 "Shengjiu Wang" <shengjiu.wang@nxp.com>,
 "Hans Verkuil" <hverkuil+cisco@kernel.org>,
 "Linus Walleij" <linusw@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, mfd@lists.linux.dev,
 linux-media@vger.kernel.org, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Message-Id: <5b779bb2-cfcc-4fad-a06a-576012bfd7e9@app.fastmail.com>
In-Reply-To: <20261130132847.2982114-1-pisarevden@gmail.com>
References: <20260909132153.1596191-4-arnd@kernel.org>
 <20261130132847.2982114-1-pisarevden@gmail.com>
Subject: Re: [PATCH 03/14] mfd: remove unused si476x driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 14:28, TriplEight wrote:
> From: Denis Pisarev<pisarevden@gmail.com>
>
> On Wed, Sep 09, 2026 at 03:21:40PM +0200, Arnd Bergmann wrote:
>> The si476x driver was added in linux-3.9 without devicetree
>> support, and has always failed the probe function in the
>> absence of a si476x_platform_data definition.
>
> I tried to disprove this and could not for mainline, but I found an
> out-of-tree user that I think should be on Cc before this goes in.
>
> Mainline: on mfd/for-mfd-next (5a9a62afea20) si476x_core_probe()
> still returns -EINVAL when dev_get_platdata() is NULL. There is no
> of_match_table or fwnode parsing. A DT node with compatible "si4761"
> would still bind through the i2c_device_id fallback, but probe then
> fails on the missing platform data. No board file, .dts or defconfig
> in the tree instantiates the device.
>
> Out of tree: NXP's BSP kernel still ships it on the i.MX6 SABRE Auto
> board, in both lf-6.12.y and lf-6.18.y of github.com/nxp-imx/linux-imx:
>
>   - drivers/mfd/si476x-i2c.c is patched to log "Using default platform
>     data." and fill in defaults instead of returning -EINVAL, and to
>     set of_compatible = "si476x-codec" on the codec cell;
>   - imx6qdl-sabreauto.dtsi has si4763@63 (compatible = "si4761") with
>     a si476x-codec child, and a sound-fm node using
>     "fsl,imx-audio-si476x";
>   - imx_v7_defconfig has CONFIG_MFD_SI476X_CORE=y and
>     CONFIG_RADIO_SI476X=y.

Thanks for taking a closer look at this!

I suspect that the patches to use this driver have been forward-ported
for many years without actually being tested.

The oldest branch I could find in the imx git tree that references
this driver is imx_3.10.53_1.1.0_ga_caf and it has the exact same bug
of requiring but failing to define the platform data.

Obviously if someone is actually using this driver, we can fix it
using whatever patches they have, but it does seem quite unlikely.

> The fsl-asoc-card support that this patch removes was added for that
> board (77f1ff751037, "The si476x codec is used for FM radio function
> on i.MX6 auto board"). Shengjiu, does NXP still need FM radio on SABRE
> Auto, and would you upstream the DT support? If not, I see no
> technical reason to keep the driver in mainline, and NXP would carry
> it downstream.
>
> Two small things for the next revision:
>
>   - Documentation/.renames.txt still has
>     "media/v4l-drivers/si476x admin-guide/media/si476x". With the .rst
>     gone, tools/docs/gen-redirects.py warns "target does not exist" on
>     every docs build. a3fb9a5bf660 (smc91c92 removal) deleted its line
>     in the same commit.

ok, fixed

>   - fsl,imx-audio-si476x remains in
>     Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml (the
>     sashiko report). No in-tree .dts uses it, but the NXP BSP does.
>     Do you want to drop it in this patch or in a follow-up, depending
>     on the answer above?

Not sure, I tend to leave those untouched normally but I suspect this
also trips up scripts that check for removed users of bindings.

> The patch no longer applies to for-mfd-next because of f06fa446a04c
> ("mfd: si476x-i2c: Cancel RDS drainer work before freeing RDS FIFO")
> and mainline changes since v7.3-rc2. The only conflicts are
> modify/delete in radio-si476x.c, si476x-i2c.c, si476x-core.h and
> sound/soc/codecs/si476x.c, and deleting the files resolves them.
>
> The driver keeps getting fixes while this is pending, which will also
> cause cross-tree conflicts:
>
>   - broonie/sound for-7.5 has 7b2c273dbadf ("ASoC: codecs: si476x:
>     Handle hw_params return value"). git merge-tree of the rebased
>     removal with sound/for-7.5 (0dc77105b79d) gives one modify/delete
>     conflict in sound/soc/codecs/si476x.c; fsl-asoc-card.c merges
>     cleanly.
>   - Uwe's "mfd: Use named initializers for arrays of *_device_data" v5
>     and Jiale Yao's "mfd: si476x: queue polling work on freezable
>     workqueue" (no reply yet) both touch si476x-i2c.c.
>   - The docs/zh_CN media translation series (v4) adds "si476x" to its
>     driver todo list.

Those are usually no problem.

      Arnd
