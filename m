Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901819;
	b=FpchyZ1sdq9jpQa5vWMxBMVjq4uLuvc8dzvLclzlTMuRKRnZdeER55Sxqz1nWIBVdnJl
	 HDeO6bFm13IKqlpawGFwkgfx3qpGtXGemuvPeu6DuIWzN2nZwURMlpqLy5onlcORE4B+I
	 d1a+QVB9phP/R+4nLIC0+GM1SuIGtwtjjLIokaiHSd+go+wHRx4jnkni+TeNdlN2Ua4kq
	 b0+4iOuhMKSNpbfWmvreM4Og3K/J7FSawy5zr06VxFWACmwB/QjKc9iRwJmT78tu1Reu0
	 BcMgBbsTm+Dy/ffSaH605Fg+qwIJ1WdjJs6RmXAvrADhyo+szoWKmoBfUk8K8LytvyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901819;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rpxuqximxpjNJnU6Z2tjKE03xRQ2o2nDB4n/k8ZXiyE=;
	b=Z9liVq4jgbgLVw6d4KlQbklW1b2f5mIjsSuse2zQsJJ/bduc2Lw2m4/suW3MOs5YbrJ0
	 fHjmesRn8Cy6wB0PCtwVCye7qA7s7rxQd4kFKt5Ww24athk6+qC1AeCJWMBfhMyVW644+
	 gVwsghiYpB1Zv18UbXT5b98iktlG/6WJhmalk+ZMmD/ufBKpBtJpvCOV2v93ANQTwPAh9
	 MlcqSDcIU3W1J2nt8IEtEdbfTeAI1nuKPknTAPrsZDlcC6zsetDU/O5ZRNmLVKJBTJkLS
	 cGR6jIksyNPbV4qCWhfnwq7Y8QVj/jngqgfK3DNdXus/PmIBYq1rguv8DZXIGOUoL4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B+tjM/hQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C1C606A685;
	Thu, 10 Dec 2026 11:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+tjM/hQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901818;
	b=DbJ5Eu9eT7iyafG+gy0l2yoVnZG8XcL8v9D7vCCIljNkj5iRRk+9calErdGXCGT5OxN4
	 oxzjOcf7p0dwpT10dDu/YR8eQdINQLhNQ8UMn+xX1xCHOcxFlv/TDX85j+IN3tO/nk/VO
	 Q1+LanYywBH9gyo14PO4Kbo7L8tu94QbZoeQ9H47pXcvWCTxMSh4Y/glhkdKXxpXe7oVj
	 YbGLdEpqOrGmD/QkB8krb+adObnCXDvZtTkeip0bjSOuzT4YeexiZqtosDKwcazXbXWD2
	 F7fyE++S8qihFQjHuohSeAsisl98mKwibYpNGDAfW3I9GZkmiszKmIFN0DSmda33HEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rpxuqximxpjNJnU6Z2tjKE03xRQ2o2nDB4n/k8ZXiyE=;
	b=Falr2iX2FsUso84YMhwpEMD+z2zADlEl56tFKpzArl2lsOfBPeOveQxtn1y2IL2NZAGR
	 cEUOiP0Nxt9bMSsJDK5jxi8gdiBmwH70ZQXbRr3BwABbh3yRKYBbZiDfuYRROzoYrdKLh
	 md1g6v+7JtsPCNXOFEPVWQdZpPagwM6e2T45K9MrbcDlonO+gyhmmWYyuJDjuAsEqZ2xD
	 GTK8Mlk1wEcCWwoTyhJ29ndY5oHCYF4Vl3u7NOpvWiEInpTF3h9zDKRd6rLE2smcJEhqB
	 6gtqzdix7iJFNa8nxikZrAXE8hStGZIihcqeMICEXFKlAg6qU/Nw/CRI7Dl7NAQKWFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14E761F00A04;
	Thu, 10 Dec 2026 11:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901818;
	bh=rpxuqximxpjNJnU6Z2tjKE03xRQ2o2nDB4n/k8ZXiyE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B+tjM/hQfqO+9ID5RypCJfGXM0357QNBGwtZO//alZ3SepSbsyGXrwyVKs1WkjEyn
	 SLVvVp63Gp6ifvZY2QP0qPqfyrlOHAdSgnJc5MSgYpT0/5WJU3sxQ/PaQcI/EyfHS1
	 RQL3d/hr6yzazAq+puS94eFZKxFBpBpyWsRPHVSgzhs8eZmk4OALepm+6Uu7TWpC7t
	 MPzKMdLU6kfpHP8ZT4S6iua4ENNTOEjYLJam5WZJizJhI3L/nlXAwGJVnYbdexBZFS
	 1BuBP4PpNpmqjMQ0YQypKWy545TObDU0v4uR4WLbJzKbwBJWy4f3LbUvIrURfEo5Kg
	 ySmYVsdbIIbgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5486051F71;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Thu, 10 Dec 2026 12:23:27 +0100
