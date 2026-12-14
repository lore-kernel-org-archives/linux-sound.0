Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272480;
	b=QUCE0/sqyIWnM8dlRtQzEOz6Rywz/nmldt6ocAvCCyoz1jUC7fNZLDfQ1vC6HHLssE3K
	 pLuGAfDCss2Lwl7HsRQMf/lMZ3cYKh9y3OfUheX+JPWvpiZBcYrh5Vjv15q9z/+h8NGUB
	 pLCzjmq8sTkK0HiV+FYJStMpIBqymMfSMg3JOG2jwzIWs/vPfkw5IvMz6ZeR7izGCaYs4
	 RW+TQe+6d8ACOY4PKZTb38Xf0w5U0CYuKLjWr26cGVcUh4fSY9Pr/iDvwMA8s5Rx+gfdW
	 IztR2Z8aubMbh7rUwrOe6/S2YsA1PDy8mdL/XrM5CFW/esdWQvX1SdRqSH8MzxM8Mgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+m6Lyi+dl0AnGmYPZIjY/MPRs3oD/28ZXGHgJRy9wVU=;
	b=oJdAZIN23ZdHPHm29+WQvh88g9l1UTm2W4eLPPoUdm02EK+3c5XXXkyHpvII9d3c+bQ+
	 O1HbLGBcex2KhTcWZ/gF1/hfGEk2JSbSeWAhQq2M0oS3oRIB90iwDA7q66mhS8KymdP0c
	 kyzmFar/H8yWlS6RvUZ6mYGmBD46gtpzkvAteuiC495ma4hZSjVSLPiOaJrfdnnABkTep
	 SsLuSlvZTM2A/kVRZyDfRT3BO+VhCp8Kp2P/qCFIE6KjVkoMaZe0qSE/7uFiyppJm9CVq
	 cep35Sn+/pb4+n4jO2PK1C+aFnzpObznnspqCSZvvO1Tg8Y1xlKrjo8ks7vHmA4JoRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8MqAqq8;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0716606A321
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0716606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8MqAqq8
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db1f6f50eso3361061d50.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272479; x=1797877279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+m6Lyi+dl0AnGmYPZIjY/MPRs3oD/28ZXGHgJRy9wVU=;
        b=G8MqAqq8mFOHT4qrfVUpNC0Iz60ZxUTmesF/06BwAApBxxLH04gOT9Z2SjiAQBpJrH
         drjQ6QEgE98YJEwffydRRiJ/Ii5H+RM4tvABiINs8BzMODGPetIQTLmz6Sz//3drszxM
         M+Gov+CxO12mP4au953PpOxV7A1MO5nrrQTrVWK02jC6G/gKaaqYUeqaLLfLB8wTzTKr
         5DmP5OKXFDdSJ2fA3nbfay21lZ9LaugTG9xSChmBEqcrgFSd9YOD7Xv2m8slfBXKa6JE
         OWpjwEYGfvVa4skObTceIWndY+Q3LJLbUGqT0oO2TipmepKuAbKNX4+Bhhb/BxWDoMkb
         M82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272479; x=1797877279;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+m6Lyi+dl0AnGmYPZIjY/MPRs3oD/28ZXGHgJRy9wVU=;
        b=HVLHIHfVbScWHK7zs7pA0UuDsC7QCWoQ6BCEBg9h9tNvEh00+NRA6q7e+WNDI8yZge
         tydbVykDmdjAVocT4QCntCqpNv4PS9uQNtg8ES+VqtYsrXJtTbG6qe+6hJCxuufr8N6T
         /2smT/Iu8aQsqbse2eFfN5gGSwHoCQykxVy0dfIxbuij5VQsf29UD5cRiuU/ufVpzWWa
         zU1xDoTTd5BKT4rzJVFEGr6PPDfHPHFgVEGA0f8rAmUE/HPFAtTb9F0A0cP4aOvs8Kmt
         x8KCEoHaI0ppbSGqnOoehU0v3RPkhpAjyn6wjbgsKFg2HXkhmKIKjYtFwzeeHNxZZcc3
         Um5A==
X-Forwarded-Encrypted: i=1; AL+hErGI/lYdvnqwRtMeH2lKlvLW5xdRnhxYMJpUg2IOo2fK+dO86d1GWZFR2Kf8ZS5ZxNsvJ9uA/GX1DKI/kQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8dAVzXpdYH8el2yIU6o50c/0oG/AuwOflBtJ1FB0hBmS2jrxV
	Ngrx19aIzN7VWWdkd8BVAluwjDV5BCgv1WqGAQhxPIoeaN7R1b/Tsz5H
