Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551903;
	b=n0/nhwQiz6uy6sC5XL3h6TcZ9W+O+8GjMh9ADpEECTzVBzdhBp12GdB0pQH2h4vguBL9
	 YvCV/Z2hTmgisdCUTrYp5iMcI2bHm3yTNfcrId7ZybxjZG5+4UpqVdO6Vjvua81XtQRTy
	 KVcaxWPololc5QtTOw1ImtDhd4JormTpkSl04wCRlc1BUugyjE5RaO3rKyC5xUnm/1l7Q
	 AUbmf54ovaE7I7Mh6uOrGjwdS/qy/j3WUY6fWV/9GIgm2bHIq2kmCc/sbd8aLCITFqDQ6
	 asFZ4NO5Rz24BEdFltoCJKLz4JWj9PqyFtFFwSL0nnSTmGo+sbB9kR4GKxYkHbO7zNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfmRb6sHANwB0LzfnsAlr8+8vJ/qRU3yAXc+S+o3ZdU=;
	b=hfZ/DKUKLDBbX68Vj+fK4OraU19ufdHGm7+CmJmZD+PeDt18jlLUc8OyCRzU7ZZiVEqc
	 RNeYHNMo0IFxwOMNJBH6zN0zTSMVHfgpWgQVDadc/cB+vivVbIFqG2aWewugeFGNoK8bo
	 aa2blCq+vce7xnhTMdqiRt+R6MD9cFtGOKZ0/HhZ8byAzpZo6QHvutC4/K2CDqwiQPngl
	 nSZ7QpQqoxOXplpJcsaDFtUaIFWn7BOaBEHDvGbWx1QA9dwLk1iZxcIqnVJLQsgSssIzs
	 sig8oIPk0M9Gxlujdpi1QwLXTtuZmLOQIDXulp5vYCQFFohhdixE66cu6IFHJ4t1hlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkQ74sRP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A202606A687
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 13:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A202606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkQ74sRP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f151f8c807so3425198f8f.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 05:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551901; x=1799156701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfmRb6sHANwB0LzfnsAlr8+8vJ/qRU3yAXc+S+o3ZdU=;
        b=YkQ74sRPYoZOnghtLoUr+2tgwvC4yfVWpWO3RI4e38/VwS7ENErXiUF0DqK3CbVO8V
         ux9jZWiPlh6Qr10WfEAuYpMwoqDaC32qb3c4vNUfDg0CV0fWBDX9S/M79Yk0jEcxvu7s
         bCy0TKy7qUmFJeBEVgcSlHwS3z5HkC9KrECnM92NCgylMzDQVSI7w/T8JBFRLbUD1ro3
         IsNOZofrqeWFopUrKsF3sa/gAfTYx6k55Yfdw3O1hIetmmq6fa2sD+AFYHw9CdD1jm1U
         UE37ZrZkxgFNIPJ9cKqrchBSsuqXsc/dduACuPDGtw7O5SYUTIN59iG7GS9rdNaY0Dn8
         rbDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551901; x=1799156701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfmRb6sHANwB0LzfnsAlr8+8vJ/qRU3yAXc+S+o3ZdU=;
        b=dc1I3RgCATTrLFcQxhbIXkD60eI1/GXdc2Us9cGo3SoLD8sKdGp/1HD998kt4lv8Ye
         oG0ec7j4Q4Xt5Eo8t7jmy3wGmL9iusZQ0fowFWeyXgBxcNl+2F5EzQm2V7QmIDOJo7QL
         LfvQMJt/dXX5CtFkayfrI/kSa21NsE8jeoC0s//FGxdkj/U4fXVsYykohJN7uUtQ0zZm
         RAOmS45r0OhERlbwfZ7+SXyH1x3ZaQQTaMVDJ7qfFTXVK78ck7fTpqcAzAaj0gmnw50z
         I4G+bPDPIxJOUGN/FM9y9V50hzg6tDXJ2Z5UgaCev3dmVIeu8svA4QUB7t4N3lgIvKO5
         ux5Q==
X-Gm-Message-State: AB4q+uHdkIq/Ua7ke3nu/goEs2qgBP07FvW8afw0DYASRM7WK8RJ87cI
	Geel6x2fJtWsmzaO7+wRKIOXPnf2cvWZPisvnc/rTHM+vjiCBAJ/KfnKiNajnlf/
