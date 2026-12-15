Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370041;
	b=Y3rzcl2gYjwmzzsskuXRsjAyxFrA1emnf5cG91H19w3yLOXZ2GCFwjAMhFfQZ2xnz+pP
	 +PQOeY4JykNIiRsxQzgvqaiE9wnLdwK4yWjnWlATDZsYFz0FxAV6FAj47TrF5dda5vSvO
	 EORIBmO07eV1PHhffvC9WMPz0dYJqZaFBsfK9tyzjDDz0kbZQlaiH/zlLfjmaAXpHo9KI
	 zRumduvW8jBAwYc0h08YHNI/FAHOSckNCLXYDOGpz3+HmCo1ok3THMzS5VqdFDgykv8kc
	 Xc45k0fQNIBEFKlZtEz55pK+N9TCq1Qmb/pFXbUKz/Fb3pK+4Gj5Lvxwrl0uu3n4bnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370041;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=adBmuQI7grJ0IPcp5ImKLdszy8d/WFY0TzIwnh3/ODY=;
	b=PxR0i041+8haBHL+IjstP59gcYpq8tKnL1+ctU2XOqvlNBE4xT45t+fHiaYhDQutTHaX
	 okeL9RsMWF0Lxtame5BHX2p5pNrtGxxBaeloR/Dx8E8eQHkXcbNalrk5oqrkdqRJ9J/XW
	 bLJFcXvawHCeIYsN9RnrvGP+GW6atUKr8Tt6FMve04GiiO3G68MnUlpuaFIM8BbheFOjh
	 boYBhF0eONL2k2rwhOcilj50tMjjnciGmdsdjbD0AEyVSTijVkiIbpjM7klqTJBAch4Fy
	 +rBGRew96PdHsljMgYgN4xr2ARaC/A/RL8XGurS0zaUtUkcGMdDMg6+htsrdwWMFu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=oCWnKTXl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TKyNSaR3;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7546606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 21:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7546606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=oCWnKTXl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TKyNSaR3
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id 016B71D000B8
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 16:27:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Tue, 15 Dec 2026 16:27:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797370039;
	 x=1797456439; bh=adBmuQI7grJ0IPcp5ImKLdszy8d/WFY0TzIwnh3/ODY=; b=
	oCWnKTXlcqnacWTvpcgXxmIawQqZ8qL/9CPOVOUqHyYW8IvLGQk0wyvfiDpVY1z7
	vo3jc4dCv/va73ty5/vy7hB0qDHkdlHdNBztWPSsPr1xNgVsHo7P5ebTHFjuBFE6
	dJH9/NjD2aL2NdlhxOMhiyZxKQncS9rrXH0kNJHJ0P22kN0HTkWNZgmVrUNJiFEU
	N5tCTpG+LCnUIfmtBX2kSfAJMV0sWQxhEHQKCQZQYkSnNee+CcGJUmIv3PcLQ45U
	4UlMLiX/nX0yatntS4iMjcI1Hyk8tkI8MWnAaksoVCoTWT1AecpYdHxjM3BNbMxe
	UEc/FKFVQiRkl1sMiF5MJg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797370039; x=
	1797456439; bh=adBmuQI7grJ0IPcp5ImKLdszy8d/WFY0TzIwnh3/ODY=; b=T
	KyNSaR328Fbd+VY2DWlLOmkulGZCHduIjwqaPBcFloN/WAYdd+rdLnAmr86879+8
	l+2k384aiAbpn18MV+apA8e8rm0e1U1SHS6F1XEVzVq67WmoTRz0M3SSdqtUoThw
	9rLxhF0vkWyeyAF5JaXWHRYJc2Yf6rrIWZK2MqkSSPWG3XEnt+3Xv8xugQMFG0B6
	+wJj2Nc2c6uAznwxFcV04ojBj80FFyXNb4iq7OiI+fcXYilh03LK+/9b6Ny2CS8l
	XqJ5jEpE3pIx40zv07XlXqAUx5hrXUV0bbhoXq8kdx0EtCJmEWqnijBxl/VNdRlH
	W+44nm1mFzuw5XobiIcWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797370039; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:ChOPBnP/iamhmsc8CYE8KwI+0piGUOBrlXbLhtKwS6sfRwN
	5fYjrGf081j7wLArVs40pBYxaBeZgjKhnrx+u/eURO5XRzOVpvVmGqKp4DQmRJBN
	0WdMvNUGJA9ShPgnYzbjDrOoKj/26vp5ZQOMsJX4NCTlnlyqg7b1saJn53E8kUzP
	fE6I6WBl1aGhWv/ebOPYnlESN1AXIW4lOVnQa1YDAv5XhP3XTrES7IWLe7OhrvPG
	vxtmzJ+gWRJVwc/xBmgpRz1SzmX8ryqmGhjO9rhcha0XQoqbbuzTogniRIoTaidP
	tmJaSJnEfBxk1+nbX2ZQDKcFplFYXCQ2iUmaxTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xEo0gtLLBVqO7JKVmoiiBnuOiSB5gciRL3VUH4AI2X8=:+2hI+AwvbVZXOXvc0ASjwWo3GiQBBiXTpUzOTsbqRMw=;
