Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796770213;
	b=YnnE9A8lPdTmJDdDI0YbyZE4WvO84N3MDqTWgTOs6/cykukmHtpXqvUtBIwCssJldtGB
	 aLq9E9dyqLZCWADUgla2YJrPC311ofcW4rA4MalRrvOx79sIdLSvRHd8DCFKRpGWxkhRT
	 rrOXJMf9IZfWbNzarPWg0KD/ay13ucJWMFPEKWNAw1F5VMS1pAbqfnp0mOTPqriyzHXI3
	 m4/L30hmD1nITcEnnO6ZZOmgRLdXMhhdDcvbZALMBmuwJ9MkCTXFkvAZPyQ9czjMjdvBL
	 9A9nNJ9NYvh5+e5X0MELSc385lkvhL8A1CoNaA+nppnAptibZev8O3MIPxUb7bJ+MVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770213;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2LGHRqTMAZtiJ94ZRGK7hgcHEG2oAwZFH5W0K4yno7k=;
	b=pfpm5Ls/FIiTHEJf6/h2LC5la3gZSlSILDqI4o4GykCEWDM5Yrl8OBaPmtj6w6rEayFV
	 Wo0A3PSUSNTUy+4FtcfvMc+sV4jDpld8bCv156fTKq5pqFrmBSlRRXn5tTy0w7nwV12iW
	 p9ejdaXh7KM9PUySevJ+rUULyiZFCc3AclsGrn4EWZpNanyTuLXcUd/oOOMuUDODMb5Lp
	 YRgd1WZIaKaskvMi+OLOMTxtLxgVRqmZk7tiJjGqu9ACRrtOrDLFy7VTDMRSMv13FdSKW
	 YW5jGxTYsD5f5/QYJRpbGqzfGCikinHHvOuei5m9ecJr8dmJtzEYPzu1aphUagIpydA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hdsf/WIm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4B6606A31D;
	Tue,  8 Dec 2026 22:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdsf/WIm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796770213;
	b=jiK1rlEdWV349EjALEtXuixJHLWHEx6m6Zd+msBRaoE6jP9eqF05zmn7SyrONhVax9BH
	 9NClPrWsAsGDg4hl4/lbFaR233FqduPALEzfyZs4cJ+NnE2YLeLsAyFuidLMSZd4rgP9y
	 D00J7Gf6th2fMj7PlwRHDu3GR6voWzcoZVKVXDMkugGijkzDHHBwV6U6oz5KrWjLoT+RO
	 +eFwA7kfDKKSV5D5V5692XYx+M3eUnnQJMnCledzNDpjPJUO7mxVqmVsyhXJW8eoAbHiK
	 kCoAJDcyrIz0g2KTKol5y5hOqL/LgQcoDHkqWdyrh0ozGrCPjHgrPVjgXT7swtjjg/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796770213;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2LGHRqTMAZtiJ94ZRGK7hgcHEG2oAwZFH5W0K4yno7k=;
	b=crIaH36mMPOwUFCim374Aj7nt2zdM44e4Y2PipNggGngqS0bn5+XfvAwWzngHS6EFFKU
	 XMjp6uAHyzZlji/q74utYSMS39X5MTYyNC1M+eDTPM0hpb/StYzl5Wat8oI34hQY9bHAt
	 uLLrz9MjR2RIsOqz4mTZ+ngPikju4hxzFecJjm5a4VUcAn9+NfOsI0xv8EgsP8Zkq9CBz
	 mg+x4kp/6Tdv37zF4Lu0hseH4Y3SkwOYhUnP+lM9wWdW/uTLjafRBpujAbEz1WgTlK+HS
	 Cy6umiwyQA2XMooz7xrx5jHe+SCryXUZsIiSrC6U3xpLpUfzmT50fkXpViI9pl3cj2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3ACE1F0092B;
	Tue,  8 Dec 2026 22:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770213;
	bh=2LGHRqTMAZtiJ94ZRGK7hgcHEG2oAwZFH5W0K4yno7k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hdsf/WIm8nzChFlpuEHCilUkDM/TYFQ0Z1iM9edjLuFZznv/V8YZgq4iUbQdGS8Ud
	 EGPmCDJrngx+xYnQecxAhLkaA1rB6ZHdGYzFpdq9+JuhT4VnKLZSNvCaGJAwpFJPIx
	 KjTdwjT/EC3E6gAE6rzsK6QJG2gsx9IGV/b12Z26V4OYWMz3+e1P7XrSBgR+zxLEtT
	 l+dMfYg8bfkabH/odQVPmPJ3I8NN9MmD8rO5foF6io/pf+qg0vvKDV29n9ZQIro2/0
	 zEaIIFgtTC/AHgCTH2/A4aneC6GmDtZYKYCx23IRnFdA6RlQ13TvC3ZUD8cj7IbJHz
	 R7KiGFz3HBPaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4109A5160C;
	Tue,  8 Dec 2026 22:50:12 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 23:49:53 +0100
