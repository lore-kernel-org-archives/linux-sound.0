Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262992;
	b=xj4LcZnduoeqLNmGbu70PmVPDIPhb7syHlR9eZ0V1FGUQPK5tHNfXn5hMcfwCJvJ4pqw
	 +UOynlSdmCPAKF0iFN2tr7/c+Sh8oo21Z+d/gLQayg1E12jAXl15pmZc6tbonnrZOt2Au
	 gnu7nhH4kTwrRs14Pz5HeCS6l3sMiag0L5SjddD5ox3u3GSQcmHjtfnuWA9Dw2E26IL/a
	 ZRTmL3fCysu8MUoDUJ9qgan8vYDH/MhOD2ly5J9PQzeoMiLmWP2FBi58aEgqiAlK0yNkj
	 iqEtKtd/4iR3xJz/tzBEzNvR7fWi9a8KJM0eV1DpxJgPawCTX+0sg406X9EgzAWQjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262992;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=gBT2VyYqoEz0Bp6i5FnP9gQc0oHLjkzXbWsKhnCV/M4=;
	b=pz9CVNgOc520WQoXjyuhqhc4KTnBuYU2ga/I/jFupVtgBhA7Xp67J17wVVMvBcH4oQPH
	 C4zcp8gr9gXfkkaHXDZdlqJ2zLK2hb4z/jXvzn+sulY3zuJy0PWoEgFHe+EQul42SiFsg
	 CeY6GyTC9QY2bkQeO23Y7NagBEhi/LN7BI76FU+K0FnIwqlu2EtwSOCnTgu748TUG4cB7
	 SXoXxYsKFbBhNB7e/kGDR2sC6ATbzgZtcIR6F5qU/BukSae2c2VB7VAWOlUrcFOf3nvGF
	 2D6sc6Rp8cQ8dSVhgscgVy71meYxArxa8GeKYWOKqMC0GbwodTg8cTUODQVL1br6QaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=pDyyppKY;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441AD606A31A;
	Sat, 26 Dec 2026 05:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=pDyyppKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798262989; x=1798522189;
	bh=gBT2VyYqoEz0Bp6i5FnP9gQc0oHLjkzXbWsKhnCV/M4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pDyyppKY5AKaEafd2CvPFXx+Qiq6t8BTzgVFhAaXUOZmMPWPvaKK389HWBYLXhiql
	 VhWEtrAFXne3WpuvWoQiX7RL05LPC0Ba/rSEfix1WmDzF2Gk34BbkcUanjdf+FASTl
	 hqOSy/uWXUCvGgFw+6nILl+SkK2okqbqQlBr8rtTVtVhsX4/5lAkK+X8W4e6HCTIJT
	 Svf02s/QR0J6tO22HSKSl7SyxuriDiOtTGMH3Lhqcpz9a+ncTZ9HtHq8Dcvzstpzo2
	 boydPIuqXTssughodCw86FP3Qybb6h6/ghB2YvB+BmpPO+r+bk+20BS6MkrwR2ToLD
	 JwsjZWEQtk4lA==
Date: Sat, 26 Dec 2026 05:29:45 +0000
To: broonie@kernel.org, lgirdwood@gmail.com
From: jasonfastner@protonmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: dwc-i2s: restore stream config on prepare and trigger resume
Message-ID: <179826298169.7097.14256682018475045622@homeserver>
Feedback-ID: 38137374:user:proton
X-Pm-Message-ID: 28eb85070d25fecfa0d10be5eb057c62d612537c
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------d8255b39ef1ce390a4e1f5d3e6790421ac253658ae4977f695f354035c09a3be"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------d8255b39ef1ce390a4e1f5d3e6790421ac253658ae4977f695f354035c09a3be
Content-Type: multipart/mixed;
 boundary=b600a46ce684b2106de2e0e4d4a998c68987840f96a52bf8ec980d893c64
From: jasonfastner@protonmail.com
To: broonie@kernel.org, lgirdwood@gmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] ASoC: dwc-i2s: restore stream config on prepare and trigger resume
Date: Sat, 26 Dec 2026 06:29:41 +0100
Message-ID: <179826298169.7097.14256682018475045622@homeserver>
MIME-Version: 1.0

