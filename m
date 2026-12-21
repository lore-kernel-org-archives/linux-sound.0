Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840714;
	b=DosyXZLv1+C9nXv1nFTTMqp3XUS56m/cNB096uo4XJUsD8k8Lk36yKIiCxY8FdVI25W8
	 7qDGXGtWXF86JgTC4nArlVv845rwVumgv7JWgkTDG5OK6bPyOkLdxmnvRAaxDQDE4lGKo
	 MAFiWSc/5AdMNAmaF7LjvigBejr9xPNC5gNXPiwvtpM/rpMacBOKVnGmvkr2Hm5a5yi0R
	 nCY7pPSzJ4m0xlLQBXnBUmYWOXM/FeLp+CNvkRtnPR46lEmSQL7ny+luHugEG2Ilqsr0w
	 vS+pW2weFpR4RBpcY5jMQArcLCbcDB7d8dxeJxiAUAt6bEW+IVeKwyWnOi4ZTvvNELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
	b=Hh2iXblyaQ/2mgU9X6hgbeN7LqOxb4UrHxicDIptI7HO8uARxVRPkrpqYT1ub8x0zKHc
	 5PBrrMONVj9xnqp3CK6D6C6sIvqp+rt+CHL3517KLOjn95op6Wx+0OOXYiF95KHXIA85O
	 HE7paulC8ItF3KujN9Y0LrtIAi4YYgjPPiSCIWUjwTHrTiUHodC2v+O5cmDgPOR+ErYiG
	 /wuo9sLNYLTvU9t8N9VZDW2OME8Mj4VxPjSN8lJT+R2SbRrC/EGMeOiNh1bZ5U3wznkPe
	 z3NI4c2u3+oS9r7TKuBlX53qPYy9bNQpoUAAslLY3xNOOW0zvXFQ5YmYpcOug9lM/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jtbnuPWg;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08818606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 08:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08818606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jtbnuPWg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso465344f8f.3
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840712; x=1798445512; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
        b=jtbnuPWgoGMM5TrlmDqZbKKq3tbr3XqVAzbYNrx8N9HdfVncN65vkoHXUJG5nuE6c+
         Ik6vk2FhBnEHw3PLCkY6QJLh2ZRCypnGvfvToSDleNofm89EUlWZ9WQXgYHLbUFWQk+b
         FyUIzjHXnKhYmrCs2yj06iZ/MzodeWGgM7IXFTOdy/q5eOzLJns3GoFxuVGjIpDQswk7
         9batiWjhlCvdGF1F3ullolIki8cpoUnx/LjndNh9Y5EW6V4Oe3VZne4L6CHXldWiMPwM
         JQ1CYonoX1s8lTBmr+lEWX/rF5d3eikbBSknfVbQAuxXd2T2D3G2alDl+122mfsRwBLZ
         jjIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840712; x=1798445512;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
        b=H/19d8kNHwCuRG2kJqYxl3mMP2d1tEAn6Y7F/s8F7YEBJPrxXu7NlnW0OWBD20VIDA
         V4VMJVxZPXeJrEq/CFITAtCZ8k+zss2TR71X6Zmdw4LWCPdlomdSL4iufyaxck2ZOu2x
         x38yw8Zpp3SJZAmZK4IyUDs6Wp3Z9Qfrdl1NNDncRTsvG9idEIWwTrfhlnR1qZXChg2J
         UfEXNaRh+wklB2BM7JuhrNpNoSK2p1IqpKPKFSKAp4gsaxZ0TxOqHK6+hcMxGnryBB0a
         ct0t3PzwVBM5q6HdSeQLD2FJzh9+DTnd6AgQ+myXaSm3y2pP4qGWRcKt9MSBqEwPzWUT
         mRiw==
X-Forwarded-Encrypted: i=1; AL+hErEpHsR57BngToU4ZbELZh//AYaCZCyLzg76LQmvzQsytoexY2dW7xpelEee8JSKVQGBXLjYM1M3piKtmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdlyT9pIMfbgCX/hnu9R8F35fXXZkVK8g4HsIFC5q3wVwXOLNR
	TybJZjn8Wbc/0jsxsY8VIEw8S+ZiM+2TZJ7sYHEOmfrE9Gv2tlK7xYyVKXOPFAsMLC0=
X-Gm-Gg: AZFdTZd4XdAXEQ0NthwBOM1l0LFIGC4gmKMFedV99EYwXPhuBUb/++l+UoyY6aIJOmj
	3TYc++0+kxELddkFD6t98gfuSAcprOu4mWiCYJOeC+VEcM3/00HJ98eObEZrKkGMLFOwjijSkXI
	FTcz/sYt+ESj3uGUZcNNYBZx0yKEw9r/d3vOPT3Rr/Kd5iSgvvPQbkEqC4p1sYYEUpALpLt5K0Z
	ros6KbLBGJT0Vn0sjhDg/fnAaKMdgiobNSQPr8DabnE1iaWpyHXUAhqEg4M9DzMyUtQJT+uLQwO
	DT03HyxElrAFfQIGZETpjpaLH2qeVFYc/c01HJfPRCIU8SFolidCbzq+n7YAXCoaydh+PmegUSa
	P2849wkeTSAVsOCenMdjXER3gblphBBosdtOfF+yEIjbSI8LQdGO2wDKG4VIvni6vD41MfeStkt
	J4gmgjxcgdX1NlXt2sYddSae1lrakTY9QF6XdkwUAPSrOcirpdH1sQzWwOdDyWVGoKA3d3HSSVL
	SmzqQD4qAqt7JOvWeezO7lWHnq3a0jEEvERhWXZTh3Wk0luwtRzau3+mSt2SALZt8rPMvHmfruc
	AmU3ag0J8kH+heUCfRSGpjEbStnBWexLRhSOE3KyKyNRpFxIidrKAgZ8SHRlDN58GUllhv12lbx
	6Pbomdh2PiZrOGzktIuhduyHjdgeTfow3/8Musg==
X-Received: by 2002:a05:6000:454c:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4eee300ead6mr7098429f8f.16.1797840712430;
        Mon, 21 Dec 2026 00:11:52 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15892303f8f.17.2026.12.21.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:11:51 -0800 (PST)
Date: Mon, 21 Dec 2026 09:11:50 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: broonie@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lgirdwood@gmail.com, robh@kernel.org, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Message-ID: <ayjfFXHJhty0ZD61@monoceros>
References: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
 <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ohs53ejerz6lfydk"
Content-Disposition: inline
In-Reply-To: <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>


--ohs53ejerz6lfydk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:15PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--ohs53ejerz6lfydk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso30QACgkQj4D7WH0S
/k6HKwf/SW6wmZpkJLNGNy8m4VTDkH8i7KvvDG4qwWNgJMCeztSLzSpAR0Jxsgfs
p5LRw4ZUZA+R4WIWSiFwuAMNevgBQU+n6gebjO6b7of+fsDuQ1B8CVK+OE2c3dsr
8BDVAcnzjZqj7Tbx9gNBrILtz8Q3s7xOhw5Qn2XvCNux3wVrtGCekhJXzEmKvX7J
N1j2qJzVcRVzCV7xxVD2nPLpNOYp1EpSIvWWkj97EqXgi2mzUuqlEMrcRB27Jw/E
5dJIH6B5tYrgvz3dhwseBQdic812FO4BsVBeTXIGNvWDJpgi3qH1eyzttVmKalX0
IrtSLQS6X+If9nsRDoF9O5scXK39uA==
=rQ3C
-----END PGP SIGNATURE-----

--ohs53ejerz6lfydk--
