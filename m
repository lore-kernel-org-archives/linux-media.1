Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642322;
	b=uFvG30JVx6L4EPgrCigiajsvPwcCVCOypeqiquTcroaTLqFpL3BUkjy3vISddbrMQH/q
	 fOxOFrspPbjJoZId6QEr1XWoX49C+IgdC2DF1q2rET0SD7gJIDmZ8iQc/6V+osl6w3n1i
	 xRqHw8CiS4yZpfIWg9qGkzvHmgtSv+C4KzhedG9R8rp7vnzY/E6OoK15TpALmlBtkzhjr
	 0Q7rIgpOqBzXkHzh7fF5e6wZ7H6Ja3wVQpt1lbaFLfdf0gOxgljOmowac9Os6e4CKHNAR
	 XxSXouDXFoi66t8Z+nouoHrHo0Cw+/StifU3pkAzkKWpqDyHx7ZpKXB9JWrKsK//vrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642322;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qORufl3vfFDQUKxfJAnhFebmnzuQXn2lgNutwcExrv8=;
	b=Fn7JMtUbuGacLrF+YxBZ/uTi+tSXggfbJXHZldzRyKyt+M5UYNaFfhJI7PM8mPQMrLdF
	 NHzYV8HhLEGlhyw54Us36ecV+C8mifvv+hT6AI1sujXp8Ke9lI1nTrmJKrHjcvMNgYhbg
	 enR37VcR5EesxHRveB5cIHNLUECKF5xvhZ8xvqjSwzE6sx2tcqnLNLBoOqyXBnV1YD9nq
	 JyqvXD1mphOlfe8hUwIQncD9978yxqLqhVVonoDTb8jf6/ZVf4kAgjrLVxiORiDbm+SWQ
	 hgtuGY9XWI92LgDRJZuRN7lhNl1ortAThqOwvbGjEe7GDHsnuwBgpS+xfmjQYTMDPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=DYDvZFOT;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A22606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=DYDvZFOT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1798642320; bh=G8HbCCC8HmfbhIKr27pnA3xed0dL1xEn6LnMllpMMjE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DYDvZFOTfIOoIyYAHej2ZDDs92/QFdCcwbKdgVskG3FbYoaLy1w09Nl+Q8JvXGyMT
	 uy4zZ7cx/MTz327VoyqH46Wougx6XhU4fOnOwiGH9BQc+6Rp61zTaWNs2+WeXTaVMJ
	 pb6k7FB28/flCvBJSTFNq7k6rr5DaF7amWrvzHfswIJsKPHt++nO1DRCwtzKrCwoTl
	 EseEOxRR3Kz2E7OVjz2u5MwRv5N+FOpw1hZX778IAo4jh40kW+1aUi8VM0/Bm2Hze1
	 UN6zwcej0BKNzypLJf2SVECvbXzd4rzYhMDi9zXivjZcmAL2CllOGnfwlDF+XKIRwu
	 KDyjh+cd5z8og==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id F31E240B2D; Wed, 30 Dec 2026 14:52:00 +0000 (GMT)
Date: Wed, 30 Dec 2026 14:52:00 +0000
From: Sean Young <sean@mess.org>
To: Jose Luu <jose.luu@gmail.com>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH v4l-utils 1/3] keytable: new samsung33 bpf decoder
Message-ID: <azUakNUVdxnBMLaL@extorris.mess.org>
References: <20261229134421.15170-1-jose.luu@gmail.com>
 <20261229134421.15170-2-jose.luu@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229134421.15170-2-jose.luu@gmail.com>

