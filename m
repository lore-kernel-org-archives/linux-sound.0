Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420153;
	b=N0/9d510OfbWYQEykoHMZIdi21p5f5IgN/B1g+CXniRNsjGh+z7u3PCKlhzp4IUVIoWq
	 4i3F+rru/3zlmL0YVXLhxQe2XCEoqOde0jM3OC824fUpAZr/1v5eyNF7ffnNor/xOTeTE
	 LQrW3kufvu8x1NFty+8xh8rGEj1QTihYd2/nhnGZ2hxdRtfgDLFYkHz3Qe4BbBcZNu6T+
	 bXD69mLyOzGDS1i9if6MZgckVfhpTbT0lMDUlZqWIEnfH9MAJ5WTHVydRqrlpy3ySJ27D
	 9RBXUOuYxA03ZWem+OB6fzMA1A8fi5GGqVgjwCsMnG1EjUW5qnmPOYhmrcMcJe7uJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8/RRR5+VsXQSisdCJxFhFUW3idZ8NwUnkit4k5/YbAk=;
	b=llYVT9fskoAJ2vUZRrqyLOm/fZuNzsEOo0eZCFAMkqwXMNa+IK/YjSkPwFF2TBz35h4T
	 Mpntwf9tXLu163dBeSoqQIMTBIDkTnAN769hH3JHtfMlCT9WHBceVCSyvlSqs1N20heI4
	 EGzhrheCHKnfHT17OBh6LXvxInz/Go3/Kr6InrBZvIkUrAIInuFysIhS7Og5UQXfc8vS5
	 sdegYLj+djzcc/VfLdnBK1are8nVXP3/qV7zKzMNRxEGYkC2uZmWLtQ/uz6ofxC3OPtoQ
	 JuKXof9LNf3jiBfZAQOw26WDhjKF7I1WYOYSLxh+4/noyE6fjB3BJDJc+BVXK8Mk7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0XHdSza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F474606A320;
	Wed, 16 Dec 2026 11:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0XHdSza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E1C1F00936;
	Wed, 16 Dec 2026 11:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420153;
	bh=8/RRR5+VsXQSisdCJxFhFUW3idZ8NwUnkit4k5/YbAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0XHdSzazXo8J0HVHX1wrpTMhm7CsTB26745TilKhiaqiJkj7Ust/Smo3C17qcNJG
	 etrUJ4Yt4OsqInZpBrPu0I4J3skgRnaFjoihMeCiRieJQ7Gz1UgO8lWb43u9ZKEqVw
	 3bX3b9DJoH8+G8Sl0UjZGv94Alw+KD9xH6TvADWkYMM8JHr+ZAZym/yTl6g8n1VfMj
	 407s0YzWuR40l9NeUn4Gkgt4wSU33sntjanQ+bURxRhKqnsVu14tiJu/jgc0rXjXqR
	 sTTxg7AXm85jmChXk+/u1sH0zEXEtATExmIwJ54hI14+BXVNVfCjYOrEfDrR1aBCsA
	 TRAO+P3MJAnvA==
Message-ID: <sashiko-outbox-272884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/7] ASoC: meson: aiu-encoder-i2s: ensure clk divider
 gets disabled in hw_free
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-3-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-3-8589dad916ff@baylibre.com>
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
Date: Wed, 16 Dec 2026 11:22:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: meson: missing Fixes trailer for aiu_encoder_i2s_hw_free()
  bug fix
--

commit 7724feb0cf9a5a2748288a58ceba4653d2138eef
Author: Valerio Setti <vsetti@baylibre.com>

> ASoC: meson: aiu-encoder-i2s: ensure clk divider gets disabled in hw_free
>
> A recent Sashiko review [1] on this code revealed the following problem:
>
>   If a user opens both streams so snd_soc_dai_active(dai) evaluates to 2,
>   and explicitly calls SNDRV_PCM_IOCTL_HW_FREE before closing them,
>   snd_soc_dai_active(dai) remains 2. This skips disabling the clock
>   divider.
>   When the streams are subsequently closed, the ALSA core skips invoking
>   hw_free again because the state was already changed to
>   SNDRV_PCM_STATE_OPEN. This would leave the clock divider permanently
>   enabled, potentially draining battery or blocking system suspend.
>
> This commit resolves this problem by using the 'clk_enabled' field of
> 'struct gx_stream'. In particular when 'hw_free()' is called on a stream
> the code check what is the status of the other stream and then only if
> both are off the clock divider is disabled.
>
> [1]: https://lore.kernel.org/all/20260917212019.4ECE61F00893@smtp.kernel.=
org/
>
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>

[Severity: Low]
This fixes the snd_soc_dai_active(dai) <=3D 1 check in
aiu_encoder_i2s_hw_free() that leaves the I2S clock divider enabled.  Should
this include:

  Fixes: 9335117a221a ("ASoC: meson: aiu-encoder-i2s: prepare for multiple =
streams")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-audin-v6-0=
-8589dad916ff@baylibre.com?part=3D3
