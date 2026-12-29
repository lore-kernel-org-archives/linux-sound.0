Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551767;
	b=YvJQXzzgPKce833SzcxqbSMYd5ed7HRlWpTdwmgLkYlWGyyVIID9e3ToVcR8otuP4n5p
	 e//wsLFwmXtLhAO0I0WeBF/hj9mn3mtKEwK7ICTiFD+552+p+5vTJ/iIcBiRzJc7UpRIW
	 usuIycX49suYryU/cEkfCYc2cIFP4Sjqk5Qix8xDmht6DpxH8AqccQjH2AdA08HAu5bOQ
	 k/3TWj+DXhDxBrIER8XZxtWLQCqd8vEasgNFDosYu6x7PTCir3itpRCmeAP4bbXuQnJmk
	 r3igruVfJEVesEh4hFwYUVjCrb6nlSCfMFH8LYAqcbXy8gc+JVg9XXG3vhD/ID9jUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=NXq2QfUIYptIILDYpfiOocIWs8leAWwagegp3P/FBY4=;
	b=4GpeBbXNZ7m+l/dpq6vroMw9ubzU6m/DHdaTld/l3bBPgf2WMIj093TjCCmF6O5PDHGR
	 YlSn4yL+iLpWQaVB3TnZYxmbZpY592tfe4fePT5/25NcHZNuZRW9W9OqnBxIOO4SIPRKX
	 7AgmyfCzk9NL0WHUDFz5Z2SlMEgRspBEjO/d8KilhRE+Le4OrhYo0n/K61FLqzWoV3SFE
	 wGKa470jNOEuo8iPEIqn3sfRe+wevMUg0xf3hWnXXU5H+QdQvv383cE3bpHfAp+jYuq6T
	 D/NEy5eAHjSKrKziRe7fX6/bMSxOp7Zo9zNEXbMxqBl+7R7/ygAGKFtrC0aL1VKDOzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cinemaone.ch;
	spf=pass smtp.mailfrom=cinemaone.ch;
	dkim=pass header.d=cinemaone.ch header.i=@cinemaone.ch header.a=rsa-sha256 header.s=20250113 header.b=l6m+4LNV;
	arc=none smtp.remote-ip=83.166.143.171
Received: from smtp-8fab.mail.infomaniak.ch (smtp-8fab.mail.infomaniak.ch [83.166.143.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CE4606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 13:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cinemaone.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cinemaone.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cinemaone.ch header.i=@cinemaone.ch header.a=rsa-sha256 header.s=20250113 header.b=l6m+4LNV
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jzDsl5N5DzCR8;
	Tue, 29 Dec 2026 14:42:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cinemaone.ch;
	s=20250113; t=1798551755;
	bh=NXq2QfUIYptIILDYpfiOocIWs8leAWwagegp3P/FBY4=;
	h=From:To:Cc:Subject:Date:From;
	b=l6m+4LNVHVDrws//CayEPspiv8J+oOx+EtbsWARDsGxY4lC0YOi0r6CpZ7nqqVVnn
	 J+Ls2AMxngniag7Iw7GvAkkXs9YD02HHojY9G7bhceWb+GxfjqE5Z4m075BA0gS4JK
	 PGd2xZKbYQGvNoNHaQIfa50QtaunhIe+vq+StuMyb2an3FeSTRhZBwW496l7Acv6m+
	 EQWwcMCfLWfoWXNk/hQQKrdVembmIBRgdvk29wyhEqiSllFny1z40bLkLex1wmcM7u
	 oxBBCBJcUle85X2OqD5dPlVk0sev5LAuSHSpHqg74RtDR8Ja1z8GobqOIl+5dY7cIQ
	 LdO5OxiH7F74g==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jzDsk6QG8zPDK;
	Tue, 29 Dec 2026 14:42:34 +0100 (CET)
From: Adrian Betschart <adrian.betschart@cinemaone.ch>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/hdmi: Allow IEC 61937 carrier rates for E-AC-3, DTS-HD and MLP
Date: Tue, 29 Dec 2026 14:42:13 +0100
Message-ID: <20261229134213.83368-1-adrian.betschart@cinemaone.ch>
X-Mailer: git-send-email 2.98.0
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
    Tested on 7.3.0, where the function is the same. On for-next it is only
    built (W=1, no warnings). DTS-HD has not been tried, for lack of a sink
    that lists it.

 sound/hda/codecs/hdmi/eld.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/sound/hda/codecs/hdmi/eld.c b/sound/hda/codecs/hdmi/eld.c
index fc6fe1b08..0bfa23898 100644
--- a/sound/hda/codecs/hdmi/eld.c
+++ b/sound/hda/codecs/hdmi/eld.c
@@ -187,6 +187,29 @@ void snd_hdmi_write_eld_info(struct hdmi_eld *eld,
 }
 #endif /* CONFIG_SND_PROC_FS */
 
+/*
+ * IEC 61937 carries these formats at 4x the base rate the SAD lists, like
+ * sad_rate_mask() and sad_max_channels() in sound/core/pcm_drm_eld.c.
+ */
+static void eld_add_iec61937_caps(const struct snd_cea_sad *a, u32 *rates,
+				  unsigned int *channels_max)
+{
+	switch (a->format) {
+	case AUDIO_CODING_TYPE_DTS_HD:
+	case AUDIO_CODING_TYPE_MLP:
+		*channels_max = 8;
+		fallthrough;
+	case AUDIO_CODING_TYPE_EAC3:
+		if (a->rates & (SNDRV_PCM_RATE_44100 | SNDRV_PCM_RATE_88200 |
+				SNDRV_PCM_RATE_176400))
+			*rates |= SNDRV_PCM_RATE_176400;
+		if (a->rates & (SNDRV_PCM_RATE_48000 | SNDRV_PCM_RATE_96000 |
+				SNDRV_PCM_RATE_192000))
+			*rates |= SNDRV_PCM_RATE_192000;
+		break;
+	}
+}
+
 /* update PCM info based on ELD */
 void snd_hdmi_eld_update_pcm_info(struct snd_parsed_hdmi_eld *e,
 			      struct hda_pcm_stream *hinfo)
@@ -210,6 +233,7 @@ void snd_hdmi_eld_update_pcm_info(struct snd_parsed_hdmi_eld *e,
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

