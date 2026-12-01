Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163471;
	b=AuRmP30yCFSpEFcqVaMtoAxBQ28f6+Rqm8lNlSzPDb+AlUYA/ZQDdYIvPhsggjWqedgG
	 9Kq/Gbg3/IfRz2yXXl+GoLQ9bzFxX0s8kr0J/P+iKmMQjQSANMze8q+tMA28ZAXAtOKfU
	 AIyRtUYtsVgQlA2ESNxr0d0U5kgS2RFO/mbKz7MM6V+SSSTCiosdhYFF7L7eKBS4djv7Q
	 /49+GMB+VLc2Lom5NrZ/z45UJOb9JbBgbBGgkwfK2z1N/1298h1DwAuJKUL8psT/WWomK
	 xIEUg0LrhwOYtmq/WF6TQT5nClEudUibM3jMIiAm4cbQjzocY+d1cWXoA224UjYwBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=;
	b=ECaPIDQXsgHVtG/4vcDSrGBUvH+Ys/2KMHhAM0t28H4oNOgVhPGcTsOIXWO5S6b8RS2L
	 sl6C+EH4wp7sjrP7sfLiRXRiG6k9CXGHAwx3FpdNkcWvcULfx1zLV+C45PwLsAIt9lDqY
	 Y9d3sm877UZxzjal5BL84Q6LK3l2kl7FbSwuw//9K4VkmXyFtemrRr19meX9sBDBsvfBE
	 wTuUWWxnnYWdvJ98HkXu20HWJxjidLuqfDJF9Obidkrpj/u7DqIQlyGFqPaZAqsdmHs27
	 5g97RvVR6STrwHzhuQv0tz9xcmK2Pk5i5sOULB+n5DPLmekEuY8rNNi8Zu+aBYXGExQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8JDufVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C6F606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8JDufVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14CF51F0089C
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163471;
	bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l8JDufVXCW5hugJJ8oD0UWRUg062ZgPPT7VySH9DvZDZZHJVaXbQVTNtYznillPfF
	 szI2n4l+p5xALKdz/KEh6C8ejO1AHqJoyYnQFX3kLGYkTXcItqULfyLqsrAwlOo5ht
	 FdALyeLzonFMKG7cQAEV1u4JKjXpWZjUD2B/5JCWzgo6tgNMvD1qT7D/fmxuHVDoSz
	 1FdJQ0nU7CcqgdfvrsmMRuVCIUmTP+cqUen8o/6lWTXqsJZmUpBzr7Sea/Mp2QgBv3
	 jvVKXjDj9oZeuHEx3nFuseqflckM5w4bn/XrlqjphueyhS/1Mr8J9PGf2uCYHAZh5c
	 gUcxynqbyns1A==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae85e3685cso87851071fa.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:17:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5ilnzfZERWvAvqXp1kRq2KjyH87fAkWD7KNI+hlnp433CFfoed9j7xw9zJi9U5OWzYyZhYhO6Y7yw1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8bo5BL6uLDMlXXPdkMNw8GMG93rW6iWAHI4ufNcWsigHUEbK/u
	ZMtMhloRHXUGk8eiMNyPYpmEgM0d2WJHmqVXv7ygingjv5GlP3Pj0yw8LDZRnZzaq1nplZ8BBhl
	ZoVY2Lvklql3bN3o5JgzltEv/+IF5cds=
X-Received: by 2002:a05:6512:6687:20b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c1bc7d109fmr7541924e87.12.1796163469709; Tue, 01 Dec 2026
 14:17:49 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae> <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:17:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
X-Gm-Features: Aa3M54rcKAWdd9YRQ76VIOsHtGupJyeBjeAx8tKXzP3MCwMDvZK_5T97IDEDSgo
Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] ASoC: ux500: Do not allocate the DMA data on every
 DAI probe
To: arina.kharlamova@mbzuai.ac.ae
Cc: Lars-Peter Clausen <lars@metafoo.de>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:12=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ux500_msp_dai_of_probe() is the DAI probe callback and runs every
> time a sound card binds the MSP DAI. It allocates the playback and
> capture struct snd_dmaengine_dai_dma_data with devm_kzalloc_obj() on
> the MSP platform device, so the two allocations are released only
> when that device is unbound and every card bind adds two more.
>
> Keep the two structures in struct ux500_msp_i2s_drvdata, which lives
> as long as the platform device is bound, and only fill them in the
> DAI probe.
>
> Fixes: f382acbe163a ("ASoC: ux500: Store DMA data in the DAI differently =
in the pdata and DT case")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Looks reasonable:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
