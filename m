Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867100;
	b=UcTbsRZ+iXQo/9FS/yEK0JLjZ5Bg4WLyJ4JCICkDPxD4D2kM9v+HbkVYPiUvEsW8v++C
	 Pq6KTO1LoOi2MmIdO8RWJ4bv0wxPBiJsX+v+I8WiZwXbcOwic3iBW+T7cXXhEfRc+mBcU
	 Sb6qf3SkpIuvTJhEoDgbHDg/x/U8OHq0N1vZ6SXBroz2sXNZKIpZY6iK/wBPQ57UJYaxW
	 ougefb36dBehkNbfDaFvqMKTv+hS9ukWoS919VBgPMo/PqjwzfHyxvYe2sSwlUWDlh0Lr
	 GGKY00Sg8qFYhbflkpPgEh7L3/pE+5RRDYLBS3EVNhiKEJuxQG55w+ECgb+/T2xDsLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867100;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
	b=xO+kPiRzTOVMKpE0FvtzQ4fVkCRmLiZjhOZaQUYmCnCJOhZy+T5E+Ef1GzOzbwU6ghEf
	 aLYRkKMrkk/aoGtH6FxmlM1rVkmiD4xaTHSoHDlWUHv5qSiTZvi+gpdhoaV9dBZMFx0iX
	 UvrRa10rxPPZcxhGlKtyeHylgReyNbppwIQXWmmgrHtRgizQrVWISLEwEYE+62NeDkz5n
	 uDCRraHOkqeBOTqrpLOs5s9eQiLeSNY5XgmEeocrwJx9Q0aOimUk1pMne0P5qcznlkst3
	 eOGGkxtUNjY4GzOBqBvM75so20L7MSlKziquk6SlmaqI8X7hdg5zl3xPacEHI2FNO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AC0606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26514015e9.3
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 07:31:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867099; x=1798471899;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
        b=DqHIIRd3FmSBztzTjVBe6CSPqVOG+/ahaUVsZCMypVZFwuPs1716uPn6hrLgbhV1jR
         v5Wfqb82Ezo/YjjkYAxILb+YX3jhSQaRoEkw8BSFpefoQ0IvBy485YyV9JYkzs7bo0Cq
         ZA3p93Hvwl4CJgOX3nrRBTTvECC462B9qXk4g5KFY3CdVRU6Yh4fOVd9jSNsmkjtGQ2U
         xbkyLz+puAcWo+w3UAUKt8VOnyK6lG8HJFP2e6163yTxEv77BDbG5FeHd2pIbkl0GrI0
         dg9u3MC8xzt4dfo4nysl/CYixvVFwtZlOrg6wyAxmdz6wyDLMWVOT499eUrh+ldsIq4Z
         yvLQ==
X-Gm-Message-State: AB4q+uFtzhNKgyk+bcfcif6WKCrI2hs2K6q6Xmn8q0463H87YQvMUltE
	qx7dqC5/nLKf8VOIzas5+lJwvEBUuE+PknP5OQCl++CMmeH2yd32/j6kEoXRYqhS
X-Gm-Gg: AZFdTZckNnKpARtc7l0KsiM1osqJBIAJr14pyWN4bgMxajD3r44McwSxUe7QlbNhtrp
	6amw0HuGgMhWZAsC33hd52iNZON5tNmIx01/VRPcYWuw1PsIUpJrt2Ck0M7XwvIGHi7KL2PUMej
	N/4YjtW2vdynaeMzAgcsWJEURYoQep7yf10lRRRenOLRLoD17YphfMf/ubPdjquPvq8WomhlPsu
	331qdFTSKqSF+B1iDMUtIPfHoktk4OpP8ixggoTONdgExlNnei+xrBXgwdO8tzIsSkTFyTtOhc/
	khvZ23Spt3AC/9AURcynWjqwZKtjnXQj9mzyTEFBeD8lJnST7hdxttCTkJRu6qTVzwqgtkNAMO4
	4bpu0zTCXlH8Q6U1WZ2O0HQw2DRJQx+OzBwA+ftz7T5yytVaGOJQQpKQfseXR01hwAI61VbugHJ
	zdfymPRSeL8wZrk0Bj3fiUMGx2tzA4StqBP7BajI7kVpuiCnCk2mOJsjPBquY8p6qdnP/oZDIu7
	3xCr02xOmoV8O8uy8GksCIEFdFh9n9F/DlaU83Qen8wSoCBzOIGWN0QqlDbOsY5Rz+oZ8r54Sah
	ZLmb9L72EuaDka1BscrSJpbzVQ94KHtR6cR5q81Ar1sBEyvGwHC0yz8+Gx09pR/y1NWVycMSG3X
	AGBIIznmgB8b2G+MGyRbd7Suvu+sGVfJLACAeU/C2kzBQR1ZdL5eZQhlgfEc7ddouseerz+s2Ek
	VQjtprn9V7//3K8shF57gkcQ==
X-Received: by 2002:a05:600c:8411:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcc482724mr18598735e9.15.1797867098554;
        Mon, 21 Dec 2026 07:31:38 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:37 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	ismail@ismailbahloul.com
Subject: [PATCH v10 0/8] ALSA: usb: RME Babyface Pro (proprietary mode) driver
Date: Mon, 21 Dec 2026 16:31:28 +0100
Message-ID: <20261221153136.355620-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ALSA: usb: add a driver for the RME Babyface Pro / Pro FS in its
proprietary USB mode, as a standalone driver modelled on the
interrupt-streaming design of snd-usb-caiaq: PCM streaming on the
interrupt endpoints of interface 5, the cached-state mixer surface,
the front-panel poll and the hardware DSP EQ.

