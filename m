Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390745;
	b=tfD2Jcme1/ipmHoRJmxCSD7d3SHB2IO5N5skhqv5r0qGN9rDMyLZRhcyQ6LltxUgP3xL
	 TYMitfm8P6h4v1N3zD2pQHg+wIENoW0Rk3IdYMo2R/XKxPxQfPDgs4tGv063xqVAxQuPV
	 3SwXq3crKmKjBdN/+76FSZRMB2tSHTYRDm1TUNbVvmqi7tppeNJ1TEYHa6AysenOtpRb8
	 4mqp2jl+DHNRymKHKb+qKGZuDbiGflYV8E3xfujpzq08moCAd8rMhmOjSTkq2caik8eNO
	 YPW2vuEpfR7zVG+hUbjPYBzJT3R3cK1QzwwNxIS0TdEQmY/Xb7o2Hx0ScHgnXHVvoUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XPqZfotYvYCXcRA8ExBkSQhqxpBcnYsvCfMhUTWnAss=;
	b=wZlXGYCxlprQaYz7G1DUXzmGfrcapwTKlvWimq7dnRByGyXeOKVifB8j1eQ3gc2ieMYQ
	 7BaEsgWE9qpJV6tkr154RNnNpmajU/wk+DoapD0TbQAlRu3WyPHW/1DiscTAcvZemTphr
	 xe2qHhuAlixei4SIyBs9xJYlJ+h4lkafeIkev6pK0rjqfW421d/rpz8YEFNqIYU0bJ99g
	 j9pfAXMYY0XtyAzjSHDW4a81y6cI+vzbhasBJTd/L5Z0B7Pg1iV43/J4xCnuV9w+ZvpWy
	 XXPJr24Ads74lBlxAp09IN0mV/jOc9QNOsvMb3j6COZGfBtmGT2abgN7U6kNwQvWR3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSZFNJtD;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63465606A322
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63465606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSZFNJtD
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b3402105b9so12971577b3.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390743; x=1797995543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XPqZfotYvYCXcRA8ExBkSQhqxpBcnYsvCfMhUTWnAss=;
        b=rSZFNJtDcwQU8vFxg+HPLKoEikIp8ETQ1PWNKmJYra8eMlexZfIcYsYPaG4LuAKl9F
         7VHDi0v3M5cYIdGtXjI4svKcA7w4sO7sS9q510iYJWCzwcKWhbxi29vzjrp1+DxCXYKR
         gTg2/d272VGr2zF0Z1UdinxY9Tz22kWvoDOqdYY4jC046PlwaHzDgXqkMmvo8XFZaTrE
         qGN2Q0LRokjmGSz0JJYs0mk/rKS7KUFSqb+qw6jIp11WF92V6j3Sm+pgs+LzkcEHtzA7
         d7e0ENV+B7VfpcvWYh2/ccR8bNfyQ3d26lVAwImUIO/8xWaatKwLIjD1TCG94pnEgYfF
         FD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390743; x=1797995543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPqZfotYvYCXcRA8ExBkSQhqxpBcnYsvCfMhUTWnAss=;
        b=TOgckI7ZUX690sPssHndsjGvC+xIoSchq3OZWAAgCnn6US3M5UD4AnQZg9rgdzuBce
         +/BZm6gOBEM6KxGPENsDrXOi+OdqD3v3URZN9y5fgEstGk1W7DX1qxCfVYM8X53f5HjL
         b+byhcNucn7de2d+wsEgyBrg1TLybooyzhU6K4VpbcDUvj3zUk4J62vLoqBK+BWrbG2I
         rbMrSeXDB6yj8m4cxoRoIk3HaYrH5fxe0RKBNgh9zeUFfqN2yn3SvzuGu7ZpmHvASyFP
         TYq39oADlyUIwJxrBjIE9OWqvPmQ59tD02dT5Ti7awmZ1FRhC9fSXrX3yqVQwgb00Srz
         ed+w==
X-Forwarded-Encrypted: i=1; AL+hErGKuxFLPZIQg4fiunaxni6YktqUqf/DDEao0yPQ2NLzoAWnAEcJlI0TTkCh/mDguVPtzoGmh1nEyyddXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE46yABFIrQjZyX0xzYMKrfjVVvlUn+k9dVMtJPSpTD1FP2Y2HV
	KqdnZmSU6cWuD46ZwV4LO8FkgLAwQdlT1L48WQM3UVEnSq0Ldj4kRB2X
