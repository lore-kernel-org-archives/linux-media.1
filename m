Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901819;
	b=BsoJf/xvfzn18mmNzvDTwFVoNByaqHO3krgR9bSbz0hEuJ35QxRgCA/H/dTCb1cuA03r
	 CUVrwVpjxz68aa24KS/4A+h5AvTg6zzjT6eFIZvsiSCUUqXeM7HSxXupB7J0YsN65ABH8
	 t6PvfR9+Bb8mmfDnPmqY1MvJdGvh3F1g9x7izdXjSF+MsZ/B9qAuFTLfbczRcA836Czta
	 ibiSfRBDfG3l3aVXgU7wmLujmrmfyL4nX36aWQkFI0/kYo5Q1hH0GOXj45MS1BAgnfAGU
	 0aX6/2QlABdrHq39zCWQYe36zQVdft9P1W4gZ2GwrsqbDO/WtJmS09AcaMWDeat3Q5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901819;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=941NCNPIm4FngRMV0L7tOPdoGnXAyh7GOXLL3CqZ6x8=;
	b=cWQWJzD/o2n0OF2xXuq2uADQLOFbJ/Q1cfNWZxsyE1QEYUCFmuBq6NsiV70TQrDqbNmf
	 ci1MFKsk0BDHVQDutY6FDUt5j1B5DZblwXnAAdLtFLkE+UphDCukep86/9r6YhfDbEMPl
	 0tH6i8yVZh/HqGJiw7GyJlnrlVM/8synK6Zy8yITHXZD1uTwrku2MI2noR5QQx6sY8TiH
	 ZcPq1E9EA1cxyeMQ8oX08I/ecNWPzU1QNIxKleuhfxymc7S5bR7GUY871DrmdTzkwHOfa
	 femThdlf8rtO6Fbi8riNfRrcU0mfkoPvI+mammpKfjSvDzu/vDyHdcnRhy4YqhJwjSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/p0N5v1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACEC606A32D;
	Thu, 10 Dec 2026 11:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/p0N5v1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901819;
	b=o4hO2LI26zOhVPEa6/AfpyWMhCIjfypQuax3cfAOy06dS2TN9fXjTsbMfQkxEUoRv60W
	 EfOWKBBqVjyDZCLfA6tMKhgVLHxJQGb1db1C+4rUw5ZBLXM7nCk3LZAhUOUzBKkYqYVk+
	 i2dOMUGNvDKWOoBgGQrOJwbBgXgjoMDHfF3z3qmN6sgJrEducxiO/0TCaLAMVlCObTb1O
	 dede7VzrRjZN97186UKEV6CCK3oZVvEqrBj0HVS0NQMCRiiXmTDKQxrazuqOPEWT0FfNW
	 Uc7vu8/lCwbt/jeqxLda7+LmlqiNMRwJH9R04jqdmAT73Utnh/EaFqlG2WeLspcgWFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901819;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=941NCNPIm4FngRMV0L7tOPdoGnXAyh7GOXLL3CqZ6x8=;
	b=t6WCSouRiOnIgVCauAis/7MwFgy29aAGtpSzHG4Ppe53asAX4aI2pypqTNLVDTg82DTl
	 mOzqtIUw9kx+TWNVH5ioLWxt+/jCTh57vv+H5imA5bOQgb5MIHciwpB7B3oyhfybcMfdY
	 jxAn9IfhAd83cUrr1jLOqUZcPAiZdswDKAzqo50JoMMaY9rzWXdgxI6iMooqdOl76NV4P
	 fLKizX66XSsz2VlVmELkTJGA0cymNnoB6Ij6ZQjUzep20CZBD11+GuZsCMdq5D0Ge0r8T
	 U+6HshTjxhxuNjcIyxNcv/ZhKyGqBpD5Fla7FwFaX2lBg+kCnn91gwJQ2dQSZhoTLIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 527441F00A15;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901819;
	bh=941NCNPIm4FngRMV0L7tOPdoGnXAyh7GOXLL3CqZ6x8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H/p0N5v1NSa+dNyBEyx0RPxVtClIJPpxXx8Pdhp4xQXagdlLz+q2Pi02ZAZ8aDDCm
	 FuUFNrppvJzsG+7WW7+zgYRTEDKGEuzV732wWSzRqKVG1IXwhr5i3TXNuYd7cbZSou
	 uNsqWXhcpmwa5lth1x17QP4DcoSlDUMlbXVFt3jFTUn+vlnYLXAwBQUe9NIjK3Ib6a
	 53PCMsRLQvH6NnvRvI8Y4jcceYA1gEl5Jwcc/GLIi9IKV5cRCfbA+rmTplBoO/Rigb
	 +UHjIHY2Wg/fRQyWBDIqNgg+yHB6xEo5JsPCSS/pGLLe1m2F5On+CoURF0Jpemec5F
	 ghQBq61TBxGbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF51851F65;
	Thu, 10 Dec 2026 11:23:36 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Thu, 10 Dec 2026 12:23:24 +0100
