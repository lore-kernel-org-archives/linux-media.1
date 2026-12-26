Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798286446;
	b=tLxdPODgo2mU5GfAcGgDT5XWA7pgAUHjkp1o4JmCnVxbYsXCD5tpQdhMLSOfb/7ylXAO
	 U0SjZeaCgG9ExjCMvFONvoFpc0oODI2beHGmUMmNvaAEVoK5XGfArAb/evkxl+1ACHwvJ
	 PVzWGfZ/gExMSjCBg7CuzWaO/BE9tR7fAYJjXhX33Bp/yrhpGLqX7PI1ZrXuz5GYcxhOT
	 ag+o8P6DSJgyWqZi+vWYg7xixupnnU0GAU/VoHehJGu0w8/4feCu2T0b7lXSUn5rytB6g
	 eCrukEad2PIEmE4FPD8Hz3z7X88b1+arrMj6GQK7UVujJDn5ge251cQE3Rmtr/bsZTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286446;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XDvCML0T0zQdKLe1zYVVLow4uWvnNSYUi/gYZYQI8+w=;
	b=hdlTIbuA2F4l7jf1CbJqu3bX5DmtEyO/fNvajoZJqdf36WDVEZ1vgmohCyMev/z4X0ZB
	 e9fMt4wxYvrRn84nKsghoFU+/oksYdeoUA2yXnnpj01m4zHFjGXTtXyTEnsO/gqeqMeWC
	 BY62fiaElJ7xtIIoFyYC3hS5GHVPnG2NkIkf2eER3m8FiC3W14dCcgmqDpU5RYShnk/0a
	 CujV0gZfT1XuSaX4QNr8999HuaBpY9ebfzqdd9+NWMwav7oN/vUzYG7BDvWKLhpco65sT
	 g+dHxx/YOMj8Ykig/ZIYPHX09sPFJU+n6R7ExAN1JYEYppiUf9h4aE2gCglO3DtmjxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzyIt0Px;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF12606A31A;
	Sat, 26 Dec 2026 12:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzyIt0Px
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798286446;
	b=vLrzf9k3n742ohMBpE2HZ+1E//nLLxAmyAQp++fTw2vkZMfY4u+RNAvP2Nraf+6XbO4B
	 NR0xw45EkkGT+SpGIW4wBTN2z58rlvsHGtAg7Ohbhk2Iozt+m/7Xr32G37aeso1DN4ELE
	 spt+Wu79521nXZG74MfE1lK1mpy4VDdgA7TKLUzct3+kgPlh67dgxwAfZJfrM/zJAUZ5h
	 z+UdeKL/3KwVXMjYkF9Qd4LlPQ4JP6ry4XcNo/3lKcEzoidnsKztI5quhmqyO0vrpygS9
	 Cdn8iNB62LiCdXfvqjZdhbRKuHw6ZBtkvU3ReDtXImPLX1LFCGuEaDBcbE9iSC7a5nA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798286446;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XDvCML0T0zQdKLe1zYVVLow4uWvnNSYUi/gYZYQI8+w=;
	b=QLkF0J4G8jIy1PjCxqxdDNqz1CoAuahBYHRA2lpFA3nQDAe4pxFyYRNVU+klbG1GBMdK
	 rByar4XpkKqFK/6Y7KsmKOyRLt/bROvkBCOqudN0yNIxvISez0CiV0qnvT+4VZFdXqfjq
	 tB6CyQzwOFHIl7REcEKPQa5tgjXSpm6Z8Zca6cUOI7e0P6no3eXDt3xfSSi1ckLaGVVK2
	 qULpfy1/Z/GgJewda5IxN+syPBmQcDMOT4svHHPdB8EXwPYBw3jiKyQUECq8bj8ikw+yO
	 7NF34yBsgrh97j+W7tN2rttPSxePuhHftyMpopKfWtrv9N/hNp64mmF7pdAP9mBE1XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B70181F000D9;
	Sat, 26 Dec 2026 12:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286446;
	bh=XDvCML0T0zQdKLe1zYVVLow4uWvnNSYUi/gYZYQI8+w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kzyIt0Px4NDKYc3UZ2CZHiuQHbGZUbZbKyLOpMmsZ5W1t5o2Qye+3b7i2wKUHR9x/
	 vmQU0xdOtA9d+y5uDZAXI94xY/2z5i0sIYrEIKxVoopecXzOtB9Imf1kFQxGEOBXWT
	 ro96cQ1F8+fpBNtjX3Rn7Roafa4l3iM9IKWNLxhaNRx1K1+jwja/Vt/mUXVw4nyM7b
	 BkCaT0mmmyh9R7X7f9tKJhRaKmNZQEWmF5mKOWTHlm8QhB5xG53MiCPsrxiEKBZEdl
	 w9Jje0YdwxswyudlDpiSQCsEqi8ApfvwycjHDI4MLPmiiaYXxi8FkDvcsD03hxiZSC
	 3q5oVotFXSG8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1425657BF4;
	Sat, 26 Dec 2026 12:00:45 +0000 (UTC)