X-Gm-Gg: AZFdTZfoXIsv/XqOG1qipF7ITurn6VSQWrIvOt6hALpyAUlca3zU0DwzRYInoqw/zsa
	eW0X1DfdlcQo9HtiitrlYQnrHo53p7WIMKwSY/KrZHli1VcSfjNm37m3sKU0M2IhJVHFkfCvSXZ
	kjc09rdYhvfl0DuMNvLnoFMhgXKi9RvkZRq72yPBs2HBaEBh+EaNwurUU+4tQIL/5iDWcapMtBi
	/WHKRobVCKgdWP5+v7oUfu1cmVCk4C+9XWYwkZcXry24BkJJKeT31JwW9+zISz5AvT8icRK9e6y
	DY+ejd1SPFawpyCbTyn+VlbtgY/34Y9XSzOHsMockPN4/vEXDu/DWmC5jxhvvxqkCXbTrSudaXh
	r7n79w8Gjtl1D8X4n7OmQwR9sMf0nKNv5kQea1UKf2s4kdjk/+8iY4KmffPJG7RuA4TBjdHm4zo
	a70GgQleQuQUpdX1Qw5e3l0uCVTedUWaBeZrfhEDzcJv2Gav6L+RHautyyGmMlQDc+thENmY5Ov
	AulnXHeHfUwKSxDtynSr4gFPWFVPCWpb2TzcPuoaa/zUCedgGAKb1xUpZUXazxiw1ksXvbKQIq0
	oL7nd9lJm0vB23eB2Age1JR/Tez4rPpJBDail9j+LsFBFwS0bzHoyvv+sYLi/iePP4GeSw0WF2M
	+4wN3BMETZz1uVex0wy5l9znMXgt8+DvPAEnIZtTuSKIYKxkfw5EOhgMNFbEv4svFR5ziACyzB4
	JBxzWICUa7dPrWtXA5wCOQNYbBGVCW
X-Received: by 2002:a05:690c:e650:10b0:8b4:a39e:484a with SMTP id 00721157ae682-8b7bedb3165mr1813947b3.3.1797390743205;
        Tue, 15 Dec 2026 19:12:23 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:12:22 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 00/13] ALSA: jockey3: Add support for Reloop Jockey 3 DJ controllers
Date: Tue, 15 Dec 2026 23:12:01 -0400
Message-ID: <20261216031214.1454822-1-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Takashi, Jaroslav, and the ALSA community,

v7 fixes what the public Sashiko review of v6 found, and the order of the
MAINTAINERS entry that Randy pointed out. The design is the same as in v6:
the basic driver, with a check that reports a stalled stream and no
recovery from it.

Sashiko reported 38 findings on v6.  28 are fixed here, among them both
it rated High, and one more in part.  Two were on normal paths, not
error paths: changing the packets per URB while URBs of the old size
were still queued (patch 7), and a stream opened while the other
direction held a rate staying pinned to that rate (patch 9).  The test
suite has a case for each now; both fail on v6 and pass on v7.  The
findings not fixed, and why, are listed after the changes.

Link: https://lore.kernel.org/all/20261214182100.412414-1-fvdpol@gmail.com/

Changes v6 -> v7:

 - Rate switching (patch 9):
   - take the USB device lock with usb_lock_device_for_reset(), which
     gives up when the device is leaving; waiting for it in .hw_params
     could deadlock against a disconnect;
   - offer a stream only the rate the other direction holds, through a hw
     rule as usb-audio does, instead of pinning it at open;
   - keep a stream's own claim on the rate when .hw_params refuses a
     different one;
   - program the rate again after a failed rate change, resume or reset,
     even when it is the same rate (also patches 2 and 11);
   - set SNDRV_PCM_INFO_JOINT_DUPLEX.
 - Packets per URB (patch 7): URBs still queued at the old count move no
   PCM data, so a stream runs at the right pace from its first frame. This
   replaces the v6 limit on the packets taken from a capture URB.
 - Stall reporting (patches 3, 4 and 8): a direction that gave up after too
   many URB errors counts as stalled at once, and starting a stream on it
   fails, not only preparing it. .sync_stop waits for the URB callbacks
   without a timeout.
 - Device reset (patch 12): stop the URBs before reporting the xrun.
 - Shorter lock hold times: fill an idle playback URB with silence after
   dropping the stream spinlock, not under it (patches 3 and 7), and take
   midi_lock once per playback URB instead of once per packet (patch 10).
 - Codec (patch 6):
   - allmodconfig builds the optimized codec instead of the portable one;
   - the encoder tables are constant data, so the module init and exit
     functions are gone;
   - the decoder prefetches the next frame of captured data;
   - the performance table in ploytec_codec.c is measured in the kernel.
 - Documentation (patch 13): correct the KUnit commands, and describe the
   rate rule and the stall reporting as they are now.
 - Smaller: do not log a firmware version that could not be read, drop
   the unused n_shift, take midi_lock once per MIDI IN completion, and
   correct some comments.
 - MAINTAINERS: entry moved into alphabetical order (Randy Dunlap).
 - Drop the "Assisted-by: LLM" trailers; see "Use of an LLM" below.
 - Rebase on the current for-next.