X-ME-Sender: <xms:t7Aha5m4kQQW0pb6Eraklm4BpnhJdaKaSV-YjJ1HoeIKZAiZ0KNRpA>
    <xme:t7AhayodEZJHTXuIf_-i13hW0UI5wWwUT4aq3pvQGqZvzCFZb0TcUlAkym2DBQ5l7
    MN1O-FF-GFv-JFjGFMBd6_Eh4hAqA7mqD05JuZs2-FlTu27yfIO9b2H>
X-ME-Received: <xmr:t7Aha6Fcdo0grwwDa5h1w7dCyQ1fGr8yxYTuiGpCUxkEGEnD5JDTxKRyhAo9ObUKGXkf7L3YIdFxNbhVtwwNwVUuUGR4YI8>
X-ME-Proxy-Cause: dmFkZTExroiPXFrKZDgpPQmc6cflCMxQcZg30oWYgzo9cpDCDeiONhO7cKYWAFMIi9pwEY
    HuZIyry9+pZGumtUb8xB4jnLIZsYRPiCGOC0H+5zb6NJtkpGJKIddclnm75njZ5sYB5EPg
    Fvya9meVJjG6zfT/hpXwO/smyrtjSxdlcs9Km8jHBWMiMkVf288w/6Y9QCouNL4B9rBwNU
    DPcnHhtctWwr4xuuP92Mf/buvokKEeYEPZLcouy+VVqrsnVvhYkND+ictE/8QeR2TqBXuI
    wa4//k3+IkxGqZxabS1RqS18vEIE4Mdq45KJgwvyQajCC61vLulT6ruC6w5KEQrOWsIZF1
    ZUE1HnpVRG2DQQ+GZo9NaXoqYiMl+e5apUllzltpRpKpPYPp20WXExnHVa1qx0fS86aKgo
    2exGLW3oQPfsIoKOR9dU87SmXj7FiDoI2dwdXMZKeFKbqF6lTUtME2yZx5rGAulvxfEqL7
    Uy0lKZ1qWQNJFNcDT9OprWA1BAHr0dCTEnhMaOZWawaqmWPZYxrltWxfL8tUA3bC6ipyNH
    Av2P4m82hR3ZbFVwEN5MO9O4RI7rh3Qv7KN66FkqtZu8n3L4djCvoohhOCE/4M4cS81gE3
    MUqzv2wWxWcIDCaj0bXsA8XJi1m94uooz+5iP/VO9c6hL6+x77BfAg7rYnmA
