Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662565;
	b=TiFqwl1VA0VCOg1TRYg0fnYcp843FkQuHph6RgJmf6LztoAiY/oqQgzc7DCotgdYslgA
	 GmxNMgOKqCGEUlVLeOb+SP0CgmBBVsB/GxSIMKdo2SGajptLGn0mXXrmCDJ3DswqBYL68
	 yaTjgjrFKlxLHUyZmdWlEb+dF7oxgtTUj5xC1tn4YHcTp60PRhE6sS5Zkl/e0obY/1O6o
	 aXfACxP8u7+GSGVKeHty1jtPvttxRiiGiDmRyNdXFwHklMbTPTgJ10+K6OvaH96mm/T/7
	 1d3fNHIPdASMNJfwPdgsJnTG69kmH4uTw82RR3+mdgaq0vw2vL6yTPr54AKt3ikVBUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eAhgIJpsD/Zgu0KwFSjqCXHWVjIcthjIQXdCxL1i5SY=;
	b=pPutHxAk2PJupNjmgrw/JKfJMa6x63IGq2ndwhKqshFf08pd0q/O4X9/pxIhpu/JjGN4
	 A7uxRholgyTRT2NtI5GrPMVrOGlqtVHvX2rP1KsNeP0BsvNp2s8v2Jyl41tsOIDsIkzu2
	 rENIIpB9GfkYyQQ+ow8VVN60J4luhcf7bnyG0XF5eB52CLxmMgBbZsowI1bZV3CsJh+uj
	 D8WmKDPdievfJuK7pLDs5E3xP6vHjDBtk/CiyZ0tGOfhLkHhVZch9cI7x/OgxNm7TjzZA
	 OL0TUlC13HKvSFCOktWkIF47dd0Dykwt2IhbgbBMG7gg4wqAhWy87qnWjEf1czfNaBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcRkyIGj;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0709F606A334
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0709F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcRkyIGj
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso880539241.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 08:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAhgIJpsD/Zgu0KwFSjqCXHWVjIcthjIQXdCxL1i5SY=;
        b=dcRkyIGjZelWjVDBotwwdRkWsZv3vvcX7ytQhFAGP5IGVcAIgDf7QajYOJ+ok85uSr
         oHgK3iQvXLJPoDBdY6a2pUD8e7uG+1jVhh/phHJ/X7F6lz1+hCho2glf0u6sJXSpsgj+
         s4Mgy+2U6puoKmpzZJUeeotr+Kil0dMZ2hElynZ4L9ClmYJ0OV+5DxrDOeVzqBa2rtns
         jrWI48J/3P5XTalIO6D8GUXPGbIodx/SJuaEJS7wBwi7UFPiFAmIFzyNH8YMd9gIfoY6
         nVsywE6oeeNsKqqHVddRW2VcRhFF9rR4NCRvqGj/m1mS17CbG+b6SCi6bESvHY3ZDLP5
         O8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAhgIJpsD/Zgu0KwFSjqCXHWVjIcthjIQXdCxL1i5SY=;
        b=luJz+9c5h4+I++6tqz8LuSj7SFeURbp9lc+Tj2pVfu7rrOl68EM3n5TJDwFuungpHz
         QvitBfen28mrtQCCzp3MGDpQkIywM9hspdDlKWHlUw4Ii+JCD23CxC8mi/wAPy7xMdKU
         19Skp4s8U4DXrOtVeUrLAC9HbSn5Cvg4Yq6FU2c6o6GuFD9VB0cYZkoQVXBuADk84KRZ
         vimFvUPvyv94urSCSZyd2mE08zeW/ep957mCjhOgjlp9RLOAJc+lilvnOiKiZdzREwgl
         EtUFtMUGYP93k5EdQ8y/GgO90l4QbDL+qIdbwHUgAABT68OFrBiyUWfAEsQ8KF3rRxNN
         Q8IQ==
X-Forwarded-Encrypted: i=1; AL+hErGl0g2bF6KTOLNnZ6TwPdrj7xNnvg3KsRYhIEnS6de/1DTfTbygWgrx/dkimV2GIZBa9YK9i74scMZ4mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGVImbRwoUE1/TTZ/hn15Yq3gVJNegmUncmEZAaUYK5+CSfMlO
	Oyrg/GSU9O0dbWtyphYqYHBKnhw2TUh4h5vv6MjYNU8PuTJehaCDiAAo