Sashiko findings not fixed:

 - The playback delay of the URB ring (patch 7): see "Known limitations".
 - URBs resubmitted with the stream spinlock held (patch 2): on purpose.
   The lock orders the resubmit against jockey3_stop_urbs(), so no URB
   goes back on the anchor after the stop has emptied it.
 - Encoding and decoding with the stream spinlock held (patch 7): the
   codec works on the ALSA buffer at the position that .trigger and
   .pointer read under that lock. At eight packets per URB this takes
   19 us (encode) and 30 us (decode) per URB on a Raspberry Pi 1B+, the
   slowest machine tested, 1.4 and 3.8 us on a Pi 4, and at most 1.3 us
   on x86. The silence fill of the same finding is fixed, see above.
 - Two atomic operations on a diagnostic URB counter (patch 2), and a
   wake_up() that finds no waiter (patches 3 and 4), on every completion.
   They are uncontended, and run once per URB: up to 1,500 times a second
   at 96 kHz with eight packets per URB, 12,000 with the smallest periods.
   Avoiding them would make the counting harder to check, for a cost no
   measurement shows.
 - A capture URB shorter than one packet does not count towards the URB
   error limit (patch 4). It is logged, and it does not count as a
   completion either, so the stall check (patch 8) reports the stream.
 - Interface 0 stays at alt setting 1 after a failed probe (patch 1). The
   next probe selects alt 1 itself, and the endpoints carry no transfers
   meanwhile. Setting alt 0 on a device that has just failed its handshake
   would mostly cost a control timeout.
 - post_reset returns 0 even when bringing the device up failed (patch 12):
   on purpose. A non-zero return makes the USB core unbind and probe again,
   which takes the card away from its users. The failure is logged, the
   next .hw_params programs the device again (new in v7), and a ring that
   stays silent is reported by the stall check.
 - post_reset on a device that a failed resume left suspended (patch 12):
   it takes a failed resume followed by a manual reset, and then costs log
   messages and a reported stall, nothing more.

The KUnit tests (patch 5) are unchanged from v6. 

The series adds 6132 lines (v6: 6111), and jockey3.c is 2904 lines (v6:
2869).

Known limitations:

 - Playback: the ring of 8 URBs holds up to 14.5 ms of audio at 44.1 kHz
   ahead of the device, and ALSA is not told about this delay.  Patch 7
   describes it.  A follow-up is planned will size the ring to the
   buffer and report the remaining delay.
 - The device stops sending capture data when the playback stream ends.
   So when playback gives up after URB errors, capture stalls as well.
   The stall check reports both, and a rate change restarts both. I found
   this with injected URB errors; it fits what I know of the firmware.

How the series is split (as in v6):

   1  probe skeleton: device IDs, endpoint checks, the Ploytec
      initialization handshake, a card with no devices
   2  bulk streams: the three URB rings, running with idle payloads
   3  PCM playback, with the portable encoder
   4  PCM capture, with the portable decoder
   5  KUnit tests for the codec
   6  optimized 64-bit and 32-bit codec variants
   7  several packets per URB
   8  detection of a stalled stream
   9  sample rate switching
  10  MIDI
  11  power management
  12  keeping the card across a device reset
  13  documentation

Notes on the split:

 - Every patch builds on x86_64, i386, arm64 and armhf clean at W=1, and
   is kernel-doc clean. The KUnit suite passes at every step from patch 5
   on, and from patch 6 on for both the optimized and the portable codec.
 - checkpatch --strict reports nothing.
 - The rate is fixed at 44.1 kHz until patch 9. Two function arguments
   (bounce_alt0 in patch 1 and cold_init in patch 2) get their second
   caller there.
 - The optimized codec is hard to verify by reading. That is why the KUnit
   tests check it against a separate description of the wire format, and
   not against the codec's own code.

Use of an LLM:

 - This driver was developed with the help of LLM coding assistants (mainly
   Claude, also Gemini), over many sessions rather than from a few prompts.
   They were used for all parts of the series: the driver code, the KUnit
   tests, the comments and documentation, the commit messages and this
   cover letter. They also helped to analyze the USB traces, build an
   automated testing framework, and review the patches before sending.
 - The USB captures and the testing on the hardware are mine, and so are
   the design decisions. I have reviewed the code, and I am responsible
   for it.
 - v4 to v6 carried "Assisted-by: LLM", in the form Takashi asked for on
   v4. The kernel has since dropped the tag from its documentation and from
   checkpatch (commit 1e035297ffda, "docs: remove Assisted-by references"),
   and asks for this information in the cover letter instead, so v7 has no
   such trailer. I am happy to add it back if you prefer.

