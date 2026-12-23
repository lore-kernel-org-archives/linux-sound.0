Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068912;
	b=YgHNp7hlbD0ueKNLSWgDgLBwalVFkfsFyk+ATv+S4/SCk+QSI7tLDOxoyol/Li9/fB6m
	 6WHX4G+Mr2aZyJ5d2pYu+NNJTkf1hME2sFUuAsEtXGBZAg/0fA5r8tmo5iw0sQ/G9ZRHe
	 qac9PmmA9OwK2M+S6RPauCnajTpvyrU3obTI3Q1GygDt8gMMCeRwUUy1yHo1/yy+OCvrZ
	 4PLszBvQCNdTaiARfsv/pxQV9Pd4Mh9xGKqQq662kkyYZ2LVWmfuhT3LDi+gOSI10f5Vv
	 x06Do+kJq+eYABytQ3jExoQfw2f8R+Xl9zbCpsgznEiHvwey79RpfJn5BOH+UIGkR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XAmrR1Vr/pR4hsuj8wy/KML3wCFzD/LeT8YEGSUyK0U=;
	b=bVAxjg+Mctg+Ol3NreCWNXWY3F8K1jguC3zFkwY1/ghCW+qBIL9gFvd0XOzooqG2+kO+
	 +zxum6up67GoVTdDju3fI74Y/rwkgCi6xLZPkyVIz+/0X+LXiEW/7lIMVBtLKpQ/46bdz
	 KSVZ97CiyF+UPBzom/4W09CifYwqAWotvVFLHHmkL6BOUfCXumh8U+6m06queKHBrXLDS
	 6vxLQ0OdiCdi2ihYUOIFVlLdQo5RCak8tRwB2tMKS8QgoXfkLmw/mDWIQAc7MaF3V6cEP
	 b4lNG/JucirKbkfclm/hoaenRCWTh9FNiF4iwXHnmzIGqthheDRXPIHhVEIrk0Z/0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Jc1OBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACE0606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Jc1OBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5906D1F000D9;
	Wed, 23 Dec 2026 23:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068912;
	bh=XAmrR1Vr/pR4hsuj8wy/KML3wCFzD/LeT8YEGSUyK0U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=K9Jc1OBkre4/e9TCCsCL/+QHSR5YJnSw22HZs71xheg9iKOHhcIY97h2GEyXTuszS
	 6i1YaVZ+OQaErdvKmooszmGYKPrJtfCESAGSk3eQtQInrmEmSX1HUG86tjd098LvwP
	 0xTLMnxSmTOFTjizrYi6kbnyeicNmC6IqcRIHDtw+Zmfzew3LDoDt50h4mbe1g8Wc/
	 LGLaf5ciPZYhVSR2tAQpecXkpmB6eaWbawhhxXvOjSsWZ8fl0/z1BRX0PILy4PzG2z
	 H/UPuWGi1vAeruj56bdFK/yw7W6D4K3pM2nKr5sVm3Z1kevYg8Dr2RO7pWvXGlYuSS
	 r5fZlc/NKBRfw==
Message-ID: <sashiko-outbox-286654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] ASoC: ts3a227e: Check microphone bias before
 arming headset keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223232038.1335323-4-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
 <20261223232038.1335323-4-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 23:35:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: ts3a227e: unbounded 1 Hz I2C polling when bias check
  returns positive
--

commit 894f6affa30f760540012b9b0233d05e22fa2025
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Check microphone bias before arming headset keys

This commit adds an optional machine-provided microphone bias check and
settling delay before arming headset button detection, along with a helper
to pause and restart jack reporting while the bias supplier sleeps.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index 97be86c0c0201..b58cee88cffbf 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -297,8 +300,31 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
>  	return 0;
>  }
> =20
> +static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
> +{
> +	int ret;
> +
> +	if (ts->bias) {
> +		ret =3D ts->bias->check(ts->bias->component, !settled);
> +		if (ret > 0) {
> +			ts->phase =3D TS3A227E_WAIT_CARD;
> +			ts3a227e_queue(ts, 1000);
> +			return 0;
> +		}

[Severity: Medium]
Does reusing TS3A227E_WAIT_CARD here cause unbounded 1 Hz I2C polling while
the bias supplier is unavailable?

ts3a227e_key_work() only caps retries for TS3A227E_RETRY, and
ts3a227e_card_ready() is already true once the card is in D0.  Each 1000 ms
wakeup therefore runs four volatile I2C transfers in
ts3a227e_process_events() before calling ts->bias->check() again.

If a supplier stays unavailable while a four-pole headset is plugged in
(for example during always-on DSP VAD listening), this wakes the CPU and
I2C controller every second with no backoff, inhibiting I2C runtime PM and
deep idle residency.

Could the supplier notify or restart the switch when bias is ready, or
could the wait path back off and skip polling the switch registers while
keys are already disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223232038.1335=
323-1-mauriziocasciano7@gmail.com?part=3D3
