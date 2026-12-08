Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763780;
	b=ce2ua2Nvxyh1ITTNul/r6oQsLG+iBWGK46yS/mRsD7TwdJDsXyP64BjD0m5kb2D3KGM8
	 GDh8aXnlqD49bOv1cCppfUc1C91BeIwwvyFtVHiR+u3R721g3Z4jM43aOTyOtfVR75nj0
	 IBlBhanjU8ZvrKzs+7QP/LQ1JshpDtFJHDJx6FHUuef/B01T2sbquppRTCSzkptkykrmN
	 slI6YdkYCgNIFXfi/F/yVT65KU1J/F+NRVT3ESpHTPiIOYP+a780WZgrxPAdsZCXoNt+U
	 u05qqkNVC+Mruwe4zfygrg0995gVnmLhs6F5x/3QIQrLfiTTp4wiIkBDWma8DXQk2Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mgg1WXaBnPYAsDTGxLWRrSlhQKbHYMXqGeNSEfL1z8Y=;
	b=lTPQFcXLLLKwFX7WpxUCsA+U4OYhyrUD+9eMx2lkr4Y1EFN+jRJJdzACJXd54mox9Mct
	 pI0JMoEl7kSgdBsPC6PPGBLMGc+evCDwPegjRUZx+J/oJkh9UmcNg0NzSaXIXP4vI8VE9
	 Qg/K/PxNsWlacC5JjN+mliHeJqMG+Oxg2JJROYGQeQZo1wKgR/eOPh0nV0lziWwKP3UtA
	 cOLW0BiP0EycjQNB990doslt+aKWz25IAQu4V+D7EOyOWix8j+AlHWcRo/zJhWncZTCkN
	 H8dW5SR60NIBGfN8P+rEH/Yc3dtjcLvB0c93C9nIdUGAEILgD6qpvTDTAjfHsCdFgLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWD8GIHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22028606A32D;
	Tue,  8 Dec 2026 21:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWD8GIHw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796763779;
	b=qSjc7r74oRyzHWAqxjgTfuZBZv+O69E2yd7xVMUGOq13fESlwd6wiln/03jFPNZILrPl
	 kW8knzwtDHIYMMIoJkyiQr/kc6NNFEiRzXpNQTiasXErhxgfmB8pTldb5Jt9JWwquQ8Np
	 /M7qrCkIs1GI0xq/HXfjWOENDsSJ8ZZ30YbVTEJkMMJeFlymc43TBPPfhRATwIyBU+m9M
	 K++lz75wrgvg+SAQ+eTQu+m7x1zVUEf0+e0rkY6i2GaVg78OiGDCUWAVq5yFrz24WQrB+
	 +QWxpP9y+A28+TzFPeyWvyFTJvwWSDcVDVqheiwN+DjxDLWT50aRBNfMMejMAougzNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796763779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mgg1WXaBnPYAsDTGxLWRrSlhQKbHYMXqGeNSEfL1z8Y=;
	b=ekcTzF+ssbN6MhJW0SOt/sLHsrkDr7IuGeVbecBEjsQHFLdWpuJUzuN1Du5IvF77cYDG
	 mEayacDI6g6KvWhgVg3kkSakMI2cC2SZpDf/BN4RHz+QDQ3yB9VuB9T6xqMi5jPw+zyd+
	 bsr5vrKblBfoxpiu20LzCy3TqxS1Br+zMo6VRiYxswGaJ2w+g8xbrO0aFsalbJGVbmdDK
	 hYozizcK6CRCHDRqxFgKA57HmGJeUPfVGNhxNdMkrbfkZ39lw3H6gpAfH8kioDeO+vgv2
	 308Dg8iYYnBo5krsoNEmje1TOmaSESLI9ijoYOVF8zPrrQXB6HaVwN/QYIon/BDBZGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1187A1F0092B;
	Tue,  8 Dec 2026 21:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763779;
	bh=Mgg1WXaBnPYAsDTGxLWRrSlhQKbHYMXqGeNSEfL1z8Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZWD8GIHwDwDY+/64nggzW+GLeYTIeK/DeOaYw54XEvBvFw3wo9ohVvjAoMyhDxlsn
	 am1bsbBEWuOfzkFAR3PUbPBqNqprICzpk6+hwCPRiuMvZ0ilu/8k0K7gkz0jhSid5G
	 ZLWeC9kL5IGosCD55S+YaXzX7T8VI9kz/Nuch12BFLOgIm4QS+2+PwHDQnkhAnIgvq
	 ZgbtPWQ7rmYtjMGdbqhtP2/4ep/FFvMIqa/mwsM984mAhUgREdoOidpjpDYgO0Igjo
	 SRn/TNtjU6WIsVuttyxzmfJD5BmbBY83Q0Wfx8FDeNWByt7TjJEmeQRXfPKbIB4G34
	 UqqlNb3NKvF/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80386515B0;
	Tue,  8 Dec 2026 21:02:58 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 22:02:39 +0100
