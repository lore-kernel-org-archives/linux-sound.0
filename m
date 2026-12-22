Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930119;
	b=DSek0jQlERfJDySTvFikNqIIPszZBPFmMowaoltnlP8vUkzJ2xshIaQRAcFaAn5Y29Pe
	 LObNMofCdbuLCKAE0MJma9faE/SUgFNJhD3vqdVH+3JxVxagD4RMi/pWCWrurLyICPf2m
	 Cfh3+gBhtCviYcIQIc5qQRLVuEXaxucX2cRse4SoABcRakCfG3n48I1W31eOgP1X8uwHS
	 pIuKa598vDO8nfc8HqAFWDSxtKwclYy9/jNh8dFtMk/eORFEuFc7j5l0ScWuzy3nsRz4H
	 n0aV83Nltirif5nSiMHORldzJoelK/4JsiDWprM9OQ0aXeZhsCukqBr7zDkR42qoNuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4UkBMmWSCGjijdrjAPa5UyukYjUpf9GJecgIsKHOTy4=;
	b=AwSFJngdeGCrN7VgrenR4JycZuVLRA9M5hr2XL6nNjjNx0xD23LkDGMC3xg2NxvhWXpQ
	 5bMNimyGqVY0nr4pVgcDes8jSuJkphRmDaEfjeq4ys0CYj79ZYWpMq+SBduZf6bozEfx5
	 oU1giizsD4V35D5C4A1oa9V3qYcNSbMipTm2x2ba++Br5N4LZ1I4NuBySkBvqtiB1gFVp
	 P+40H12zZ5/5oSVbQXLGX7BZnK1sHHhaLQ9LUTp3z+OxWLpemAciZBeDXdmOWJuVlk4Wc
	 PiWIc0qBnxvitEJCO6ruM0NQOoFgoM5OBaKcQhlybpGJWels4gY7r1klzeQYHRuCfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ihVIEEsx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12196606A333
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 09:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12196606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ihVIEEsx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso4968735e9.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 01:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797930116; x=1798534916; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4UkBMmWSCGjijdrjAPa5UyukYjUpf9GJecgIsKHOTy4=;
        b=ihVIEEsx4pTCW8d9hEAmdDNUU/VUJa3yuftLW4Jx+f9V/U6tOInM1MrdY1JGKepgVX
         2bS571A3J5iaOa43ebZOuZNLUwbmrVMpnGW0e/4AB/c37s4vbs6mLXdDDzqJ5bv9V+J7
         QsF7+n13ze1VZ1ag/7kvg9DT5JpNRKB7wNXoCQd7pMhwhP7ZCb8aF43YVJNVok152YhF
         aa8aUHb6P9RG37RGTCgCqdLY2v71r+zvppkviZuHlCZzhu5EjMUapcP++keH3ZmvSSpb
         AoF3QX4R+tNszkPRB+ukloRWVz7msjew8ITD49zjJmGT1T70FiztvdE17esZIetoIZOt
         VQAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930116; x=1798534916;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UkBMmWSCGjijdrjAPa5UyukYjUpf9GJecgIsKHOTy4=;
        b=RskFU2eaP+Dt91+R1Tq4h4v1G4PpvzFObg7aD/Ve37c+gIP1s/TdmWKRtn3SvJpFnS
         STm9lq4do6aXR93LSzX1A07jsvCIe6G8eJ3MHKhV7GQIk54WoPNllast9kW0os3C/lMN
         XXKihmc/XJqRWf4oSsOmykmqS26iwQDd+JtW+2IgwCJ8exKwwEhVeEtjpcuBYm19ucrA
         jOm+g6/r0I5cifpdJCop6x7NcVALMhFxuWOT/4uSxYY89Gpdg6IcTUtMteYxa8ZDqfoR
         WoQ0iPHB0WlCr57za65ZzmEL20HXqs+rRnLcUVXjbr6sldAQWcOlGAw8D2RgE0J6VqwN
         +Nzg==
X-Gm-Message-State: AB4q+uFuAvJWAw8GGM+bkqtLRaG/ZbtDC23y2+9EGEW1M1w3OJPOBcXJ
	lSBnIF2QCXShVKm4fA7wY/yXygEpX3teueV1Uy+wvduczLNK9abtII1o3Dj/KDkg1J4u6ALKzq2
	dS7vubjY=