--b600a46ce684b2106de2e0e4d4a998c68987840f96a52bf8ec980d893c64
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On platforms such as AMD Stoney Ridge (acp_audio_dma + designware_i2s +
cz-da7219-max98357a), S3 suspend/resume triggers acp_pcm_resume() ->
acp_init(), which soft-resets the ACP block and reverts DesignWare I2S
registers (such as TCR0 from 16-bit WLEN=3D2 back to its 32-bit reset
default WLEN=3D5, and CCR).

In dw_i2s_resume(), dw_i2s_config() is gated on
snd_soc_dai_stream_active(dai, stream). Because snd_soc_suspend() already
issued SNDRV_PCM_TRIGGER_SUSPEND prior to suspending components,
dai->stream[stream].active has been decremented to 0, so dw_i2s_resume()
skips restoring TCR/TFCR/TER and never restores CCR.

When userspace (e.g. PipeWire) recovers an open PCM stream after resume
via SNDRV_PCM_TRIGGER_RESUME or snd_pcm_prepare() without re-invoking
hw_params(), the hardware keeps 32-bit word length on an S16_LE stream
(with BCLK locked to 64 * LRCLK), consuming two 16-bit samples per channel
per frame (2x playback speed / +1 octave pitch and continuous XRUNs).

Measured on a Lenovo 14e Chromebook (Google Liara rev6, AMD Stoney Ridge,
Coreboot UEFI) with an S16_LE/2ch/48000 Hz PipeWire stream held open over
S3: after resume hw_ptr advanced at ~96,077 frames/s with XRUNs every
~21.3 ms, while hw_params still reported 48000 Hz. Restarting PipeWire
(re-running hw_params) restored 48,001.4 frames/s with 0 XRUNs without a
reboot.

Re-apply CCR (when idle) and dw_i2s_config() in both dw_i2s_prepare()
and SNDRV_PCM_TRIGGER_RESUME so the configured stream parameters are
always programmed back into hardware before starting transfers.

Tested on the Lenovo 14e Chromebook above: with this patch, playback
resumes at normal speed after S3 with no XRUNs.

Signed-off-by: Jason-Marshall Fastner <jasonfastner@protonmail.com>
---
 sound/soc/dwc/dwc-i2s.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/sound/soc/dwc/dwc-i2s.c b/sound/soc/dwc/dwc-i2s.c
index 96d9b99..40a433c 100644
--- a/sound/soc/dwc/dwc-i2s.c
+++ b/sound/soc/dwc/dwc-i2s.c
@@ -349,6 +349,10 @@ static int dw_i2s_prepare(struct snd_pcm_substream *su=
bstream,
 {
 	struct dw_i2s_dev *dev =3D snd_soc_dai_get_drvdata(dai);
=20
+	if (!dev->active)
+		i2s_write_reg(dev->i2s_base, CCR, dev->ccr);
+	dw_i2s_config(dev, substream->stream);
+
 	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
 		i2s_write_reg(dev->i2s_base, TXFFR, 1);
 	else
@@ -364,8 +368,12 @@ static int dw_i2s_trigger(struct snd_pcm_substream *su=
bstream,
 	int ret =3D 0;
=20
 	switch (cmd) {
-	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
+		if (!dev->active)
+			i2s_write_reg(dev->i2s_base, CCR, dev->ccr);
+		dw_i2s_config(dev, substream->stream);
+		fallthrough;
+	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
 		dev->active++;
 		i2s_start(dev, substream);

--b600a46ce684b2106de2e0e4d4a998c68987840f96a52bf8ec980d893c64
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
--b600a46ce684b2106de2e0e4d4a998c68987840f96a52bf8ec980d893c64--

--------d8255b39ef1ce390a4e1f5d3e6790421ac253658ae4977f695f354035c09a3be
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmsvUMgJENnrI3INYS9bNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmf5iVoUZVe1KOBOkJrr+NlXFiEEQeaZXiqa51zK
LAs/2esjcg1hL1sAADaHAQCzddo/0wM42T+zuag7d9qiRfuOmBnUhkqRE2s5
2JKmAwEAgxR3N2+jbeAFYynZ51eQ+78jElQszP4cFAlwHlQYAwE=
=sQGk
-----END PGP SIGNATURE-----


--------d8255b39ef1ce390a4e1f5d3e6790421ac253658ae4977f695f354035c09a3be--

