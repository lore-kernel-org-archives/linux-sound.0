Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765252;
	b=Ee3SQ2JJDbwMtfeOoli2+DBBqhaICg+LI0E13HiJuShv7NgYnC3QDMo2EvKjy95aKjZ1
	 KZpXFN5mzwfcV+EfKcNISWW0Gulm2UAi0evIiCFe3Z1Dz5nmNaetzAsPHlrYGislnl3vF
	 blwvkWKv3HLa+yrUHYnLXEDjL+wfLbySKF2cFskIfJwoNB+9kj7cICxRh9SYcW1jnAvv7
	 CJcQdhnJDVUigMz83RQLNfmHKZngiZ4EhjC1PP7Z9sB/8jgOFVNsBNya2WEyM8LJ67k3q
	 XlKyj/FLhNNHRxW7VJdSq20yvn5MKjjEeKKDvhav12jZkfqU7t0wvo1gwi+kVCp4y5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Op5T/ec2Yuc7VZvqyDAzLiHjuN0wNB8zxbzQLs5DKZo=;
	b=wG0dHnbKMfLLCmU3BZmwJdGkmw1tNmGKa30+hQoj20IigVkSdrMQINVXxcu77pMLnu0N
	 jYCB1YXdze+BG1PGREoilWgmZM582pfaapm2JYrpjuTeeeMaDI+BflQC4SXhGaycuYfed
	 hNBzj/0iOob4h9JsufvOEcLJVcQSflse5r+kXF4fjOAuUB+IjjSSklDRnk1Vr8HNW8S1j
	 WrfTc26sp5ZzSdcexGEaQjNqWce1d/6JRzucptQJWmv/tonENN0TsvX6iXU/OlMLOaHbJ
	 8cGYJ/3EIIYJ8GVloNiDSwjWJZVY9U51UlDtJRiBK/Qy0tyGvGF1t2ktc2svtQ0hzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCRX4ybz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E16606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 21:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCRX4ybz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2961F0092B;
	Tue,  8 Dec 2026 21:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765252;
	bh=Op5T/ec2Yuc7VZvqyDAzLiHjuN0wNB8zxbzQLs5DKZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UCRX4ybz06yvUFMSujJT9AjDTRGCaYzNLK+NFEMvoZjRy2ouMjIfpgydKTpa2zzfv
	 yFM4Hp71/6njArYAZfuQagQ5IfdXtItY6FcEMIj2ngWXDWxa8nqO1jfwsS9vm7gc3j
	 SOq1Vii5X0wxTc53LiotSq4VN2DXbX6TuPCGPobCKPxHmhwUSRhN/pf4DAXtw4GRs4
	 2ploay3PHeHpJ8i9OU0flXnPG2LhuiKzQ1uxYU0HQKfGRrJEXbgDGpU8ICgoWZpYwV
	 mT7WewSwRoKqhNlhvA0BXznt6UtUjwK8TIQ178x+82iWKrwbb6ixkeHAf6b/G0f3sR
	 fdjXEeu/n5Ukw==
Message-ID: <sashiko-outbox-257509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: hdmi-codec: restart a running stream when the
 sink is plugged again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhongyuan Zhang" <zhongyuan026@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208-upstream-hdmi-codec-replug-v1-1-a3d92316e4c1@gmail.com>
References: <20261208-upstream-hdmi-codec-replug-v1-1-a3d92316e4c1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:27:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: hdmi-codec: plugged_cb() injects spurious XRUN on
  repeated plug events
- [Medium] ASoC: hdmi-codec: unpinned card UAF in
  hdmi_codec_restart_playback()
--

commit f55a11b0c276056266bb1aff280cb1fb9fdb5944
Author: Zhongyuan Zhang <zhongyuan026@gmail.com>

ASoC: hdmi-codec: restart a running stream when the sink is plugged again

This commit tracks the open playback substream in hdmi-codec and reports
an xrun on it (or its DPCM front ends) when plugged_cb() notifies that the
sink is plugged again.

> diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
> index d3bbca2317296..62938d8899927 100644
> --- a/sound/soc/codecs/hdmi-codec.c
> +++ b/sound/soc/codecs/hdmi-codec.c

[ ... ]

> @@ -956,6 +961,38 @@ static void hdmi_codec_jack_report(struct hdmi_codec=
_priv *hcp,
>  	}
>  }
> =20
> +/* restart a stream that kept running while the sink was gone */
> +static void hdmi_codec_restart_playback(struct hdmi_codec_priv *hcp)
> +{
> +	struct snd_soc_pcm_runtime *rtd;
> +	struct snd_pcm_substream *fe;
> +	struct snd_soc_card *card;
> +	struct snd_soc_dpcm *dpcm;
> +
> +	scoped_guard(mutex, &hcp->lock) {
> +		if (!hcp->playback)
> +			return;
> +		card =3D snd_soc_substream_to_rtd(hcp->playback)->card;
> +	}
> +
> +	/* same lock order as a stream closing: DPCM first, then ours */
> +	snd_soc_dpcm_mutex_lock(card);

[Severity: Medium]
Can snd_soc_dpcm_mutex_lock(card) dereference a freed struct snd_soc_card
here?

hdmi_codec_restart_playback() reads card under hcp->lock and then drops
hcp->lock without holding a reference to card.  Safety therefore relies on
hdmi_remove() draining any in-flight plugged_cb() via hook_plugged_cb().

Not all DRM drivers serialize those two paths.  In
drivers/gpu/drm/bridge/analogix/anx7625.c, anx7625_audio_hook_plugged_cb()
clears ctx->plugged_cb without taking any lock shared with
anx7625_bridge_detect():

CPU0 (bridge detect)               CPU1 (card unbind)
plugged_cb(..., true)
  hdmi_codec_restart_playback()
    lock(&hcp->lock)
    card =3D ...->card
    unlock(&hcp->lock)
                                   snd_soc_unregister_card()
                                     /* PCM closed, hdmi_codec_shutdown() */
                                     hdmi_remove()
                                       anx7625_audio_hook_plugged_cb(...,
                                                                     NULL)
                                   devres frees card
    snd_soc_dpcm_mutex_lock(card)  <-- use-after-free

Unbinding an ASoC machine driver that dynamically allocates card (such as
simple-card or audio-graph-card) while playback is open can then free card
before CPU0 locks card->pcm_mutex.

[ ... ]

> @@ -974,6 +1011,7 @@ static void plugged_cb(struct device *dev, bool plug=
ged)
>  				snd_show_eld(dev, &hcp->eld_parsed);
>  		}
>  		hdmi_codec_jack_report(hcp, SND_JACK_AVOUT);
> +		hdmi_codec_restart_playback(hcp);

[Severity: High]
Does this inject spurious xruns into healthy playback whenever a DRM
driver repeats a plugged notification?

plugged_cb() calls hdmi_codec_restart_playback() on every plugged =3D=3D tr=
ue
callback without checking whether the sink was previously unplugged.
Previously, hdmi_codec_jack_report() deduplicated repeated notifications
against hcp->jack_status, so redundant calls were no-ops.

drm_connector_hdmi_audio_plugged_notify() (called from
drm_atomic_helper_connector_hdmi_update() on every connector detect)
invokes plugged_cb(dev, true) even when the sink was already connected.

On polled connectors such as vc4_hdmi, output_poll_execute() runs
detection every 10 seconds, forcibly aborting active playback with an xrun
and causing periodic dropouts (or stopping applications that do not
recover from xrun).

Should hdmi_codec_restart_playback() only run when the sink transitions
from unplugged to plugged (for example, checking the previous state before
hdmi_codec_jack_report() updates hcp->jack_status)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream-h=
dmi-codec-replug-v1-1-a3d92316e4c1@gmail.com?part=3D1
