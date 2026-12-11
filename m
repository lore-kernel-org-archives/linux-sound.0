Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962187;
	b=A/YOoaX05EohpG70Nc50z0i4j3PNpld0P8JOuWFzYcVhil3Fj7W1BjCVxbPlMWhIGYSQ
	 SmVm0fchZUUVz0XqE5EetrVjbCz6fbOhLqQR4x5BjPP1Hq9ejq2Bl3JhToTW5M3hL2PPA
	 zmm5mjZMz7SAcX8wfupIyCDVx+H5P8FliqDHqPo/vA+xUMbbqyJcEFa9fc39DpyBacyxP
	 fQ4ATQfK9X7IA8BKr0Amc3Q6ecZeHDdhlvCcMUN5lBQydIBK66KDUfcM5UPdR8RA8g+Ck
	 hS87Y5SpPTgIPeBr2p5bzBipIo81J0RTOeiDK76JPJMiICAJFSTpH71uHWiS2/Q0g9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=17FwRoYc3k2EXkQ6mplLGfTYS4UttwCQQiz5sAKi2vQ=;
	b=wRZJe22Vz/3MViop2gD+a8KO/pYF1RzkSlkJJJyM275RDfibC3KQj7thEUABLRoYt2ZE
	 Ur6h9cy8Qye728a5bVqmeXALz9xm6NNDzFA4//Ig8L7tf3/TOpokFjQZJphJAzZnh2ucI
	 qj9TKY67LAEurfO0bXLxhQXf7LoRVJqXBcANg3o4VpZEUYsC8+02XRVU36CPTCQmgRyz9
	 tyYn+Js8U+UKaXgPSyGWonwNzv245wLvHweyPFymopY/SyqScGMcKtaEAAW8QNjW9lxK5
	 Snw2P5427jFCb1dReEAFwWegO9Vcsov67LOEZkmSXa51s3SAujjLuvci2PCJJsEdVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVD1dtgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C574606A331;
	Fri, 11 Dec 2026 04:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVD1dtgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58C91F0092B;
	Fri, 11 Dec 2026 04:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962187;
	bh=17FwRoYc3k2EXkQ6mplLGfTYS4UttwCQQiz5sAKi2vQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LVD1dtgI/HbOoVO2R/jch7DMvPa8jBg+VBKZzCTxGmulq3FjNinQQ+P5MTHCcu0Y0
	 BDF7IGg87ALXI2hd9knyzX4N2AITqVXGH05TPG1MfmZOaeCF0bfKrwrwHwkGVeul6C
	 NHWwW/6yLkG+jXTHH6/Ne2LX1aA6KhDBG4NgvHGNIgmlZgtEs0M4dHT4uC/PzlyQSC
	 RkVtvxnZXnKTIVuQnjXrKrm/wavGymGtwtcraaynnUno+dmaX1r/M9hu4+k72WnrkE
	 QUoxaAHTIyC+fsMwan4HBRjWSnkb6Y4aWYJoLufEtYCC1rScRW4sIHR/M6uJ13mZEW
	 7o+4Mqhm9lrgA==
Message-ID: <sashiko-outbox-262553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] ASoC: codecs: aw88461: give the volume control a
 TLV and the usual name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-6-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-6-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:09:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: codecs: aw88461: probe fails with -ENODEV without
  optional dvdd supply
- [Medium] ASoC: aw88461: aw88461_shutdown() skips power-down without
  reset GPIO
- [Low] ASoC: codecs: aw88461: missing Fixes trailer for volume control
  fix
--

commit 2a3825dbf3deb45a3ef5b3f793f17344c95a5ca6
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> ASoC: codecs: aw88461: give the volume control a TLV and the usual name
>
> The control was an untyped 0-1023 range named "Playback Volume", and the
> written attenuation was the profile level plus the inverse of the control
> value, so every value below the profile level mapped to mute and the dB
> mapping was shifted by that level.  Once the driver is in a release that
> range and name are userspace ABI.
>
> Follow the AW88261: name it "PCM Playback Volume", describe the linear
> 1023-step attenuation of SYSCTRL2.VOL with DECLARE_TLV_DB_MINMAX(-9623, 0)
> and drop the profile offset from the written value.  The control starts at
> the profile level so that the initial level does not change.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This fixes the untyped volume control and shifted attenuation mapping
introduced when the driver was added.  Should this include:

  Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speak=
er amplifier driver")

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index e921069203e3a..6ee9568c8e5c7 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -614,7 +627,7 @@ static int aw88461_probe(struct i2c_client *client)
>  	amp->aw_dev.chip_id =3D AW88461_CHIP_ID;
>  	amp->aw_dev.prof_info.prof_type =3D AW88395_DEV_NONE_TYPE_ID;
>  	/* Play at the profile level until userspace sets a volume. */
> -	amp->volume =3D 1023;
> +	amp->volume =3D AW88461_MUTE_VOL;
>  	ret =3D device_property_read_u32(&client->dev, "awinic,audio-channel", =
&amp->aw_dev.channel);
>  	if (ret && device_property_present(&client->dev, "awinic,audio-channel"=
))
>  		return ret;

[Severity: High]
Does aw88461_probe() fail with -ENODEV on boards that omit the optional
dvdd-supply?

In earlier commit "ASoC: codecs: aw88461: support boards without RSTN and a
default image", aw88461_probe() treats any non-zero return from
devm_regulator_get_enable_optional() as fatal:

sound/soc/codecs/aw88461.c:aw88461_probe() {
	...
	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
	if (ret)
		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply=
\n");
	...
}

devm_regulator_get_enable_optional() calls _regulator_get_common() with
OPTIONAL_GET, which returns -ENODEV instead of a dummy regulator when the
supply is absent, so every board without dvdd-supply fails to probe.  Ignore
-ENODEV with if (ret && ret !=3D -ENODEV).

[ ... ]

> @@ -645,6 +658,8 @@ static int aw88461_probe(struct i2c_client *client)
>  	ret =3D aw88461_load_profile(amp);
>  	if (ret)
>  		return dev_err_probe(&client->dev, ret, "amplifier profile load failed=
\n");
> +	/* Start at the level the ACF profile asks for (it is in raw steps). */
> +	amp->volume =3D AW88461_MUTE_VOL - amp->profile_volume;
>  	ret =3D devm_add_action_or_reset(&client->dev, aw88461_cancel_work, amp=
);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Does aw88461_shutdown() leave the amplifier powered on and unmuted during
shutdown or reboot when amp->reset is NULL?

Earlier commit "ASoC: codecs: aw88461: support boards without RSTN and a
default image" made the reset GPIO optional via devm_gpiod_get_optional(),
but aw88461_shutdown() still relies solely on aw88461_reset():

sound/soc/codecs/aw88461.c:aw88461_shutdown() {
	struct aw88461 *amp =3D i2c_get_clientdata(client);

	aw88461_cancel_work(amp);
	guard(mutex)(&amp->lock);
	aw88461_reset(amp);
}

aw88461_cancel_work() only disables start_work, and aw88461_reset() calls
gpiod_set_value_cansleep(amp->reset, 1), which is a no-op when amp->reset
is NULL.  If playback is active when i2c_device_shutdown() runs, the
amplifier stays powered and unmuted until the power rails drop.

Fall back to aw88461_stop(amp) or aw88461_down(amp, 0) over I2C when
!amp->reset, as aw88461_recover() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D5