Subject: [PATCH] ASoC: hdmi-codec: restart a running stream when the sink
 is plugged again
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
Message-Id: <20261208-upstream-hdmi-codec-replug-v1-1-a3d92316e4c1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDvUBCraq5QuJnHUlBplJhZBv
 HuTdvk/Ht8ByhJY4V4dIPwJGpaYw1wq8BPFkTH0ucHWtjG2bnFbNQnTjFM/B/RLzx6F1/c2Ymc
 sdWRuTTt4yMAqPIT9hz+e/9bNvdinIpaHI2V0QtFPZYq8p+tMmljgPL81mZOJnAAAAA==
X-Change-ID: 20261208-upstream-hdmi-codec-replug-912a9a1568fc
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>, 
 linux-arm-msm@vger.kernel.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796763778; l=5224;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=LH74HCA5wN0TWMV2QawhdFe+OBt1M6J7/ezt5TW/Beg=;
 b=jIW4baeUhmavTwuQ34s44851sZBX+kKOl4Q0oTXhNj/eHE5ndiYhx+xYOtBHxQY3J1uukXTLe
 zwQHOAux3cDA5WmLSI9jduedoaYXGiCVI25B0gc+3GATi2WyU0voCMA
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
sink is plugged again, so that userspace prepares and starts it again
for the sink that is now there. On a DPCM card the codec sits on a back
end, whose substream userspace does not see, so report the xrun on its
front ends. Take the DPCM lock before the codec's own lock, as the
stream close path does.

Tested on the Xiaomi 13 Ultra (SM8550, DisplayPort over USB-C through
the q6apm DSP) with next-20261207 and out-of-tree board support, with
a tone playing on the monitor through PipeWire: without this change the
stream stays frozen after a 15 s suspend and after a monitor mode
change; with it, playback continues after both.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
Found while fixing DisplayPort audio on an SM8550 phone. This patch
covers streams that keep running while the sink is gone (suspend, a
sound server that keeps the PCM running across a mode change). On msm
DP, DPMS off/on additionally needs a DP driver change, sent separately
to the msm list as "drm/msm/dp: stop audio before the link goes idle".
Test matrix on next-20261207, tone on the monitor through
PipeWire, without / with this patch (and with the msm DP change as well):

                            none      this     +msm DP
  15 s suspend              frozen    ok       ok
  monitor mode change       frozen    ok       ok
  DPMS off/on               -         fails    ok
  mode change, login screen frozen    -        ok

(the DPMS case without any change was not measured on its own)

The xrun goes to the DPCM front ends; for a codec on a plain link it
goes to the codec's own substream. I could only test the DPCM case.
---
 sound/soc/codecs/hdmi-codec.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..62938d889992 100644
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
@@ -287,6 +288,7 @@ struct hdmi_codec_priv {
 	unsigned int chmap_idx;
 	struct mutex lock;
 	bool busy;
+	struct snd_pcm_substream *playback;
 	struct snd_soc_jack *jack;
 	unsigned int jack_status;
 	u8 iec_status[AES_IEC958_STATUS_SIZE];
@@ -492,6 +494,8 @@ static int hdmi_codec_startup(struct snd_pcm_substream *substream,
 	}
 
 	hcp->busy = true;
+	if (tx)
+		hcp->playback = substream;
 
 	return ret;
 }
@@ -511,6 +515,7 @@ static void hdmi_codec_shutdown(struct snd_pcm_substream *substream,
 	hcp->hcd.ops->audio_shutdown(dai->dev->parent, hcp->hcd.data);
 
 	guard(mutex)(&hcp->lock);
+	hcp->playback = NULL;
 	hcp->busy = false;
 }
 
@@ -956,6 +961,38 @@ static void hdmi_codec_jack_report(struct hdmi_codec_priv *hcp,
 	}
 }
 
+/* restart a stream that kept running while the sink was gone */
+static void hdmi_codec_restart_playback(struct hdmi_codec_priv *hcp)
+{
+	struct snd_soc_pcm_runtime *rtd;
+	struct snd_pcm_substream *fe;
+	struct snd_soc_card *card;
+	struct snd_soc_dpcm *dpcm;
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
+	}
+	snd_soc_dpcm_mutex_unlock(card);
+}
+
 static void plugged_cb(struct device *dev, bool plugged)
 {
 	struct hdmi_codec_priv *hcp = dev_get_drvdata(dev);
@@ -974,6 +1011,7 @@ static void plugged_cb(struct device *dev, bool plugged)
 				snd_show_eld(dev, &hcp->eld_parsed);
 		}
 		hdmi_codec_jack_report(hcp, SND_JACK_AVOUT);
+		hdmi_codec_restart_playback(hcp);
 	} else {
 		scoped_guard(mutex, &hcp->lock) {
 			memset(hcp->eld, 0, sizeof(hcp->eld));

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-upstream-hdmi-codec-replug-912a9a1568fc

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


