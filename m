Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741978;
	b=osUunTurHASe/k5MDFehAjQ5FjfPZPdyl0Na68xkDBorcdAD+8Wd/+2dU8QYS/H+BcDz
	 ww7FI2xxn+p0L0OyxRCAf6YFoQrfri5Vh/fIVVAyZBjC59k+BqkRfiKei00Y4Na/bt687
	 mn+57k4BK4X8ttSnjQ7DqrZzPdVNvmhvrt3mfMPeWLNsG+AOBnqoWS7A7pWwyXpXyRoHD
	 wBy+yng/TdnjqR53oEoHuxHhOaYhBBAussb1ZrnCAfwBaDLLovGXT1M/COqrzP1PyDO/c
	 Z05yNueuTb8wQZ74uzL7TZCMgT5hyuXmlwYMlu5cwi/2QEDnR+dJZVcB/norLrkpkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741978;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=vn1yfECrJV23Al6J3H4nj1bSkMr/vC8/CvaYIB4CgXY=;
	b=V5AUt/S+ohzF1noPUaDmMOnz4WpVK3ygvXWK/kRH5NmTZXoWtN+mjYb/E+33Sz3HjR+X
	 W4CiELWQMVbZ8JhEC+HeuV6lceK84aGPqT6r8sPWYgmJx/w9+TbYgJEIfttcyjO0dG0OM
	 lGWOglPXbYt7i/gPwfN/Gb7g/xeOKnb5yJ5MFnXUlA375Ha8DWRdVBDJtvfhWsGllt5BC
	 rtol50imbXXCO+2XT+K4e6SMZLjKLCCeXa5dKiOhf4eDGcEOS8++WpSln56ckgjalmZMM
	 linyEqeR9K51YIW37iMSftcAYr3UH/TKAwZvg6J3xeEk0bahvBRgpbWjJJst6qInw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=tEUtmYoM;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Cjv13pFT;
	arc=none smtp.remote-ip=23.251.234.53
Received: from e234-53.smtp-out.ap-northeast-1.amazonses.com (e234-53.smtp-out.ap-northeast-1.amazonses.com [23.251.234.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D92C606A686;
	Thu, 31 Dec 2026 18:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D92C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=tEUtmYoM;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Cjv13pFT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798741977;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=CGqUKmuTNLFe7QgBuiuQhh3D7kuLYhONDUdCiL3M92w=;
	b=tEUtmYoM/lfdxPBBODVUrMdBgtERAfT6uBD+Dosn+6N7vXKDiYYNOPuwEwni7TPX
	y5KU9NV5hkEZLOnH4B7F52+UtYSpAnvJw7WxJsHManueMlLUKC4odCoZFATWWVVlAKf
	zjxhSM4LMVHagnVfFge7SATNFowhdVgiPZHArSow=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798741977;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=CGqUKmuTNLFe7QgBuiuQhh3D7kuLYhONDUdCiL3M92w=;
	b=Cjv13pFTtbWUtiBGD7QQbGSJMql848g7yinLZ2a642HYN6TCSJv+HuTRGn5zGcSe
	E7NAi0iClUvGkERhN8+0KVfyNdAv2yCvjBjWqX3k7mXCtS0DmrIYyByrjDYYABuUhkl
	ihc3uWGUDppRSyq4rPx41wuKKujkdqU7yQMysa4o=
In-Reply-To:
 <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
References:
 <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, wenmeng.liu@oss.qualcomm.com, 
	william.bright@imd-tec.com, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/4] media: qcom: camss: Release VFE completion
 mappings by owner
Message-ID: <010601a2cd606628-325e725a-e816-4858-a26b-020081871cc7-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 18:32:56 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.31-23.251.234.53

vfe_get_output_v2() maps the completion port by line ID. A PIX
output on port 3 writing Y and UV through clients 0 and 1 would
release the mappings for RDI0 and RDI1 and leave its own in place.

Release the entries owned by the line. This also handles dynamically
allocated write masters on the older VFEs.

Remove the mapping under the =
same lock that stops the clients. An
interrupt between stopping the clients=
 and dropping the mapping
could otherwise refill a stopped output. Drop the=
 stream reference
even if the subsequent reset times out.

Assisted-by: Codex:GPT-6
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 drivers/media/platform/qcom/camss/camss-vfe.c | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c =
b/drivers/media/platform/qcom/camss/camss-vfe.c
index 485feb0bd7..=
6d37ac3228 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -1221,22 +1221,31 @@ static void vfe_buf_flush_pending(struct vfe_output=
 *output,
 	}
 }
=20
-int vfe_put_output(struct vfe_line *line)
+static void vfe_put_output_locked(struct vfe_line *line)
 {
 	struct vfe_device *vfe =3D to_vfe(line);
-	struct vfe_output *output =3D =
&line->output[0];
-	unsigned long flags;
 	unsigned int i;
=20
-	spin_lock_irqsave(&vfe->output_lock, flags);
+	lockdep_assert_held(&vfe->=
output_lock);
=20
-	for (i =3D 0; i < output->wm_num; i++)
-		vfe_release_wm(vfe, output->wm[i].bus_client);
+	/* Fixed ports and =
dynamically allocated WMs both record their owner. */
+	for (i =3D 0; i < ARRAY_SIZE(vfe->wm_output_map); i++)
+		if (vfe->wm_output_map[i] =3D=3D line->id)
+			vfe_release_wm(vfe, i);
=20
 	for (i =3D 0; i < line->num_outputs; i++)
 		line->output[i].state =
=3D VFE_OUTPUT_OFF;
+}
+
+int vfe_put_output(struct vfe_line *line)
+{
+	struct vfe_device *vfe =3D to_vfe(line);
+	unsigned long flags;
=20
+	spin_lock_irqsave(&vfe->output_lock, flags);
+	vfe_put_output_locked(line=
);
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
+
 	return 0;
 }
=20
@@ -1262,6 +1271,8 @@ static int vfe_disable_output(struct vfe_line *line)
 				ops->vfe_wm_stop(vfe, output->wm[i].bus_client, line);
 		output->gen2.active_num =3D 0;
 	}
+	/* A late completion must not =
refill a stopped write master. */
+	vfe_put_output_locked(line);
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
=20
 	return vfe_reset(vfe);
@@ -1279,18 +1290,11 @@ int vfe_disable(struct =
vfe_line *line)
 	int ret;
=20
 	ret =3D vfe_disable_output(line);
-	if (ret)
-		goto error;
-
-	vfe_put_output(line);
=20
 	mutex_lock(&vfe->stream_lock);
-
 	vfe->stream_count--;
-
 	mutex_unlock(&vfe->stream_lock);
=20
-error:
 	return ret;
 }
=20
