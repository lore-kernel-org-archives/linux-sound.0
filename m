Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623354;
	b=0JGgVtCHjdKJyeAMOwUNhhHlqykKQSOxuaWlnC7I1HXGt0c8NIcBgQjLhnlJrTd6EJOx
	 L2iNBRkYwknTdI147+XlL1pW1FYcJEJSaPFy1+X8dsqqgtAzifxx5K3Bj8sVd1DjGhNyP
	 8Al/4cOgfNSJFyWObf5XVF95UneIltwCMU4IyIaRND5h9Pe0VmGW6gxTuQenEKhIWfjTs
	 JG0LdB1TEjkEXozCjVx5KZXN++LxraKVtUxuRaB/shezC65wzU7boeJPqcEe12aScKbGZ
	 3C08ZtRdR15QbxIbRcPr9LaDBYMxjvAQg9pdsxU9jozSJN4PjOEV3GR3nnqakf22COw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=DgLhdBxr4yKn7XBXyBdxdtTuVGByxMgiD/5NeNPBggE=;
	b=ovPo+i10GbSkQ2OImdjpBnxNdk7mHYMjJIgkkHaA/lkWX89Fpe+MU1BAJZUawJviCJMc
	 dxDOrjB9undO+OEnVjS/8PBCbAkohZmdMvaf2dhZO/HtdeQQk9vgsu0e7tav8ADmcyURk
	 xA0It1Io74lOLELlhBKbHnvJ/ykU0TIEG1F1eE1WD+bQG2KIwO7V3OTVL0sLod8DuwkqI
	 qhQk7elszt+T8T9g6PqhxZK+m5a4wsBB2dJG/gm8MNJbpax9IQWpx0gSlnoLApgG9vQzf
	 A/4WbL1zhg2uQOn+wiKJ39X+UCW8G+wsrL4lV0kfYD1oyL0Dp9n6cOzwVnG1cWomvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cinemaone.ch;
	spf=pass smtp.mailfrom=cinemaone.ch;
	dkim=pass header.d=cinemaone.ch header.i=@cinemaone.ch header.a=rsa-sha256 header.s=20250113 header.b=DMTzgWMW;
	arc=none smtp.remote-ip=185.125.25.8
