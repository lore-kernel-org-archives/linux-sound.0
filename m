Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265495;
	b=cp7Vzfbun4prPcCmrNgnUvkrcN13ODV7kOz29ji3ytbeV3jgtb3j6skcVwU1sr1zbssj
	 H75Hg9H72t7c7myZAEyZZZgdIcOu4VIEogeRYwgh5iZjS0JOFGDhji3pzZG93BdL9bETk
	 0X0TcVaF87vAjQTl0kFuFd8zEgN5Eheby+KaEVPcCkITv+h9S8pJnUMzuLBTmYkzsB7Or
	 nd9AJNOHGHir5Z4UWSjTzRhxfOR5wEnR4NTuiLY6OxmOUn7ajYAeoFlf+WdLX3ZegwOrm
	 uuCum96F2Aw5Q4ar6zQcg4bCF98GnuJverFcF/JYkPnIBFrucK1kkZXXjxjGRI7Crow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265495;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=NQ1R1u/irCrERXk3hQpDrEBFBqkYFI9Tc3+zIeSfLKs=;
	b=nRHokhIcac5WDDRBymQvh7N5a9OuygK95exyZvEPYd8LDXom5L+zj4akd3QMClUhayW/
	 XmcwirxTDyA2vNTdQIsd/PnZM0AGXBxuV/O/e9+MBT+mWxYR7eh810NT9S6A3+PJnTPR/
	 qDnWuNe+1XaG78UoddJ7vVtzmscGXf9IEX11JayVIvZx2h+bFxzDMp0/7jVheeGXmY5s9
	 y1aEEKM6v3WsA7dpDiiNe1pfAXW8AgzcQllVlU6bkraBvwt3/ZlsvwpU7JHZPrdBnG6kP
	 FtIZbGiiRBOFM1wKf8XhdzRKpS0mzEG4ThFyK+kEIegu6oTmrI2LLFKY9vEC7e7m6qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=LejDwQZm;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32EE606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 06:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=LejDwQZm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798265492; x=1798524692;
	bh=NQ1R1u/irCrERXk3hQpDrEBFBqkYFI9Tc3+zIeSfLKs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LejDwQZmwvHvNPCaRsB6S0yIAgHCWShIY41V2KxFZFicVP8Dc2RPe46tKx8NtoAJ2
	 yb0ZODGhjl70tVvagKNkH6Uu0/8x+XnYenCpm6QAiz7K+UgmPCgP6O6QKcZgT7Ya/Z
	 /SFbdguQb5/ImknOartxGZD97FAeHiF/w3mWShtz86nP31yRLCmgK/BwrqUoCz832L
	 aDBc+DvuB6acdV/8kcKXbFBZTZV3VyblH+K8c19nXAJyFUO0E6HVIUS16fNRBJYTlk
	 toyn0vsp9tcET+f6N0BJwaBwctMCCmAzvlnZn8TMhBlleXXcfwVQioixr+jHEgMs78
	 xNQJ/a+BCcYYg==
Date: Sat, 26 Dec 2026 06:11:28 +0000
To: broonie@kernel.org, lgirdwood@gmail.com
From: jasonfastner@protonmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and trigger
Message-ID: <179826548557.7097.987343940024642911@homeserver>
In-Reply-To: <179826298169.7097.14256682018475045622@homeserver>
References: <179826298169.7097.14256682018475045622@homeserver>
Feedback-ID: 38137374:user:proton
X-Pm-Message-ID: ab1aa8248fcc38c90886a926be1f75b8ebb9a5b6
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------3bf13fd6da3623a017d310ecef5cace4d21f0197e6f19fbe43c1036aa9e7a814"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------3bf13fd6da3623a017d310ecef5cace4d21f0197e6f19fbe43c1036aa9e7a814
Content-Type: multipart/mixed;
 boundary=ffe6f79b6200c7392459f6b54bdd522dad2aab91010085119f55d9448a2a
From: jasonfastner@protonmail.com
To: broonie@kernel.org, lgirdwood@gmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and trigger
Date: Sat, 26 Dec 2026 07:11:25 +0100
Message-ID: <179826548557.7097.987343940024642911@homeserver>
In-Reply-To: <179826298169.7097.14256682018475045622@homeserver>
References: <179826298169.7097.14256682018475045622@homeserver>
MIME-Version: 1.0

--ffe6f79b6200c7392459f6b54bdd522dad2aab91010085119f55d9448a2a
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
+ * Re-apply the stream configuration programmed by hw_params().
+ *
+ * Some platforms (e.g. AMD Stoney
 Ridge) soft-reset the I2S block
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
+			i2s_write_reg(dev->i2s_base, TFCR(ch_reg),
+				      dev->fifo_th - 1);
+		} else {
+
			i2s_write_reg(dev->i2s_base, RCR(ch_reg),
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

--ffe6f79b6200c7392459f6b54bdd522dad2aab91010085119f55d9448a2a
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
--ffe6f79b6200c7392459f6b54bdd522dad2aab91010085119f55d9448a2a--

--------3bf13fd6da3623a017d310ecef5cace4d21f0197e6f19fbe43c1036aa9e7a814
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmsvWpAJENnrI3INYS9bNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmcK+KVggwKTuQjPXl/1KNh4FiEEQeaZXiqa51zK
LAs/2esjcg1hL1sAAGj6AP9AT4quv/R/BTICwoD122ZH5+cnfI+QsEsTIkDM
iYqoawD8Cm0pLQCk4J1jxMPJfg4MZAXzJTylCTPxFJxZAGF+kwY=
=QvHM
-----END PGP SIGNATURE-----


--------3bf13fd6da3623a017d310ecef5cace4d21f0197e6f19fbe43c1036aa9e7a814--

