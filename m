Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317555;
	b=iiQZ49Os/JFlYJAAx+5Jx1baaXYEGb1NsuZRTW88EdTQ2FtVjgN5Ka2zaZnj9S8KXA6j
	 iK3DXsEA8MZf3v2vW1uyCVBwN+dUajP/ErgFMc99FiuF+vVUpytPkbQy/xhlsEbSzdXkm
	 U6UgitkMf/l91WGEWdAj8RgRawrYAwVRPODykVn2vlIkySh+gULLq0c7JOx5SbpALr+zC
	 jMsgjUMTnUqvJrxlQiDbTrOi1lNyloDZPfQSUCLhbn/DAPrZQO52XcJI3ULQDpOWjAO5V
	 sEHN4XRRp289gLqVkgTr+u0SE31YZoxd7u6wck/juLoGGXQHixzWKk7tLQ4PZi4l4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317555;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=u0JbvAjhE7G8nWCXfj5X/SDcVEmEdMNtBJ3Dt08vxk0=;
	b=UcZAij5ch6hcb59ZhJKoeq8y8UdYrwO/DIJrN+Sb1/5wiyfe6bzYb6a+dLUK0c5T+WLu
	 ihTE49qmZs+RYGrBOGNNSNxLR0GbFnHq5l78fpM7mrTAnDrl9EbRibVSqFGNdQHR1IoRQ
	 oOGUkX3mzgXD8UGipsZd5CI4YuQ364gll3gXZv3RpO32aTEiqtxa7Q12ZXzx6BMbmTw47
	 Uhp8mh4O6yn3RceNb1tnlf/3L+IJsQ/XEEZf/zUuqKCK3v5CrPjpZISGTGLzVg6xJTrkI
	 rDfwQiaTnNwFMRC8NbDYA7dKkl2QtI/bm/UfFk629/QE91iq42v9RTVjpmH/JhBjwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=wgtttw8r;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D083606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D083606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=wgtttw8r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798317552; x=1798576752;
	bh=u0JbvAjhE7G8nWCXfj5X/SDcVEmEdMNtBJ3Dt08vxk0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=wgtttw8r3XJMZUKY2QvmBpczNpNIP6RkNylYgFwRPOEWHf2ujQ25gN99BDYK+D013
	 GcZpBQoc/JB9mUiaU4LHmWcaqhxDhl6DQ99ehvWJnh9oYcREoA2ZU4K7ND1rLeeNZi
	 YLTy/65o0dXf+h/dwr7Wjq21FnjUpn4F79sKYCG24mIxXqvbn3Jgoo9vv1zWFH1ps/
	 i4wUei7aCccB8AD/xS3bbSkUk3Q9JZeDTIJLN+m65HOhJoketdhKDz/5AT+lRcG0QB
	 Q1lQxdMEAMXdFb6lqoe5vqtDNXtaHIbuTo8NX4PV74fd95pSUzAvKrzAGh+AR8cXBV
	 zkgOO+vZmeNmA==
Date: Sat, 26 Dec 2026 20:39:07 +0000
To: broonie@kernel.org, lgirdwood@gmail.com
From: jasonfastner@protonmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and trigger
Message-ID: <179831754431.7097.2036083530882618694@homeserver>
Feedback-ID: 38137374:user:proton
X-Pm-Message-ID: 82a29c012de8b2b1361adcf89d9e37fd701a3fae
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------dd92ba1f6e130a259a215b1fad9337af53a0902e22df8d9557d433336d8d5cea"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------dd92ba1f6e130a259a215b1fad9337af53a0902e22df8d9557d433336d8d5cea
Content-Type: multipart/mixed;
 boundary=fcf169115821b59c224a45feabd4089109fe72fd332824869d531cfb60b2
From: jasonfastner@protonmail.com
To: broonie@kernel.org, lgirdwood@gmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and trigger
Date: Sat, 26 Dec 2026 21:39:04 +0100
Message-ID: <179831754431.7097.2036083530882618694@homeserver>
MIME-Version: 1.0

--fcf169115821b59c224a45feabd4089109fe72fd332824869d531cfb60b2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On platforms such as AMD Stoney Ridge (acp_audio_dma + designware_i2s +
cz-da7219-max98357a), S3 suspend/resume triggers acp_pcm_resume() ->
acp_init(), which soft-resets the ACP block and reverts DesignWare I2S
registers (such as TCR0 from 16-bit WLEN=2 back to its 32-bit reset
default WLEN=5, and CCR) to their reset defaults.