Subject: [PATCH 6/6] media: dvb-frontends: mxl5xx: Fix so_cid typo in
 validate_sku()
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-mxl5xx-improvements-v1-6-c4443f31b5ef@gmx.net>
References: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
In-Reply-To: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901815; l=1579;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=fnlA/X2suFJS6xEjjA7Zo84OumUZgHjopLqg78Fi+Dw=;
 b=SctwfqZEdKGW4UoAOATOw3b6zMRgggSOEblG2qptJBLjgx2IGCH065rbBRT0E56mdxJURZkGH
 sjHXWcjDUwDARgzM7YYflOywmm+tLGj4xWkgibnM2bolh2lqQZ4pfn/
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net
Content-Transfer-Encoding: 7bit

From: Daniel Scheller <d.scheller@gmx.net>

For the initial submission of the driver code, when cleaning up the camel
case of the out-of-tree driver, the "prcmSoCId" variable was wrongly
translated to "prcm_so_cid". Fix this by renaming it to "prcm_soc_id".

No functional changes.

Fixes: 3c4e04153f9a ("media: dvb-frontends: MaxLinear MxL5xx DVB-S/S2 tuner-demodulator driver")
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
 drivers/media/dvb-frontends/mxl5xx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/dvb-frontends/mxl5xx.c b/drivers/media/dvb-frontends/mxl5xx.c
index 95fac6f9b644..a88ea93b398f 100644
--- a/drivers/media/dvb-frontends/mxl5xx.c
+++ b/drivers/media/dvb-frontends/mxl5xx.c
@@ -1495,18 +1495,18 @@ static int load_fw(struct mxl *state, struct mxl5xx_cfg *cfg)
 
 static int validate_sku(struct mxl *state)
 {
-	u32 pad_mux_bond = 0, prcm_chip_id = 0, prcm_so_cid = 0;
+	u32 pad_mux_bond = 0, prcm_chip_id = 0, prcm_soc_id = 0;
 	int status;
 	u32 type = state->base->type;
 
 	status = GET_REG_FIELD_DATA(PAD_MUX_BOND_OPTION, &pad_mux_bond);
 	status |= GET_REG_FIELD_DATA(PRCM_PRCM_CHIP_ID, &prcm_chip_id);
-	status |= GET_REG_FIELD_DATA(PRCM_AFE_SOC_ID, &prcm_so_cid);
+	status |= GET_REG_FIELD_DATA(PRCM_AFE_SOC_ID, &prcm_soc_id);
 	if (status)
 		return -1;
 
 	dev_info(state->i2cdev, "padMuxBond=%08x, prcmChipId=%08x, prcmSoCId=%08x\n",
-		pad_mux_bond, prcm_chip_id, prcm_so_cid);
+		pad_mux_bond, prcm_chip_id, prcm_soc_id);
 
 	if (prcm_chip_id != 0x560) {
 		switch (pad_mux_bond) {

-- 
2.56.1


