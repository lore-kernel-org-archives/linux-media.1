Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797144336;
	b=2oI9FgFrpRkkhjkz4XOKko5iVqWnF0WLZGWlAoUMgv5qHhWX09pn3N9Ebulr0vHCnxve
	 +6zGmsLMO/ZGp6FDO/be203iYvVk5XJKXotfF4ap9GCmjnG/bkqx10L4IML0lw42VoR8s
	 9a5HDM2x3tzjIwqQFxh6OHM0kCAIza2WcbhyEr5oKXjN1PAUI5W8fJ566jCmcp8PSVfpz
	 SyzR8JHEt+7JRFKtPDCT7y5kmdrU6wnrxfPVXTb4QIf1By5Ie3fxUyLsbZmmIzHF6nJdN
	 LdR/VdrkaEQVFTsS8prIguwsOWNRgYZqgHvG/j12x9hx27LarPgoIyqkSWzvZfe0Uxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NqeSMOAN/TLcOQybkmdGyzpn6GB/saBqNPQa605a4Ic=;
	b=N2P96mI22FbRmeyF2zmw04+nEFutS1xMrXeqe0KmK0q4DogKNgGEDgQg165EsXYviNEk
	 vJmy6yCJzrSkGP9NIH14fTpvpr93TJB6bEbyS4abmQKe6ROqbE9BUrAeitW8WBH6JLRri
	 Y/r7jSJGDS5dzLkgD0pOWUPKylySMN5j39eYFC8bAgL8LsTcc5JZuRtdL1mqdXBwdzMDM
	 HlIABfjbU6xwAW6OkL4Hiz74ik4bNTgUT9+bcGy81ixsbpDnvAWYbKRe+c2HToIjqDCNK
	 0mhvRMWTAsDYIyKJ1lYUfrqTZHU4sn7Q4sxqeeEzx3+n6npF9Q94bjcM3itliWXa+pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwK+9CYg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E387F606A339;
	Sun, 13 Dec 2026 06:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwK+9CYg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797144335;
	b=yop/0G0f78WvtkY0JFE84XaZaGqmuXbGkZfejr7oUmwxTF6uASNz5fEX5DNNRzV41gjv
	 jYp3enkSuvJMF0ybc9JFNMpjUk023T12Yw826kWBs5w4FaAd0/hWC83Bpa7GXMBjUQQt5
	 0lmBdXlVGIQhHRlyzA3JUmOcHWQ8m96smrvBvrp47HEyoaAJMCLuMq8MrJbb4c8boUmSu
	 fYSJFvsDU8hd0Mz9SR5DQpMgfin0W0crQcH48R8EZ/f6QZdf5xa89HjbocYwEiHwB6xrL
	 myTfnYhUNGcRUPK6mCbXGfrr1zdZ2qVO0GriNWMox03CranuHKckyIU1091qnefNIrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NqeSMOAN/TLcOQybkmdGyzpn6GB/saBqNPQa605a4Ic=;
	b=DnqOpN7ANj3YnHsTx/21mOvmHNRWS/4T5VgEEwCtsHTGIcRfn89k4w1Vc/ODH/R2dGfe
	 PgNfhVbbcgqsTtcwzdD/3BoVEJ9rSw9qJ/Ogq7iGpuy38dy++Djzbp9DUfiGOjWtTb3Bi
	 JZxur5APuiomN5MBxLp2L83q+/8u12TJ8zRhZ7awbK/bCP3AEmBzBpQUnNwMzbvs/P9he
	 Qg2vYEnEZRP9UxGuLrhbuPa+RyUTmA0R9yPPmDcxVKFbRdmneBU+spM4Ii25O4qjOuY0p
	 uXev6DdEISqa7Arj+CIRK/5ZqH/K4hUWi+geLPHRm6xp6VCY1GnbaBCFX1zGd0xk0tA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18CCC1F01565;
	Sun, 13 Dec 2026 06:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144335;
	bh=NqeSMOAN/TLcOQybkmdGyzpn6GB/saBqNPQa605a4Ic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OwK+9CYgdt0+PwKkzbqlYbyn15wmhgi18+lrbVeyj3fJ7WYoPGvk/Bb75XtP8dZRc
	 m1DhB5ClF759YvNONJRen8ylBKT5J5mcyA7rrlld0hKk0o8vmAD9iZIcW3AFu9Fz75
	 NBH/7sp0e8LLr83/M0IAV2IJobwsJjdCjKpoXObWdknKU0aTx0TEq+NmzO7ZA17xYV
	 T26gRpDP0FMTa5LPiVmVtNOLFfHC6LQFQKYxDI039B5OPnld3FfJsAsIwfLvntnkLE
	 DAlHL75omYTl9nZT8tPx5C6x+a/4+ZqwmIuZqmqiPkyn/Opy5RkLfo6E6N/bTfsaJt
	 pRDdni2dchKow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9AE0B53241;
	Sun, 13 Dec 2026 06:45:34 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 14:45:34 +0800
