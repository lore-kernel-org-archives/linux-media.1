Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613668;
	b=SsThK0TcCD5YQ28S4ApNanFirhGJlEPGA6qNcbx42nbd1H/qIe508OGAinKYOS7z73cN
	 MdMgtwTFguzd+zEnVgciBSAyTMPiD2hixpYuxFADLlM0ZoXPU0fB7ey0hxYxvU9XYgShB
	 Hq3P/OIv4ijCz9NTQDYuNVrs05fhj0juPs6FypNAwwlx6OJPFYfAQdtAMkj66MoOm6KQa
	 wX8BAaB4svbp61aaCQbpKsZUyN4a7rZIep9j9hvF9k0b7Tnkr68hCRFNEEhqae1oYoHij
	 gdR1jNrpvQ1OArupOtuCtFtwWjBW9JY0qgNasnfsg5xVGZ6vZwdx9aoQ2Q5SGFbXcHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U1U0DwlynFWv9EGb06UBsgn0d0jqclfoStloKb6ZJy0=;
	b=DWyvilyAV2gA1mlcUs7B36yPEdBXuw6PuwiFHQRSA5IwwCgnGC50yuwkDxaQo9CzoMHs
	 7jVUuGZvAbtvfIluRfv9Wpu9gzUJWpGC6kitmAtlj1VbU7xUzBvKoj6mHEltQOxrYW6wi
	 ITP3tglUzDb6E2bc/CdWC/YQwBWXeixegk49zXLnEAGkAuUpji6jv+k7+YA5qpQfAspb5
	 0GNlMw7QcoBO/pCWXzf9OMFp1X/sMuBlBLg3L6ToyQBwA56cCynQgfxIe4iknzEevOEiB
	 WOXfbNlRR+FYUEUA7LRWlVlvhAb/BXAjLUK2Ju9BaYF3SPLMA8WfPLY5mZWj3OOrSOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3JOLtMI;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376B6606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 17:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376B6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3JOLtMI
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1601807a12.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613667; x=1798218467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1U0DwlynFWv9EGb06UBsgn0d0jqclfoStloKb6ZJy0=;
        b=X3JOLtMIe9+V7MG3S4Mdup3zD9gynds2lAp/mB/+4MCwuwizVUHiWHG1bz7kBLl7zv
         ciLOp5B5sgSNalZJxA7/oi9Dci6MTixyNfaC/emGgpwmrShNx0LmtB2neUd1zWMJdlch
         0sV+D3mGxikdGxL2yEDceguUj8Ubhp9RXU1sv+YFPn/CHFqVlDI07Ej2ZcZZUmZSkpcG
         QP0tMgu3jmnjA79QJYNPMKI5jQhC7b/d5Zg/p7QEhh6kmAEQFA71zIRxvZ3XLE51k4Of
         RXzAI4uFxKEyWBvwTPkjaxES1seGSLM6oTjVKZo08Z55OE5aZVaenq6+kx0teUaADdm8
         bPUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613667; x=1798218467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1U0DwlynFWv9EGb06UBsgn0d0jqclfoStloKb6ZJy0=;
        b=WzqxXLZYhxB0mzkLjG/slBfgIf/wr/opZgjBQlyG7TsMIZc6Sj6He8f2YOT+iAx56T
         6o9/Bx1yiM8F54WsSuw5NGHi4fJ1Gb8kLzmr/mGp1PDGBaSRoU6ApVyrWfFl7P4+ihRp
         yiwNG5C7IyuoGqZ/wJwk6i90UnRsk59w5zLnDwoO7s70jbOnSyqtlAExRtIKr8Vp8L8v
         BI/mhSDIDnlaeRcMhF2VOK65/tfnqmuadpd3hmgx/v8QLcnOCEk3+1fdRMbRMNRur4UU
         0WcEI+4DLtb9Vg2hLB12BHMiTy/srgsLqUZIuRiReceIZQLCVH7fIiv1PFAKGFPf4Y7J
         pzsA==
