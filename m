Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310441;
	b=V9a0z/qj6xMOfW3uw2czPWx2H62eFPG/dNoW2vzyBM6r5MBGTa0KlYTN8UaFjdK+BTfi
	 cc+kv+wcvBlAqMiPZrVbcW+WHqWYqdLU6hDG9YuBV8TH+aSt8R53nPHSQniFN1a3xc9Rb
	 3ywB5nR50OnowS/e+7pfsAG27lZ0UiUtOafo93CE8JkNd0AHjXxAhA3/NF4Cfg7nTnlhy
	 VIMLm7/rXXWz5uZ6GO1dxXDqxxVN30jV7QB5oLhrO9MGAC28e1Swyz7LRojgnk47MyXY1
	 7emlw4orhdCQWgZwXrC4mIqSiX8MG7R+lXJTAyWk0C2hZFKGk3yVnIZRAjUDtri6+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310441;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=q9uJggAIgos9OBxHR2FCXOWKPHw81WLCKrBoBGmT/NE=;
	b=JK5QdgiqPBIOOT7LN4SvSNg3unmc0ktG6pC3cXN61BEAhzp/CqoS9dlOC42/D7rJC1vl
	 J8Q6I/PeDvi/qYdxZFWWHU+70f5P8Sd91Cz1g7qy0ckCnd93iAlz5k+J5ZZIlEGnSqHGN
	 dnknPLS7quoDYp6Gyb6cY6D4Tpyyk3l3vnFIdGAf46AJF1MIyWx04VTpwU1+LBXODfz9Y
	 gPuyTWFobAullceg53mohvCQN1/jvRBCMMvfLN+H1gXVsE13w5/ie0ysYY74j+1aunk0+
	 dcddT//g9AVFd3xFzkiwsFW62RFVDmXRcMraVi6FsvkJ00YAImQudQYjwWXaq3u+erQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPjNfHUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96E7606A31A;
	Sat, 26 Dec 2026 18:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPjNfHUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6281F000D9;
	Sat, 26 Dec 2026 18:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310441;
	bh=q9uJggAIgos9OBxHR2FCXOWKPHw81WLCKrBoBGmT/NE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nPjNfHUb6IjRQnZGKmYmfku66s3dw1nMAOdxyZN4Bh8SkfsrTVhSbyCfpNuy3lWoO
	 0VVS1RsYQdf0Bs8PYdq1LdrFwE4G7AmJhQUhxSDQoHwZlACiWi33n3c5ELsFnU+4xn
	 VK3uULNJZ8w/gdjNCyBIbfhE3CFHPJjRCZHhdfWpOfym360SMFHeBQE6tuXqfjEOSR
	 /jA3gdiw+sR7d5/Vv8yacFNryHF+cv4L8fQSJD7X6pDx/A87gO2HPM3+oTstO4Wvel
	 MXc7lxkJCrm2a5mm73PzJdWZ/GoTlxrjURHP/seaH1lKEVI0eAMFeOsydekdPaXz6M
	 hZOk4H8jtKZDw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id CF72C3E7AAC5; Sat, 26 Dec 2026 18:40:39 +0000 (GMT)
Date: Sat, 26 Dec 2026 18:40:39 +0000
From: Mark Brown <broonie@kernel.org>
To: jasonfastner@protonmail.com
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and
 trigger
Message-ID: <3c56e23d-ada8-4430-be3c-895130b2aba3@sirena.org.uk>
References: <179826298169.7097.14256682018475045622@homeserver>
 <179826548557.7097.987343940024642911@homeserver>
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
	protocol="application/pgp-signature"; boundary="BLYOdHOB1g68JGJ0"
Content-Disposition: inline
In-Reply-To: <179826548557.7097.987343940024642911@homeserver>
X-Cookie: Phasers locked on target, Captain.


--BLYOdHOB1g68JGJ0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 26, 2026 at 06:11:28AM +0000, jasonfastner@protonmail.com wrote:
> On platforms such as AMD Stoney Ridge (acp_audio_dma + designware_i2s +
> cz-da7219-max98357a), S3 suspend/resume triggers acp_pcm_resume() ->
> acp_init(), which soft-resets the ACP block and reverts DesignWare I2S
> registers (such as TCR0 from 16-bit WLEN=2 back to its 32-bit reset
> default WLEN=5, and CCR) to their reset defaults.

Please don't send new patches in reply to old patches or serieses, this
makes it harder for both people and tools to understand what is going
on - it can bury things in mailboxes and make it difficult to keep track
of what current patches are, both for the new patches and the old ones.

--BLYOdHOB1g68JGJ0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazAKIwAKCRAv73Ows9A4
iVQSAP0YXPuZg3/NjFTNAw1NY18bsUQmmZSZZ1FkZfTqeNwmLQEAo8Izau00FxOK
OHpsDL9POBYNGWN94dNkep24vQYQ1AA=
=tkQj
-----END PGP SIGNATURE-----

--BLYOdHOB1g68JGJ0--
