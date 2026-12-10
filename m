Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901817;
	b=J2bw2UpCvrirW3NUWPFuJihCMT4NSdxPu2/UngT+JZwIZAqE7rCENKxI/saUczUhI3wq
	 RXvu50VsNhIK0u8PsOrbP+tf08GgBa8uE3wwIFf7wTgY46VeUCoVqJ1bEeTv1g3qsbpHY
	 3lOm77LTKLpYSAmc1f/r2W4iNO+neAR2wK3sEkmE1bCaX7Jp79q1ga+Gj80kI5YiFUuCF
	 o5L0/xI+WSaNOpbComRHmej5q4y/hdURyeJVBsXfe6A0njTGMfG4EeyFPI3YxwI6Jedcv
	 R1TsgSKIyjH8K+5uj46mbVvjPlClDVOl1Shul8qKNSITWIrmeVCyFbz85Tno14Zq9SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901817;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NBtHgZkj6o9KriIooMDMrD0MXL2jOqvHpLBxxjrD3Sg=;
	b=QqsdX68CYMxpK+J3f4gcoqL4kvftEYMPNYXshH0+nFC0BWI/oiEeIM46E+1ln4vrQ/2s
	 ver9u33F0UzEJ816TxPQPROFeSuL39I1TIlQkEiNesfwHmETL2HSowPRCIx3olgvyJz7s
	 c1TC3YYO5X7/t6vkVHUjOLu9Z/l2M67AwxtrpdfVqufb5kzGsNmekGKanaIjJ6pw0nLNB
	 Glldfz2fIsXE97uB+laSajQgVKgGWxXDDeJL4W7jC0rRLJyQbOg34w31SpNq7OUXgXiQe
	 /QnaHdEO+Bl2PiuEYE2dN45Ljog9bkWzDqeOfe8V3oHE+5nChbF8dGIBenDJtIkQ/6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiTjxyWV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E2B606A31D;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiTjxyWV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901817;
	b=ZB/4F62omZQLygpfPJ5quwRjizyXxvYV5QSSf0CaqMtuoy99Nt+QRcIilqP8oaMqFF0e
	 6MLThgWj1bJ5QidEfilXsCRZf20aaUriy29qhYAZAjwwnWlwLmdBsA/OotJiq4j/fC3Vx
	 3KGe2jh0YEzhbK/ircgKWn5r0z3nX4zUSLdaj9HKDxdPtQK+kSw5sLA/c2qNhaa1vLMc3
	 W3UbWUp5YaDbd+zexS1Q2xkrijRmWnu5ogU7ZkENoXUNnkQZYPvgIWtzYEOYt+Ovx3MgF
	 QgS+oXdrhZ8KXLkJmpk13fMZZNhmCn9J4NlBLMlyvwGW/aD6XzrXz87Hgnj/0qRKIMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901817;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NBtHgZkj6o9KriIooMDMrD0MXL2jOqvHpLBxxjrD3Sg=;
	b=d/T2zLhxhRRHXbKFRBtT6YoYRlEyREOXlJ8ksUMtqoA/tGj7O7O5rWk0cBsN3a5ECczk
	 FawCiHzKwlApQUUMdVIegSx6+2aBYu6Iu/HMP2oLYc5bkce293G++NlS9WorAzPCc/cho
	 IxSUmdtRYqCgcdXjDkZrMe/EyMmVU1uarBTAuZRiHXbpEwGOJIOkhPfLowUvXx9Gktmkz
	 SclfAq+eKbPYbRGTPOme3khoOcp0LXDb9qSWP0qZ++hvie0+TeNTSCjmGVykAFPejwNTo
	 KyMdD4ArSkZ1WHnFVN6KaqiqeYvopRm2bjUdWmGgOGSKyE75+9uNm9b44Y4ljRPqWKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3A171F00A13;
	Thu, 10 Dec 2026 11:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901817;
	bh=NBtHgZkj6o9KriIooMDMrD0MXL2jOqvHpLBxxjrD3Sg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RiTjxyWVBWcpXMlLhmWfhfEjmhVS8FMqG/sNwA8aguKRu596IFJmEzi6ACKpylDQp
	 1Yo2hFiNrsn7eISgjiL9O5YigqciThKh1T2obAHA70CbIvdZ+qZzEdZYxFPccWaTke
	 PttwNssFCjLOtGsZ3ISKUGWVlaZ+SXTQg1xkc7FVvBVzFmarsW4MvdCWnSwFysHElU
	 ubPS1v2iNCuyDHtRkmvbzvuIDOFK0XnPcCV+rjUPlXXtey0RQzi6QKdUjpx9WZdMEh
	 o+XVW/Ww0kUEhKDqGXo/Qn7XDoq57SfIu6+Y3seBPAgbkgx1kLFNt5Yltzpb/BSPe5
	 AMC/1E5+OJZmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D0D851F57;
	Thu, 10 Dec 2026 11:23:36 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Thu, 10 Dec 2026 12:23:22 +0100
