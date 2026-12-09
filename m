Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820668;
	b=VH1fnKSOjKznzvXezJLt+iKxVx3Z4KvK0ZPhQ1ld5x6reZNSnqor3WiquURLftQUlH4d
	 8E07UZkF3jgGtOK4WG6vAEYxj9I/Zb5NsRrl3nTGjNiGv7zO588xNmNJwKeXPjmaBav5V
	 W8aexOMA8RB0sShnF5KVw9L2UuMLobPf5+txioKeLn1ynqcoz/U51Q0A20KB/8YvYAfT1
	 SA8dnFHJFqyVTDbR4YKaXRmPszXlCE5OSUZzih/I2lcfRXAFs2NJ7cH1K1tRtJz1DCvr4
	 kyefA4NZXWBoEgql+6yniQ64EhUfaqE5GHWwmxPOTNjSqAx420mWeR4VjxJAn3SGV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820668;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KWSFXZbP0fzIqFmH73Q9jW04A5zYGqgJAcPgJEjsxM8=;
	b=DTtLHP8/CZi+P0haUuJQyF9IPERXzKLdGjOV3UVUPOe70f8X2JJoBMTcKlos9crMmuR2
	 m3n+VPUaKFv+kSEiZPSSJL8JGrzFiUJ1LdhMQ/BSbxdKtGAUR2N9W14V+Sosx4SHLyMTK
	 ZypYYtKsHkQqtVaXRL8VaFd9mLA2ABS2dFFgcmJ0/cKknHZMMMroKUJfBhl3HLo+1QaPs
	 gCc2EcCZsEJtoAmotrzc52+9uL0nfjKgIjkbMzocexgTL7m6m48dRlLawhRQTVAI+fjCq
	 Rin5KTwX3++HvKRO9pjEUlYSDYZANgDQNZVW5vLQwSq6cQH5JRiGpZ89y2XY3XD4T7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaBMIXdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F98606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaBMIXdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11711F0092B;
	Wed,  9 Dec 2026 12:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820668;
	bh=KWSFXZbP0fzIqFmH73Q9jW04A5zYGqgJAcPgJEjsxM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CaBMIXdBwsqreNifEhTzqCdqEKZST2yXMxMc2ZP51hO4fjSfdNWLnLhEC0ytWt4Dq
	 HqCb7eD28zuVbRJb/arMqPqC26zF8R/HhYuwCAr4dcyMXDO+d+i/yH8Y96pasuvXrF
	 MFegzp3JrLx2AaXCojUA/WndqR37Ti1nw5EpGyig270y5uPdSXTIkRZFvqgdy1CoKV
	 7xgWTd96ThR68G1mQeabBHkaLFlKXYEynxEUKsffaiGsmiQqqREgkeQLhia1HoaX8a
	 xXcYCwAydjcym3DQ9BG0zH+nrgDSWIM6h+nuRdrBFzL27eDwLXCQ2u8v7m2mCVNXqB
	 udmBIvxbeUKrw==
Message-ID: <sashiko-outbox-258750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] ASoC: Intel: bytcht_cx2072x: Disable jack
 detection on exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209-intel-jack-exit-v2-1-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
 <20261209-intel-jack-exit-v2-1-cb56a8ceec71@gmail.com>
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
Date: Wed, 09 Dec 2026 12:51:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: bytcht_cx2072x_exit() leaves cx2072x jack GPIO active,
  UAF on unbind
--

commit 09edd46325faacc95e14b6c840e8c042bdf143bb
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit

This commit adds a byt_cht_cx2072x_exit() dai_link callback that calls
snd_soc_component_set_jack(codec, NULL, NULL) to disable jack detection
when the card is torn down.

> diff --git a/sound/soc/intel/boards/bytcht_cx2072x.c b/sound/soc/intel/bo=
ards/bytcht_cx2072x.c
> index 0a7e6d2e37cb0..ca7442fa5cfe5 100644
> --- a/sound/soc/intel/boards/bytcht_cx2072x.c
> +++ b/sound/soc/intel/boards/bytcht_cx2072x.c
> @@ -103,6 +103,13 @@ static int byt_cht_cx2072x_init(struct snd_soc_pcm_r=
untime *rtd)
>  	return 0;
>  }
> =20
> +static void byt_cht_cx2072x_exit(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct snd_soc_component *codec =3D snd_soc_rtd_to_codec(rtd, 0)->compo=
nent;
> +
> +	snd_soc_component_set_jack(codec, NULL, NULL);
> +}
> +
>  static int byt_cht_cx2072x_fixup(struct snd_soc_pcm_runtime *rtd,
>  				 struct snd_pcm_hw_params *params)
>  {

[Severity: High]
Does snd_soc_component_set_jack(codec, NULL, NULL) actually stop
cx2072x->jack_gpio from reporting to byt_cht_cx2072x_headset after
snd_card_free()?

In the codec driver, the NULL-jack path only clears the interrupt
registers and never calls snd_soc_jack_free_gpios():

sound/soc/codecs/cx2072x.c:cx2072x_set_jack() {
	if (!jack) {
		cx2072x_disable_jack_detect(codec);
		return 0;
	}

	if (!cx2072x->jack_gpio.gpiod_dev) {
		...
		err =3D snd_soc_jack_add_gpios(jack, 1, &cx2072x->jack_gpio);
}

Because snd_soc_jack_add_gpios() attaches its devres cleanup to
jack->card->dev inside snd_soc_card_bind(), unbinding the cx2072x I2C
device frees both snd_jack and cx2072x_priv without running
jack_devres_free_gpios().

This leaves a live GPIO IRQ, PM notifier, and delayed work pointing at
freed memory.  Even on machine driver unbind, LIFO devres order runs
devm_snd_soc_card_bind_release() and snd_card_free() before
jack_devres_free_gpios().

In addition, cx2072x_disable_jack_detect() writes
CX2072X_UM_INTERRUPT_CRTL_E without cx2072x->lock while gpio_work may
still be running:

CPU0                                 kworker
byt_cht_cx2072x_exit()
  cx2072x_disable_jack_detect()
                                     gpio_work()
                                       cx2072x_jack_status_check()
                                         regmap_write(..., 0x12 << 24)
snd_card_free()
                                       snd_soc_jack_report()
                                         <-- use-after-free

Finally, because neither cx2072x_set_jack() nor jack_free_gpios() clears
cx2072x->jack_gpio.gpiod_dev or desc, a later rebind of bytcht_cx2072x
skips snd_soc_jack_add_gpios() and leaves jack GPIO detection broken.

Updating cx2072x_set_jack() on the !jack path to call
snd_soc_jack_free_gpios(), clear jack_gpio.gpiod_dev and desc, and
disable the interrupt registers under cx2072x->lock after the IRQ and
work are torn down would fix these.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-intel-jack=
-exit-v2-0-cb56a8ceec71@gmail.com?part=3D1
