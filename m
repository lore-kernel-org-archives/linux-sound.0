Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798547560;
	b=KbrYTNtqSIdP3XDcpic5rxrtAPftSs6xlQWu/8s+e9wGMXbzoZmrf9FaobRuUZ5WAm8h
	 7HxacFje0Lkm9j6eWh0n4au7vEWPA0QS9WFMNlv7jtOm6ywTtPcV92SZ8hcHwDJdLWRVS
	 /1Sp8rX1Y3I2XaGH2J236cZcl/QRx1BT9HYfKgHTnVoegKv76JDKFi5vWv9ye7KrKB67g
	 ra/VaPbMSEYsNh6cnOs8di1X7yEQ528hR8kV+SoUzyr+ZYxyr0klX+VdDNO+5jGsysRZB
	 NDdqQdCcJ8RGHRyp3OD6erFSAEEzGejN5mfWbK/diBIYpksjFDeTdOh/tAKKJ9de7Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=cI+4ZQgYLuCMrS4I+r9usCjM+CQZxdgjl6pCjnRkYTk=;
	b=jN+Xbr1YrCY0GuaM4zVUtlv+xCqQ+FJV/l5DwRC5EZdZwmJjlrRG6slEewmtGSeF1y7d
	 6zOqVsaiOxerWthjqMpABqWuI6faKNZZGEnJ35QsxipTcW7JcwZUrLevsNuWbAOjBq3l4
	 3LbAAXr6m83OmK09/XxeUFgJVcupvx7a1BlmTsJOwY7ImECdyDiXPPBwd8Yw1YdFJ1l1c
	 6Lu+R/iC9ZJRoQKSaE8qjw+XSgkMAy2BDRNt6D8MGdikswRdoA7VOONuQZL1kuirhPTz+
	 vd0KVC3W7o6UpIHHIp+bJ1tBp3D30cjLJUzyWgTjJ+2KzMBEfpKwta3UAwBOBqGLbKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="US/5DTLw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF77606A682
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 12:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF77606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=US/5DTLw
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6163C201A50;
	Tue, 29 Dec 2026 13:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cI+4ZQgYLuCMrS4I+r9usCjM+CQZxdgjl6pCjnRkYTk=;
	b=US/5DTLwnq/+5RiDRY3cbLOcnFSXuGl8g3UIjLdsDDpqzUo5X3xoid0DB02u2HlvVnVE9i
	l2kbblWEJZDRSVmGmcr07+efGIeSA3CFHyq60AXQBF7o1RCbQQEilVVRp+OtUmwdOXgGP9
	e6Ruy2sHF8cS1nloL8oklg2r2T+UOdE+jBRnIxNQ9PuI8IJ00DPLWrZlrKW3C80y7t0vKt
	KbVaB5bg44tF8l2lb7LEx+7pa1k07ZjSWxNzgXYh2KJ9trANTLFHWzUG1MfmVVZIMf9sDV
	/xuU+OlD9Ry58A1dhT2qYXWp7wHB5hfFe5GWFbwqrq/SqoOcLlmki2H6Z/C3Zg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798547550; a=rsa-sha256;
	cv=none;
	b=c5MZLF2RV/dVG0CtDBIuvBDthIvrIIPpAu7i7l4F7I8jmglpzs05jYbI8m/hK0PI8/oe+L
	XvZuMy2KLpPmYkS7USe3KUcwcRKVLFMMlAJsOB6k867scaoc4ltgjLKSowtY/bqGdpe1HZ
	NJ9V9L4Lx+UebIiefutJwpRlGF/vJ3N8Lh2uorsWZ3X1oh/QJ4+raGPRThB4RlXUsb23DQ
	uq2FWdCJJtZd/+/EhBp9IL6mQ0QTuz4MoxcoUcGIfoCjgzzM+U0Cr6PngJR5Ept1gdsZnW
	HHV7PbcEIIWbrTq9sip81QEX3b2cey0Db6f72NllsLU1d0GpRNhHfgg/LXToTA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cI+4ZQgYLuCMrS4I+r9usCjM+CQZxdgjl6pCjnRkYTk=;
	b=Swd2aL8+qMOsEbu4MYvfd7v3BDjMRVVML9Ug3JUSEdFiBbtCqaQ8/GnonC1WZn3IvWqRow
	NqQLvfl9oUu9jyw0LZW9WQzxVyznSfaX0K0zzsLuf+EW9Hdc5KPOKVgX9u26ydu8+qA9Xz
	dtLlTsf32WtuleCLcdfN69AefzNwnC1BXqfM3fV1jGnkA3KHJxByLpvDA9p/D+LuOHZQdw
	DQOj78U6W4oGquwSotH3PezAIHAgFotKRC53wxPtqyC7fGGb32GHzRVq6ulZmDl8dinRHA
	C7tNmdymL3astFL9cFOckgQ/sM8uyfcsudQ8jnMV5dAFgmneoRcPz+iYNVuT0g==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 40C2C3803AE; Tue, 29 Dec 2026 13:32:30 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 29 Dec 2026 13:32:26 +0100
