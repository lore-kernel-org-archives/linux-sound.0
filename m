Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962214;
	b=cszzbr0plr2qErBZKic5cRQ5Y9OeYuhBM5CnYECtSnGqamJlG2UxrvdFne6I5btwrk4d
	 8EKdvRqaVo5EQrvxfkmevWU28OPGj4ya/2cAvJTQOSIZjsYZg7fFLPFl+IMhbYCxgX4Kp
	 UATySKxpzMGCgh5pfSEJDQy1RyvDhREtdphYKl0a8FvNNUFkAucr4/B4n1gqi8qYqZ/bc
	 JyuTWje5wQMpQCGmrlFCq18cPH9dU/DopscoUYqpRnGHtGF26PpKmXgiYbak6IY+2qpsu
	 aHo+4UYKg8LR6rQGVsDCnuX/jMiB8Df1mYbqeRkevEITkXVuW+HjyB8xtvo/sSrt9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XwCz8ZV5MOcLM0NjQnm184dmpYFjgWTENi4vET/lKWA=;
	b=C+6hZ3DLZG1fPfZ0N0j2xccaqWVhhy5BwYZTbKcXB30fTooqk2nfbJKH8tFhRIoK7+z6
	 tyEYZ8Vs8fnck3cfmrt32z32voBRhyJJH66maagohv56OT7Cu4vNwSWexvzMv2YT1pgdK
	 nG7J8APXvV97SJ6Zzz6eKqkPImeWu2gggKwpDsT4neCaITC4gkWofDIrd/BZGKHLs+R0t
	 xkbQ8eJ9FuLkFogFMejS9af2KzL1oQaiOSKogYLlOENHF2Z1xseCO1slGut+tydUV95bO
	 xUhsb/A5lmjQmmi7hf39KPtEQ6kudlocHoatvqFwvNSpfNTAa0nzOjzra7YFH0NmItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELOexw9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AAC606A31A;
	Fri, 11 Dec 2026 04:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELOexw9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DEA1F0092B;
	Fri, 11 Dec 2026 04:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962214;
	bh=XwCz8ZV5MOcLM0NjQnm184dmpYFjgWTENi4vET/lKWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELOexw9N63MvFBmMdWe5VMKaY8Yk1rzLpDbtcKinx0EGOTWGG1o3NwKPAOZXpEFz2
	 PFRV1vK/dxJCH6sNeJjBOj/e9yKk/q5FO+34LtlV1W7T0m8M3O6zWwhSfov/33beVt
	 gdtgLKmW1h5X5yjst27DoLpAZfzG9plyfX6RqiDWVFk8EE5mO6NuXJrTgp+i4EYqqc
	 Ba/pTT25PzCYtyKZg4JOTKBf9lQcmKuez46WJi+WlCNUnXPHxTeqPZ7uw+qDus63aX
	 osyfZi+PM9e3kQnB3pWMHdGzcIblZWvC6I3VJaYbJkCTgbZJk2AyE/dggFgUDB43Y+
	 7GDfzj59c3MQw==
Message-ID: <sashiko-outbox-262555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] ASoC: codecs: aw88461: simplify the profile
 loader
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-8-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-8-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:10:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: codecs: aw88461: aw88461_probe() fails when dvdd-supply
  is omitted
--

commit 77ff08ade957fa59075937270dcb28cd97bf18c3
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: simplify the profile loader

This commit simplifies aw88461_load_profile() by using a scoped firmware
reference and devm_kzalloc_flex(), keeping amp->seq as a pointer into the
devres-managed image, and dropping the register-address whitelist.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 153ed9ba6041a..b3c6a36c81ac6 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -366,12 +366,11 @@ static int aw88461_music_profile(struct aw_device *=
aw_dev, u32 hdr_version)
>  static int aw88461_load_profile(struct aw88461 *amp)

[Severity: High]
In commit "ASoC: codecs: aw88461: support boards without RSTN and a default
image" earlier in this series, does aw88461_probe() fail with -ENODEV when
the optional dvdd-supply is absent?

sound/soc/codecs/aw88461.c:aw88461_probe() {
	...
	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
	if (ret)
		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply=
\n");
	...
}

Unlike devm_regulator_get_enable(), devm_regulator_get_enable_optional()
passes OPTIONAL_GET to _regulator_get_common(), which returns -ENODEV
instead of a dummy regulator when the supply is missing.  Since dvdd-supply
is optional for awinic,aw88461, boards omitting it will fail to probe.

Ignoring -ENODEV (if (ret && ret !=3D -ENODEV)) would allow boards without
dvdd-supply to bind the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D7