X-ME-Proxy: <xmx:t7Aha2xkoOPyG1sFdlK605nm3-5VrErjx4mkqiKbrt7gxQT-OOkMXQ>
    <xmx:t7Aha3rd_sifwwGtNF9uX5KNbCTQWp3WOB18nGp4TNzEkombn_Z7EQ>
    <xmx:t7Aha4jPJKPRGz-TDFZDMnIY5DE2mgZFJLaAh0oW8MqGIqMf8uL3SQ>
    <xmx:t7Aha8gfk23mm2mDbqVzVYS-H_mX3dSdbl1K1J7Fm0ojvPtPE4aWVQ>
    <xmx:t7Aha7Jsvvey_JXpMZ2OyHd5OYG0GvEuPDNVd9tmEEDgRQ0321mZlf9P>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:27:18 -0500 (EST)
From: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [raw2rgbpnm PATCH 3/4] Improve stride calculations and image data extraction
Date: Tue, 15 Dec 2026 22:26:26 +0100
Message-ID: <20261215212627.3703393-4-niklas.soderlund+renesas@ragnatech.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
References: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding the new option --stride to be able

If both the size (width and height) and stride is provided for an input
image the calculations for how much of an image is data and how much
is padding do not behave correctly as padding is still added based on
the total frame size.

This makes it impossible to correct for padding at the end of the frame,
for example frames coming from hardware where the buffer is larger
then needed. This can happen for buffers being shared between devices,
or if a device have constrains and needs a larger buffer then the
minimum to contain the frame.

In order to convert such frames both the image size (width and height)
and image stride are needed. That way the padding at the end of each
line, and possibly at the end of the frame can accurately be considered.

Update all pixel readers to allow for a strictly set line stride (data +
padding) together with a specified size. If the input frame is larger
then stride * height it is assumed there are padding at the end of the
frame.