X-Gm-Gg: AZFdTZdTT1cjBdnUnJDIPWRI6/1yP1urhenpeqG4WeLsxLqKNe0UfHo+kbgxlINg2qq
	vMsMa9jHNdS3CEOtvzkxA7ljldrpbm7Zq2r1SOyzly7WnMBNV50fdk0NsnL9NIeuqoMFiA0uV5s
	rKqmEWXnH1EGyn39LuMvdGkRgifHUucjXH1+SYr0Y2fzS3VeScp2Fo9rBEk9lTCeziQFsvzjQ2P
	GILyo/Kl6tYZnF/a6hxVbPetR5kvJrgl60l59ESWYZ6ytvvdJ/yv4xGnic9zo4ubquwyFohntJR
	yP91LEQl7EMupcWOB0mP5rl5A91KgvAPSA83Fcd87AQ1aoO69+Wi+Bfq1CP6ekkas2+7VURdpBx
	yxN7oFQOKe600yH9kwcEwq8kstXyiSxhmljvJqntobWHg3rKx/7Ec/ZIM62ONASMvMDVgtxjSj+
	zB8LdAqwfoCd+xUXozx4w8BX0iTZaxgVZm7arCxBIxk0jcATNTOHScHHE5rvgUh+n5oZC9HffJk
	QU+LEDC0kf1jf8SYnOZkxJJZgdtDgTUyWjoeqe+yWezlxU4YPzzRjlaYP4j0iQAmFINSiTn/clO
	B4rQPrZ8rGkKOlyDlvgvCipb6fw9MmflSaWjC3/DnbUMFMxO0pCpBIM+0Io8YjZvjleR417cFay
	4mO5nTrLj1CemGN7Gbno1vAXbBbaGxzpaDioHI0udkbCHC4aXeMlZgIx7eR64sNY=
X-Received: by 2002:a05:690e:b86:b0:67c:f0d:82cc with SMTP id 956f58d0204a3-68067dfcba4mr3418285d50.25.1797272478668;
        Mon, 14 Dec 2026 10:21:18 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:18 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 00/13] ALSA: jockey3: Add support for Reloop Jockey 3 DJ controllers
Date: Mon, 14 Dec 2026 14:20:46 -0400
Message-ID: <20261214182100.412414-1-fvdpol@gmail.com>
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

v6 is a smaller driver than v5. The stall recovery is gone: no watchdog,
no URB restart ladder, no USB reset started by the driver. What is left is
the basic driver, plus a simple check that reports a stalled stream.

The reason is reviewability.  17 of the 28 findings in the public Sashiko
review of v5 were in the recovery code, the watchdog, or the way suspend had
to work around them, and fixing them added yet more state.  The normal
streaming path was not affected by any of them.  The rate change stall that
the recovery was first written for had its cause fixed before v4, so rate
switching does not need it.  Additionally some of the device stalls were
happening specifically on Skylake xHCI (one of my test rigs).  I would like
to get the basic driver in first, and bring a recovery mechanism back as a
follow-up series.

The series goes from 7459 to 6111 added lines, and jockey3.c from 4159 to
2869 lines.

What a stall looks like now:

 - A work item checks once a second that each direction still completes
   URBs. If one does not, the driver logs it once, a running stream gets an
   xrun, and prepare fails with -EIO.  
 - The driver does not repair it anymore.  A change of sample rate, a
   suspend and resume cycle, or a replug restarts the streams.
 - Known limitation: I saw this twice while testing this version, both
   times on capture and on a debug kernel with KASAN and lockdep. Once it
   was under heavy xrun load, and once on an idle device that had been
   connected for hours. In the second case the host controller still had
   all eight capture URBs queued on a running endpoint, so it looks like
   the device stopped sending. Opening the device at another rate brought
   capture back.

Link: https://lore.kernel.org/all/20261019174445.1931263-1-fvdpol@gmail.com/

