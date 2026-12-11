Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962321;
	b=N3/L2w6Uzq34SJ03qk7usE/+c7CugZUKlIXkNGqrq89Benvy+FZpraxq4arKek3pAOsD
	 gcohpjpdPDyXME9D+5WroDd2S6KBLra9NUjBVejqMRnZwDBmAP2tNL/1pgyifTWt9T1Nl
	 QUBv1qxPwNXf9V9r8ox0ueZyPB+fQ2wsxDjn8ZI54X650bUKKiaV7TFaGLVVFctT79xSl
	 rzHTSQLW+PiQsXqVBtodnatMv7SwRCRVCnNWqnKfGYvwROGbUss3dZbFz6VIqV/T4ksLN
	 myvOqXKzKhzsX4E1jdtyWNTYHn44KCMy92m9e4+e+eWKF3BVxZpC/YjVRflJdKBZwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gatoPdBhU+pJJpPK6LwKiuNJSpv2CZhbpR015Fnsvl4=;
	b=KleGM+9/tV7WaZKZBpI8kVgFOb1RFNTtIs0M+8CZb413SeKjKD41fAsebsVsyJHMh06X
	 Ur4Cv+En3TVyAwa7DyH1O5LAybWmu4g7tocmulATbKgYlOs1AQ1mt9mwW3A0cS+oAgDl1
	 ITYlP1gq+3L/xSeiVj3gtIHQgxlkl5v6oBWHHYF6ih+yCc7UAsX98wGyCU3zxzlSR4nl2
	 LKpYwdNJ6PzEKN6+KcpyxI00yO2QHMHA/ff6rDuCH00MNjFyD8hUF+whu6Nm/C2UcKtlo
	 ywMHbYMxh9z2p/5vASjbiAx5KOYGgU9l0Vm4URqIHAdjMPfi0I0rS2UfrNfvsiJZdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbLtd4K2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15CF606A31A;
	Fri, 11 Dec 2026 04:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbLtd4K2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317061F00A04;
	Fri, 11 Dec 2026 04:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962321;
	bh=gatoPdBhU+pJJpPK6LwKiuNJSpv2CZhbpR015Fnsvl4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cbLtd4K2D+q8eeLFAraYjD/YY2ZkQK5Zm3x9c8UDG0DXiYZuB1x8U3NdXug/dd8sx
	 3nEb5u5fbIcDdtcUIUnwWH+a/VhYAT4mpnLUcIHLIQFxHfVh5EsxX4fvfr5fg84JUU
	 bn6jC6K2K4OlUxMl4G0bdbixydl9fpXC7LHz9rXiMBOT0g9t7bxHKyFZfKv9H33mwx
	 HC8//MNt6eB/gbCbyCa5CMdZsywZjY4AbP32EK6cuCWJb4ruU6aIHXIawZBmGBTdHO
	 BAU3ksDM/wa0WrR4D8gb9T77X07AJTU3YT/40PhTn8uo8ghPWIPi7vxCIBIrDO7Baz
	 ztd7C77hLW4uQ==
Message-ID: <sashiko-outbox-262557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/10] ASoC: codecs: aw88461: use named delays and poll
 timeouts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-7-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-7-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:12:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: aw88461: fail probe with -ENODEV when optional dvdd
  supply is absent
- [Medium] ASoC: aw88461: skip power-down in aw88461_shutdown() without
  reset GPIO
- [Low] ASoC: aw88461: aw88461_start() reuses TXEN delay macro for AMPPD
  settle
--

commit 43ff2942d1f33854f803bee444c833aed5ab8d7b
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: use named delays and poll timeouts

This commit replaces numeric delay, fade step, and poll timeout literals in
the AW88461 driver with named constants and adjusts the PLL lock timeout
and mute delay to match the vendor driver.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 6ee9568c8e5c7..153ed9ba6041a 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -279,7 +291,7 @@ static int aw88461_start(struct aw88461 *amp)
>  	ret =3D regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
>  	if (ret)
>  		goto down;
> -	usleep_range(1000, 1200);
> +	usleep_range(AW88461_TXEN_DELAY_US, AW88461_TXEN_DELAY_US + 200);

[Severity: Low]
Should this wait use its own constant (such as AW88461_AMPPD_DELAY_US)
instead of AW88461_TXEN_DELAY_US?  This delay is for AW88461_AMPPD to
settle, whereas AW88461_TXEN is not written until later in aw88461_start()
after the ready poll, so reusing AW88461_TXEN_DELAY_US couples two
unrelated delays under a misleading name.

[ ... ]

> @@ -647,9 +659,9 @@ static int aw88461_probe(struct i2c_client *client)
>  	ret =3D devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
>  	if (ret)
>  		return ret;
> -	usleep_range(1000, 1200);
> +	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
>  	gpiod_set_value_cansleep(amp->reset, 0);
> -	usleep_range(2000, 2500);
> +	usleep_range(AW88461_RESET_SETTLE_US, AW88461_RESET_SETTLE_US + 500);

[Severity: High]
Does aw88461_probe() fail with -ENODEV on boards that omit the optional
dvdd-supply property?  Just above this hunk, commit "ASoC: codecs: aw88461:
support boards without RSTN and a default image" added:

sound/soc/codecs/aw88461.c:aw88461_probe() {
    ...
	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
	if (ret)
		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply=
\n");
    ...
}

devm_regulator_get_enable_optional() uses OPTIONAL_GET, which returns
-ENODEV when no supply is defined rather than falling back to a dummy
regulator, so treating any non-zero return as fatal breaks probe on valid
devicetrees without dvdd-supply.  Checking for ret && ret !=3D -ENODEV (or
using devm_regulator_get_enable()) would avoid failing probe when the
supply is absent.

[Severity: Medium]
Does aw88461_shutdown() leave the amplifier powered on and unmuted on
boards without a reset GPIO?  With amp->reset now optional from commit
"ASoC: codecs: aw88461: support boards without RSTN and a default image",
aw88461_reset() calls gpiod_set_value_cansleep(NULL, 1), which is a no-op:

sound/soc/codecs/aw88461.c:aw88461_shutdown() {
	struct aw88461 *amp =3D i2c_get_clientdata(client);

	aw88461_cancel_work(amp);
	guard(mutex)(&amp->lock);
	aw88461_reset(amp);
}

Because aw88461_cancel_work() only clears amp->enabled and cancels
start_work, shutting down or rebooting while playback is active (or
unwinding via the devm aw88461_reset() action) leaves the amplifier active
until power rails drop.  Falling back to aw88461_stop() or aw88461_down()
when !amp->reset would silence and power down the part over I2C.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D6