Subject: [PATCH 2/3] media: venus: hfi_parser: check counts against the
 remaining bytes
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
Message-Id: <20261213-venus-bounds-v1-2-3e2c1921ffad@gmail.com>
References: <20261213-venus-bounds-v1-0-3e2c1921ffad@gmail.com>
In-Reply-To: <20261213-venus-bounds-v1-0-3e2c1921ffad@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>, 
 Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797144332; l=6094;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=2/n/oCSEvHpdcoEgG2LtjiBR4rMDfDT8GkD3RGSrxBE=;
 b=ChksyRSqKXICAyyNeeoXTJdxm3NpxxAhg4g7z6DrJHXaJLZYqrb9BO2EOzma8OdDZpptmsoWe
 BOWycBI96TuDJVvdjBRn6iLZ9kBgoLUwfzeEXMGHYQzgMGCspLtH1Xi
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

hfi_parser() checks only the fixed part of each property against the
remaining bytes. parse_caps(), parse_profile_level(), parse_alloc_mode()
and parse_raw_formats() then read as many entries as the firmware count
says. If the packet holds fewer entries, they read past its end. The
read stays inside pkt_buf and dbg_buf, so stale bytes end up in the
capability tables.

Pass the remaining bytes to these functions. Return -EINVAL when the
entries do not fit. hfi_parser() then fails the init, as it does for a
count above the maximum.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer with an exact-size packet
buffer. Not tested on hardware.

Fixes: 1a73374a04e5 ("media: venus: hfi_parser: add common capability parser")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260607113532.0CF801F00893@smtp.kernel.org/
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

Only HFI v1 and v3 run this parser. A test on MSM8916 or MSM8996 would
be welcome.
---
 drivers/media/platform/qcom/venus/hfi_parser.c | 36 ++++++++++++++++++++------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/hfi_parser.c b/drivers/media/platform/qcom/venus/hfi_parser.c
index d07845f37c55..71d67211fd08 100644
--- a/drivers/media/platform/qcom/venus/hfi_parser.c
+++ b/drivers/media/platform/qcom/venus/hfi_parser.c
@@ -65,7 +65,8 @@ fill_buf_mode(struct hfi_plat_caps *cap, const void *data, unsigned int num)
 }
 
 static int