Changes v5 -> v6:

 - Remove the stall recovery and the watchdog (v5 patches 8 and 9), and
   with them the start_grace_ms module parameter. Patch 8 now only detects
   and reports a stall.
 - Split the pre_reset/post_reset callbacks into their own patch (12). They
   only keep the card when something else resets the device, and they now
   report an xrun on the running streams.
 - Probe and disconnect (patch 1):
   - tear down on whichever of the two interfaces is unbound first;
   - use stack buffers for the control transfers, since
     usb_control_msg_send() and usb_control_msg_recv() copy them anyway.
 - URB handling (patch 2):
   - after too many consecutive URB errors, stop the whole direction
     instead of continuing with fewer URBs;
   - fill the playback buffers with silence before every start, so that a
     restart does not resend old audio or MIDI bytes.
 - PCM (patches 3, 7 and 9):
   - let trigger STOP through after a disconnect;
   - when the number of packets per URB goes down, take no more packets
     from a URB still in flight than the new period allows;
   - stop the URBs under rate_mutex on disconnect;
   - log a refused rate change at debug level only.
 - MIDI (patch 10):
   - reset the Running Status state on open, and the rate limiter when the
     rate changes;
   - do not take a MIDI byte for a URB that will not be submitted.
 - Power management (patch 11):
   - set the card to D3hot during suspend and back to D0 after resume;
   - restart the URBs on resume even if restoring the rate failed.
 - Drop MODULE_SOFTDEP, and shorten the comments.
 - Rebase on the current for-next.

The codec and its KUnit tests (patches 5 and 6) are unchanged from v5.

How the series is split:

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
 - checkpatch --strict reports nothing except the "Assisted-by: LLM"
   trailer, which it no longer knows.
 - The rate is fixed at 44.1 kHz until patch 9. Two function arguments
   (bounce_alt0 in patch 1 and cold_init in patch 2) get their second
   caller there.

Use of an LLM:

 - This driver was developed with the help of LLM coding assistants (mainly
   Claude, also Gemini), over many sessions rather than from a few prompts.
   They were used for all parts of the series: the driver code, the KUnit
   tests, the comments and documentation, the commit messages and this
   cover letter. They also helped to analyze the USB traces, build an
   automated testing framework and to review the patches before sending.
 - The USB captures and the testing on the hardware are mine, and so are
   the design decisions.
   I have reviewed the code, and I am responsible for it.
 - The optimized codec is hard to verify by reading. That is why the KUnit
   tests check it against a separate description of the wire format, and
   not against the codec's own code.
 - The "Assisted-by: LLM" trailer is in the form Takashi asked for on v4.

Testing:

 - Dell Latitude 5540 (i7-1370P), 7.4.0-rc6, this series: functional test
   suite on a production config and on a debug config with KASAN and
   lockdep. This covers probe and unbind, playback and capture at all four
   rates, 300 rate changes over three runs, MIDI, unplug and replug, and
   suspend (s2idle). No stall, and no KASAN or lockdep report from the
   driver.
 - Raspberry Pi 4 (arm64), 7.4.0-rc6, this series: functional test suite
   on a production config, without suspend, and 20,000 rate changes in
   random order over 8.6 hours. No stall, and no xrun during the rate
   changes.
 - HP EliteDesk (i5-6500), 7.3.0-rc7, same driver source: debug config with
   KASAN and lockdep, including S3 suspend. No KASAN or lockdep report. The
   capture rate check failed there under the load of the debug kernel.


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
 Documentation/sound/cards/jockey3.rst         |  211 ++
 MAINTAINERS                                   |    8 +
 sound/usb/Kconfig                             |    1 +
 sound/usb/Makefile                            |    1 +
 sound/usb/jockey3/.kunitconfig                |   13 +
 sound/usb/jockey3/Kconfig                     |   60 +
 sound/usb/jockey3/Makefile                    |    7 +
 sound/usb/jockey3/jockey3.c                   | 2869 +++++++++++++++++
 sound/usb/jockey3/ploytec_codec.c             |  663 ++++
 sound/usb/jockey3/ploytec_codec.h             |   44 +
 sound/usb/jockey3/ploytec_codec_kunit.c       |  897 ++++++
 .../usb/jockey3/ploytec_codec_test_vectors.h  |  793 +++++
 sound/usb/jockey3/ploytec_midi.c              |   81 +
 sound/usb/jockey3/ploytec_midi.h              |   33 +
 sound/usb/jockey3/ploytec_proto.c             |  353 ++
 sound/usb/jockey3/ploytec_proto.h             |   76 +
 17 files changed, 6111 insertions(+)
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


base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
-- 
2.47.3

