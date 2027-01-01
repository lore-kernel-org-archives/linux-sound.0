Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796597;
	b=mWKZfEfkLESPOrIIAi/WJ7/tublVTaZ0ndiqLtvc2g9OLiUQoMWaBvGAuvrrt11xH2e4
	 f95Wfm5OixzZ3h/QFOnosvC3EzvcMVdHKiUKQAMA0jybJkCEzPOBR8a+d358qqHbdUSOW
	 qkukgoB9728R0KXpMF8E9o2Jr1SHJSfHNuZNh0tR7pypJCRFbKDyUxxwgyJi/FpAP5SZN
	 IqxouEoI1X08Oa019zYTka2aPhkuY7qDac8hGD21vou2hp17tK5/HjCVc5vsVH0jvVTHT
	 xkr3LFmK7RuJoV59Do3EEHWu7bRaUGzdIylbYU4uu7/DjkyDy4CuJ2U8TF1EqdPOBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796597;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x1L9zRY31Kj/Lx0ir2VV6uEkm6Bdy94R73KRYHtHLDA=;
	b=0G+rstMbbmKI4Q1zoX4yTVQxFPG6dt81gN1cTleVSpu7bLSw5uIz1xJ4J504c/Kmyz5y
	 5kvKKqkFBTS+0rQKSGRzT9mFUqLWu56tILKGTcsV9Pv97XrQOXdoSYy/qQ3ka47H35vvK
	 qOFv4BOLc1xeQPmG8WG0Jk5bi3kDqxhvVzsInsGSFbj4RYAOeDYPzkhnqr1nzuLhfig3R
	 JrKAB0f6lhz+eizHyj2UA5oZxRbQIsRUnHbGqjOxM0TtazZTd5IQLr4Z41SS1cvmTq7jL
	 Uas7/wNQwAWLXbr3X2I1jdWq7jB/52n+Z2xUUXLrYAeXWHWpubfELJLsM5bJbBOPaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=roehrbacher.com;
	spf=pass smtp.mailfrom=roehrbacher.com;
	dkim=pass header.d=roehrbacher.com header.i=@roehrbacher.com header.a=rsa-sha256 header.s=protonmail2 header.b=xf2dWLWb;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776C1606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 09:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=roehrbacher.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=roehrbacher.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roehrbacher.com header.i=@roehrbacher.com header.a=rsa-sha256 header.s=protonmail2 header.b=xf2dWLWb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=roehrbacher.com;
	s=protonmail2; t=1798796593; x=1799055793;
	bh=x1L9zRY31Kj/Lx0ir2VV6uEkm6Bdy94R73KRYHtHLDA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=xf2dWLWbqXlg5SZjJNFwpueVzBEmKi43m8G/jJeVHsHm1ZKXsL3UqKDisjk5nTcGT
	 1wD7sMnYRQrE4tBtxCq+di+Mq4nPcqRxhEXdP/WtPBV1tS07sDgo+IIQAPhgQBbpcE
	 3SPP/wNjgIF+K1ZrHrVZZ37Z4ObaT6R4aMH0bzVNclC3NqBDnizeTvygVtJdl/nPWC
	 7jVwvuf3Eh+sGOuWPrbYho/VWHIreTK7kPP2BhaLNu/fna1F0eghZuT/kDS3JkJS/Z
	 UbP1jvGL63uJ7ZvOm0CWdUwMiU7ksV6FAtOsZ1nZNi7ICeJEIOkn/wK5Iel4IDkVP5
	 Kk9MWEE66q2zg==
Date: Fri, 01 Jan 2027 09:43:08 +0000
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
From: =?utf-8?Q?Timon_R=C3=B6hrbacher?= <timon@roehrbacher.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: add min_mute quirk for MOONDROP Chu II DSP
Message-ID: <179879658444.4086503.8910542074534775590@roehrbacher.com>
Feedback-ID: 198793234:user:proton
X-Pm-Message-ID: bb11e1b612c0a0f64b9972af9468ec8a5c242eec
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The MOONDROP Chu II DSP earphones appear in lsusb as
"ID 31b2:0113 KTMicro Chu2 DSP". Their PCM Playback Volume control ranges
from step 0 to 100, reported as -50 dB to 0 dB in 0.5 dB steps, without
indicating that the minimum value mutes the output.

Step 1 (-49.5 dB), selected by PipeWire at 15% volume, plays audio,
whereas step 0 (-50 dB), selected at 14% volume and below, produces no
sound at all. Userspace therefore maps low non-zero volume settings to
the muted hardware step and playback drops out abruptly.

Set QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE for this device so that the
minimum value is reported as mute through TLV.

Signed-off-by: Timon R=C3=B6hrbacher <timon@roehrbacher.com>
---
An AI assistant helped diagnose the problem and prepare this patch.
The behavior described above was confirmed on the device with the stock
driver. This kernel patch has not been tested on the hardware.

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..31b27f289 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2867,6 +2867,8 @@ static const struct usb_audio_quirk_flags_table quirk=
_flags_table[] =3D {
 =09=09   QUIRK_FLAG_CTL_MSG_DELAY_1M),
 =09DEVICE_FLG(0x30be, 0x0101, /* Schiit Hel */
 =09=09   QUIRK_FLAG_IGNORE_CTL_ERROR),
+=09DEVICE_FLG(0x31b2, 0x0113, /* MOONDROP Chu II DSP */
+=09=09   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 =09DEVICE_FLG(0x3255, 0x0000, /* Luxman D-10X */
 =09=09   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 =09DEVICE_FLG(0x32bb, 0x0004, /* HiBy FC4 */

base-commit: e98de5351ed1f153c653cd434b09554201607764