On Tue, Dec 29, 2026 at 02:44:19PM +0100, Jose Luu wrote:
> Recent Samsung remotes, like the BN59-01385B, only use the classic 32 bit
> Samsung format (necx) for a few buttons such as volume and mute. All other
> buttons use a shorter format, which neither the kernel nor ir-keytable can
> decode.
> 
> After the header there are 11 symbols of 3 bits each, encoded in the
> distance between the start of two pulses. The address and command are the
> same as in the classic format, so use the same scancode format as necx.
> 
> Tested with a BN59-01385B and gpio-ir-recv on linux 6.12. The same format
> is found in public raw captures of other Samsung remotes, such as the
> BN59-01385C and BN59-01391A.
> 
> Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
> Signed-off-by: Jose Luu <jose.luu@gmail.com>
> ---
>  utils/keytable/bpf_protocols/meson.build |   1 +
>  utils/keytable/bpf_protocols/samsung33.c | 221 +++++++++++++++++++++++
>  utils/keytable/rc_keymap.5.in            |  13 ++
>  3 files changed, 235 insertions(+)
>  create mode 100644 utils/keytable/bpf_protocols/samsung33.c
> 
> diff --git a/utils/keytable/bpf_protocols/meson.build b/utils/keytable/bpf_protocols/meson.build
> index dbb926c..6a4ce49 100644
> --- a/utils/keytable/bpf_protocols/meson.build
> +++ b/utils/keytable/bpf_protocols/meson.build
> @@ -6,6 +6,7 @@ bpf_protocols_files = [
>      'pulse_length',
>      'raw',
>      'rc_mm',
> +    'samsung33',
>      'samsung36',
>      'xbox-dvd',
>  ]
> diff --git a/utils/keytable/bpf_protocols/samsung33.c b/utils/keytable/bpf_protocols/samsung33.c
> new file mode 100644
> index 0000000..8a6ac20
> --- /dev/null
> +++ b/utils/keytable/bpf_protocols/samsung33.c
> @@ -0,0 +1,221 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +//
> +// Remote protocol used by recent Samsung remotes (e.g. BN59-01385B). After
> +// the header there are 11 symbols of 3 bits each, encoded in the distance
> +// between the start of two pulses. This gives 33 bits: 16 bits address,
> +// 8 bits command, 8 bits inverted command and a bit which is always 0.
> +//
> +// While a button is held, a fixed repeat message is sent, first after 110ms
> +// and then every 200ms. The key is released 100ms plus the receiver timeout
> +// after the last message, so the timeout must be longer than 100ms, else a
> +// held button is released too early. See ir-ctl --timeout; 125ms works.
> +//
> +// Some remotes repeat the whole message every 110ms for the power button.
> +//
> +// The address and command are the same as those these remotes send using
> +// necx for other buttons, so the scancode has the same format as necx.
> +
> +#include <linux/lirc.h>
> +#include <linux/bpf.h>
> +
> +#include "bpf_helpers.h"
> +
> +enum state {
> +	STATE_INACTIVE,
> +	STATE_HEADER_SPACE,
> +	STATE_BITS_PULSE,
> +	STATE_BITS_SPACE,
> +	STATE_TRAILER,
> +	STATE_REPEAT_PULSE,
> +	STATE_REPEAT_SPACE,
> +	STATE_REPEAT_TRAILER,
> +};
> +
> +struct decoder_state {
> +	unsigned long bits;
> +	unsigned long last;
> +	enum state state;
> +	unsigned int count;
> +	unsigned int pulse;
> +	unsigned int gap;
> +	unsigned int toggle;
> +};
> +
> +struct bpf_map_def SEC("lirc_mode2/maps") decoder_state_map = {
> +	.type = BPF_MAP_TYPE_ARRAY,
> +	.key_size = sizeof(unsigned int),
> +	.value_size = sizeof(struct decoder_state),
> +	.max_entries = 1,
> +};
> +
> +// These values can be overridden in the rc_keymap toml
> +//
> +// We abuse elf relocations. We cast the address of these variables to
> +// an int, so that the compiler emits a mov immediate for the address
> +// but uses it as an int. The bpf loader replaces the relocation with the
> +// actual value (either overridden or taken from the data segment).
> +int margin = 200;
> +int rc_protocol = 70;
> +
> +#define BPF_PARAM(x) (int)(long)(&(x))
> +
> +#define HEADER_PULSE	1270
> +#define HEADER_SPACE	1180
> +#define PULSE		400
> +#define SYMBOL_BASE	1010
> +#define SYMBOL_STEP	302
> +#define SYMBOLS		11
> +#define MIN_GAP		5000
> +#define REPEAT_NS	150000000
> +
> +static inline int eq_margin(unsigned int d1, unsigned int d2)
> +{
> +	return ((d1 > (d2 - BPF_PARAM(margin))) && (d1 < (d2 + BPF_PARAM(margin))));
> +}
> +
> +SEC("lirc_mode2/samsung33")
> +int bpf_decoder(unsigned int *sample)
> +{
> +	unsigned int key = 0;
> +	struct decoder_state *s = bpf_map_lookup_elem(&decoder_state_map, &key);
> +
> +	if (!s)
> +		return 0;
> +
> +	switch (*sample & LIRC_MODE2_MASK) {
> +	case LIRC_MODE2_SPACE:
> +	case LIRC_MODE2_PULSE:
> +	case LIRC_MODE2_TIMEOUT:
> +		break;

This should really consider LIRC_MODE2_OVERFLOW. I know the other bpf
decoders don't do this, they need to be fixed too.

> +	default:
> +		// not a timing events
> +		return 0;
> +	}
> +
> +	unsigned int duration = LIRC_VALUE(*sample);
> +	int pulse = LIRC_IS_PULSE(*sample);
> +	unsigned int symbol;
> +	unsigned int gap = s->gap;
> +
> +	// Remember if this pulse follows a gap between messages
> +	s->gap = !pulse && duration > MIN_GAP;
> +
> +	switch (s->state) {
> +	case STATE_HEADER_SPACE:
> +		if (!pulse && eq_margin(duration, HEADER_SPACE)) {
> +			s->bits = 0;
> +			s->count = 0;
> +			s->state = STATE_BITS_PULSE;
> +		} else {
> +			s->state = STATE_INACTIVE;
> +		}
> +		break;
> +	case STATE_BITS_PULSE:
> +		if (pulse && eq_margin(duration, PULSE)) {
> +			s->pulse = duration;
> +			s->state = STATE_BITS_SPACE;
> +		} else {
> +			s->state = STATE_INACTIVE;
> +		}
> +		break;
> +	case STATE_BITS_SPACE:
> +		s->state = STATE_INACTIVE;
> +
> +		if (pulse)
> +			break;
> +
> +		// Receivers lengthen or shorten the pulses at the expense of
> +		// the spaces, so use the sum of both.
> +		duration += s->pulse;
> +		if (duration < SYMBOL_BASE - SYMBOL_STEP / 2)
> +			break;
> +
> +		symbol = (duration - (SYMBOL_BASE - SYMBOL_STEP / 2)) / SYMBOL_STEP;
> +		if (symbol > 7)
> +			break;
> +
> +		s->bits = (s->bits << 3) | symbol;
> +		s->count++;
> +
> +		if (s->count == SYMBOLS)
> +			s->state = STATE_TRAILER;
> +		else
> +			s->state = STATE_BITS_PULSE;
> +		break;
> +	case STATE_TRAILER:
> +		if (pulse && eq_margin(duration, PULSE) && !(s->bits & 1)) {
> +			unsigned int command = (s->bits >> 9) & 0xff;
> +			unsigned int inverted = (s->bits >> 1) & 0xff;
> +
> +			if ((command ^ inverted) == 0xff) {
> +				unsigned long now = bpf_ktime_get_ns();
> +
> +				// A held button does not send the whole
> +				// message again after this long, so this is
> +				// a new key press
> +				if (now - s->last > REPEAT_NS)
> +					s->toggle = !s->toggle;
> +
> +				s->last = now;
> +				bpf_rc_keydown(sample, BPF_PARAM(rc_protocol),
> +					       (s->bits >> 9) & 0xffffff,
> +					       s->toggle);
> +			}
> +		}
> +
> +		s->state = STATE_INACTIVE;
> +		break;
> +	case STATE_REPEAT_PULSE:
> +		if (pulse && eq_margin(duration, PULSE)) {
> +			s->pulse = duration;
> +			s->state = STATE_REPEAT_SPACE;
> +		} else {
> +			s->state = STATE_INACTIVE;
> +		}
> +		break;
> +	case STATE_REPEAT_SPACE:
> +		s->state = STATE_INACTIVE;
> +
> +		if (pulse)
> +			break;
> +
> +		duration += s->pulse;
> +
> +		if (s->count == 0 && eq_margin(duration, 1250)) {
> +			s->count = 1;
> +			s->state = STATE_REPEAT_PULSE;
> +		} else if (s->count == 1 && eq_margin(duration, 700)) {
> +			s->count = 2;
> +			s->state = STATE_REPEAT_PULSE;
> +		} else if (s->count == 2 && eq_margin(duration, 977)) {
> +			s->state = STATE_REPEAT_TRAILER;
> +		}
> +		break;
> +	case STATE_REPEAT_TRAILER:
> +		if (pulse && eq_margin(duration, PULSE)) {
> +			s->last = bpf_ktime_get_ns();

Why set this here? Not sure it will do any good except for blocking a whole
new message.

Thanks,
Sean

> +			bpf_rc_repeat(sample);
> +		}
> +
> +		s->state = STATE_INACTIVE;
> +		break;
> +	default:
> +		if (!pulse)
> +			break;
> +
> +		if (eq_margin(duration, HEADER_PULSE)) {
> +			s->state = STATE_HEADER_SPACE;
> +		} else if (gap && eq_margin(duration, PULSE)) {
> +			// The repeat message is short, so do not look for it
> +			// in the middle of a message of another protocol
> +			s->pulse = duration;
> +			s->count = 0;
> +			s->state = STATE_REPEAT_SPACE;
> +		}
> +		break;
> +	}
> +
> +	return 0;
> +}
> +
> +char _license[] SEC("license") = "GPL";
> diff --git a/utils/keytable/rc_keymap.5.in b/utils/keytable/rc_keymap.5.in
> index aacd4d4..0bbd188 100644
> --- a/utils/keytable/rc_keymap.5.in
> +++ b/utils/keytable/rc_keymap.5.in
> @@ -121,6 +121,19 @@ generation XBox.
>  .TP
>  \fBmargin\fR
>  Define how much tolerance there is for message length. Default 200.
> +.SS samsung33
> +This decoder is specifically for recent Samsung remotes like the BN59\-01385B,
> +which send most buttons in a 33 bit format. Some buttons, like volume, are
> +encoded using necx, so the keymap needs two protocols to work correctly. The
> +scancodes have the same format as necx.
> +
> +A held button repeats every 200ms. This needs a receiver timeout longer than
> +100ms. Enabling the \fBnec\fR protocol lowers the timeout, so set it after
> +loading the keymap with the \fB\-\-timeout\fR option of \fBir\-ctl\fR(1).
> +.TP
> +\fBmargin\fR
> +Define how much tolerance there is for message length. Default 200.
> +.PP
>  .SS manchester
>  Most manchester encoded remote controls are either rc\-5, rc\-6, or rc\-mm.
>  Some remote use a different variant (e.g. they might have a header pulse) and
> -- 
> 2.43.0
