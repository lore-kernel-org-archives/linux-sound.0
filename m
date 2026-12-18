Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580349;
	b=TMgELlIFWfTUQ7W4n7rDebV0rzehEVE1mTbnmgbcc3Z3FQzkpLZX0YkpBsnlcfcK6d4q
	 2zJLdz2y5vnPkAGHI6c6rBvX8RErZDCctf7BOpIkGbEZ3h6+x6jvw1TbseVOxs/HxbnMO
	 emCPEUAbGZEUhZ4KzrAsexHKSy9a2C+lxyrxdY5uH93vYCIDLbFA4Ce3XJa0xyJ6BJCRE
	 lgLGAXfqJbFt9lfcXmmvuRjSuiApfptdsC4eQV2z6JBqDZJptLfdm0F7zMnwDKPlulDjF
	 JSX1c0ASPcgP6pAwsntChyn16bkqRzlBg4b0PmiRmovK6qLSVBskEszQsSFMZtS8e/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GfjhsNd18nyHJxcvVYvA5HPxvg1EDUxTUCb7U6oHTHM=;
	b=SyD+JcgKrynZrM+3b6KEYW9tS8NJKnqskzPt8gv/CyokKAVH7UsAkyH8U2G2/LXvifq7
	 c1ffy7rMMluydze4eUduCtvreUY5PpJD6M2KtB2erxerxDErcJbT/rHEYVFq8HxvHwbcy
	 X1G5NBPcpXt73G5ZBlc9+EF9HGJshJ3knKI1yJx3nIiN7zgUrfFXDEVs0d5Q14bhO6w48
	 QO+DtMKx/yov7AbeY9hSCiJyV768NiCl48IOj/21b5iXjkDqk2ocshiSLAynGWynjot5E
	 u5tCGnxS1+63wRt9x2BxH8XMjnT/PqzASrha7PW2qQL6vLfwo9Ki2vRPkvlZGtddZdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIAvAg8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED07606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 07:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIAvAg8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ADB31F000DA;
	Fri, 18 Dec 2026 07:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580348;
	bh=GfjhsNd18nyHJxcvVYvA5HPxvg1EDUxTUCb7U6oHTHM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XIAvAg8EC2h7R5CQ+DrT73uFzmPfA2Z5cv66i83Ggr8U7tiZ4CS6hRiMfeBlA0bJb
	 8EioG9Fpoir0/Qjb0Q+w1sFYWaXCYC4r9WW+Rz8MEWf3pfK0RDnptzjv5xmqWPjlhw
	 4FjBkcMJHd+q7kN/jGPu1EBoACPdRjI65DzP3qsKh8cRzFv/5Usi3FzhvTEq0oNVhx
	 iZ0sF0FhoeWh5UNYdsLXzYJtZFWguQUv4ZiW2uA3R9k5LQ46Vhw3QugWPOrZfGokVi
	 0oRQG+3sP+pgnxdm9N6T1XRlvC4eDRCYEL/7OMzF77gG8q1tr3Pst+Cd//daZrJtm8
	 +aS83MqY2QZSQ==
Message-ID: <sashiko-outbox-276954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: reject short UAC2 range counts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261218074241.141084-1-shawnq1@163.com>
References: <20261218074241.141084-1-shawnq1@163.com>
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
Date: Fri, 18 Dec 2026 07:52:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: usb-audio: Fixes trailer cites wrong introducing commit
--

commit 36ed6e781f45b6a4be69908ee945bcb5723b8871
Author: Shawn Shao <shawnq1@163.com>

> ALSA: usb-audio: reject short UAC2 range counts
>
> ALSA: usb-audio: reject short UAC2 range counts
>
> parse_audio_format_rates_v2v3() requests the two-byte UAC2 sample-rate
> count into an uninitialized stack buffer, but only checks for negative
> transfer results. A short positive response leaves one byte unset. The
> driver then uses that byte to size a second GET_RANGE request, exposing a
> stack-derived value to the attached USB device and parsing a response usi=
ng
> a count that was not fully received.
>
> Require the complete count before reading either byte.
>
> Fixes: 67c103664a06 ("ALSA: usb-audio: parse UAC2 sample rate ranges corr=
ectly")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Does the Fixes tag cite the right introducing commit?

Commit 67c103664a06 ("ALSA: usb-audio: parse UAC2 sample rate ranges
correctly") only refactored the range parsing.  The unchecked two-byte
read into tmp[2] was introduced earlier in parse_audio_format_rates_v2(),
so should this be:

  Fixes: 53ee98fe8ac7 ("ALSA: usbaudio: implement basic set of class v2.0 p=
arser")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218074241.1410=
84-1-shawnq1@163.com?part=3D1