Subject: [PATCH v2] ASoC: hdmi-codec: restart a running stream when the
 sink is plugged again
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
Message-Id: <20261208-upstream-hdmi-codec-replug-v2-1-e483dddb7ac7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBREr2K69istSsCV9zAsPuVDa2hL2kIwh
 LtL8QIu38zkZVYWyGsK7HFamadZB+3sDuJ8YlKh7Ql0uzMTmSi4yEqYxhA9oQHVGg3StSTB0zh
 MPVRcYIX8XpSdZLtg9NTp5ZC/6h+HqXmTjMmYFg0GgsajlSpFlpZ4NRgi+dQqHaLzn+PbzJPlr
 xszBw6Yt5XIeUE3yZ+9QT1cpDOs3rbtCw1e+rv0AAAA
X-Change-ID: 20261208-upstream-hdmi-codec-replug-912a9a1568fc
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>, 
 linux-arm-msm@vger.kernel.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796770211; l=7467;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=sacqc/Akx6h5FUJdpzRCfpbooCpGpEP/F1z9hPGJI6c=;
 b=4vTWVUe7zx6aK65no7T2OYvW/c4UEdZW0xYhweavH75ELP7pG357gtMdHSpeqa3VHn6v3N6Xa
 rjECaoa+tDVCaT6E1Tzvq8F6bI0RHAlLfvAXB5r5phk+JQCKhpTwz+F
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

A playback stream can keep running while the sink behind the codec is
gone: the display was disabled and enabled again for a mode change
while a sound server kept the PCM running, or the system suspended in
the middle of playback, so that userspace could not react to the jack
event before the link went down. On Qualcomm SoCs, where the DSP feeds
the DisplayPort controller, such a stream does not recover by itself
once the link is back: the PCM stays in the running state but the
hardware pointer no longer moves, and the player hangs until it closes
and reopens the device.

Remember the open playback substream and report an xrun on it when the
sink comes back after an unplug, so that userspace prepares and starts
it again for the sink that is now there. Repeated plugged notifications
for a sink that stayed connected leave the stream alone. On a DPCM card
the codec sits on a back end, whose substream userspace does not see, so
report the xrun on its front ends. Take the DPCM lock before the codec's
own lock, as the stream close path does, and make hdmi_remove() wait for
a restart in progress so that the card is not freed under it.

Tested on the Xiaomi 13 Ultra (SM8550, DisplayPort over USB-C through
the q6apm DSP) with next-20261207 and out-of-tree board support, with
a tone playing on the monitor through PipeWire: without this change the
stream stays frozen after a 15 s suspend and after a monitor mode
change; with it, playback continues after both.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
Found while fixing DisplayPort audio on an SM8550 phone: a playback
stream that keeps running while the sink is gone (suspend, a sound
server that keeps the PCM running across a mode change) never recovers
on msm DP. Tested on next-20261207, tone on the monitor through
PipeWire:

                              none     v1 alone   v2 + msm DP change
  15 s suspend                frozen   ok         ok
  monitor mode change         frozen   ok         ok
  mode change after suspend   -        -          ok
  mode change, login screen   frozen   -          ok

DPMS off/on on msm DP additionally needs a DP driver change ("drm/msm/dp:
stop audio before the link goes idle"), which is being reworked after
review. The DSP port errors still logged in some of these runs belong
to that change, not to this patch.

The xrun goes to the DPCM front ends; for a codec on a plain link it
goes to the codec's own substream. I could only test the DPCM case.
---
Changes in v2:
- Only restart when the sink comes back after an unplug, so that
  repeated plugged notifications for a connected sink (e.g. connector
  polling) leave a healthy stream alone (Sashiko).
- Make hdmi_remove() wait for a restart in progress, so that the card
  cannot be freed under it (Sashiko).
- Link to v1: https://patch.msgid.link/20261208-upstream-hdmi-codec-replug-v1-1-a3d92316e4c1@gmail.com

To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
---
 sound/soc/codecs/hdmi-codec.c | 62 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..d2a62c14610b 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -12,6 +12,7 @@
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/soc.h>
+#include <sound/soc-dpcm.h>
 #include <sound/tlv.h>
 #include <sound/pcm_drm_eld.h>
 #include <sound/hdmi-codec.h>
@@ -287,6 +288,8 @@ struct hdmi_codec_priv {
 	unsigned int chmap_idx;
 	struct mutex lock;
 	bool busy;
+	struct snd_pcm_substream *playback;
+	struct mutex restart_lock; /* hdmi_remove() vs. a running restart */
 	struct snd_soc_jack *jack;
 	unsigned int jack_status;
 	u8 iec_status[AES_IEC958_STATUS_SIZE];
@@ -492,6 +495,8 @@ static int hdmi_codec_startup(struct snd_pcm_substream *substream,
 	}
 
 	hcp->busy = true;
+	if (tx)
+		hcp->playback = substream;
 
 	return ret;
 }
@@ -511,6 +516,7 @@ static void hdmi_codec_shutdown(struct snd_pcm_substream *substream,
 	hcp->hcd.ops->audio_shutdown(dai->dev->parent, hcp->hcd.data);
 
 	guard(mutex)(&hcp->lock);
+	hcp->playback = NULL;
 	hcp->busy = false;
 }
 
@@ -946,14 +952,52 @@ static int hdmi_dai_remove(struct snd_soc_dai *dai)
 	return 0;
 }
 