X-Gm-Gg: AZFdTZeDVaXrTavzHAIJ7t7g8aUmhTzG7cX9ZNBD47hzSCRIhjdE/wFvbx8wOEfZ15x
	VEjkSOsm5twOEIQKHDqCM0aIzCabdNR3nV2w1pKWVFIJ2naAu6uR5JZCDcB6WW767dF+B0XHB1k
	Q0YffKB+49/Q2QYe8LmGmZFFMegE7b9Adt1YVyq6xveed5FDkvTUsRnYi/vDJjTxDtqUluzBssM
	cEH9nikmngCzIyPTzkpsCricP7Qafb/k0r+cE6nfUXrxHZeMt3Dm6HfB4jpBn73wcSNWXy+dRMq
	0sTFI2RFGMLZc5SNOkRONUhZ4HV/ctYnWd+ploalle/+tUMZdSuJxl2I1GwdMkjcftE44YMvcNi
	64wqw63NH8j+iKWaNVRUY2tXQmxi9ISaBbD5J795I4fY4zZbhhSWn8WyymZBkh8jCr7ebQxHJWt
	nhPXlygCTv0MXH+1muuJjtvB81VxLpD7yI50oF+yJOj4dJC8VJEIwqE6PWpiHU2mU63F1IQQkJl
	ZbYNdUvbOsuS34zShqmq/Pb11btPyfgsB90Jbr7z5MbA/+KRJboeUbrnTuHwhFeZyTS0yMQL40B
	XHDQTBrn7elrLsTnoGNFQeS0llFcy4t1HGWSSp0HtuPuKIp8dLGxevYM46DbzmxtEUcQuCAquv3
	xO+GEqzpa5D1ioYUMahBx4xzMi1FGDFDaQWiB7w==
X-Received: by 2002:a05:600c:8286:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bdcf8e6505mr22415185e9.33.1797930116271;
        Tue, 22 Dec 2026 01:01:56 -0800 (PST)
Received: from localhost (p200300f65f125a0898dffe84ec564e50.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:98df:fe84:ec56:4e50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm175480615e9.5.2026.12.22.01.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:01:55 -0800 (PST)
Date: Tue, 22 Dec 2026 10:01:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Subject: Re: [PATCH 1/6] ASoC: pcm179x-spi: Explicitly use PCM1792A instead
 of 0 in device-id array
Message-ID: <ayo73G9RxrpYxWeJ@monoceros>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
 <e10d43136d3ce233723117735bcdaf5b42fa6e05.1797875522.git.u.kleine-koenig@baylibre.com>
 <sashiko-outbox-283196@kernel.org>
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
	protocol="application/pgp-signature"; boundary="n23bvivq2org4sov"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-283196@kernel.org>


--n23bvivq2org4sov
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/6] ASoC: pcm179x-spi: Explicitly use PCM1792A instead
 of 0 in device-id array
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 08:11:17PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: pcm179x-spi: commit message falsely claims driver_data is
>   used
> --
>=20
> commit 31dca3ad021c3e6be1526bb9d11cb57aa96aa1f3
> Author: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
>=20
> ASoC: pcm179x-spi: Explicitly use PCM1792A instead of 0 in device-id array
>=20
> This commit replaces 0 with PCM1792A for the "pcm1792a" and "pcm179x"
> entries in pcm179x_spi_ids[].
>=20
> > The .driver_data values are used in the driver and a zero is interpreted
> > as PCM1792A.
>=20
> [Severity: Low]
> Are the .driver_data values in pcm179x_spi_ids[] actually used?
>=20
> pcm179x_spi_probe() delegates directly to pcm179x_common_init() without
> calling spi_get_device_match_data() or spi_get_device_id().
> pcm179x_common_init() only calls device_get_match_data(dev), which reads
> fwnode match data and never inspects spi_device_id.driver_data.

Right, device_get_match_data() only handles of-data, not spi. Looking
again pcm179x_of_match() also lacks a PCM1792A however. Will respin,
maybe next year.

Best regards
Uwe

--n23bvivq2org4sov
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsqPHYACgkQj4D7WH0S
/k4m7wf+NEFGLAQfM6ryEZoXMHMCCgEsOIQA95pcvngOc9E4PgEXPb0BvknWzgb1
H9CuS8IpP3QV2ojQlp49dLgL3TCAliqR7tFgNmRWkBVC+qejpgUJGI+iD+GqZWhu
4VPuzoEi7+wkjQCGYNthFkXSOLLciZapsxrNUeY83Z8ct/uxTe0laSSorl+oOD7D
1Np68qUyOJ+GXkepg3WP3dys5JyYfWFzvLsnmzf6+xV4rPPsyTu936WoBl7mXdo0
UE70QdDhi5PffUhUTXIC1dANMmf+7mjNY4gPDkX8hGw86hbUPczyBs+P7QrwKxOs
wkasOGJHdt+S0IyCRSVTwyHh4PLRFg==
=r7n2
-----END PGP SIGNATURE-----

--n23bvivq2org4sov--