From: Michail Tsapas via B4 Relay <devnull+pro.tspmi.eu@kernel.org>
Date: Sat, 26 Dec 2026 13:00:10 +0100
Subject: [PATCH] media: uvcvideo: clamp probe defaults before SET_CUR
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
Message-Id: <20261226-uvcvideo-clamp-probe-defaults-v1-1-fae9ebc3627b@tspmi.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqDMBAG0KvIrDtQZ6GkVyld5OeLHbAmJDUI4
 t0bunybd1JFUVR6DCcVNK2ato7xNpB/220Ba+gmucs0iky8N980ILFf7SdzLsmBA6Ld129lBJm
 NNyaKc9SPXBD1+P/P13X9AAPy/XtvAAAA
X-Change-ID: 20261226-uvcvideo-clamp-probe-defaults-ed279c99f2bb
To: Hans de Goede <hansg@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-kernel@vger.kernel.org, Michail Tsapas <pro@tspmi.eu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798286444; l=5824;
 i=pro@tspmi.eu; h=from:subject:message-id;
 bh=E56AJfAOUm1iT55Gvfj/pgsehDeVpeYS8lNTsZSKDIo=;
 b=gY4DEly5NWeasggdn3/3hxT4+bLRagIRN7ijfMW++GS3HoFSYRsESQIIYU//7xHXHNYnL4a59
 onAtIOLMjhMDFTFDw4toUEgXJ963TTFAXCCLJP9a5mY6IZ8sHqGvc/r
X-Developer-Key: i=pro@tspmi.eu; a=ed25519;
 pk=+mzSIHIQ5xgMNFLrk4K83SsuCCPqtDIbDpjkpdPjxGg=
X-Endpoint-Received: by B4 Relay for pro@tspmi.eu/default with auth_id=1997
X-Original-From: Michail Tsapas <pro@tspmi.eu>
Reply-To: pro@tspmi.eu
Content-Transfer-Encoding: 7bit

From: Michail Tsapas <pro@tspmi.eu>

Some UVC devices (observed on Dell UltraSharp WB7022, 413c:c015,
bcdDevice 0821) return bFormatIndex = 0 and dwMaxVideoFrameSize = 0 on
cold attach for both VS_PROBE_CONTROL GET_DEF and GET_CUR.

As already noted in the comment above uvc_video_init(), devices may
report zero format/frame indices. However, uvc_video_init() currently:

1. Echoes the unclamped GET_DEF response (with bFormatIndex = 0) right
   back in SET_CUR(PROBE), causing -EPIPE (-32) stalls on both
   streaming interfaces.
2. Runs uvc_fixup_video_ctrl() inside uvc_get_video_ctrl() before
   clamping bFormatIndex to a valid descriptor format (such as sparse
   bFormatIndex = 3 on the IR interface), so uvc_fixup_video_ctrl()
   returns early on format == NULL and leaves
   stream->ctrl.dwMaxVideoFrameSize == 0.

Extract uvc_video_clamp_probe_ctrl() to clamp out-of-range format/frame
indices and re-run uvc_fixup_video_ctrl() both before SET_CUR(PROBE)
and after GET_CUR(PROBE). Devices returning valid default indices are
unaffected.

Tested on Dell UltraSharp WB7022 (413c:c015, bcdDevice 0821): eliminates
both cold-attach SET_CUR(PROBE) -EPIPE stalls and populates
dwMaxVideoFrameSize (460800 bytes for NV12 640x480 IR) immediately on
attach.

Signed-off-by: Michail Tsapas <pro@tspmi.eu>
---
 drivers/media/usb/uvc/uvc_video.c | 99 +++++++++++++++++++++++++--------------
 1 file changed, 64 insertions(+), 35 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_video.c b/drivers/media/usb/uvc/uvc_video.c
index a92a986..70f7303 100644
--- a/drivers/media/usb/uvc/uvc_video.c
+++ b/drivers/media/usb/uvc/uvc_video.c
@@ -2214,13 +2214,68 @@ int uvc_video_resume(struct uvc_streaming *stream, int reset)
  *
  * This function is called before registering the device with V4L.
  */
