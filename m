Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798547560;
	b=ZysMJJ7OkWfzwHbq4v/YTLHNn6hNo1Nwf66zBP26mARjROSlx821Qbl3qx13iyFtVH4n
	 CcDF0jarF65pkLms/bOgq07LsqJMi88WGbK6KaDENvTQbXRRshTjEu3zfQo6/gNiZZ8uC
	 hqOGYXvjwyvRWruxIRiBJzWMXFvUKEOftdCvENJKdKwHAz2d10GOtCqzmd57xRGCb6xVc
	 QkbJreR5mTWbMetDhNBJUQoFdmGnklZ19Qsw4ZD9s9mUumU68iRo1HsCVgvfzKRKf9mOO
	 N3a02i327PrNOaRcGV5ZqEC1DGUM1g26AaPI7l7ErMbyqhZ5uBjEKf2rr5AM399auoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=CLu+pbui+xdevwYKbhlroeb7XLW3QDxwhXfwtcksGZY=;
	b=f8ythnXCKkZ0GjPyHoLP9ZYj7t2yAYaq42z+f6mh5RtGpG9bh+juHa0LraSQR3BhKDUw
	 inQVEFhj1oh6OQ023sfEiTA7omkCoyvXef2C+Z1Dvkep/JLxr8JH7qL57v6lAuefeh0gA
	 N9eLH2glng6koT89+D9Wv4CRHf5rRVK+lc4ck7EmjC0Vd5gZSbUmOslzQ8Mzb1GI2dk8d
	 LPMNCZ6GF2I6f57FufcC31AA3cBentdSgr7zf/aJuoRkPD3R3QrrjEEs57LtpIjfQ93Yu
	 MJBGcoI9Sgn5TFDP6kpl4DHlCobKbfWLJznfDbHt3mIGm5q6XjtvEdvWy4vhlY7h6KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="guuY1Q/3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEDD606A330
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 12:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEDD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=guuY1Q/3
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 64B8A201B41;
	Tue, 29 Dec 2026 13:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CLu+pbui+xdevwYKbhlroeb7XLW3QDxwhXfwtcksGZY=;
	b=guuY1Q/3FZy4FJeQDyVJSPI42Ftt/T4qvLgAJxQRNSwdfFQjy5uzsxALCys1iVWNppA4v4
	9cwnQL77o7HaCe6vFS+qn10PT/HuEB1lEson+RgUO//bFqr9Ywf3xavGRAlpfWnF7DMfCM
	bYWC1p8te0YzxIC6p/g5n7qLEXpFyadVq5NKd0Sx2H3Wggebj/RQqKa3+E1T1q5AM4Isds
	ob98d2DJoHr1hZ0vKJEoQHiAurXAj7fa4P97kVGXOEpTXfXYX71jUD3+6oXl0RExW1I3nx
	+InFEv13Oq/GXAZQU0UeaKprjWShydJXUu7zMu9tNQRzgsOoc4AiS0Yd2TzkuQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798547550; a=rsa-sha256;
	cv=none;
	b=KMTlMfbDGNWRhHo6DhvEx8adVoVYjV7qQV3EAGmNwfRYKKAK8KgV4JqLKNTFAe4HrMlfxF
	aqDXivemxJ7O6WvyBmrqvcWAeaHjNyE+pEbkVX6uOdjyrf5gkdau2pmW0QtWH+onQGDI5z
	uNDJKYCB0YL4Twc03IolDhn80Ihg70bzbGpePQcuH/DnH8l7qVt/42MShCqUWkngb1bgvr
	qb2MBMsZYen6CRy0uIrkAiivY6GF8BD7LB2UvPYplPtlXCx3ZC4GQM2l2nShBXdxw1sfkc
	U2Naujl5rvDkLK5EOCPBkzNICnVFV30LzRklFt8JW/LWjG6r5OIv6Jhm1k3YYQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CLu+pbui+xdevwYKbhlroeb7XLW3QDxwhXfwtcksGZY=;
	b=BW7MkIMmAuNZsV0ILrXpdzXQUMt32D/TWXxvXGOI3lNQsSD8B2HD/1X6hNsZbqVB1dAa1M
	dB5n9gCJj336BcnHupvMdUk9w+pID/gl+V5Bjsx8URBWqnPXdm0tI0LqIHgxYYppGxddSU
	5dJ1fUedAAKLodfIg8hMDL47qLDKBQEbZf0yqP8tQQdmjGn4/KKMQZEd/0bSinpXaxoq5z
	0+y/dub/2XHoEm5UHrIqNV72fmDMJpdcA1pOMo3I2BE5qxAtjHvQEUwJ1ezsRxuYkmAXXp
	fwgXdQO9k8p5k9vB7RX1jGHu/QD/qUMJr22XP7l95hsZUxfpHInDtHXq1SXKWg==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 45150381548; Tue, 29 Dec 2026 13:32:30 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 29 Dec 2026 13:32:28 +0100
Subject: [PATCH 3/3] ALSA: usb-audio: Name the PC 8 controls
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
Message-Id: <20261229-pc8-db-range-and-names-v1-3-b26e6309ad32@pengutronix.de>
References: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
In-Reply-To: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Timo Gurr <timo.gurr@gmail.com>, linux-sound@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Name the PC 8's controls in pc8_map, so that one headset stops answering
to two sets of names depending on the brand printed on it.

The device declares nothing useful: no terminal says headset, and every
string index in the audio control descriptors is zero. So the names come
from the topology, and the topology is wrong in more than one place.

Unit 9: the device calls its output a Speaker, so the control is Speaker
Playback Volume. check_no_speaker_on_headset() rewrites that to Headphone,
but only when the card shortname contains "headset". 1395:0025 has it,
1395:00b0 does not. Same hardware, two names.

Units 10 and 13 both hang off the microphone terminal, so the microphone
gain and the sidetone come out as Mic Capture and Mic Playback, differing
only in the direction word.

Neither name says headset microphone, which is what PipeWire keys its
port paths on.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Q: Why not a usb_audio_names[] entry instead?
A: A product_name holding "Headset" would reach unit 9, through
   check_no_speaker_on_headset(), but not units 10 and 13, and it would
   change the name a desktop shows for the card.
---
 sound/usb/mixer_maps.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 01f97007b7a0b0a1f3673eda847d53de573883ae..67d644e1828b1d6c9f379e042d0d8a214649417f 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -364,10 +364,18 @@ static const struct usbmix_name_map razer_barracuda_x_2_4_map[] = {
  * the top two settings alike. So min_mute marks setting 0, the declared
  * floor sits one map step below setting 1, and a range given as two
  * endpoints claims a step at the top that the device does not make.
+ *
+ * The names are mapped as well: unit 10 and unit 13 both source from the
+ * same microphone terminal, so without a mapped name the microphone gain
+ * and the sidetone differ only in the direction word.
  */
 static const struct usbmix_dB_map pc8_dB = {-3300, 0, true};
 static const struct usbmix_name_map pc8_map[] = {
-	{ 9, NULL, .dB = &pc8_dB },
+	{ 9, "Headphone Playback", .dB = &pc8_dB },
+	/* unit 10 also has an AGC: a row with no .control would name it too */
+	{ 10, "Headset Mic Capture", UAC_FU_MUTE },
+	{ 10, "Headset Mic Capture", UAC_FU_VOLUME },
+	{ 13, "Sidetone Playback" },
 	{ 0 }   /* terminator */
 };
 

-- 
2.47.3

