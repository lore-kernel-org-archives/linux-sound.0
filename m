Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153396;
	b=Uug2MbFaAyxn6QO8IsYqqRCpDxvJYE9hN4HJYt6WsZch/fOVT85pzPYYdvsaKZ06NBlE
	 /HgWzKN0Rd5EMo2Hp/bqzRgw8UiucCuG7pTZtOvFjW7w6ayjKixdr9v5dlxX5eNf7jZ8e
	 yFYaphLy6pb6J0IkCuNjOdUQcf3SF46ia/cwa2G20eJ3ZIsTeyE6Hae907nlORocD15WV
	 qA8WQIUU0HqlJd62pTfKZEFUGEEYu3NJhHbuKyfmrWpMeET6rwoeYJS2BzEDIuDddXc6d
	 7H7ef8c1o7bwQlJ08gS+bsA/uPXvK9+KC67SNaU3yQGi2ftW2n4V30QUE31877r+/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EN4nhRF20ABq4k+BYWSA86F85oaqQ7YGpJ0qyydZ6B0=;
	b=KrIvQ2jHW8Hw7KT+TonJQHX1WqwtgtSOSLoN2+JokzKB3KIneqye0iUZ86CWUJ1CSw9H
	 aM3oMe6E/jF33uR3iZpcKqt5PnGI1bEX2lfOD/d6m9/8BAnE987cFceH9xh7DP4cbBIHP
	 ReF/Ktqm+kM1LTxvwUlmUjbWpl2NLxH8UV3Vl3OxQTqspsz8nL0EqrW/aVZjmYqSK2nBj
	 wU1xIu50PSZwYUTWEQgomBI9ACrFaNF8xXFISFAZ4jsEfxTlo70umVqZH+gDyoBPsM0b8
	 CQ4YQChtdVbQAqqB1L6JATJ/NjmaaPoH3UIL6CqLjmtDiTUeZwHI6Hjws/V3FNoIs2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVQR5afG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D916E606A31D;
	Sun, 13 Dec 2026 09:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVQR5afG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CAF1F00936;
	Sun, 13 Dec 2026 09:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153396;
	bh=EN4nhRF20ABq4k+BYWSA86F85oaqQ7YGpJ0qyydZ6B0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVQR5afGQ6mUbW2Zp6WZgPv6pvvIgGhe6hvnWa26mrAUQhzgcw+8QfiPEzlNo8RyW
	 xeAAAN26NXkwNjAogx8V/sLsi1sO/JxCWLkjwX7mfRoHtmjkNLoEpxBdLdP29gCQec
	 T8PxcnvErKG/oe4LJKF5ir4/Yc3k3MZv+3D1d9srtfjN5756otauzQF79b/bUGfiqu
	 HiElFY/L2Ro02VFRNQrxZ6NJTVvYKf4XQxDdcmFDCJFF6TkH1jpXjM7BwCXffbO3G2
	 9aovg8GBtMCSkX5oz8vleQVHidvCM1ZKuaIXEL/Vd4GhvJXzQnmEwyU6QphzuTujdp
	 LVNYAjzm+LNAQ==
Message-ID: <sashiko-outbox-266526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/11] dt-bindings: sound: Add MediaTek MT6983 sound
 card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:16:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sound: mt6983-sound omits required audio-routing
  property
--

commit 74d467c8ad608d6846bafbca4abab6de038b71c7
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: sound: Add MediaTek MT6983 sound card

This commit adds the devicetree binding schema for the MediaTek MT6983
ASoC sound card.

> diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-soun=
d.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
> new file mode 100644
> index 0000000000000..f0451496d1a48
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
> @@ -0,0 +1,108 @@

[ ... ]

> +required:
> +  - compatible
> +  - mediatek,platform

[Severity: Low]
Should audio-routing be listed under required here?

sound-card-common.yaml only requires model, so a devicetree node without
audio-routing passes schema validation.  In commit "ASoC: mediatek: Add
MT6983 sound card", mt6983_pdata leaves soc_probe NULL, so
mtk_soundcard_common_probe() fails with -EINVAL when audio-routing is absen=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D4