X-Gm-Gg: AZFdTZdfIwwYFrlZ2ZDxmfIaaW5EOW6RoxyNh3iM3gi3xKyzANjm7Z3hU8c2vOIsaUm
	uVhanZ8O8K+jW0MMUbl13KzIEPlvEs01AbaquvcK9p3tjmkDwT4hyy9UP34xJs0qDRn3BS4w2D4
	JEH/z+Z0ze7AIRek3kYx/ZKD9jji5m/lwJt9zgMTYmeRzTRoMjLZJdFg7sneG3pJqxvYsZ7Fxly
	B1XYP5bNw3JmJiIUkJReaNrjSggALKqKtjXMTczKnHVD/kj1hTFae3dEJppJ9PNQk4zlauzPNh0
	l+O5E+peQfVBbBLIJ7/BkZXVRa5m2qrE2LY6wKIMeuFFAtoFxzYj8P57uJw1ztryEpmEn8MoJFN
	h2YKvTzdMaw0D916dYJXaPaGklJgn5jEKDWCLm7bsvBM67YNvTAcO8xx0di5cipO80ODvLJbpUk
	4Q7NJ/k88VwmLhTju2TXV6sENJ/Y2ZwvbKyVKDVkO9x5Mdw2QO2OSsh2zfgsEfCyVrnAINUZ8wl
	VGbjTbQAFgjCp3HqU5jADlkZIiNW5o/qLeQidT98eqGcezk70MIH4li6Tzvplc46xknAt0MKBz/
	eKv6IeJKGbbAeCAKBHVG2dKqJ4Bu+KJDhKTG03Wps3S5uE2oLgawRCUHFrMV0DEBgpSl86Am3LE
	3us+pAbQeL3YXAPvDZIJaHQvvgWAjbNA2IUzNUpf9hsYuRuhhEzOuTLYC8o8hk85C+czjzWks8I
	Eh8mhAHgOZ9+Fpgvljn/OPIBoRBDmAnhM6jmExuBIctkDmCFuZjReevfkC8DH20QZSKkzFvFaTO
	A==
X-Received: by 2002:a05:600c:4f4e:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdcf8bcae4mr369396525e9.26.1798551901492;
        Tue, 29 Dec 2026 05:45:01 -0800 (PST)
Received: from localhost.localdomain (120.106.67.37.rev.sfr.net. [37.67.106.120])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm764485935e9.3.2026.12.29.05.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:45:01 -0800 (PST)
From: Jose Luu <jose.luu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Sean Young <sean@mess.org>,
	jose.luu@gmail.com
Subject: [PATCH v4l-utils 1/3] keytable: new samsung33 bpf decoder
Date: Tue, 29 Dec 2026 14:44:19 +0100
Message-ID: <20261229134421.15170-2-jose.luu@gmail.com>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261229134421.15170-1-jose.luu@gmail.com>
References: <20261229134421.15170-1-jose.luu@gmail.com>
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

Recent Samsung remotes, like the BN59-01385B, only use the classic 32 bit
Samsung format (necx) for a few buttons such as volume and mute. All other
buttons use a shorter format, which neither the kernel nor ir-keytable can
decode.

After the header there are 11 symbols of 3 bits each, encoded in the
distance between the start of two pulses. The address and command are the
same as in the classic format, so use the same scancode format as necx.

Tested with a BN59-01385B and gpio-ir-recv on linux 6.12. The same format
is found in public raw captures of other Samsung remotes, such as the
BN59-01385C and BN59-01391A.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Jose Luu <jose.luu@gmail.com>
---
 utils/keytable/bpf_protocols/meson.build |   1 +
 utils/keytable/bpf_protocols/samsung33.c | 221 +++++++++++++++++++++++
 utils/keytable/rc_keymap.5.in            |  13 ++
 3 files changed, 235 insertions(+)
 create mode 100644 utils/keytable/bpf_protocols/samsung33.c

diff --git a/utils/keytable/bpf_protocols/meson.build b/utils/keytable/bpf_protocols/meson.build
index dbb926c..6a4ce49 100644
--- a/utils/keytable/bpf_protocols/meson.build
+++ b/utils/keytable/bpf_protocols/meson.build
@@ -6,6 +6,7 @@ bpf_protocols_files = [
     'pulse_length',
     'raw',
     'rc_mm',
+    'samsung33',
     'samsung36',
     'xbox-dvd',
 ]