X-Gm-Gg: AZFdTZfY+CboKZBuEw8ja6Dyi9ElOQHNZDYdmDJB3E5LKxzqx0C94kh5I5LqTPTFahJ
	sCft151hfy8yuVNYz5m7DCot47vUgDOrtwJFnOVfWKM6/EDZIFBfPbhaaeri5xKrtrrUNy20UZH
	OsL5onTBCod+nHNRO1uQr2oTOs9kVjBiRkct4Ac54s2La8PCVkyhtRrEBMCN8Hk8f0LVDfMb2cR
	lLQ8+vTrVdJxLwfmpMZOe35r88lMdiHT/37NK/cj7pDTc27H/UuTNdR1aLDbE/C+gwQWz84BjkY
	LVSAePAcTo75/ZSKRQOQiBXK0DlbwSoltvj6YhGkwfovjLOJ4WvLnf6Xhi3/Ch1nUp/slqn0FJw
	BRIVCrR3W2qywHdl8ap3WQHwKA4Uk2EOCu1s284E5yWp7kv38mtAkfiqG3pp06WxMZzDdejxJhy
	YmdBNHjs1M9Uwddzh6+4LAZwh7kjVf0DGyZtc5sPmZTTQCeHH5sEiv7dzh8ghEkelEHcy/MxZPh
	jokTW32hOXaUdkH3Ly56RVS+W00Nb1Gu8VVpSGhKXNpskxrd5ijzDs7U9umPgqdjt0Th36XNOpX
	qd+1DNcvVBJauacuOX1pnBGPKO/zehrYkCQz0yOTDAESSqjfcauhUR9U+1vbUt23gKEA9Tv4huI
	Qovv6w2cxhqBurDJ30SibCvZx/w2j3Vs=
X-Received: by 2002:a05:6122:4204:b0:5ea:d1c4:7cbe with SMTP id 71dfb90a1353d-5f01d103ee9mr9227266e0c.23.1796662563849;
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf4d6sm6195567e0c.10.2026.12.07.08.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap
Date: Mon,  7 Dec 2026 12:55:48 -0400
Message-ID: <20261207165548.334403-1-jdsangster24@gmail.com>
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
Content-Transfer-Encoding: 8bit

Since commit c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer
unit matrix evaluation"), parse_audio_mixer_unit_v2() returns -EINVAL
when the bmMixerControls bitmap doesn't fit in the descriptor.  The
error propagates to the feature unit that takes the mixer as its
source: parse_audio_feature_unit() returns before building any control,
so the whole output path loses its volume and mute.  Before that
commit, the parser stopped at the overflow and returned 0, and the
units after the mixer got their controls.

The Creative Sound Blaster AE-X (041e:32b6, Realtek ALC4082) has two
such mixer units, 36 and 42: 3 input pins, 2 output channels and
bLength 16, i.e. no room for the 1-byte bmMixerControls that UAC2
requires (bLength = 13 + p + N).  They feed FU 29 (Headphones OT 21)
and FU 30 (Speaker OT 22).  Since the backport of the commit above
(v7.3.6) the card logs

  usb 1-1: invalid channels for MIXER UNIT 36: input=3, output=2
  usb 1-1: invalid channels for MIXER UNIT 42: input=3, output=2

and has no playback volume or mute at all.

Treat a missing or too short bitmap like a mixer without programmable
controls: parse the sources, but create no mixer controls, so the
bitmap is never read.  Unlike the parser before the commit above,
which stopped at the first input pin, all sources are parsed now, so
the feature units on the other input pins (on the AE-X, the mic
monitor mute/volume units 35/38/41/44) get controls as well.  The
limit of 256 matrix entries stays a hard error.

Fixes: c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation")
Cc: <stable@vger.kernel.org>
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
Tested on a Sound Blaster AE-X: v7.3.6 sound/usb reproduces the missing
Speaker/Headphone volume and mute; with this patch they are back and work
(volume steps and mute measured through an analog loopback).

 sound/usb/mixer.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 37850f34c..84a689eb5 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -2539,15 +2539,29 @@ static int parse_audio_mixer_unit_v2(struct mixer_build *state, int unitid,
 	struct usb_audio_term iterm;
 	int pin, och, err;
 
-	if (input_pins * num_outs > 256 ||
-	    mixer_bitmap_overflow(desc, state->mixer->protocol,
-				  input_pins, num_outs)) {
+	if (input_pins * num_outs > 256) {
 		usb_audio_err(state->chip,
 			      "invalid channels for MIXER UNIT %d: input=%d, output=%d\n",
 			      unitid, input_pins, num_outs);
 		return -EINVAL;
 	}
 
+	/*
+	 * Some devices have no or a too short bmMixerControls bitmap.
+	 * Failing here would drop the controls of the units that take
+	 * this mixer as their source (e.g. the output volume), too, so
+	 * treat it as a mixer without programmable controls: parse the
+	 * sources, but don't create mixer controls.
+	 */
+	if (num_outs &&
+	    mixer_bitmap_overflow(desc, state->mixer->protocol,
+				  input_pins, num_outs)) {
+		usb_audio_info(state->chip,
+			       "MIXER UNIT %d: bmMixerControls too short (input=%d, output=%d), no mixer controls\n",
+			       unitid, input_pins, num_outs);
+		num_outs = 0;
+	}
+
 	for (pin = 0; pin < input_pins; pin++) {
 		err = parse_audio_unit(state, desc->baSourceID[pin]);
 		if (err < 0)
-- 
2.56.1

