Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713557;
	b=KiabqdNoVh3DRFkKe5eVW9TG7svyzBLZX132JPMUt+g9TU2gt547LD29i5fE/8rWhO5t
	 RrBwtD0+gYNwGsaGhVIw7NPvpXxTGvHJMhVTEPrMvGpcKffcYw9DmJLcQLO5uJ/8SM7O0
	 ShVB76SKRW1y/shpqIon+1CfgRyJSIxisx8M1dL2XaQnoygvjXl7jYmi/PfybTyz2/6uO
	 /Dd5yymOO8Vld1JhtrW7zSvoQAeDkD/nVIAMvdIaSwHplr2TyuGZw2gAxD6gTB3iu5qTc
	 Z7CzZThp2P4ThqNeRumfHLk174EtUNUJLMpEB4rZifL0dD/6wMxupOCm+L1U3V6h4xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
	b=3ZQPhNQldVLE+3wus3SnWSba3acHi7cfZrf6fDMIebrH9IBi//dlAAOml3rVdDyLzO4o
	 ZAHZ/SslrfgT4OT/TeeFaNiowt541Nno73tFvofKaeSrTK/pT/RDN9O7O4HGRGtEgK6r8
	 ihuFF83cqu7OEEo3nYgmgxO4SMqQhR3ViSjSA36+sOkm3oZwtcdIRE9HMMIEM9dBBoMNb
	 ovQLF9HiOBii04tOhcsFNpJk1kmpFcZyj4unHCHsQuyr7UVKCZRjMzuj77UsU8XzxfhdE
	 hvWlf0aSt/6+rehCBTESwDH8W7UqnpQJptJBfmN+ck2j8oTQdnFYU64FngJhr7ttdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahkwE85L;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54AA606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 20:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahkwE85L
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd999df950so21871085e9.3
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 12:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713555; x=1798318355; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=ahkwE85LRyvjaoOeMZTJLs7KvJgPqFzgLHklDeLwQdlXt05X+HEvX9TcCvyiNOpMLc
         avfqsjW4ZzK3H0c2+S1QyNgA3lQ1dzvUgq77VwobVQbG1r2If492Bi/AkSKtf9/wpD45
         nGncTw4dtdjBtqLIBxE9Eoa13jdJ+LxEmBRTLzyFnNuNCpbo0lKPGwogYmdtcbGNXTwg
         zimzfU03+JQpJep8bOzMTDyQ0iMfUz1nGsXwIWswWXRz2hr943J9ytFRLd1SwIc0SdD0
         F3Lhtc+ZGVllIa99cUhVYkIGfHi07ziMjkUfyTzlveHGFhm+2yrbFtz9fVIIqrvYF397
         OplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713555; x=1798318355;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=uxpHfcnfo0RgSbLetEKD9EZuBiYZA/ye93bXAp0rc58o/DdhIxHDZpcoGtXZNCpMG2
         ZDPEQIo4pW49w7zU/7fBgx3qkJEISBZsDx/n6TAG3tBTw6XPwDWJ2aq/ThoLz5ZPh9SZ
         FsbNvOPLNKnC0lapNJlZ+ZkPAI/1y7FpVMGQ76X7zFbjhpc98CSZeyEU4O+7+sopm4xU
         S87an6F+jzwC5LR2OnBjN8yckdGPlqj7HO//uctwpcUBcCm353RDfXgLx5EJm7fxIOfC
         Z/7OhewnTF/uOBxYFVKHA+ZydosGmXiqaGgm8AHEmQQm5snJvn87aKyPsvBiAGo1VQXd
         5Rbg==
X-Gm-Message-State: AB4q+uFIiyW+aT6R9lkb9N2tulDcO7RVRcVvR1+Oz/M6WOa3eJfe0Kkc
	tWltGU9W7Fg3wk6xwMq/thMrM2mbZp2ap0kwC8FNSm5VXsncfRd4Pyrb
X-Gm-Gg: AZFdTZfsSC1lgKRqcrBVUc+8gc4FoCzTnw01xL9vf3nOK8M4Suyy0zkiLLjcWqbpzJu
	mWAiUmkG6FXrtBKPJSO9mzAmd/jPAfe/+TFX45V/GTnyr34SlV0KwUJBYoz3ZfLITpWiqSwyaQi
	OXCp/CUqC8pdLgIBJrYPRH0aJGhW+HxQcyHt+d8jjTmF/fJeQKon7nvdPf4O9ud+rWeF/EstD2J
	cww+dEQgEKfNPx8zoPRydO1xTmIA3nvEp3HG6GeyUNQG1NSRifR7t0IVv1n/GpOxZGrnMDF/dsH
	FU6HeFLu+oMQsItXPU6FMJD9SlY39Ca4wt/tnbBp+luIM8uwinw1IJDd5f85ZLXdIvIXXMqEXPN
	krRtAe/N2ypkoYZ+vDriyZcol+aK1Nt6yEUZezXMAShABF7HeVueEg56xAGeLLp67UJanL4cIhj
	z5UJkwF7Edri+PUnwVMSpN7Q3HGQIu08o2Jsq4MuaDu254MtdnNvge3L9YxPGe2uHpFc+XgEJy/
	RJBTyhBSv7ICu4MUM2zJyGt6HFnoJW72RIgWOcvedwfaXn2JcB+pPxZca+HWwsGEvJ581x7wqJT
	wk1vwbXN9MLxgQ5Pp3kHp5E7Rlmjuh3uxlP3puMWOxuVT/ovpR/sodVUBxb2A5e1cgD6Phppf4W
	58aOLmhdyYUYiu6RAn8I5cSqgWT4aFQ==
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr52066425e9.14.1797713554935;
        Sat, 19 Dec 2026 12:52:34 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm37708705e9.15.2026.12.19.12.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:52:33 -0800 (PST)
Message-ID: <ddb09d6851304c73e5d5a0ffd7b85c3d60e47e85.camel@gmail.com>
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:52:32 +0100
In-Reply-To: <sashiko-outbox-279819@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279819@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: sound: interrupts ordered before clocks in
> =C2=A0 sun50i-a100-codec
> --
>=20
> commit e0328944dbca2bb26a9539bb72dc3f3df21f4dff
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> ASoC: dt-bindings: Add Allwinner A100 audio codec
>=20
> This patch adds the devicetree binding schema for the audio codec embedde=
d
> in the Allwinner A100 and A133 SoCs.
>=20
> > diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml
> > new file mode 100644
> > index 0000000000000..a4e0aa56a3eb5
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-cod=
ec.yaml
> > @@ -0,0 +1,125 @@
>=20
> [ ... ]
>=20
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun50i-a100-codec
> > +
> > +=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 interrupts:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 clocks:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Bus clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: DAC module clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: ADC module clock
> > +
> > +=C2=A0 clock-names:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: bus
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: dac
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: adc
>=20
> [Severity: Low]
> Should clocks and clock-names be listed before interrupts here, as well a=
s
> in the required list and the codec@5096000 example node?=C2=A0 The canoni=
cal
> property order across devicetree bindings places clocks and clock-names
> ahead of interrupts (compatible, reg, clocks, clock-names, interrupts).

will fix in v2

--=20
Alexander Sverdlin.