Subject: [PATCH 1/6] media: dvb-frontends: mxl5xx: Restore register field
 definitions for reads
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
Message-Id: <20261210-mxl5xx-improvements-v1-1-c4443f31b5ef@gmx.net>
References: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
In-Reply-To: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901815; l=4885;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=Cehbui/uZdWJFSsIh2D1F7kg483B0GwgF4rT1tVUF8Q=;
 b=fJh2GghoxHpfNGa5yEsqIOEsHMLJwC5pegBfY1HlLzK/HojChwsIGOx2nYdB2vwaEW+GZsZIO
 78bSF5mCARsA1+ciYZva5WH9kTXboLvHd1I5+qcaw2N4U8QWdnsaeKL
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net
Content-Transfer-Encoding: 7bit

From: Daniel Scheller <d.scheller@gmx.net>

The MxL5xx driver contains several register field accesses where the
register address, bit offset and field width are passed directly to
read_by_mnemonic().

Restore the GET_REG_FIELD_DATA() macro and define the corresponding
register field identifiers in mxl5xx_regs.h. Convert the affected register
accesses to use these definitions instead of hardcoded values.

This brings the code back in line with the original out-of-tree
implementation and makes register field accesses more consistent and
easier to maintain.

This is the first of two patches covering all register read operations.

The register field definitions intentionally omit parentheses around the
comma-separated values, as these are expanded into individual function
arguments by GET_REG_FIELD_DATA().

Fixes: 3c4e04153f9a ("media: dvb-frontends: MaxLinear MxL5xx DVB-S/S2 tuner-demodulator driver")
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
 drivers/media/dvb-frontends/mxl5xx.c      | 12 ++++++------
 drivers/media/dvb-frontends/mxl5xx_defs.h |  2 ++
 drivers/media/dvb-frontends/mxl5xx_regs.h |  9 +++++++--
 3 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/media/dvb-frontends/mxl5xx.c b/drivers/media/dvb-frontends/mxl5xx.c
index faa2ff63175b..6bdb357fc985 100644
--- a/drivers/media/dvb-frontends/mxl5xx.c
+++ b/drivers/media/dvb-frontends/mxl5xx.c
@@ -1608,9 +1608,9 @@ static int validate_sku(struct mxl *state)
 	int status;
 	u32 type = state->base->type;
 
-	status = read_by_mnemonic(state, 0x90000190, 0, 3, &pad_mux_bond);
-	status |= read_by_mnemonic(state, 0x80030000, 0, 12, &prcm_chip_id);
-	status |= read_by_mnemonic(state, 0x80030004, 24, 8, &prcm_so_cid);
+	status = GET_REG_FIELD_DATA(PAD_MUX_BOND_OPTION, &pad_mux_bond);
+	status |= GET_REG_FIELD_DATA(PRCM_PRCM_CHIP_ID, &prcm_chip_id);
+	status |= GET_REG_FIELD_DATA(PRCM_AFE_SOC_ID, &prcm_so_cid);
 	if (status)
 		return -1;
 
