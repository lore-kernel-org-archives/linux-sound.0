Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345436;
	b=vxHmFdD4orfwzNFSgCYM4/QMClkVmw9rXwSn8l2w+PHo2XOgXJHuQvIsI3TRINKjlWqO
	 sWyaQkMK7qAl6d3ekUlYC4QgSEkQC0Y/URhoyn95Qscbvv0WZX5MyTClId4pVfhcibGGW
	 jU6X7gGPJ8rbegOIoIjwdxnQmbcy1a/gYqYlo7Uqz4wHkPl47wLUJdlqajJst3dZboqEE
	 oj1yQ9aM4jq2nE0NOu4aC7nVuIf7jSJ5vqkljmOBwIMozk6EargpDKlppPRmLUn4wJ/qH
	 JF94F8HMleyNoG/rY5lSZjaubm8xmKZgap4gcozgzJlel9Y8yAjO5l6Xn0N86STMgjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=5qiaiY9xR3cwyytdFVXEVAmCMlJPZ5sfoFkH+OBqSCU=;
	b=ytIFeeBxzKg5A6c4/ZIysleyiOTzA0tGkLLVIYXmtj1xdgDjEFDHyufI1Hgi9XrWQFc2
	 wdHKdpw/v9dJMwOjV5qqUqNvfQR9aB6l2oj0KUSRW5i5Hwem/P9KT05rP/yBtmIzlNyjU
	 q5mKLZtnp42AaB2vlLVxC1v84YG1A86PTSKR10E4Gcp8qrTa6czUDu2ISNuNEXzh4GJDF
	 58cYMFWd9rUxjvubBs8Oye7MW9LbO9PY/n0Y5w/xj1qSV4ztoKPdzURQmj9WGa55T09Uf
	 GNrEoTQVxT/mRQNG7qCQJ8gY4htqqC7ZT8qf6HhMSG9nMOkjNzP/mgbpfeawwUHDj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEnjEIAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A440606A6A4;
	Tue, 15 Dec 2026 14:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEnjEIAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACE41F01564;
	Tue, 15 Dec 2026 14:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345436;
	bh=5qiaiY9xR3cwyytdFVXEVAmCMlJPZ5sfoFkH+OBqSCU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jEnjEIAN96LK8emRuJHqDuENtrZ1y86O4XlA/V3JtW2ZRjBuEUAPWvkUC7i9FTGyF
	 67gVKXxnjDlQAGRy2PRoA6wHh6smrLQeYYoe1GTWOXmzWfG92hz3Z7pfBA81NqIhh2
	 NK0c6xtqpg3a+dExFeGJD2cNaIufe9MbaRiC7PP/fy7iwZoj0eRso4iCXdXgzGA/yN
	 qRJ57olP6eMUAkHIcEaI7ms4+abS6TLqfzuoIvWVzbHcg3cGT3KLKYk+L40OGPhO/t
	 V73yndQRqKi+03Wx+vs80JsriPjj0XkFuL5IzkEgUcxYXXS5lT0knsW7+qIZ48Joak
	 2b/F/JCczdykg==
Date: Tue, 15 Dec 2026 14:37:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
Message-ID: <f4a7e4b5-42b7-4c31-9113-fdf1bf9e6634@sirena.org.uk>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
 <179734231025.5619.2118020483690926953.b4-review@b4>
 <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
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
	protocol="application/pgp-signature"; boundary="bS6AZMEn1wFo1rCp"
Content-Disposition: inline
In-Reply-To: <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
X-Cookie: Slow day.  Practice crawling.


--bS6AZMEn1wFo1rCp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:27:41PM +0200, Laurentiu Mihalcea wrote:
> On 12/15/2026 3:45 PM, Mark Brown wrote:

> > The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
> > over system suspend, that should be fixed in the wm8962 driver though.

> ACK - are you OK to have this fixed as a follow-up?

> This seems to be an already existing issue with the codec driver.

Yes, like you say it's an existing bug in separate code.

--bS6AZMEn1wFo1rCp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshUJYACgkQJNaLcl1U
h9Cb6wf/eOQoH0pni7T448d/eIR0gz+LTaknMv/BReRcXBqvfj+FqzqJkjbfMh2u
pdOgNUbuDGV39rcxC96NZ4Ia+FbhMm0y5SvJiplSLHz1UJFFUgQiDUaYeF55A/qh
4+ei7e8qzKq+9TkashXczVLgNz5Gff3KAjnHHW78Lf7xZ1FejtFkL/CqmS4Szxsb
fjn9b7uMagEGipaoq7ljLsg5f34GkcNXSAjUjZcpvkcv4kHPyxia5GF//u0Xke9m
0XephPUJ/ROexjUR+JlwBWkPuMTQJ0SLSmtrk9aFNHI6SULmcFIcAADemNrcL+7w
IvZQkfu15riV3kwjUTEZ8hj/bVcL0A==
=tbcS
-----END PGP SIGNATURE-----

--bS6AZMEn1wFo1rCp--