Subject: [PATCH 1/3] ALSA: usb-audio: Map the dB range of the EPOS PC 8 USB
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-pc8-db-range-and-names-v1-1-b26e6309ad32@pengutronix.de>
References: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
In-Reply-To: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Timo Gurr <timo.gurr@gmail.com>, linux-sound@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

The EPOS PC 8 USB (1395:00b0) reports a range for feature unit 9 that the
driver reads as -28.37 dB to -0.06 dB. The maximum is negative, and the
span falls short: a reference microphone measures about 32 dB between the
quietest setting that sounds and the loudest. With dynamic debug enabled on
__build_feature_ctl:

  usb 1-1.4.3: [9] FU [Speaker Playback Volume] ch = 2, val = -7264/-16/192

That maximum is legal under UAC 1.0, and the driver passes it on unchanged.
PipeWire reads it as a sign the data is unusable and drops the range:

  The decibel volume range for element 'Speaker' (-2837 dB - -6 dB) has
  negative maximum. Disabling the decibel range.

It then falls back to a cubic curve over the setting index, and a request
for -30 dB lands 7.5 dB too loud.

Declare -33 dB to 0 dB with min_mute, which marks the silent setting mute.
The floor is spent on that setting, so it sits one step of the new range
below the quietest setting that sounds. With the map PipeWire keeps the
range and the same request lands within a decibel.

The table already carries a Sennheiser PC 8 (1395:0025) with a range of its
own, from commit ab2165e2e6ed ("ALSA: usb-audio: Add dB range mapping for
Sennheiser Communications Headset PC 8"). This patch leaves that id alone.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Q: Why not QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE, or _LINEAR_VOL? Either is
   one line.
A: MIN_MUTE carries no dB endpoints, so the negative maximum stays and
   PipeWire still throws the range away. UAC 1.0 defines no way to declare
   a silent lowest setting either: in 5.2.2.4.3.2 the MIN and MAX
   attributes stop at 0x8001, and the silence code 0x8000 extends only the
   CUR range. So the range has to be replaced, not corrected. LINEAR_VOL
   publishes an amplitude-linear curve over a control whose steps are
   logarithmic.

Q: Why not a row in quirk/mixers/range.c?
A: A range row restates the raw values the driver sends, and under UAC 1.0
   a volume setting is itself a gain in 1/256 dB. Both endpoints this map
   needs lie outside the raw range the device reports, -8448 and 0 against
   a reported -7264 and -16. A range row can set only min, max and res, so
   it cannot express min_mute at all.

Q: Why not a fitted dB table in mixer_quirks.c, the way 1395:00b1 got one?
A: 1395:00b1 did not get a table over its own control. Commit f99780187b26
   ("ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2")
   replaced that control, because the descriptor there claims a 1 dB
   resolution the device does not honour. Here the endpoints are wrong and
   not the shape: crossing one setting should move 0.87 dB, and with this
   map it moves 1.08 dB at worst.

Q: Should this go to stable? ab2165e2e6ed carried Cc: stable for the same
   symptom on 1395:0025.
A: Not from here. What it corrects is a volume curve, not a device that
   does not work, and the id is new to the table.
---
 sound/usb/mixer_maps.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index a34ed97d0f15d3469b25afa1faa12a3a464ce0e6..643a1b81cbd2b9dedc45d7ee5caa0cc3bd3a62c3 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -361,6 +361,23 @@ static const struct usbmix_name_map sennheiser_pc8_map[] = {
 	{ 0 }   /* terminator */
 };
 
+/*
+ * The PC 8 is sold under two brands on one vendor id. The driver reads
+ * val = -7264/-16/192 for feature unit 9 and turns it into -28.37 dB to
+ * -0.06 dB: the maximum is negative, and the span falls short.
+ *
+ * Measured on 1395:00b0 with a reference microphone: about 32 dB between
+ * the quietest setting that sounds and the loudest, setting 0 silent, and
+ * the top two settings alike. So min_mute marks setting 0, the declared
+ * floor sits one map step below setting 1, and a range given as two
+ * endpoints claims a step at the top that the device does not make.
+ */
+static const struct usbmix_dB_map pc8_dB = {-3300, 0, true};
+static const struct usbmix_name_map pc8_map[] = {
+	{ 9, NULL, .dB = &pc8_dB },
+	{ 0 }   /* terminator */
+};
+
 /*
  * Dell usb dock with ALC4020 codec had a firmware problem where it got
  * screwed up when zero volume is passed; just skip it as a workaround
@@ -830,6 +847,11 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 		.id = USB_ID(0x1395, 0x00b1),
 		.map = epos_gsx1000_map,
 	},
+	{
+		/* EPOS PC 8 USB */
+		.id = USB_ID(0x1395, 0x00b0),
+		.map = pc8_map,
+	},
 	{
 		/* Sennheiser Communications Headset [PC 8] */
 		.id = USB_ID(0x1395, 0x0025),

-- 
2.47.3