-parse_alloc_mode(struct venus_core *core, u32 codecs, u32 domain, void *data)
+parse_alloc_mode(struct venus_core *core, u32 codecs, u32 domain, void *data,
+		 u32 rem_bytes)
 {
 	struct hfi_buffer_alloc_mode_supported *mode = data;
 	u32 num_entries = mode->num_entries;
@@ -74,6 +75,9 @@ parse_alloc_mode(struct venus_core *core, u32 codecs, u32 domain, void *data)
 	if (num_entries > MAX_ALLOC_MODE_ENTRIES)
 		return -EINVAL;
 
+	if (num_entries * sizeof(u32) + sizeof(*mode) > rem_bytes)
+		return -EINVAL;
+
 	type = mode->data;
 
 	while (num_entries--) {
@@ -101,7 +105,8 @@ static void fill_profile_level(struct hfi_plat_caps *cap, const void *data,
 }
 
 static int
-parse_profile_level(struct venus_core *core, u32 codecs, u32 domain, void *data)
+parse_profile_level(struct venus_core *core, u32 codecs, u32 domain, void *data,
+		    u32 rem_bytes)
 {
 	struct hfi_profile_level_supported *pl = data;
 	struct hfi_profile_level *proflevel = pl->profile_level;
@@ -110,6 +115,9 @@ parse_profile_level(struct venus_core *core, u32 codecs, u32 domain, void *data)
 	if (pl->profile_count > HFI_MAX_PROFILE_COUNT)
 		return -EINVAL;
 
+	if (pl->profile_count * sizeof(*proflevel) + sizeof(u32) > rem_bytes)
+		return -EINVAL;
+
 	memcpy(pl_arr, proflevel, pl->profile_count * sizeof(*proflevel));
 
 	for_each_codec(core->caps, ARRAY_SIZE(core->caps), codecs, domain,
@@ -131,7 +139,8 @@ fill_caps(struct hfi_plat_caps *cap, const void *data, unsigned int num)
 }
 
 static int
-parse_caps(struct venus_core *core, u32 codecs, u32 domain, void *data)
+parse_caps(struct venus_core *core, u32 codecs, u32 domain, void *data,
+	   u32 rem_bytes)
 {
 	struct hfi_capabilities *caps = data;
 	struct hfi_capability *cap = caps->data;
@@ -141,6 +150,9 @@ parse_caps(struct venus_core *core, u32 codecs, u32 domain, void *data)
 	if (num_caps > MAX_CAP_ENTRIES)
 		return -EINVAL;
 
+	if (num_caps * sizeof(*cap) + sizeof(u32) > rem_bytes)
+		return -EINVAL;
+
 	memcpy(caps_arr, cap, num_caps * sizeof(*cap));
 
 	for_each_codec(core->caps, ARRAY_SIZE(core->caps), codecs, domain,
@@ -162,7 +174,8 @@ static void fill_raw_fmts(struct hfi_plat_caps *cap, const void *fmts,
 }
 
 static int
-parse_raw_formats(struct venus_core *core, u32 codecs, u32 domain, void *data)
+parse_raw_formats(struct venus_core *core, u32 codecs, u32 domain, void *data,
+		  u32 rem_bytes)
 {
 	struct hfi_uncompressed_format_supported *fmt = data;
 	struct hfi_uncompressed_plane_info *pinfo = &fmt->plane_info;
@@ -174,6 +187,9 @@ parse_raw_formats(struct venus_core *core, u32 codecs, u32 domain, void *data)
 	u32 size = 2 * sizeof(u32);
 
 	while (entries) {
+		if (size + 2 * sizeof(u32) > rem_bytes)
+			return -EINVAL;
+
 		num_planes = pinfo->num_planes;
 
 		rawfmts[i].fmt = pinfo->format;
@@ -346,25 +362,29 @@ u32 hfi_parser(struct venus_core *core, struct venus_inst *inst, void *buf,
 			if (rem_bytes <= sizeof(struct hfi_uncompressed_format_supported))
 				return HFI_ERR_SYS_INSUFFICIENT_RESOURCES;
 
-			ret = parse_raw_formats(core, codecs, domain, payload);
+			ret = parse_raw_formats(core, codecs, domain, payload,
+						rem_bytes - sizeof(u32));
 			break;
 		case HFI_PROPERTY_PARAM_CAPABILITY_SUPPORTED:
 			if (rem_bytes <= sizeof(struct hfi_capabilities))
 				return HFI_ERR_SYS_INSUFFICIENT_RESOURCES;
 
-			ret = parse_caps(core, codecs, domain, payload);
+			ret = parse_caps(core, codecs, domain, payload,
+					 rem_bytes - sizeof(u32));
 			break;
 		case HFI_PROPERTY_PARAM_PROFILE_LEVEL_SUPPORTED:
 			if (rem_bytes <= sizeof(struct hfi_profile_level_supported))
 				return HFI_ERR_SYS_INSUFFICIENT_RESOURCES;
 
-			ret = parse_profile_level(core, codecs, domain, payload);
+			ret = parse_profile_level(core, codecs, domain, payload,
+						  rem_bytes - sizeof(u32));
 			break;
 		case HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE_SUPPORTED:
 			if (rem_bytes <= sizeof(struct hfi_buffer_alloc_mode_supported))
 				return HFI_ERR_SYS_INSUFFICIENT_RESOURCES;
 
-			ret = parse_alloc_mode(core, codecs, domain, payload);
+			ret = parse_alloc_mode(core, codecs, domain, payload,
+					       rem_bytes - sizeof(u32));
 			break;
 		default:
 			ret = sizeof(u32);

-- 
2.34.1


