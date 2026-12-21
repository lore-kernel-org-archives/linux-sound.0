Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883878;
	b=mEea2EwmhKP6wE88TwBfUFG3a1xL4mCZ5FOLx20n04/ZGWzlNpiDYDUrtBj2Xy+aGwHl
	 h5BMxaMLyu/lFwA/9J5Hng/Ka5erVSC+DodFLrFekwZDummmlw5cuDN/WbKT4vNOcRksg
	 w3s8Fp6Iyz+/gJTt6c8DnWD5tVhtyYftOBudt/KF0RS0ZPhXG5kNbGLvN9sb4iUKiok6Z
	 HGskvZfTtxeuQzGU0Bgy9EUw/o2hq8XRZ05psxiUcH1+uZgIrt4pa/jjbTip8IkOQvo8x
	 hVSlQNvmO733QdbTkzns9M1gWm7JyYbEw2KVor7OrCBMosIivReGgWpj9dIzy9xSYJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M6TWgg/U3n31zJ9htlFiepBjSSzlvxJJ3PMlOGX9qgQ=;
	b=PSGaFEh6KGyZ4+M0evbYIg9iE2dxuvFkErPv3O95UQTbl858S66HvwQEvMsPTE1sUlJr
	 hjWGrz5Yr4lM0mR4WiegCSxTEQqQd9B4v9zdEb/LwnwHkya7wNUkA8SUYmLKxgN6MYRnm
	 3/CKAEauTvyOneM3G8jcGPvVE0sFItVabpQCOSEkrE5ukatWHiAeNcKl/r+iouv9GeHcJ
	 tmIOYAlyiSncJJMjXZr1Vg3On11wsGT3f2fiyFb9FvAuQ8S4YzWzKFvbnoXzgg7Aq0NnE
	 2Q4ekJK/a7WtsVElvp3Ob5OutPkij9IA4h6q1JShw67U0FB0j2gz2uU51hamV9H9G0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzrGUA2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84181606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 20:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzrGUA2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C75C1F000D9;
	Mon, 21 Dec 2026 20:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883878;
	bh=M6TWgg/U3n31zJ9htlFiepBjSSzlvxJJ3PMlOGX9qgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VzrGUA2x3q7NKmH+bi06d5e2OyR8Dzv87pPAEOAtkctUjnzy2i/yzVRttoNvWvjZh
	 x26AMI3X5+LnW42ZuAwVX3VYOrJM2/qjfXpKLz/xgt36hAG5xsqSIHYlc4OwbQwpCH
	 n+HVndtifAHz7DMhdE+qvhnHxc/v9UvEMD9vjqoo/w/XnTZTWn+Ry37/X0PrarKdsZ
	 3jKZhorZUIRaXZtsltImJgPEEK8jnivBVnavOjy8w2jWVapY8YrH37+0TIhxBYWQR/
	 PRRa4G1brqMZw+ZaTY6F3qQ1aI2K2C/BbdTQzs7Lxa4TAJ6s5AwuH1ATzl69b4JpL1
	 4qU5EYMX3WeMg==
Message-ID: <sashiko-outbox-283196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] ASoC: pcm179x-spi: Explicitly use PCM1792A instead
 of 0 in device-id array
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <e10d43136d3ce233723117735bcdaf5b42fa6e05.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
 <e10d43136d3ce233723117735bcdaf5b42fa6e05.1797875522.git.u.kleine-koenig@baylibre.com>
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
Date: Mon, 21 Dec 2026 20:11:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: pcm179x-spi: commit message falsely claims driver_data is
  used
--

commit 31dca3ad021c3e6be1526bb9d11cb57aa96aa1f3
Author: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

ASoC: pcm179x-spi: Explicitly use PCM1792A instead of 0 in device-id array

This commit replaces 0 with PCM1792A for the "pcm1792a" and "pcm179x"
entries in pcm179x_spi_ids[].

> The .driver_data values are used in the driver and a zero is interpreted
> as PCM1792A.

[Severity: Low]
Are the .driver_data values in pcm179x_spi_ids[] actually used?

pcm179x_spi_probe() delegates directly to pcm179x_common_init() without
calling spi_get_device_match_data() or spi_get_device_id().
pcm179x_common_init() only calls device_get_match_data(dev), which reads
fwnode match data and never inspects spi_device_id.driver_data.

As a result, the .driver_data entries in pcm179x_spi_ids[] are never read.
Should the driver be updated to use spi_get_device_match_data(), or should
the commit message be adjusted and the unused .driver_data values dropped?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797875522.gi=
t.u.kleine-koenig@baylibre.com?part=3D1