In addition this restores the condition that the data coming out of the
pixel readers are just the image data, all padding bytes are stripped.
This allows us to drop the explicit stride argument to raw_to_rgb()
which was added together with the --stride cli option.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 raw2rgbpnm.c | 82 +++++++++++++++++++++++++++-------------------------
 1 file changed, 42 insertions(+), 40 deletions(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index aae2c77f318b..98fbae92ca64 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -94,21 +94,34 @@ static void *xalloc(int size)
 /**
  * Calculate padding at end of each line assuming the full frame is used.
  *
+ * If the @stride argument is zero the padding is calculated from the file size
+ * and number of lines. Assuming an the same number of badding bytes per line.
+ * With a fixed @stride the padding may be at the end of the frame.
+ *
  * @file_size: The complete frame size
+ * @stride: Number of bytes per line, data + padding, zero for auto calculate
  * @nlines: Number of lines that contain data
  * @line_data: Number of bytes per line that contains data
  */
 static unsigned int calc_line_padding(unsigned int file_size,
+				      unsigned int stride,
 				      unsigned int nlines,
 				      unsigned int line_data)
 {
 	unsigned int line_padding = 0;
 
-	if (file_size % nlines == 0) {
-		line_padding = file_size / nlines - line_data;
-		printf("%u padding bytes detected at end of line\n", line_padding);
-	} else if (file_size % (line_data * nlines) != 0) {
-		printf("warning: input size not multiple of frame size\n");
+	if (stride) {
+		/* If we have known stride calculate padding from it. */
+		line_padding = stride - line_data;
+		printf("%u set padding bytes at end of line\n", line_padding);
+	} else {
+		/* Else assume even padding over all lines. */
+		if (file_size % nlines == 0) {
+			line_padding = file_size / nlines - line_data;
+			printf("%u padding bytes detected at end of line\n", line_padding);
+		} else if (file_size % (line_data * nlines) != 0) {
+			printf("warning: input size not multiple of frame size\n");
+		}
 	}
 
 	return line_padding;
@@ -179,19 +192,16 @@ static unsigned char *read_bpp_data(FILE *f, unsigned int *width,
 
 	file_size = get_file_size(f);
 
-	if (stride) {
-		if (!*height) {
-			if (UINT_MAX / bpp < file_size)
-				error("line length too large");
-			*height = file_size / stride;
-			*width = stride * 8 / bpp;
-		}
-	} else {
-		stride = (*width * bpp + 7) / 8;
+	if (stride && !*height) {
+		if (UINT_MAX / bpp < file_size)
+			error("line length too large");
+
+		*height = file_size / stride;
+		*width = stride * 8 / bpp;
 	}
 
 	line_data = (*width * bpp + 7) / 8;
-	line_padding = calc_line_padding(file_size, *height, line_data);
+	line_padding = calc_line_padding(file_size, stride, *height, line_data);
 
 	check_pixel_dimensions(*width, *height, line_data + line_padding, bpp);
 
@@ -211,21 +221,17 @@ static unsigned char *read_nv12_data(FILE *f,
 
 	file_size = get_file_size(f);
 
-	if (stride) {
-		if (!*height) {
-			/* Calculate width and height assuming no padding. */
-			*height = ((file_size / stride) * 3) / 2;
-			*width = stride * 8 / bpc;
-			printf("Calculated %u width and %u height from stride %u\n",
-			       *width, *height, stride);
-		}
-	} else {
-		stride = (*width * bpc + 7) / 8;
+	if (stride && !*height) {
+		/* Calculate width and height assuming no padding. */
+		*height = ((file_size / stride) * 2) / 3;
+		*width = stride * 8 / bpc;
+		printf("Calculated %u width and %u height from stride %u\n",
+		       *width, *height, stride);
 	}
 
 	nlines = (*height * 3) / 2;
 	line_data = (*width * bpc + 7) / 8;
-	line_padding = calc_line_padding(file_size, nlines, line_data);
+	line_padding = calc_line_padding(file_size, stride, nlines, line_data);
 
 	check_pixel_dimensions(*width, nlines, line_data + line_padding, bpc);
 
@@ -247,21 +253,17 @@ static unsigned char *read_nv16_data(FILE *f,
 
 	file_size = get_file_size(f);
 
-	if (stride) {
-		if (!*height) {
-			/* Calculate width and height assuming no padding. */
-			*height = (file_size / stride) / 2;
-			*width = stride * 8 / bpc;
-			printf("Calculated %u width and %u height from stride %u\n",
-			       *width, *height, stride);
-		}
-	} else {
-		stride = (*width * bpc + 7) / 8;
+	if (stride && !*height) {
+		/* Calculate width and height assuming no padding. */
+		*height = (file_size / stride) / 2;
+		*width = stride * 8 / bpc;
+		printf("Calculated %u width and %u height from stride %u\n",
+		       *width, *height, stride);
 	}
 
 	nlines = *height * 2;
 	line_data = (*width * bpc + 7) / 8;
-	line_padding = calc_line_padding(file_size, nlines, line_data);
+	line_padding = calc_line_padding(file_size, stride, nlines, line_data);
 
 	check_pixel_dimensions(*width, nlines, line_data + line_padding, bpc);
 
@@ -481,10 +483,10 @@ static int raw_layout_to_grbg(const struct format_info *info, unsigned char *src
 
 static void raw_to_rgb(const struct format_info *info,
 		       unsigned char *src, int src_width, int src_height,
-		       unsigned int stride, unsigned char *rgb)
+		       unsigned char *rgb)
 {
 	unsigned char *tmp_src = NULL;
-	unsigned int src_stride = stride ?: src_width * info->bpp / 8;
+	unsigned int src_stride = src_width * info->bpp / 8;
 	unsigned int rgb_stride = src_width * 3;
 	unsigned char *src_luma, *src_chroma;
 	unsigned char *src_cb, *src_cr;
@@ -1142,7 +1144,7 @@ int main(int argc, char *argv[])
 	       width, height, info->bpp, info->name);
 	dst = xalloc(width*height*3);
 
-	raw_to_rgb(info, src, width, height, stride, dst);
+	raw_to_rgb(info, src, width, height, dst);
 	printf("Writing to file `%s'...\n", file_out);
 	f = fopen(file_out, "wb");
 	if (!f) error("file open failed");
-- 
2.56.1

