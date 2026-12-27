Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330840;
	b=O/owEkrmQPDWuRddZdIQ0FsIUvxe0qcxid3nRPDXzHlBngRX2ZNqKL9OZ3ZfviNUFepV
	 DTGtZ/MPpd4a3/AZAStj01fkH0P702W+hrnUfEq2rP3wMo9NblbeMgsRxlmeGRZrEM+qc
	 VYWaczuisWWnS5a2RZFQOSFGsPWGvO/0G+5HyFXxWy6OqX6KwHCVjoQXnm6lb/HyAYoLM
	 CQS77cnbdeTnRyp+8DKaynM1rUza+QGd0ukR8VxmDrQ0TVbiY3mzEtwy2lDXC7xxhpcIZ
	 ggj+wxNfL34yIzs/1BUJfgjF5J9u1/wsm8wpwyvdyPfH8lNAkcrCwkPo+QOF+llN49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330840;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=GvhCYDhbGRdn7S4almoavWf/Oy3oGSiVBkh4kMvfpB4=;
	b=Jl6pIZ5xGrJh4PV+8XOJhCK0ffW5KLLP517kqV9lbv1CH6xbtIUHC65L/WDEaeqGnDwK
	 bH1T75LJD0jrRoxRCWxV0Sbs3YRMvAh0jjr5/mfweRUBMnV7VLeBAzHiwtFhken/foMCC
	 lqyK1BfJSVgUTmHldn9o/gOwdlV5ln/OS9UDy6NSI+f0HW8LiMq3rqG8MHh9ZLPxsa5L8
	 k9uNWx0SIS6UFzVyJovVpldks+j6p5hVOzq/uTcXWjR06K0TZqL6DIYUKJkMSBZBfXdUm
	 aJGLgYW2Bnf3ELAIxsvelenil8bRbJ9ANFO+nVhHy+7pj069dQcn+hasb8VZ3CnZ2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR1WrXPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BCC606A31A;
	Sun, 27 Dec 2026 00:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR1WrXPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6541F000D9;
	Sun, 27 Dec 2026 00:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798330839;
	bh=GvhCYDhbGRdn7S4almoavWf/Oy3oGSiVBkh4kMvfpB4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BR1WrXPrfHy0kEcNcFbj3aebO8oVM33TuWwEZTUyNL9aWHkwdCjv66hSSnC2c4xUJ
	 EuT9Cx8bgz23hN+VD84askdFfYh1VinkcVOv8bxJuUaTTH2NRbeochRdlu87H+zfFG
	 jD73+flnpsdPW8F+cyxxTv6rwNwgy3PRkLhNrGWUiwX9UmICiPORF+9yWNr3//XZZU
	 Ql5UnPXekB+j2Jw7ZYol8NcIEevY++Kl1eiDU3WxewMwHBesSS0J5rRyJeQMuiWQkS
	 6LLHzDTlFDoSDrPWic9lpNJMqRrHsNQYQI5vado7Gk8hg2a8H/IqvIINoL6SnRcx2+
	 kj/CjSNZgLDAA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 7EC593F04CF3; Sun, 27 Dec 2026 00:20:37 +0000 (GMT)
Date: Sun, 27 Dec 2026 00:20:37 +0000
From: Mark Brown <broonie@kernel.org>
To: jasonfastner@protonmail.com
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and
 trigger
Message-ID: <85a27ef3-f00f-4b78-b6f4-084e70f7d216@sirena.org.uk>
References: <179831754431.7097.2036083530882618694@homeserver>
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
	protocol="application/pgp-signature"; boundary="AWELORB8rZ6NPYxy"
Content-Disposition: inline
In-Reply-To: <179831754431.7097.2036083530882618694@homeserver>
X-Cookie: Phasers locked on target, Captain.


--AWELORB8rZ6NPYxy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 26, 2026 at 08:39:07PM +0000, jasonfastner@protonmail.com wrote:
> On platforms such as AMD Stoney Ridge (acp_audio_dma + designware_i2s +
> cz-da7219-max98357a), S3 suspend/resume triggers acp_pcm_resume() ->
> acp_init(), which soft-resets the ACP block and reverts DesignWare I2S
> registers (such as TCR0 from 16-bit WLEN=2 back to its 32-bit reset
> default WLEN=5, and CCR) to their reset defaults.

This doesn't apply against current code, please check and resend.

--AWELORB8rZ6NPYxy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazBZ1QAKCRAv73Ows9A4
iQZAAQCjeKK6vx5aA6FX2vlwZqbQPJUBOmeEyjWqOAeHDsQ1awEAkB7DOZOoWxpk
mojcayUhNc0v7u6fiELVNKdrqHA2kQk=
=C82S
-----END PGP SIGNATURE-----

--AWELORB8rZ6NPYxy--