-static void hdmi_codec_jack_report(struct hdmi_codec_priv *hcp,
+static bool hdmi_codec_jack_report(struct hdmi_codec_priv *hcp,
 				   unsigned int jack_status)
 {
-	if (jack_status != hcp->jack_status) {
-		if (hcp->jack)
-			snd_soc_jack_report(hcp->jack, jack_status, SND_JACK_AVOUT);
-		hcp->jack_status = jack_status;
+	if (jack_status == hcp->jack_status)
+		return false;
+
+	if (hcp->jack)
+		snd_soc_jack_report(hcp->jack, jack_status, SND_JACK_AVOUT);
+	hcp->jack_status = jack_status;
+
+	return true;
+}
+
+/* restart a stream that kept running while the sink was gone */
+static void hdmi_codec_restart_playback(struct hdmi_codec_priv *hcp)
+{
+	struct snd_soc_pcm_runtime *rtd;
+	struct snd_pcm_substream *fe;
+	struct snd_soc_card *card;
+	struct snd_soc_dpcm *dpcm;
+
+	/* hdmi_remove() waits for this, so the card stays valid */
+	guard(mutex)(&hcp->restart_lock);
+
+	scoped_guard(mutex, &hcp->lock) {
+		if (!hcp->playback)
+			return;
+		card = snd_soc_substream_to_rtd(hcp->playback)->card;
+	}
+
+	/* same lock order as a stream closing: DPCM first, then ours */
+	snd_soc_dpcm_mutex_lock(card);
+	scoped_guard(mutex, &hcp->lock) {
+		if (!hcp->playback)
+			break;
+		rtd = snd_soc_substream_to_rtd(hcp->playback);
+		if (!rtd->dai_link->no_pcm) {
+			snd_pcm_stop_xrun(hcp->playback);
+			break;
+		}
+		for_each_dpcm_fe(rtd, SNDRV_PCM_STREAM_PLAYBACK, dpcm) {
+			fe = snd_soc_dpcm_get_substream(dpcm->fe, SNDRV_PCM_STREAM_PLAYBACK);
+			snd_pcm_stop_xrun(fe);
+		}
 	}
+	snd_soc_dpcm_mutex_unlock(card);
 }
 
 static void plugged_cb(struct device *dev, bool plugged)
@@ -973,7 +1017,8 @@ static void plugged_cb(struct device *dev, bool plugged)
 			else
 				snd_show_eld(dev, &hcp->eld_parsed);
 		}
-		hdmi_codec_jack_report(hcp, SND_JACK_AVOUT);
+		if (hdmi_codec_jack_report(hcp, SND_JACK_AVOUT))
+			hdmi_codec_restart_playback(hcp);
 	} else {
 		scoped_guard(mutex, &hcp->lock) {
 			memset(hcp->eld, 0, sizeof(hcp->eld));
@@ -1119,6 +1164,10 @@ static void hdmi_remove(struct snd_soc_component *component)
 	if (hcp->hcd.ops->hook_plugged_cb)
 		hcp->hcd.ops->hook_plugged_cb(component->dev->parent,
 					      hcp->hcd.data, NULL, NULL);
+
+	/* wait for a restart still using the card */
+	mutex_lock(&hcp->restart_lock);
+	mutex_unlock(&hcp->restart_lock);
 }
 
 static const struct snd_soc_component_driver hdmi_driver = {
@@ -1161,6 +1210,7 @@ static int hdmi_codec_probe(struct platform_device *pdev)
 
 	hcp->hcd = *hcd;
 	mutex_init(&hcp->lock);
+	mutex_init(&hcp->restart_lock);
 
 	ret = snd_pcm_create_iec958_consumer_default(hcp->iec_status,
 						     sizeof(hcp->iec_status));

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-upstream-hdmi-codec-replug-912a9a1568fc

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


