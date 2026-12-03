Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304156;
	b=FrvqMGuJTf9Ic3V5QAewlMrNkEhQBPnWk0VCF8TKx4MqKedW0BLK/CC8B1s99no5A5ql
	 RPKq5bPplGRALd1E0dmJaBNsOniMX9FTSxUi619wpA0wDqQ+4n43PKMv2rQ0SU5OQRp77
	 VP45MyxIhMr01FpXsaT+cCnr/V7iQSrDjjAPQLRmOT5fpmK+iOnFXjG5L8mouyzHATNq0
	 LxiIkh79J9ES00pf9FfUNmO2PR+2efQHHXZLRvMv+FpEY20MzxvkFU1ZnBhGaQBHrlyRk
	 A/viGAloxfY/PZoUojTvxccEOoGFLbofIuVPZAJseEH/Bg+pQdd4zNgnj8KbYH2LfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=KYmRij0vn5JLxSydINWgmweXNU+skt250QwUsJ7TmLU=;
	b=jahsVY1J/Ek+iT6e9r4zgHCTH8RT/o5Sf+2/OQh+uIPUnZv80awk+rJz29OtLqlSbf0x
	 h34SG5PCynmmfB2H9fxStO1HNtUY87wrXOGkKEROyGoyvIKhUJSviKEp6iA6BxoRRbv+7
	 3rC0j88ZPt9XEI3U8Y2MQuCgDqLEBJbc9lvdbNyX/vQAiPWjqvAoWaNkIkd/BxiHWTPeq
	 uiEtcBtVzzg2pHVLr9pg4rglu+pWYs56WucNoEbyRzVJChQ9TSBBUxHtk6x/D4ZfIUxob
	 B/Bb8woTS1KfS4csZgG5vvHTiyYbviR+x0V4o0TlPk/6FCakcqe1N8Ng/XRdpAAAbVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMc+hJ2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001C1606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 13:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMc+hJ2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA6B1F000C1;
	Thu,  3 Dec 2026 13:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304155;
	bh=KYmRij0vn5JLxSydINWgmweXNU+skt250QwUsJ7TmLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kMc+hJ2Xo2byhWF6xoZy5OniFQgdmtgXbqx+DN2Vhgkciv2tYFbm1v7IaujgI8owS
	 RihbdtNP4kAHA4is09H3VBp5BKfoVhONJcBhOLWSXFLlpoHK7xA0SHZhwg6wDwW/PF
	 ECpsVE5GqWA8g79YPuCMgKXVzSME1LUBMoQ66OGzPhW4Cl5hBM2qfJHfneoGobsTjI
	 e7Wif2OZPRaotPrMo/r0rcL9NLgavrX5x+RmhOUmFA84QjaA4In25WPW9SraeevIBR
	 2cNQ5vOtl/O5beMQXto3naIB+2z7d4j5tUZYIBttCjM2UjIRfroWjYz6U0iUFNmt10
	 ptLrR3i9XMX5w==
Date: Thu, 3 Dec 2026 13:22:30 +0000
From: Mark Brown <broonie@kernel.org>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: qianghua.wang@senarytech.com, linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org, 'Liam Girdwood' <lgirdwood@gmail.com>,
	'Jaroslav Kysela' <perex@perex.cz>, 'Takashi Iwai' <tiwai@suse.com>,
	'Cezary Rojewski' <cezary.rojewski@intel.com>,
	'Peter Ujfalusi' <peter.ujfalusi@linux.intel.com>,
	'Kai Vehmanen' <kai.vehmanen@linux.intel.com>,
	'bo liu' <bo.liu@senarytech.com>
Subject: Re: reply: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire
 codec support
Message-ID: <bcf1efde-187c-4bf0-98bf-0dbf47ab7cfe@sirena.org.uk>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
 <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
 <00f501dd82c7$75bc9960$6135cc20$@senarytech.com>
 <38822201-42c1-4caa-8adb-fffbcd6fcb96@linux.dev>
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
	protocol="application/pgp-signature"; boundary="FsmO9lTDILPVa/Q6"
Content-Disposition: inline
In-Reply-To: <38822201-42c1-4caa-8adb-fffbcd6fcb96@linux.dev>
X-Cookie: Great minds run in great circles.


--FsmO9lTDILPVa/Q6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 01:35:28PM +0100, Pierre-Louis Bossart wrote:

> My preference as a reviewer is to focus on what's different between
> drivers or specific to a given hardware version, rather than scroll down
> pages after pages of identical stuff. It's boring and difficult to review.
> I don't view the extraction of common parts as a major risk for the
> existing SN624 but it's not zero-risk either - every refactoring can
> lead to mistakes.

> Mark, what would you recommend?

I would tend to prefer to factor the code out of the existing driver
then add the new devices rather than add the new devices and then merge
- as you say it's more code to review, and if there's two separate
copies with potentially unintended differences there's always a chance
for things to go wrong in the process of deduplicating.

--FsmO9lTDILPVa/Q6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRbRYACgkQJNaLcl1U
h9Bfxgf9HUeQjTFjYHAdFzQgfz2rF5r4xbozq5DvXsyTLVcnSS7NDWLObLnoYKK/
2xRUCZmWgGeS+bSrI90DyEn+cpXC8Fzi0OMIko97WBjx6BZYczr1uheTe8IBlwwh
LXwXkbZJHYRDIJShBj2Zb0DwJUvi6p8gl7gl19fpKbGqZ2c81sSgGq0mOig80pk1
szvR7QIvJ5F/IoZoTuq5QGinvAd04DrYk709RQNu4JOwhXUojeISjhPTmnSs+daL
jtiq69LVO2VYM+G//hxp2l8r0RGJskN5szynAOTzFDuOw191n2Ur/7uHAktm8Tam
71K+jnMnAuZoz9NMr6iVfaXMdkCyMg==
=vl9D
-----END PGP SIGNATURE-----

--FsmO9lTDILPVa/Q6--
