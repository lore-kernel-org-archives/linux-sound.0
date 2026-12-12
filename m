Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068727;
	b=c9DuzdCGfmCsWHB1ZJlVzKW2y9eW2IukQNZo1zk+PNB+gOgozAbyvSLMYDQTWu56YrKZ
	 3uc5pbgm7STqnxMkmVtN0Pwuc+vhMMaVBNYXHA1D1GLFWM9B2u784M3a+HEiNtgiD4X2/
	 OLuCvOjZEkBB6FEx5i6ZwR1GBML8oe6MB7p8N9UrXaVxw3uJ2LitugRQkKghflpsbZCTA
	 ZK5Bcsul3+ncZm4vxoQGfBgE2MIv46kVc1St6SD9+9Oy42O7Sxoycj/Rh9S1WpaJS4pUB
	 cP26gvCTqlMo2OVw3/70Mg8qRu5H7bqjF+U/FbpJiUjVLL8gkxI2F5pAajgOtAMC/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GUteBPC0J0VqpU78/wtJe2NlSFTpzUAyD/1TEdDXCTw=;
	b=Czq1OhL002YpfVfhJ4T8jQ5ef7ZPLfURFSYJ8xLw9GgBaMDkj8OWiuzm/MEMdL3i8NBR
	 OGOH6EtaGw0kcclbOr11irsSi/TZEj7ke/IpPwqzzquzlsOOZQqtekJn+9bFZHRQobxHg
	 FoEskXpeGzj+mozDaGGhdgcEsA+AJtr124+8SsLDasZFLYKFVc6JIgDG6UtQ/TJbhqtoG
	 uRY5t56I9Lx3qSEo6oUZNpJhsL0sz9mPBNxlta72ks+TVx6lP6pFL3B3El5ing2Zl7bPg
	 Skz1cy9+KySw0AzbyUxog7IoAMEyzNUhPn4YGBN9Mm2x99a0qx9+v+gTuUGtNEH46Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZq03tLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8D6606A325
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZq03tLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3361F00936;
	Sat, 12 Dec 2026 09:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068726;
	bh=GUteBPC0J0VqpU78/wtJe2NlSFTpzUAyD/1TEdDXCTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZq03tLFul3UVkXzJVQT4KgQ+Snthna9hziPaUHEPXDwWD1hZG6Gsgr41S7k8z/88
	 O1X6RZs92cNCJn0gkGuhLYFof1Qz0kuvF0beqdh6Se2uwV7mTak+N4zlOdLUyNQgMZ
	 JyEQKFi4nPy7kVnHnl0VWHek8tQ5iWlha+a20RMhVllchNTer25P8rFSCU6X8wdy8m
	 1D0k1WTebiPCveSoHUYDbifY08IUeYrr2SdARnVqaKcbF/SU+Clpw48jkP9A1Tg0xV
	 LQsk9rxBrWSNBYwXnZM+FtRbGbFTPDKm2QTlTZ6enHehSeiK4WoQx4qNrzzQp+IgOL
	 3GKUXgdbOFiZw==
Message-ID: <sashiko-outbox-265306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: rt5663: cancel the jack detect work on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>
References: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:45:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: rt5663: rt5663_i2c_remove() omits cancelling
  jd_unplug_work
- [High] ASoC: rt5663: jack_detect_work re-queued during devres card
  teardown
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] ASoC: rt5663: I2C write to unpowered codec in rt5663_remove()
  [1]
--

commit 4a71ffba5deaeec4a8620510b74dc33a2d5601b8
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

ASoC: rt5663: cancel the jack detect work on remove

This commit adds a cancel_delayed_work_sync() call for
rt5663->jack_detect_work in rt5663_i2c_remove() after free_irq() and before
regulator_bulk_disable().

> diff --git a/sound/soc/codecs/rt5663.c b/sound/soc/codecs/rt5663.c
> index 8657a79feaaec..cb5dd1445710b 100644
> --- a/sound/soc/codecs/rt5663.c
> +++ b/sound/soc/codecs/rt5663.c
> @@ -3737,6 +3737,7 @@ static void rt5663_i2c_remove(struct i2c_client *i2=
c)
>  	if (i2c->irq)
>  		free_irq(i2c->irq, rt5663);
> =20
> +	cancel_delayed_work_sync(&rt5663->jack_detect_work);

[Severity: High]
Should rt5663_i2c_remove() also cancel rt5663->jd_unplug_work?

When a headset button press is detected, rt5663_jack_detect_work() queues
rt5663->jd_unplug_work, which can happen even during an in-flight run that
cancel_delayed_work_sync() waits for.  Once scheduled, rt5663_jd_unplug_wor=
k()
re-queues itself every 500 ms while the jack stays inserted.

Because rt5663_i2c_remove() leaves jd_unplug_work armed, it fires after
devres_release_group() frees rt5663, causing a slab use-after-free in
rt5663_jd_unplug_work() and the timer/workqueue core.  rt5663_suspend()
already cancels both works in order.

[Severity: High]
Can devres teardown re-queue rt5663->jack_detect_work after
rt5663_i2c_remove() returns?

Because the ASoC component is registered with
devm_snd_soc_register_component() and snd_soc_bind_card() links the card wi=
th
DL_FLAG_STATELESS, the card stays bound until i2c_device_remove() calls
devres_release_group() after rt5663_i2c_remove().

During devm_component_release() -> soc_cleanup_card_resources(), machine
drivers such as avs_rt5663_codec_exit() clear the jack with
snd_soc_component_set_jack(component, NULL, NULL).

rt5663_set_jack_detect() unconditionally calls rt5663_irq(0, rt5663) even
when hs_jack is NULL, re-queueing jack_detect_work right before devres frees
rt5663 and triggering the same slab use-after-free 250 ms later.

Unregistering the ASoC component before freeing the IRQ and cancelling both
delayed works (for example via devm_add_action_or_reset() registered before
devm_snd_soc_register_component()), and skipping rt5663_irq() in
rt5663_set_jack_detect() when hs_jack is NULL, would close this window.

>  	regulator_bulk_disable(ARRAY_SIZE(rt5663->supplies), rt5663->supplies);

[Severity: High]
This problem wasn't introduced by this patch, but can disabling the
regulators here cause rt5663_remove() to write to an unpowered codec
[1]?

Because the ASoC component is unregistered later by devres_release_group(),
rt5663_remove() runs after regulator_bulk_disable() and issues
regmap_write(rt5663->regmap, RT5663_RESET, 0) to an unpowered device, which
can result in an I2C NACK or bus error.

[1] https://sashiko.dev/#/bug/linux-a8cc03eb-4292-4541-82c8-3a4ecff5cabf

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212092902.2753=
302-1-haojiang@stu.pku.edu.cn?part=3D1
