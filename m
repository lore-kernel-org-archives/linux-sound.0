Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413563;
	b=QFxc+Maa0WOCr6XyT536XHgHVF8qU/DDBRWxfkOh380nk5pak3WhuGxkZmRGFLkkTRB2
	 1VMnZcapa9jzJR2q2owKnzJg/ob42fKuEVIF7u851KwVR4KzN45k9o8cTpdqax5EDExaC
	 mQDioPlCcVTCJyf6AaVzkvPYz/G7TseyT19OPfcaFKtBzwNeXII0d6qOveSVlFWORZ1vv
	 Gl5xajbdxppNp+xId9ft8Gw4BjeW/P2INQ/sZ7aq6zlvndwU/485I9AdeG7PvrGuCSpT7
	 r/Yhss0yVbfLGNGjHoyRZIYNORDED/EVEJWOOBhuvGhiIo11pgVcMCVAiq7EQtdVVsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
	b=01LbAk93ElKEMVwzzmelZeKef8+kCgjTXjPgT9oCVHSKgRTRfjIDVOcq8NrQq/N7a1QE
	 Fy3GymDaltJvZNY5ok+7ds8SkSo+fTlcawGU8b105zqv3mM2V4d281OF0/5/BspOg5zPV
	 X20KMWI8rBaUuBK/GNe8IrrO35z4Tq6rWCVtM9mD6DPsFXQra40qrSvLlsXEGfVBsPu1b
	 mrL7AD3Lz3FvmrHmN44r4r1CqtiqrPXtgBMSibF0us79TqA8dRMpoCUQHrxfdr4qF5Zi2
	 k8TkzZCRB/72CssTF0rx2UAGb/9vJ+9aK3HtkE1Mhv3HdRD6IYl6OiW9pYDH0sHI7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="lr/dqUBj";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E53606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E53606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lr/dqUBj
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13991865e9.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=lr/dqUBjYrsILFOSEJWTun4V/4AGjLLVh46Sxh8kweliujYGQYVXVmwviSYk9xYhGp
         ESUNCDeznZm5KTKilqD4H96Xru7UoaZ/+GsfKMvnU3vrLX0dZGck+TrsOCcs5PlajWDY
         E7eRH8vZw5B2DXZpDe7ZAZ/ffT11Y9ntE2a49PPdruvfujKYKv8xIbTuUcGUl2lg1VtN
         /UBmos3irHIJh6fGAScej6z8uK3QBS5X42uK5j9C9WuCx2DrMbgvM7z3kwOPkrt7PG6J
         xHeRfg+7gRej3ycoTv/TH+AmKR4i6Ha0rGys6Bs4a4Ub9HoM3UF+kNpbRPNNa6f6D6nV
         YpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=LHcb5HUxwtDEt1OjhljY0fohaGqzSdnc8PRoikrgZX6a6RRcaPi6tS3Q66ArHF8Xjv
         nva3zcpuiTojjZMg7KZF7wBZbC6iths+USfkKETqMjsVV/H4AEI6o0g93dKkgKSSVjoV
         xkQgQO6VDtCrBpessht464oiQUMbqYiKOcG5xLIrD0V/7Q530ghmqs9WCjAZkOBCezOj
         uMipuTcXAPi+shcPY+1oESw9i7l/FcKcDje5eBKk4DiMCQym2GXRsd/yE/wUxdm7q8Yh
         LqnSqJINbimiloW6R4YsWPSbJVLETIMALv97xRYjAccJZqWyGUb/pbPRPpMQXWr++CNx
         iS6g==
X-Forwarded-Encrypted: i=1; AL+hErFyHuh2nThwmPwpBmY23lg6mj9Kv1qJgQ8Kl22R10kSymdg/410vHNr9xHdjNsJwubB7yhkxlI018PZiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/ZVm+yLnsOByfQmJa/PcOiIP9WB8M1WINLsREzUV8wt9xrxmv
	N9KhOHgQxXysU5hqPFnyRWWmKKNLpRnx2KammOmwB0hWVqUtF/hUuNvBrhvEobW2eBg=
X-Gm-Gg: AZFdTZdnADWzsgovQYr6w/IGUX8klxZEsdg9U4ZEYc0pKEPHuy+7bWjs3Gbx1npOi0w
	ApxYzDQgUoy9pzWDBvI/6ag2SmFC5wLimQB/8xOBBRaRNy9AMgOF4/Q40D2FTJdL5m92BMQoc2f
	b54toO4wHYxjwlinQTt/R3uLfAc8SPA4ZhoHfcDGb2ev/aAKeI6Oh29OJzqDp+ncs8/SfRAJNjs
	AWoV2bY2o/ecIZE2tzPqxbQNX7Tk2oKNb/m6aCtnaeQlst0R/3G5m6aCZw7Mj54lEkZCa87C218
	Vz6sGFouM+v+J0aNAUipCfHIcr3QFOAApTW6M1YlJiJpj2mSkH5SUOHZBfu+DBrSWDbMICr+baX
	YjsUlHYDGNV+Jmo18RYNErn76HaJ6PEthxNFyjW5xmBmpV/Bq+lc9VkLlEXgkhfEj85V6Rrtj8J
	m/8tW7gbnWShMdfbnj7Xlpw9n9veeMSMcK/3V7qAJtTpbn9CZicTYZCC4jbiQzIAVqIjNdUG6Oh
	cEhYQvOIix/gKxjzhB7nfs8MG+rI/ivD4px8XYc13CjM+ms48DRbjlUf+b1ZxtJwFkgEgWX3v/y
	Brl8s1zGtnjTOgAMnnVCkPLNc2uy2yAChNM3+lCZ3U8k6pj9TL935ozwzxEtLXfpkrMqzd6Ut+q
	wQSXW38oQjHdhQ4Ik4GwfeKcMeyGzMseeqsT/7g==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