Testing, on 7.4.0-rc6 kernels. The Raspberry Pi and i386 runs predate
two small locking changes (patches 3 and 10); the notebook run below
repeated the functional suite, under lockdep, with the final code, plus
30 minutes of sustained MIDI OUT.

 - Dell Latitude 5540 (i7-1370P), debug config with KASAN, lockdep and
   kmemleak: the functional test suite with 100 rate changes, suspend
   (s2idle) idle and during playback, unplug and replug during playback,
   and a usbfs reset during playback, which kept the card with one xrun.
   No KASAN or lockdep report, and nothing from the driver in kmemleak.
 - Raspberry Pi 4 (arm64), production config: the functional test suite
   without suspend, power cuts while streaming, and the two new cases
   above. With URB errors injected by a test build, a running stream got
   its xrun within 15 ms, prepare and start failed, and a rate change
   brought the direction back.
 - Raspberry Pi 1B+ (armhf, ARMv6), production config: the smoke suite,
   the rate rule case, and the injected URB errors. One playback clock
   measurement failed, with underruns, because the single 700 MHz core
   was too busy; that machine has done this before.
 - HP EliteDesk (i5-6500), booted as i386, production config: the
   functional test suite with 100 rate changes and S3 suspend. This is the
   32-bit codec on x86.


Looking forward to any feedback and hope the driver is getting in an
state acceptable for inclusion.

Best regards,
Frank


Frank van de Pol (13):
  ALSA: jockey3: Add probe skeleton for Reloop Jockey 3 DJ controllers
  ALSA: jockey3: Start the bulk streams
  ALSA: jockey3: Add PCM playback
  ALSA: jockey3: Add PCM capture
  ALSA: jockey3: Add KUnit tests for the Ploytec codec
  ALSA: jockey3: Add optimized codec variants
  ALSA: jockey3: Coalesce several packets into one URB
  ALSA: jockey3: Report a stalled stream
  ALSA: jockey3: Add sample rate switching
  ALSA: jockey3: Add MIDI support
  ALSA: jockey3: Add power management
  ALSA: jockey3: Keep the card across a device reset
  ALSA: jockey3: Add driver documentation

 Documentation/sound/cards/index.rst           |    1 +
 Documentation/sound/cards/jockey3.rst         |  212 ++
 MAINTAINERS                                   |    8 +
 sound/usb/Kconfig                             |    1 +
 sound/usb/Makefile                            |    1 +
 sound/usb/jockey3/.kunitconfig                |   13 +
 sound/usb/jockey3/Kconfig                     |   60 +
 sound/usb/jockey3/Makefile                    |    7 +
 sound/usb/jockey3/jockey3.c                   | 2904 +++++++++++++++++
 sound/usb/jockey3/ploytec_codec.c             |  670 ++++
 sound/usb/jockey3/ploytec_codec.h             |   34 +
 sound/usb/jockey3/ploytec_codec_kunit.c       |  884 +++++
 .../usb/jockey3/ploytec_codec_test_vectors.h  |  793 +++++
 sound/usb/jockey3/ploytec_midi.c              |   81 +
 sound/usb/jockey3/ploytec_midi.h              |   33 +
 sound/usb/jockey3/ploytec_proto.c             |  354 ++
 sound/usb/jockey3/ploytec_proto.h             |   76 +
 17 files changed, 6132 insertions(+)
 create mode 100644 Documentation/sound/cards/jockey3.rst
 create mode 100644 sound/usb/jockey3/.kunitconfig
 create mode 100644 sound/usb/jockey3/Kconfig
 create mode 100644 sound/usb/jockey3/Makefile
 create mode 100644 sound/usb/jockey3/jockey3.c
 create mode 100644 sound/usb/jockey3/ploytec_codec.c
 create mode 100644 sound/usb/jockey3/ploytec_codec.h
 create mode 100644 sound/usb/jockey3/ploytec_codec_kunit.c
 create mode 100644 sound/usb/jockey3/ploytec_codec_test_vectors.h
 create mode 100644 sound/usb/jockey3/ploytec_midi.c
 create mode 100644 sound/usb/jockey3/ploytec_midi.h
 create mode 100644 sound/usb/jockey3/ploytec_proto.c
 create mode 100644 sound/usb/jockey3/ploytec_proto.h


base-commit: e6dbeaf573d11043052c0ea0dbfeb47885263aef
-- 
2.47.3