X-Gm-Message-State: AB4q+uGBGON6L0HQv96ES6qeQ4+32w1ZihPylZ4mdpHLcIrh/ibjbBG9
	NLbb89cS8OlaYaTKAeWYFGp8sYhOAu2gxwCJ7ruLqJ4l7HseNOjJ0kS6aL/EreWf
X-Gm-Gg: AZFdTZfcmGWx3PMq0x/pVGkVictoK+yHOwHoN8RZwl6BpkpWcCnbjG51kFbZxCX6+PM
	5L0ZNWWIu0mQmdMlz/MIND1MwSG7e/aJruBpNEhbzxDhO7mnbjgKe03Bd4Y7gd4zCKhozqXJZFy
	HTuR0QfODLgC83GSNuB1wb1pXs/Upbx09ctSX3hIRRr58K15+uRM22p9efXRcp7dlTBywSCukxv
	+DqkPlcLGRVs5nf//w1Y5EUD9ybrpPZPAwIhG0PRdp5CPQpihZpm6ocyS01Ss6XfPYASnF5Z/gQ
	Q+BD8YPpKNfcsA2c3v0KROwilDUQZT48V8Juwx4oh7suQsWDUwmicADB5/280XekdxPqEtWJsSJ
	YvMSGClazPjsqR+XbcwNYVTeEjQOWZoFpuP4nLPPWShUJy6LfllQG33g8d0gyXiqPGNAM9dDaEB
	9Le9prPYXqcYNxj6D/U7+BaJm71Xmh/XAWMNeYnEU++G79AsfiQaArzpzHXgvTxJGaLKAUKS2nx
	H+PDdTRaKgVMwNLFrn++LL/ERBHIXWk7Vl+hOyQ3ysX34Gx+u04pZNll0PzuxY7Xz/qZE0K8Dy/
	SD6YLkWpFN5B7eQoLS311iYfRr4l1/SrQekmroAVKU+vwAH3JFSmS5BA4vSxlup0fDcUxdd4qTA
	/uPY2+E81pksQpSHJmjOr8E7QP4u23gQz3A==
X-Received: by 2002:a17:90b:4fd0:b0:3b9:48ed:e89e with SMTP id 98e67ed59e1d1-3b970259f56mr4911949a91.43.1797613667428;
        Fri, 18 Dec 2026 09:07:47 -0800 (PST)
Received: from DESKTOP-GS8NDGJ.tail1c3199.ts.net ([150.117.25.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm367299a91.14.2026.12.18.09.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:47 -0800 (PST)
From: Tommy Hsu <toy26zq@gmail.com>
To: linux-media@vger.kernel.org
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Tommy Hsu <toy26zq@gmail.com>
Subject: [PATCH 0/2] media: synopsys: dw-mipi-csi2rx: Fix stream handling with routing
Date: Sat, 19 Dec 2026 01:07:38 +0800
Message-ID: <20261218170740.14325-1-toy26zq@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series fixes two bugs in the way dw-mipi-csi2rx handles streams
when the routing is not the default identity routing.

Patch 1 makes enum_mbus_code on the source pad use the requested stream.
At the moment it always reads sink stream 0, so it can return the wrong
code, or dereference NULL if the routing has no sink stream 0.

Patch 2 makes enable_streams and disable_streams translate the source
pad stream mask to sink pad streams before they call the remote
subdevice. At the moment they translate in the wrong direction.

Testing: both patches are compile-tested only, with W=1 and sparse on x86_64.
I have no hardware with this receiver
(the mainline i.MX95 device tree has no camera nodes), so I could not
write a reproducer or run v4l2-compliance.

AI assistance: the bugs were found by an AI assistant (Claude, by
Anthropic) that I asked to review this driver for bugs. It also wrote
the fixes and the commit messages. I reviewed both patches and built
and checked them myself.

The series is based on the media-committers next branch.

Tommy Hsu (2):
  media: synopsys: dw-mipi-csi2rx: Honour the stream in enum_mbus_code
  media: synopsys: dw-mipi-csi2rx: Translate source streams to sink
    streams

 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.53.0