@@ -1653,12 +1653,12 @@ static int get_fwinfo(struct mxl *state)
 	int status;
 	u32 val = 0;
 
-	status = read_by_mnemonic(state, 0x90000190, 0, 3, &val);
+	status = GET_REG_FIELD_DATA(PAD_MUX_BOND_OPTION, &val);
 	if (status)
 		return status;
 	dev_info(state->i2cdev, "chipID=%08x\n", val);
 
-	status = read_by_mnemonic(state, 0x80030004, 8, 8, &val);
+	status = GET_REG_FIELD_DATA(PRCM_AFE_CHIP_MMSK_VER, &val);
 	if (status)
 		return status;
 	dev_info(state->i2cdev, "chipVer=%08x\n", val);
@@ -1775,7 +1775,7 @@ static int probe(struct mxl *state, struct mxl5xx_cfg *cfg)
 
 	update_by_mnemonic(state, 0x80030014, 9, 1, 1);
 	update_by_mnemonic(state, 0x8003003C, 12, 1, 1);
-	status = read_by_mnemonic(state, 0x80030000, 12, 4, &chipver);
+	status = GET_REG_FIELD_DATA(PRCM_CHIP_VERSION, &chipver);
 	if (status)
 		state->base->chipversion = 0;
 	else
diff --git a/drivers/media/dvb-frontends/mxl5xx_defs.h b/drivers/media/dvb-frontends/mxl5xx_defs.h
index bf08d82ba2cc..c33c7e6b4ed1 100644
--- a/drivers/media/dvb-frontends/mxl5xx_defs.h
+++ b/drivers/media/dvb-frontends/mxl5xx_defs.h
@@ -148,6 +148,8 @@ enum MXL_HYDRA_HOST_CMD_ID_E {
 
 #define MXL_GET_REG_MASK_32(lsb_loc, num_of_bits) ((0xFFFFFFFF >> (32 - (num_of_bits))) << (lsb_loc))
 
+#define GET_REG_FIELD_DATA(field_name, data_ptr) read_by_mnemonic(state, field_name, data_ptr)
+
 #define FW_DL_SIGN (0xDEADBEEF)
 
 #define MBIN_FORMAT_VERSION               '1'
diff --git a/drivers/media/dvb-frontends/mxl5xx_regs.h b/drivers/media/dvb-frontends/mxl5xx_regs.h
index b38a13847033..61d6f5b2d23c 100644
--- a/drivers/media/dvb-frontends/mxl5xx_regs.h
+++ b/drivers/media/dvb-frontends/mxl5xx_regs.h
@@ -195,10 +195,14 @@
 
 /***************************************************************************/
 
-#define PAD_MUX_GPIO_00_SYNC_BASEADDR                          0x90000188
+#define PAD_MUX_GPIO_00_SYNC_BASEADDR                            0x90000188
 
+#define PRCM_AFE_SOC_ID                                          0x80030004, 24, 8
 
-#define PAD_MUX_UART_RX_C_PINMUX_BASEADDR 0x9000001C
+#define PAD_MUX_UART_RX_C_PINMUX_BASEADDR                        0x9000001C
+#define PAD_MUX_BOND_OPTION                                      0x90000190, 0, 3
+#define PRCM_CHIP_VERSION                                        0x80030000, 12, 4
+#define PRCM_AFE_CHIP_MMSK_VER                                   0x80030004, 8, 8
 
 #define   XPT_PACKET_GAP_MIN_BASEADDR                            0x90700044
 #define   XPT_NCO_COUNT_BASEADDR                                 0x90700238
@@ -206,6 +210,7 @@
 #define   XPT_NCO_COUNT_BASEADDR1                                0x9070023C
 
 /* V2 DigRF status register */
+#define   PRCM_PRCM_CHIP_ID                                      0x80030000, 0, 12
 
 #define   XPT_PID_BASEADDR                                       0x90708000
 

-- 
2.56.1


