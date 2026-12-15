Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354684;
	b=vBdzFRCrN4rHncxDtjIkDe5vi2F8PIYKIQny1PJbTcRu+yCfQutB1+aQu2ZU/7oWfoFi
	 reJUq+sGDAzRTc8fnxzYmgOYd735uwNBY+aDPcMQ+zWdLjkp9w9qb+pdoTRETgj8bnd6a
	 v+vkLsv4pQN2I7H1ICL1xzzezyflM3zdDr7gS19R2hUJ2m5zD0dOG7rCc6E0EEAe6eolB
	 hMNArXRAjb4Kkr77ZmxFJJ2Rf6v23NNAJ54I/NpjkHAPuEfvH9rIEckfCHIBHiP906Pde
	 4kc85NzA1yJOBGiBxvGEzs4xksMck8xTJ+UBerJbOKAi2ytDnUPDVqjXSZYWtO2gRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
	b=T3gnyLOxVDyzmL2H9OhDwozWWMRiIarLf8zrE14918ykDafShuGYV6BxdcKEaHiEZk8r
	 I10w2BrYOWGgxxYQY2CQAKtUOWgEJhqwh3WW0YSv59Mi0TGWcLkmtjregMArinQHECadS
	 OjxrzteYUxeRw1o10g1ftGcomWpZ5+Uhizy5PgrLT2D6nMdlGXyxdm24N+qrdF9XHcjuO
	 dlmeu0YjJekSZ1g/5vCalrT1+oDRwBbet/AT+1ywrt8erqhobPFFIj/PGLoedEcl9zqii
	 Tm/cMI9XtH4Mg4VamlJjMVoMu6zR6OfiAGSM0qVqQKbl/DjRTZ0QON9SxI6A8VWwpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdVx46h2;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFED606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdVx46h2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso1200098eec.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354683; x=1797959483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=AdVx46h2yUpLZwRfmXsr5jyvfUCPWwix55sdHLFmSX59QGJ/0ToTnGhEH8fO2P5iiW
         YXrKJskboBojmMTZBE8vpZLFyR3rmp4fD5HEiSMjYzWdpD5JpUHw9MNpWp+JOwmFkMdt
         zPaxew7UGBL1LbXD5IgeQh2X4nW1Uqhn7ooNe3UkEOa2fvM2OB9REqzoMiVhLe6FlqKv
         QdsL7y4f8Kznuk7WesHB18bOJBp/vmfS804+CGTqJLI+g+H2qGSKYMzELNr03ULQoJe7
         DiNQKfFLs65imSteV+NPCPwcO7iSLrFEnfmtpz4gi3EWkl7zSCN7HkZVw1mdU1WznfgK
         JZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354683; x=1797959483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=bXjgNaGSVKVdiX/G8cC+X1AnQlcrQLKQrpLcB7mQwLEfJI0/28DUYG9Y9kM2XH2Uiy
         WQoVvFG+NcRzNeV8Puz7EkxytR4+1zG+ONZ/+MQ6o6uYtp4/TosAmti+Fnbgid022CvU
         Kv8F/eRB7k2wD9DEOgul5TCaDaquReV/1RzNpokSHyjBsO3OA7vGmLhzVwVJ9rCzEQ9z
         AmwKAPDmJj8hzkqww4KDhv0Z3OSu6Ya4HbfCQ2HBoQyGWe3kCCNZyq0Ghozvf+qc85x3
         18HD1fe9EHeRu44T8a9+ZQsloQGuicuwa0gQTvYyXNL592EGTO1+0ydHtfUdlj+YL/UR
         y2zQ==
X-Forwarded-Encrypted: i=1; AL+hErGMvZT5iUjEKfq/ylZsKUHqOrw04OqRjHhuf6fTQ+zMWHH623s69Rob6KdmhVcCz6DWGffs4CAfOV+4Mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfd9nIL0CurTawSfo1PVHYiolAY6+erTsrVKsJ6dDPR24dZ2eE
	DN5rybXgOV0E8vXBlht52Tdap8/EpROASZpPZ3hKWCMDpvx2RX254zTI
X-Gm-Gg: AZFdTZdhcr5k/SDVW6PE15ktM0a0bMPLiLSRU/cBVOmr9C4K2tIUgwiYr1P8TNqW73e
	S9V6MwfQNUoHZ4/4IvMC3RD0YVPbev0gG376LecSxQE++9uWxaGCAR6rWWSfshLnQVNGA0TH0iR
	/v/LWkDoPYbWXjEB04TpU0hOzt+eJKELjw2IMW+kT+As+Ea6JD2QQldwGee4kt/GI1M6y/5RADv
	8Vxvy+y00Ub3Uqv3K4h3s0UQLl+R4SM0BuP3S1fL6nYwHrs7ALFgWMn2nGjOneVA4oOMpkku2b3
	8KFwXwuCJJ3el8kADzpIKgi7aiQS0B/3YXitjtHsX0DN8vOAtCFi9sNdCHY7hJnB/vetTsqUzVz
	H1YK5BWc2NHjab32/BPg0+ekJZHGeG40Aw66xRp8fEjdaQ+FJW0OUf+dHmJ1XKVKWhBfnk0KjSQ
	9t+k2sUi4GcecxyPgdRMBGjiKduelXsTekwfrt0XHfI2WEgSuVO0VhAey8t4IIKSpyMHvMiAmMT
	Vpoy/gwa5OaBhanDBM0ODFfAwdGHF5iydVs+8lok9j/dzK+qGf+kzUg/NQGSeUMWG3Srp4sVBY2
	ZNFdzSVtmFLkupZ/oMFkRy2ObceEuiMmn23DC7nBhkHzwto24gfHYPttTkw/Wbr3N9h+GuzbHqd
	c
X-Received: by 2002:a05:7301:4705:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a3ea82985mr3037831eec.1.1797354683011;
        Tue, 15 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: verisilicon: leave room for the JPEG header and one stream burst
Date: Tue, 15 Dec 2026 17:10:49 +0000
Message-ID: <20261215171051.2074901-6-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Nov 24, 2026 at 04:40:19PM +0300, Sergei Khomenkov wrote:
> Add a minimum plane size to struct hantro_fmt, set it to header_size +
> 64 in the JPEG encoder formats of the Rockchip and STM32MP25 variants,
> and raise a smaller coded sizeimage to it in hantro_try_fmt().

Hi Sergei,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, then
your v3 and Arun Iyengar's "Fix the JPEG encoder format handling" v3): a
sizeimage of 100, 600 and 700 reads back 688, 688 and 700. Three jobs
into the 688-byte plane ended empty, with no fault.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