dw_i2s_resume() does not reliably restore this state: it never writes
CCR, and as a deferred resume work item it is not ordered against
acp_pcm_resume(), so the ACP soft reset can wipe the registers again
after dw_i2s_config() has run.

When userspace (e.g. PipeWire) then recovers an open PCM stream via
snd_pcm_prepare() or a trigger (START/RESUME/PAUSE_RELEASE) without
re-invoking hw_params(), the hardware keeps 32-bit word length on an
S16_LE stream (with BCLK locked to 64 * LRCLK), consuming two 16-bit
samples per channel per frame (2x playback speed / +1 octave pitch and
continuous XRUNs).

Measured on a Lenovo 14e Chromebook (Google Liara
 rev6, AMD Stoney Ridge,
Coreboot UEFI) with an S16_LE/2ch/48000 Hz PipeWire stream held open over
S3: after resume hw_ptr advanced at ~96,077 frames/s with XRUNs every
~21.3 ms, while hw_params still reported 48000 Hz. Restarting PipeWire
(re-running hw_params) restored 48,001.4 frames/s with 0 XRUNs without a
reboot.

Add dw_i2s_restore_config(), which re-applies CCR (when no stream is
active) and the channel configuration registers (TCR/TFCR or RCR/RFCR)
programmed by hw_params(), and call it from dw_i2s_prepare() and from
the START/RESUME/PAUSE_RELEASE trigger paths.  Covering START and
PAUSE_RELEASE also handles streams suspended in PREPARED or PAUSED
state, which never receive TRIGGER_RESUME.

The channel enable registers (TER/RER) are deliberately left alone so
that platform code which selected a specific channel, such as AMD ACP
CAP_CHANNEL1 using RER1 for headset capture, is not clobbered.

Tested on the Lenovo 14e Chromebook above: playback resumes at normal

speed after S3 with no XRUNs.

Fixes: 0032e9dbc5d8 ("ASoC: dwc: reconfigure dwc in 'resume' from 'suspend'")
Signed-off-by: Jason-Marshall Fastner <jasonfastner@protonmail.com>
---
Changes in v2:
- Resending as a new thread instead of a reply to v1.
- Restore only CCR and the channel configuration registers instead of
  calling dw_i2s_config(), so TER/RER channel selection (e.g. AMD ACP
  CAP_CHANNEL1/RER1 headset capture) is preserved.
- Also restore on TRIGGER_START and TRIGGER_PAUSE_RELEASE to cover
  streams suspended in PREPARED/PAUSED state.
- Correct the commit message explanation of the resume ordering and
  add the Fixes: trailer.

 sound/soc/dwc/dwc-i2s.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/sound/soc/dwc/dwc-i2s.c b/sound/soc/dwc/dwc-i2s.c
--- a/sound/soc/dwc/dwc-i2s.c
+++ b/sound/soc/dwc/dwc-i2s.c
@@ -344,10 +344,48 @@
 	return 0;
 }
 