+static int uvc_video_clamp_probe_ctrl(struct uvc_streaming *stream,
+				      struct uvc_streaming_control *probe,
+				      const struct uvc_format **out_format,
+				      const struct uvc_frame **out_frame)
+{
+	const struct uvc_format *format = NULL;
+	const struct uvc_frame *frame = NULL;
+	unsigned int i;
+	bool clamped = false;
+
+	/*
+	 * Check if the default format descriptor exists. Use the first
+	 * available format otherwise.
+	 */
+	for (i = stream->nformats; i > 0; --i) {
+		format = &stream->formats[i - 1];
+		if (format->index == probe->bFormatIndex)
+			break;
+	}
+
+	if (format->nframes == 0) {
+		dev_info(&stream->intf->dev,
+			 "No frame descriptor found for the default format.\n");
+		return -EINVAL;
+	}
+
+	/*
+	 * Zero bFrameIndex might be correct. Stream-based formats (including
+	 * MPEG-2 TS and DV) do not support frames but have a dummy frame
+	 * descriptor with bFrameIndex set to zero. If the default frame
+	 * descriptor is not found, use the first available frame.
+	 */
+	for (i = format->nframes; i > 0; --i) {
+		frame = &format->frames[i - 1];
+		if (frame->bFrameIndex == probe->bFrameIndex)
+			break;
+	}
+
+	if (probe->bFormatIndex != format->index ||
+	    probe->bFrameIndex != frame->bFrameIndex) {
+		probe->bFormatIndex = format->index;
+		probe->bFrameIndex = frame->bFrameIndex;
+		clamped = true;
+	}
+
+	if (clamped)
+		uvc_fixup_video_ctrl(stream, probe);
+
+	if (out_format)
+		*out_format = format;
+	if (out_frame)
+		*out_frame = frame;
+
+	return 0;
+}
+
 int uvc_video_init(struct uvc_streaming *stream)
 {
 	struct uvc_streaming_control *probe = &stream->ctrl;
 	const struct uvc_format *format = NULL;
 	const struct uvc_frame *frame = NULL;
 	struct uvc_urb *uvc_urb;
-	unsigned int i;
 	int ret;
 
 	if (stream->nformats == 0) {
@@ -2239,11 +2294,12 @@ int uvc_video_init(struct uvc_streaming *stream)
 
 	/*
 	 * Set the streaming probe control with default streaming parameters
-	 * retrieved from the device. Webcams that don't support GET_DEF
-	 * requests on the probe control will just keep their current streaming
-	 * parameters.
+	 * retrieved from the device. Clamp invalid format/frame indices (such
+	 * as bFormatIndex == 0 on cold boot) before SET_CUR so devices do not
+	 * stall on their own uninitialized defaults.
 	 */
-	if (uvc_get_video_ctrl(stream, probe, 1, UVC_GET_DEF) == 0)
+	if (uvc_get_video_ctrl(stream, probe, 1, UVC_GET_DEF) == 0 &&
+	    uvc_video_clamp_probe_ctrl(stream, probe, NULL, NULL) == 0)
 		uvc_set_video_ctrl(stream, probe, 1);
 
 	/*
@@ -2271,36 +2327,9 @@ int uvc_video_init(struct uvc_streaming *stream)
 	if (ret < 0)
 		return ret;
 
-	/*
-	 * Check if the default format descriptor exists. Use the first
-	 * available format otherwise.
-	 */
-	for (i = stream->nformats; i > 0; --i) {
-		format = &stream->formats[i-1];
-		if (format->index == probe->bFormatIndex)
-			break;
-	}
-
-	if (format->nframes == 0) {
-		dev_info(&stream->intf->dev,
-			 "No frame descriptor found for the default format.\n");
-		return -EINVAL;
-	}
-
-	/*
-	 * Zero bFrameIndex might be correct. Stream-based formats (including
-	 * MPEG-2 TS and DV) do not support frames but have a dummy frame
-	 * descriptor with bFrameIndex set to zero. If the default frame
-	 * descriptor is not found, use the first available frame.
-	 */
-	for (i = format->nframes; i > 0; --i) {
-		frame = &format->frames[i-1];
-		if (frame->bFrameIndex == probe->bFrameIndex)
-			break;
-	}
-
-	probe->bFormatIndex = format->index;
-	probe->bFrameIndex = frame->bFrameIndex;
+	ret = uvc_video_clamp_probe_ctrl(stream, probe, &format, &frame);
+	if (ret < 0)
+		return ret;
 
 	stream->def_format = format;
 	stream->cur_format = format;

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261226-uvcvideo-clamp-probe-defaults-ed279c99f2bb

Best regards,
-- 
Michail Tsapas <pro@tspmi.eu>


