Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943466;
	b=MedS053u+65U7yo8M+fKLcPtHxi5yXoX5PBkZf8XaEkDPHaPXeHF1tW3NW5SXCPvqohS
	 R8dK4S85NL2z4kuD18vK5oebkNfTXf9Dl6iNn6Gs50nVzYaNbkUrDU6FSAEjVckUc0I/q
	 Jhbev59NfeZP9d3YXrFdIY90/vEYAdg6THPmKXr6B3I5qtMo0MORXku/Da8t7Cn16Vvlu
	 5anZUyiec58j0J7Cti3sRTwS8aBftthDTwrNLN9SqdcnCak8jE6zz+9Qa/DfhMD0MSUAx
	 CGt9iyHjWMVpN/sB2nOcNMFzepPXxHKUTDLbKTBuF8mwGTdZm3w56rtVwpKXqDyj+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LD8D0Dsmi5YWfAL+FZ3j0IlVogZ0r/FdXC99SnVl4fA=;
	b=cfW1FFya4OOKC3ULYULxRFqvfVhhpAwOip9lFyzhBuFJQijf9o6Sdb7JprgrA/4MZDHe
	 r9YZgi9ykfv90htzxmNB1zl816M4voFQ1Hb3Ud815yx/08gE4HSniCenA0J7Nw5ooJ2Na
	 wOZ/Niz9UknO9AZ8G4WmrngFvj7lFqwBLAipE8m5y+ZUVxAMusSlQcXjvSWlXEOKvdvxA
	 4et1NQcnwMr4je6leRqV2NmFHJvMrn1s/hIPD0/dcJVfVoqQJQH0zhPWEejGQckDaViMl
	 Ga91OAyPv+0lK2rmSfaP0Qfgy8XZ2JpEWaic06dlbXHVt44ZObFiAw3I5faa5m+q+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EudQ2Rjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE034606A31A;
	Tue, 22 Dec 2026 12:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EudQ2Rjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868FF1F000D9;
	Tue, 22 Dec 2026 12:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943466;
	bh=LD8D0Dsmi5YWfAL+FZ3j0IlVogZ0r/FdXC99SnVl4fA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EudQ2RjrxM/slFF7jv3SBBaGsiBmU+NsdTrOI2gFQai7cdkvL/BD7DTZwG9QlMrIq
	 Eoc2adzfWUWzH7hCU2mH9LmzNXNG0EIoqBPpYhQmljIp8S+SRj1DKL02lkQDf65oFQ
	 wPt2MITKNvn2Dvd62GydfBYLuxrxSJGpnhz7+k6/N+eOkg37qpi4TOf8uFo/RXBxzN
	 cjg4lxRwZ5MZ9U44RO5JO0CBGyGzcyrnQEMAnVwvSwDOMDhiFMiLqAzpKGxdcjYRyq
	 NBhLxXIxz45asJUfI4xNArrcVAEHU8V0ly3nXH4xKZkHG+7kwawk1nPhvQADRZXxDW
	 zkC0yOB8MO0lg==
Message-ID: <sashiko-outbox-284294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/11] ASoC: codecs: aw88461: support boards without
 an RSTN line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222123213.1311302-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261222123213.1311302-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Tue, 22 Dec 2026 12:44:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: aw88461: aw88461_recover() skips aw88461_down() without
  RSTN
--

commit aef90ad5e904467cfc362d689d4444a25dd9abca
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: support boards without an RSTN line

This commit makes the reset GPIO optional for boards where RSTN is tied
high, skipping the hardware reset pulse during probe and fault recovery
when the line is absent.  At shutdown, it runs aw88461_stop() instead of
asserting reset when no reset GPIO is present.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index c1a8cf14157e8..92d5e13351f16 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -147,17 +161,16 @@ static int aw88461_down(struct aw88461 *amp, int er=
ror)
>  }
> =20
>  /*
> - * The fault bits of SYSST are sticky in the chip, so a hardware fault n=
eeds a
> - * reset; the ACF register sequence and the I2S format computed in hw_pa=
rams()
> - * are replayed afterwards because the reset also drops them.
> + * The fault bits of SYSST are sticky in the chip.  With an RSTN line, p=
ulse
> + * it; without one, replay the profile through its software reset, which=
 is
> + * the only reset path left.  After either reset the ACF register sequen=
ce and
> + * the I2S format computed in hw_params() are replayed because the reset
> + * drops them.
>   */
>  static int aw88461_recover(struct aw88461 *amp, unsigned int status)
>  {
>  	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
> -	aw88461_reset(amp);
> -	usleep_range(1000, 1200);
> -	gpiod_set_value_cansleep(amp->reset, 0);
> -	usleep_range(2000, 2500);
> +	aw88461_hw_reset(amp);
>  	amp->powered =3D false;
>  	if (aw88461_apply_seq(amp))
>  		return -EIO;

[Severity: Medium]
Can this leave the amplifier powered on while amp->powered is false?

Without an RSTN GPIO, aw88461_hw_reset() is a no-op and the software reset
at the start of aw88461_apply_seq() is the only reset path.  If that I2C
write fails, aw88461_recover() returns -EIO directly after clearing
amp->powered without calling aw88461_down().

Because amp->powered is then false, later aw88461_stop() calls (including
aw88461_shutdown() on boards without RSTN) return early without muting or
powering down the class-D stage.  Calling aw88461_down(amp, -EIO) on the
aw88461_apply_seq() failure path avoids leaving the amplifier active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123213.1311=
302-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