+/*
+ * Re-apply the stream configuration programmed by
 hw_params().
+ *
+ * Some platforms (e.g. AMD Stoney Ridge) soft-reset the I2S block
+ * during S3 resume, reverting CCR and the channel configuration
+ * registers to their reset defaults.  Userspace may then recover an
+ * open stream via prepare/trigger without re-invoking hw_params().
+ *
+ * Only the configuration registers are restored here.  The channel
+ * enable registers (TER/RER) are left alone so that platform code
+ * which selected a specific channel (e.g. AMD ACP CAP_CHANNEL1
+ * using RER1) is not clobbered.
+ */
+static void dw_i2s_restore_config(struct dw_i2s_dev *dev, int stream)
+{
+	struct i2s_clk_config_data *config = &dev->config;
+	u32 ch_reg;
+
+	if (!dev->active)
+		i2s_write_reg(dev->i2s_base, CCR, dev->ccr);
+
+	for (ch_reg = 0; ch_reg < (config->chan_nr / 2); ch_reg++) {
+		if (stream == SNDRV_PCM_STREAM_PLAYBACK) {
+			i2s_write_reg(dev->i2s_base, TCR(ch_reg),
+				      dev->xfer_resolution);
+			i2s_write_reg(dev->i2s_base, TFCR(
ch_reg),
+				      dev->fifo_th - 1);
+		} else {
+			i2s_write_reg(dev->i2s_base, RCR(ch_reg),
+				      dev->xfer_resolution);
+			i2s_write_reg(dev->i2s_base, RFCR(ch_reg),
+				      dev->fifo_th - 1);
+		}
+	}
+}
+
 static int dw_i2s_prepare(struct snd_pcm_substream *substream,
 			  struct snd_soc_dai *dai)
 {
 	struct dw_i2s_dev *dev = snd_soc_dai_get_drvdata(dai);
 
+	dw_i2s_restore_config(dev, substream->stream);
+
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 		i2s_write_reg(dev->i2s_base, TXFFR, 1);
@@ -367,6 +405,7 @@
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
+		dw_i2s_restore_config(dev, substream->stream);
 		dev->active++;
 		i2s_start(dev, substream);
 		break;

--fcf169115821b59c224a45feabd4089109fe72fd332824869d531cfb60b2
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"; name="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"
Content-Type: application/pgp-keys; filename="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"; name="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCkNvbW1lbnQ6IGh0dHBzOi8vZ29w
ZW5wZ3Aub3JnClZlcnNpb246IEdvcGVuUEdQIDIuMTAuMAoKeGpNRVl3b2JpUllKS3dZQkJBSGFS
dzhCQVFkQXk3OW1FdmtUQUtnYTFYMDc5aXRqVis1M0FTSGF6dElmYlZnVApLcE91bExYTk9XcGhj
Mjl1Wm1GemRHNWxja0J3Y205MGIyNXRZV2xzTG1OdmJTQThhbUZ6YjI1bVlYTjBibVZ5ClFIQnli
M1J2Ym0xaGFXd3VZMjl0UHNLUEJCQVdDZ0FnQlFKakNodUpCZ3NKQndnREFnUVZDQW9DQkJZQ0FR
QUMKR1FFQ0d3TUNIZ0VBSVFrUTJlc2pjZzFoTDFzV0lRUkI1cGxlS3ByblhNb3NDei9aNnlOeURX
RXZXOVpUQVFEMwpjdW5MYmRtalZFV0d3VS9CZVhFL1JRYkZ2Y0ZqcUR4aTFHRUpmYkJvUXdEK09N
dW1lT1Vmc3JJSGNDM0dmclIrCmROSGJobTFLQUpEaFNKSXFxdllMSVFUT09BUmpDaHVKRWdvckJn
RUVBWmRWQVFVQkFRZEFJeEFkMFVSMzRzbFcKdWpxNzIvSFlVcTdrWWNWSzVsWFltaVhvUEtuTkFU
VURBUWdId25nRUdCWUlBQWtGQW1NS0c0a0NHd3dBSVFrUQoyZXNqY2cxaEwxc1dJUVJCNXBsZUtw
cm5YTW9zQ3ovWjZ5TnlEV0V2VzQ3SEFQMGZWNnVCQU0xWU4rNkYvM1BlCjlDallBcVBCUlp0M1V0
MDlJelp6TmxDZDhnRC9ZSmVLcEQrRDJkdzFqL3d1UXdIaWpjbSt4Nk51Mm1JR3pYNjIKcG9kUjRB
ST0KPXJTY0oKLS0tLS1FTkQgUEdQIFBVQkxJQyBLRVkgQkxPQ0stLS0tLQ==
--fcf169115821b59c224a45feabd4089109fe72fd332824869d531cfb60b2--

--------dd92ba1f6e130a259a215b1fad9337af53a0902e22df8d9557d433336d8d5cea
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmswJesJENnrI3INYS9bNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmenB/UPoYfCtnxdV+aiGZenFiEEQeaZXiqa51zK
LAs/2esjcg1hL1sAAHvjAQDFNTVOOTwhy+jV8EF+Fc0FaUL3U8L978LE4BU0
mpxiPwD+K3y0zW6x5aeL5RVfTyJoW9iqNA6eqhNZIZ8CY5GHjgw=
=r4CT
-----END PGP SIGNATURE-----


--------dd92ba1f6e130a259a215b1fad9337af53a0902e22df8d9557d433336d8d5cea--

