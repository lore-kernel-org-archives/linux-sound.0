Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631949;
	b=M6V+DHbhspJYrVi1T28Sv33chIUmbVQrlP88ZwmLtrIJcC5PhMPQ9sMW5sTFEYFO6GVu
	 oiysHhIhKmIC1nuGfDMdeT4Y5bnOwWQ8nnT1+xNqY9r38QcJHSLKe1f92OKTOFYjpif2A
	 k48iU3tf2EZYcIr5388mlE5z/MFke6aUm7q+yXMKjUheJ3UK/7AK+XSJ5S4XFLpEqbQNj
	 SwlojAM+pemM2xRO9tz1YBurJ44jl7NpKJBD/GRvZpdLhKccZW+fzSthqSkH/qFqHRTuw
	 JH/GGbkcFPPAuS3vIhAicH3ubAE3aNEtUYu2N6uR+XwBSSg9AdROCgojRgJpHxGod8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631949;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=hgeWmqM+Pq94h2R0ZK4tqIaHHjh6vFGKkChMORXmIk8=;
	b=gmE5y/Kn/7oGaBgTR17FjyuRMgTrgxgEvQZW9WJnVly3D9AxnNIGaDk8puZAEkITBz9M
	 sAhQA+sRbTQZhsp68Et3z2eselPBLELb/AgFW9OU4P8xuxSDQLdwp4GCvn1cVf/YDdDWm
	 aSVdna0Hbs2hKLsmwAvhodn1kos+Bd3/TD9gMGqlG4r68ZTdB/96POlwGsOH683/I/p7s
	 3Tqsd1RGR7o4+NoYq9ETo4w99tbYJ0kbUx2iBnLC4utcmzzbEFmgNv/LaWuUF3byG10hy
	 6u+JQpclP5VonoHYa2JV5doJVZcs9c97Sn1GTJt6rQGml3FpUnb3xG/R2myTmg22NAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ4eW2ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E003606A31F;
	Wed, 30 Dec 2026 11:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ4eW2ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F131F000D9;
	Wed, 30 Dec 2026 11:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631949;
	bh=hgeWmqM+Pq94h2R0ZK4tqIaHHjh6vFGKkChMORXmIk8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kJ4eW2irkGeox7yB3vTYv23Yzewthu8JpWg9+zPOtETH2Zuw38OUXqEDljMyQesRD
	 Ff/ECNJszVvEkAr8nF3Fq3F2k2arTuBeTk3P21aVYsE+aBib9RDJrza4hgWQ6GOCt0
	 rfBUz7rvUmVojm/5ikzjQRmLtUtG+elSnkOumF8JVShoyL89qM2TMEmYoUu8neAeV/
	 ODaJkcZcKsACwEfParp9Fax+z/Rala+DgZAkufubCkvBXZdxU4xnlP/rlZEw+GZHM7
	 mVSUa780pfLRMyFZX631HtbC76lRdYOZ3h//BTuBrXa7k/CXTtNNljkmyTYFXTd4zM
	 /1j3fdrbojeqA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 05E9F4383EE7; Wed, 30 Dec 2026 11:59:06 +0000 (GMT)
Date: Wed, 30 Dec 2026 11:59:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 0/2] ASoC: qcom: add audio support for Talos Lyra EVK
Message-ID: <8ed68a17-713b-4af0-9f4a-41a16083aec8@sirena.org.uk>
References: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="FaAOPBIJNdc83+il"
Content-Disposition: inline
In-Reply-To: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
X-Cookie: Phasers locked on target, Captain.


--FaAOPBIJNdc83+il
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 30, 2026 at 12:15:51PM +0530, Karthik S wrote:
> This series adds audio support for the Talos Lyra EVK platform, which
> is a QCS615-based System on Module paired with a Lyra carrier board.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--FaAOPBIJNdc83+il
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazTyBgAKCRAv73Ows9A4
ibg8AP40AYsgNpyMtk0MruAJUiJmvbioKgmXoY1M58wlX91MiAEAiI2Ngrncv1qu
07lPRLk18xMOVzeT9WUHFRzdIgjtqwA=
=chea
-----END PGP SIGNATURE-----

--FaAOPBIJNdc83+il--