Received: from smtp-1908.mail.infomaniak.ch (smtp-1908.mail.infomaniak.ch [185.125.25.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55F4606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cinemaone.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cinemaone.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cinemaone.ch header.i=@cinemaone.ch header.a=rsa-sha256 header.s=20250113 header.b=DMTzgWMW
Received: from smtp-3-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jzlLS61lpzpGJ
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 10:35:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cinemaone.ch;
	s=20250113; t=1798623344;
	bh=DgLhdBxr4yKn7XBXyBdxdtTuVGByxMgiD/5NeNPBggE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DMTzgWMW4H1Qee0NpSIjjbvtTFNfjeBBLlFVfB5+Khi38GUWg68s4gZRk81tEfFij
	 RtAy1JGEzu+aRbqKo7y1LTWSPamq7RyTqgM6RXAaaJh8jwxobj+3IU1i7Sld75JKUY
	 fGsu8HNNahSHkT7ChZvntL/CP5gVT27kPJMKgQb/rta9Z1KvUBigNVg1g4xOZhSLYH
	 rTGvTJsxW7cGVDpqLNwaNmZLNI/xUPskrOUSOPcU1Ka2+LpqKrUxPtjtesjjHP0KpS
	 m2p9o6xYzqSXmJUDx7rBOGQ/KU4g5k5gOcAj7B+pwnRkPFTqs+MBbPIHh/PNWxBAFY
	 D6aDx7I4n1qVQ==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jzlLS0bhMzQ5Y;
	Wed, 30 Dec 2026 10:35:44 +0100 (CET)
From: Adrian Betschart <adrian.betschart@cinemaone.ch>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/hdmi: Allow IEC 61937 carrier rates for E-AC-3, DTS-HD and MLP
Date: Wed, 30 Dec 2026 10:35:31 +0100
Message-ID: <20261230093531.35910-1-adrian.betschart@cinemaone.ch>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229134213.83368-1-adrian.betschart@cinemaone.ch>
References: <20261229134213.83368-1-adrian.betschart@cinemaone.ch>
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
X-Infomaniak-Routing: alpha

The SADs of compressed formats describe the audio inside the stream, not
the PCM stream that carries it. E-AC-3, DTS-HD and MLP (TrueHD) at 48 kHz
are carried at 192 kHz, DTS-HD and MLP on 8 channels.
snd_hdmi_eld_update_pcm_info() limits the PCM device to the rates in the
SADs, so on a sink that lists only 32, 44.1 and 48 kHz the device refuses
the carrier, and formats the sink advertises can't be passed through
unless static_hdmi_pcm=1 is set.

Commit 04b49b90caee ("ALSA: pcm: fix ELD constraints for (E)AC3, DTS(-HD)
and MLP formats") fixed the same problem in pcm_drm_eld.c. Use the
mapping of its sad_rate_mask() and sad_max_channels() for these three
formats here, too, in addition to what the SADs list, so that nothing
that opens today is refused.

At open the driver can't tell PCM from a compressed stream, so on such a
sink the device now also accepts PCM at 176.4 or 192 kHz, which the sink
doesn't list for LPCM. An application that had to convert such PCM so far
may now send it unconverted. The rules in pcm_drm_eld.c allow the same.
Sinks without these formats are not affected.

Tested on a Radeon 780M with a Panasonic TV whose SADs list 32, 44.1 and
48 kHz for LPCM and E-AC-3 and 48 kHz for MLP. Before, the device offers
32 to 48 kHz and both TrueHD and E-AC-3 are refused. After, it also
offers 176.4 and 192 kHz, TrueHD opens with 8 channels and E-AC-3 with 2
channels, both at 192 kHz, and AC-3 still opens at 48 kHz. The TV plays
2-channel 16-bit PCM at 176.4 and 192 kHz correctly, too.

Claude Code (Claude Opus 5.6) traced the cause and wrote the code and this
description, starting from the report of refused passthrough.

Fixes: bbbe33900d1f ("ALSA: hda - Restrict PCM parameters per ELD information over HDMI")
Signed-off-by: Adrian Betschart <adrian.betschart@cinemaone.ch>
---

Notes:
    Changes in v2, both from the Sashiko review:
    - Don't lower channels_max if an earlier SAD lists more than 8 channels
    - Raise channels_max only if the SAD gets a carrier rate
    v1: https://lore.kernel.org/linux-sound/20261229134213.83368-1-adrian.betschart@cinemaone.ch/
    
    Tested on 7.3.0, where the function is the same. On for-next it is only
    built (W=1, no warnings). DTS-HD has not been tried, for lack of a sink
    that lists it.

 sound/hda/codecs/hdmi/eld.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/sound/hda/codecs/hdmi/eld.c b/sound/hda/codecs/hdmi/eld.c
index fc6fe1b08..06fbca90d 100644
--- a/sound/hda/codecs/hdmi/eld.c
+++ b/sound/hda/codecs/hdmi/eld.c
@@ -187,6 +187,32 @@ void snd_hdmi_write_eld_info(struct hdmi_eld *eld,
 }
 #endif /* CONFIG_SND_PROC_FS */
 
+/*
+ * IEC 61937 carries these formats at 4x the base rate the SAD lists, like
+ * sad_rate_mask() and sad_max_channels() in sound/core/pcm_drm_eld.c.
+ */
+static void eld_add_iec61937_caps(const struct snd_cea_sad *a, u32 *rates,
+				  unsigned int *channels_max)
+{
+	u32 carrier = 0;
+
+	if (a->format != AUDIO_CODING_TYPE_EAC3 &&
+	    a->format != AUDIO_CODING_TYPE_DTS_HD &&
+	    a->format != AUDIO_CODING_TYPE_MLP)
+		return;
+
+	if (a->rates & (SNDRV_PCM_RATE_44100 | SNDRV_PCM_RATE_88200 |
+			SNDRV_PCM_RATE_176400))
+		carrier |= SNDRV_PCM_RATE_176400;
+	if (a->rates & (SNDRV_PCM_RATE_48000 | SNDRV_PCM_RATE_96000 |
+			SNDRV_PCM_RATE_192000))
+		carrier |= SNDRV_PCM_RATE_192000;
+
+	*rates |= carrier;
+	if (carrier && a->format != AUDIO_CODING_TYPE_EAC3)
+		*channels_max = max(*channels_max, 8U);
+}
+
 /* update PCM info based on ELD */
 void snd_hdmi_eld_update_pcm_info(struct snd_parsed_hdmi_eld *e,
 			      struct hda_pcm_stream *hinfo)
@@ -210,6 +236,7 @@ void snd_hdmi_eld_update_pcm_info(struct snd_parsed_hdmi_eld *e,
 		rates |= a->rates;
 		if (a->channels > channels_max)
 			channels_max = a->channels;
+		eld_add_iec61937_caps(a, &rates, &channels_max);
 		if (a->format == AUDIO_CODING_TYPE_LPCM) {
 			if (a->sample_bits & ELD_PCM_BITS_20) {
 				formats |= SNDRV_PCM_FMTBIT_S32_LE;

base-commit: e98de5351ed1f153c653cd434b09554201607764
-- 
2.56.1