diff --git a/utils/keytable/bpf_protocols/samsung33.c b/utils/keytable/bpf_protocols/samsung33.c
new file mode 100644
index 0000000..8a6ac20
--- /dev/null
+++ b/utils/keytable/bpf_protocols/samsung33.c
@@ -0,0 +1,221 @@
+// SPDX-License-Identifier: GPL-2.0+
+//
+// Remote protocol used by recent Samsung remotes (e.g. BN59-01385B). After
+// the header there are 11 symbols of 3 bits each, encoded in the distance
+// between the start of two pulses. This gives 33 bits: 16 bits address,
+// 8 bits command, 8 bits inverted command and a bit which is always 0.
+//
+// While a button is held, a fixed repeat message is sent, first after 110ms
+// and then every 200ms. The key is released 100ms plus the receiver timeout
+// after the last message, so the timeout must be longer than 100ms, else a
+// held button is released too early. See ir-ctl --timeout; 125ms works.
+//
+// Some remotes repeat the whole message every 110ms for the power button.
+//
+// The address and command are the same as those these remotes send using
+// necx for other buttons, so the scancode has the same format as necx.
+
+#include <linux/lirc.h>
+#include <linux/bpf.h>
+
+#include "bpf_helpers.h"
+
+enum state {
+	STATE_INACTIVE,
+	STATE_HEADER_SPACE,
+	STATE_BITS_PULSE,
+	STATE_BITS_SPACE,
+	STATE_TRAILER,
+	STATE_REPEAT_PULSE,
+	STATE_REPEAT_SPACE,
+	STATE_REPEAT_TRAILER,
+};
+
+struct decoder_state {
+	unsigned long bits;
+	unsigned long last;
+	enum state state;
+	unsigned int count;
+	unsigned int pulse;
+	unsigned int gap;
+	unsigned int toggle;
+};
+
+struct bpf_map_def SEC("lirc_mode2/maps") decoder_state_map = {
+	.type = BPF_MAP_TYPE_ARRAY,
+	.key_size = sizeof(unsigned int),
+	.value_size = sizeof(struct decoder_state),
+	.max_entries = 1,
+};
+
+// These values can be overridden in the rc_keymap toml
+//
+// We abuse elf relocations. We cast the address of these variables to
+// an int, so that the compiler emits a mov immediate for the address
+// but uses it as an int. The bpf loader replaces the relocation with the
+// actual value (either overridden or taken from the data segment).
+int margin = 200;
+int rc_protocol = 70;
+
+#define BPF_PARAM(x) (int)(long)(&(x))
+
+#define HEADER_PULSE	1270
+#define HEADER_SPACE	1180
+#define PULSE		400
+#define SYMBOL_BASE	1010
+#define SYMBOL_STEP	302
+#define SYMBOLS		11
+#define MIN_GAP		5000
+#define REPEAT_NS	150000000
+
+static inline int eq_margin(unsigned int d1, unsigned int d2)
+{
+	return ((d1 > (d2 - BPF_PARAM(margin))) && (d1 < (d2 + BPF_PARAM(margin))));
+}
+
+SEC("lirc_mode2/samsung33")
+int bpf_decoder(unsigned int *sample)
+{
+	unsigned int key = 0;
+	struct decoder_state *s = bpf_map_lookup_elem(&decoder_state_map, &key);
+
+	if (!s)
+		return 0;
+
+	switch (*sample & LIRC_MODE2_MASK) {
+	case LIRC_MODE2_SPACE:
+	case LIRC_MODE2_PULSE:
+	case LIRC_MODE2_TIMEOUT:
+		break;
+	default:
+		// not a timing events
+		return 0;
+	}
+
+	unsigned int duration = LIRC_VALUE(*sample);
+	int pulse = LIRC_IS_PULSE(*sample);
+	unsigned int symbol;
+	unsigned int gap = s->gap;
+
+	// Remember if this pulse follows a gap between messages
+	s->gap = !pulse && duration > MIN_GAP;
+
+	switch (s->state) {
+	case STATE_HEADER_SPACE:
+		if (!pulse && eq_margin(duration, HEADER_SPACE)) {
+			s->bits = 0;
+			s->count = 0;
+			s->state = STATE_BITS_PULSE;
+		} else {
+			s->state = STATE_INACTIVE;
+		}
+		break;
+	case STATE_BITS_PULSE:
+		if (pulse && eq_margin(duration, PULSE)) {
+			s->pulse = duration;
+			s->state = STATE_BITS_SPACE;
+		} else {
+			s->state = STATE_INACTIVE;
+		}
+		break;
+	case STATE_BITS_SPACE:
+		s->state = STATE_INACTIVE;
+
+		if (pulse)
+			break;
+
+		// Receivers lengthen or shorten the pulses at the expense of
+		// the spaces, so use the sum of both.
+		duration += s->pulse;
+		if (duration < SYMBOL_BASE - SYMBOL_STEP / 2)
+			break;
+
+		symbol = (duration - (SYMBOL_BASE - SYMBOL_STEP / 2)) / SYMBOL_STEP;
+		if (symbol > 7)
+			break;
+
+		s->bits = (s->bits << 3) | symbol;
+		s->count++;
+
+		if (s->count == SYMBOLS)
+			s->state = STATE_TRAILER;
+		else
+			s->state = STATE_BITS_PULSE;
+		break;
+	case STATE_TRAILER:
+		if (pulse && eq_margin(duration, PULSE) && !(s->bits & 1)) {
+			unsigned int command = (s->bits >> 9) & 0xff;
+			unsigned int inverted = (s->bits >> 1) & 0xff;
+
+			if ((command ^ inverted) == 0xff) {
+				unsigned long now = bpf_ktime_get_ns();
+
+				// A held button does not send the whole
+				// message again after this long, so this is
+				// a new key press
+				if (now - s->last > REPEAT_NS)
+					s->toggle = !s->toggle;
+
+				s->last = now;
+				bpf_rc_keydown(sample, BPF_PARAM(rc_protocol),
+					       (s->bits >> 9) & 0xffffff,
+					       s->toggle);
+			}
+		}
+
+		s->state = STATE_INACTIVE;
+		break;
+	case STATE_REPEAT_PULSE:
+		if (pulse && eq_margin(duration, PULSE)) {
+			s->pulse = duration;
+			s->state = STATE_REPEAT_SPACE;
+		} else {
+			s->state = STATE_INACTIVE;
+		}
+		break;
+	case STATE_REPEAT_SPACE:
+		s->state = STATE_INACTIVE;
+
+		if (pulse)
+			break;
+
+		duration += s->pulse;
+
+		if (s->count == 0 && eq_margin(duration, 1250)) {
+			s->count = 1;
+			s->state = STATE_REPEAT_PULSE;
+		} else if (s->count == 1 && eq_margin(duration, 700)) {
+			s->count = 2;
+			s->state = STATE_REPEAT_PULSE;
+		} else if (s->count == 2 && eq_margin(duration, 977)) {
+			s->state = STATE_REPEAT_TRAILER;
+		}
+		break;
+	case STATE_REPEAT_TRAILER:
+		if (pulse && eq_margin(duration, PULSE)) {
+			s->last = bpf_ktime_get_ns();
+			bpf_rc_repeat(sample);
+		}
+
+		s->state = STATE_INACTIVE;
+		break;
+	default:
+		if (!pulse)
+			break;
+
+		if (eq_margin(duration, HEADER_PULSE)) {
+			s->state = STATE_HEADER_SPACE;
+		} else if (gap && eq_margin(duration, PULSE)) {
+			// The repeat message is short, so do not look for it
+			// in the middle of a message of another protocol
+			s->pulse = duration;
+			s->count = 0;
+			s->state = STATE_REPEAT_SPACE;
+		}
+		break;
+	}
+
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/utils/keytable/rc_keymap.5.in b/utils/keytable/rc_keymap.5.in
index aacd4d4..0bbd188 100644
--- a/utils/keytable/rc_keymap.5.in
+++ b/utils/keytable/rc_keymap.5.in
@@ -121,6 +121,19 @@ generation XBox.
 .TP
 \fBmargin\fR
 Define how much tolerance there is for message length. Default 200.
+.SS samsung33
+This decoder is specifically for recent Samsung remotes like the BN59\-01385B,
+which send most buttons in a 33 bit format. Some buttons, like volume, are
+encoded using necx, so the keymap needs two protocols to work correctly. The
+scancodes have the same format as necx.
+
+A held button repeats every 200ms. This needs a receiver timeout longer than
+100ms. Enabling the \fBnec\fR protocol lowers the timeout, so set it after
+loading the keymap with the \fB\-\-timeout\fR option of \fBir\-ctl\fR(1).
+.TP
+\fBmargin\fR
+Define how much tolerance there is for message length. Default 200.
+.PP
 .SS manchester
 Most manchester encoded remote controls are either rc\-5, rc\-6, or rc\-mm.
 Some remote use a different variant (e.g. they might have a header pulse) and
-- 
2.43.0