v10 is the v9 series re-cut patch by patch for the v9 review.  The
fixes reported there are folded into the patch that owns the code,
so each intermediate state is the v10 code for that patch, not a
v9 state with a fix-up patch on top:

* core (1): a URB refused with -EPERM by a racing kill is the stop,
  not a stream error; a failed probe returns interface 5 to alt 0;
  include guard; the 128/256-frame periods split into two URBs with
  one and a half periods in flight; the handlers copy at the
  hardware pointer without reading the application's position.
* masters and crosspoints (2): one bf_master_write() helper for
  the four master registers, and a failed write puts the cached
  level back; file-local helpers are static and their prototypes
  are gone; the cached controls' get callbacks take the mutex; the
  cross-register clear is dropped (the crosspoint write already
  sets those registers); the crosspoint controls are named with
  their destination ("PB1 to AN1/2 Playback Volume").
* preamp (3), routing flags (4): the get callbacks take the mutex;
  DIM step 0 stays muted; DIM goes through bf_master_write(), so
  the resume replay applies it from the first master write; there
  is no stereo-split control (it changed nothing in the hardware:
  TotalMix FX writes nothing for a split either).
* suspend/resume (5): the masters are replayed with DIM applied
  and without the cross-register clear after the crosspoints.
* front panel (6): byte2 with bit 7 is the OUT counter, also past
  0x9f, never an IN position; SET toggles 48V in IN mode only; a
  SELECT release, an IN-pair switch or an output switch in the
  same poll as a wheel click drops the click; the wheel and SET
  helpers lock before reading the selection and the MIX enter/exit
  writes go under the mutex; the OUT resync tests the dimmed level
  against the 8-bit floor; the fast-poll and alsactl-restore
  windows cannot reopen after a 32-bit jiffies wrap; the urb_split
  test knob is gone (it is in no patch of this series); the "Front
  Panel Button" control is enumerated (None/IN/SET/MIX/OUT/SELECT/
  DIM); "Front Panel Selection" writes in the re-probe restore
  window fail with -EAGAIN instead of being silently dropped.
* DSP EQ (7): no left shift of a negative value in bf_exp2(); the
  cascaded shared gain saturates; 0 Hz is an inactive band and a
  band past Nyquist at 32 kHz is held below it; a failed EQ upload
  after a rate change is retried at the next hw_params instead of
  failing a stream that has already been re-pointed;
  bf_eq_band_words() is static.
* documentation (8): the design doc with the review corrections
  (caiaq, the class-compliant mixer quirk, PipeWire versus usbfs,
  the URB sizing, the hardware-pointer copies, the OUT wheel) and
  the MAINTAINERS file pattern for it.  Disconnect sets ->shutdown
  under the mutex throughout (patches 1-4 and 7).

Previous version: https://lore.kernel.org/r/20261209172901.61994-1-ismail@ismailbahloul.com/

Testing:

* Hardware, Babyface Pro FS unit (firmware 322), module built
  from the final series state against the running kernel's
  headers: tools/kernel/regress.sh --dur 1 --mixer-restore
  --disconnect-test passes 41/41 (full-duplex sweep, 9 rates x
  4 periods, no xruns; runtime period renegotiation; start/stop
  stress; mixer cache restore across unbind/rebind; disconnect
  mid-stream and rebind). 21 Dec 2026.
* Each patch of the series checked out in turn and built
  in-tree on the base commit (x86_64 defconfig,
  CONFIG_SND_USB_BABYFACE_PRO=m, clang, W=1): clean, no
  warnings. The seven code states also compile clean with W=1
  as external modules. Sparse is clean on the final state, and
  the final state builds for i386.
* The series applies cleanly with git am on the base commit,
  and the resulting babyfacepro.c/.h/-ctl.c are byte-identical
  to the development-tree code they were cut from.
* scripts/checkpatch.pl --strict: clean except the known false
  positives noted in patch 7 ('ang', BIT()) and patch 2's
  MAINTAINERS warning, which is series context (the entry is in
  patch 1). The documentation was not rendered (no sphinx on
  the test machine).

Not exercised on hardware in this run: S3 suspend/resume and
the front-panel gestures (wheel, SET, SELECT), which keep their
v9 validation from the development tree.

The resulting code is the development tree's final state; the
v10 changes above are folded into the patches that own them, so
the hardware run covers the series as sent.

Ismaïl Bahloul (8):
  ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)
  ALSA: usb: babyfacepro: add output masters and crosspoint routing
  ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim
  ALSA: usb: babyfacepro: add routing flags and varispeed pitch
  ALSA: usb: babyfacepro: add S3 suspend/resume
  ALSA: usb: babyfacepro: add the front-panel poll and controls
  ALSA: usb: babyfacepro: add the hardware DSP EQ
  Documentation: sound: add the Babyface Pro proprietary-mode design doc

 Documentation/sound/cards/babyface-pro.rst |  228 ++
 Documentation/sound/cards/index.rst        |    1 +
 MAINTAINERS                                |    7 +
 sound/usb/Kconfig                          |   17 +
 sound/usb/Makefile                         |    2 +-
 sound/usb/babyfacepro/Makefile             |    4 +
 sound/usb/babyfacepro/babyfacepro-ctl.c    | 4102 ++++++++++++++++++++
 sound/usb/babyfacepro/babyfacepro.c        | 2085 ++++++++++
 sound/usb/babyfacepro/babyfacepro.h        |  569 +++
 9 files changed, 7014 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/sound/cards/babyface-pro.rst
 create mode 100644 sound/usb/babyfacepro/Makefile
 create mode 100644 sound/usb/babyfacepro/babyfacepro-ctl.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.h

base-commit: 07538242a33fe14b159cf484896eaca7558173a7
-- 
2.56.1

