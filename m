Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947934;
	b=4XBNnlEcpICJ1ZF8WGLmpK0sJVWWjQk9Tpz1TcmDyzod+/k7MkdIMN7QB3iO7GoSiAml
	 eTwG59fqqsRNjfVrzjbpycYrxEvLl6b3bKq3ehLpESmvv/RWV88WIiuPoBlOmy0WraInS
	 gyjb+VxcDYRkTCzcbeY5t4Ircegv/HNdsaIOHS6wi1F7cMUotzEXyt/lbPM4hWhdqEJ+f
	 hZv8XY2WPcbvmTVPr1LrExDD8+6nLO3iyVJtmypZ55NFeoJXpYUQ5hx7GmyvphwhoIShJ
	 6ertFgkCDdrQphO0wxE5WalVr9Bp5sGkuTrz7pkGhZ6t08aXKckubv0Hi5qcFDn9yNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947934;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=+Q40lFzEnB6zJH3RBZot4LhO6iGslVmUHx9zsveDqxI=;
	b=4gZSwcWJklpHFSF7+eFSR/MPKdwNgUr+SdHXeEMCTUbpM1RHtyKIP4nmsW3X8pCnBW9W
	 w6A/brWNZnnKQvZ5DGQ1AmRUCb/yJkz5VowQRXVnAzyMhWTLGkQUH3IaPJOMwNakL4LbE
	 7wzSNONqsoZz9z+tpS5lWjWBt6B+GeBrJXDKb6S3S571VOSWePW+p4APYbiu/7iWh5TWu
	 vFWirkyD0SSP9jiLhimh2vxerUWJgSPa724aFi3pfiDoPzfK1UtmQ/2iuVDoVG4sV02Za
	 WDWTU7YFOzD62y4CcdhpamcE/NSwNeF3lc8JwM5Q9a03hJxb4ASwCatYDqSC/WxsZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGdwGwHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C52F606A31A;
	Tue, 22 Dec 2026 13:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGdwGwHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A551F000DA;
	Tue, 22 Dec 2026 13:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947934;
	bh=+Q40lFzEnB6zJH3RBZot4LhO6iGslVmUHx9zsveDqxI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iGdwGwHKwwWMxvpi9a9Aat4GUNJ7KcmmpEHBLe3sjIbFAbleVNz1z+mifChyRu/zF
	 Irvjc0dkWbQVa5Wa8HQ2rQxRovdHDiReThvGfWTMw4cVdB+clGgmxy9L6KGFHJkBtr
	 jSdhRYpi3A70qKRxdYhnaAemaQQxczQhQFFsS+fhiFbOpuBBgfdWuymNg1ynFjE5Gx
	 bydoQTPjEhhaPKNANWeTEdQaczxvbhKWNh8eESJpQ85jz4SeaJ5GfAiKdnzTnpZ6cc
	 5Uk3pG1zKjBThq2S9sSLXp7k5ttsYrSoXSkCCuYbKkQ2s2iM0hZpq/EwJghRX3kcNq
	 OKzl+U0+EKqCw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id A4A4739F6CEA; Tue, 22 Dec 2026 13:58:47 +0000 (GMT)
Date: Tue, 22 Dec 2026 13:58:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] ASoC: qcom: Add Shikra IQS LT9611UXD EVK audio
 support
Message-ID: <f448a3cb-d188-4934-b400-71339df0c9db@sirena.org.uk>
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="tcE6T7WXLSVi8bTz"
Content-Disposition: inline
In-Reply-To: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
X-Cookie: Phasers locked on target, Captain.


--tcE6T7WXLSVi8bTz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 22, 2026 at 05:52:51PM +0530, Karthik S wrote:
> This series adds audio support for the Shikra IQS EVK board variant
> that uses the LT9611UXD HDMI bridge as an I2S audio codec instead of
> the MAX98091 codec used on the base Shikra IQS EVK.

This doesn't apply against current code, please check and resend.

> Dependencies:
> - https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
>   Shikra IQS base machine driver support (precon)
> - https://lore.kernel.org/all/20260910231642.1794948-9-mohammad.rafi.shaik@oss.qualcomm.com/
>   LT9611UXD DAI/codec driver support

Do not send things that can't be applied, work to try to help the other
serieses you depend on progress.

--tcE6T7WXLSVi8bTz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayqCFwAKCRAv73Ows9A4
ia/zAPwMJMLbqwLPrpfbN4vQLf8gxQIHyiBrscE77xzDRMhoewD/QH/4YnaZWhf3
/uh1jA9jaW7HKonIAPivn17iFs3jkAM=
=7D7K
-----END PGP SIGNATURE-----

--tcE6T7WXLSVi8bTz--