Subject: [PATCH 3/6] media: dvb-frontends: mxl5xx: Fix BER reporting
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
Message-Id: <20261210-mxl5xx-improvements-v1-3-c4443f31b5ef@gmx.net>
References: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
In-Reply-To: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901815; l=4046;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=pobtcE6C8DAtoFnBHEtrRRKxvbz3hpS+NJrhTwbZS04=;
 b=0s4NAaOhO6COkloBzQH8Ic4e4nzYeAK1RooA684MA7gf7cCeR3pL1oh1krmuepKV12fovZG/Y
 QNrcRAyP413A6ZmG7GBfV2/MR9bk6XJPOMXdkkBj7ETHc6Ac/KY5V8A
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net
Content-Transfer-Encoding: 7bit

From: Daniel Scheller <d.scheller@gmx.net>

The BER statistics are reported incorrectly. Change the implementation to
follow the logic of the out-of-tree driver:

 * For DVB-S, report pre-bit errors and derive the pre-bit count from the
   number of received transport stream packets, using the correct
   registers.
 * For DVB-S2, report block errors and block count instead of
   using the post-bit error and count statistics.

SYS_DSS BER statistics are not supported, so remove that case and put a
note regarding that fact in the default case.

Fixes: 3c4e04153f9a ("media: dvb-frontends: MaxLinear MxL5xx DVB-S/S2 tuner-demodulator driver")
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
 drivers/media/dvb-frontends/mxl5xx.c | 51 +++++++++++-------------------------
 1 file changed, 16 insertions(+), 35 deletions(-)

diff --git a/drivers/media/dvb-frontends/mxl5xx.c b/drivers/media/dvb-frontends/mxl5xx.c
index b06435e854f0..9ec57cc3329f 100644
--- a/drivers/media/dvb-frontends/mxl5xx.c
+++ b/drivers/media/dvb-frontends/mxl5xx.c
@@ -343,10 +343,10 @@ static int init(struct dvb_frontend *fe)
 	p->pre_bit_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
 	p->pre_bit_count.len = 1;
 	p->pre_bit_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
-	p->post_bit_error.len = 1;
-	p->post_bit_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
-	p->post_bit_count.len = 1;
-	p->post_bit_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
+	p->block_error.len = 1;
+	p->block_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
+	p->block_count.len = 1;
+	p->block_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
 
 	return 0;
 }
@@ -539,50 +539,31 @@ static int read_ber(struct dvb_frontend *fe)
 	mutex_lock(&state->base->status_lock);
 	HYDRA_DEMOD_STATUS_LOCK(state, state->demod);
 	read_register_block(state,
-		(HYDRA_DMD_DVBS_1ST_CORR_RS_ERRORS_ADDR_OFFSET +
+		(HYDRA_DMD_DVBS2_CRC_ERRORS_ADDR_OFFSET +
 		 HYDRA_DMD_STATUS_OFFSET(state->demod)),
-		(4 * sizeof(u32)),
+		(7 * sizeof(u32)),
 		(u8 *) &reg[0]);
 	HYDRA_DEMOD_STATUS_UNLOCK(state, state->demod);
+	mutex_unlock(&state->base->status_lock);
 
 	switch (p->delivery_system) {
-	case SYS_DSS:
 	case SYS_DVBS:
 		p->pre_bit_error.stat[0].scale = FE_SCALE_COUNTER;
-		p->pre_bit_error.stat[0].uvalue = reg[2];
+		p->pre_bit_error.stat[0].uvalue = reg[5];
 		p->pre_bit_count.stat[0].scale = FE_SCALE_COUNTER;
-		p->pre_bit_count.stat[0].uvalue = reg[3];
-		break;
-	default:
-		break;
-	}
-
-	read_register_block(state,
-		(HYDRA_DMD_DVBS2_CRC_ERRORS_ADDR_OFFSET +
-		 HYDRA_DMD_STATUS_OFFSET(state->demod)),
-		(7 * sizeof(u32)),
-		(u8 *) &reg[0]);
-
-	switch (p->delivery_system) {
-	case SYS_DSS:
-	case SYS_DVBS:
-		p->post_bit_error.stat[0].scale = FE_SCALE_COUNTER;
-		p->post_bit_error.stat[0].uvalue = reg[5];
-		p->post_bit_count.stat[0].scale = FE_SCALE_COUNTER;
-		p->post_bit_count.stat[0].uvalue = reg[6];
+		p->pre_bit_count.stat[0].uvalue = 8 * 188 * (u64) reg[6];
 		break;
 	case SYS_DVBS2:
-		p->post_bit_error.stat[0].scale = FE_SCALE_COUNTER;
-		p->post_bit_error.stat[0].uvalue = reg[1];
-		p->post_bit_count.stat[0].scale = FE_SCALE_COUNTER;
-		p->post_bit_count.stat[0].uvalue = reg[2];
+		p->block_error.stat[0].scale = FE_SCALE_COUNTER;
+		p->block_error.stat[0].uvalue = reg[1];
+		p->block_count.stat[0].scale = FE_SCALE_COUNTER;
+		p->block_count.stat[0].uvalue = reg[2];
 		break;
 	default:
+		/* SYS_DSS not supported */
 		break;
 	}
 
-	mutex_unlock(&state->base->status_lock);
-
 	return 0;
 }
 
@@ -638,8 +619,8 @@ static int read_status(struct dvb_frontend *fe, enum fe_status *status)
 	else {
 		p->pre_bit_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
 		p->pre_bit_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
-		p->post_bit_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
-		p->post_bit_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
+		p->block_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
+		p->block_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
 	}
 
 	return 0;

-- 
2.56.1


