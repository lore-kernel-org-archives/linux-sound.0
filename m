Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072851;
	b=OLD4ScDmVvyOIP2bIaRriXXfOZgGZqpj0BQhE4Dutei7jijRzXAdhJvOcT5YrQvLxtlS
	 84Nse//5mnF/ORhfVCe3CGW/YwQ2DoB7M2Z+ST9NOZ8pzdOYJo9S0Ld/JksGEib5PPJ3I
	 jnMRNBRfmZzRc2ZqlJ4HdSU5VKLXfVes0DxQgBUgirgsEwn6PRzFXO6ySioZPcyebTJCP
	 5fLgWOotfms+zexbdWQXw+ZxX5kNs7uA2BJtTRJDkUCdtUD6ZocK9mh5pEtifFeMU20bl
	 YntBENud6arof1Jyot2vL1RNFtCEkl4Ds/AVyfRKGca8jPcg7CQN77DbCNx2ddnt/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072851;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=pRFLKxtwLR0ZSpl7qqvtJ7iN8D6yyfs96OwFzh1vTlw=;
	b=tU1StSh2NqsVVOvIW5Bi16Ph4cT2V5bdFlfzBibKrSJfsZQ3CN/5DFZ6s9qnhMjuQTmH
	 Epze16l53Z5Dj5CzVLFLLB/1FUWnQgrfX9iQkDaPFppNg061OaMxt8j7fttjAj+cM/tKy
	 YsSscLw/UG0zud8xCk22RMNJIUtYjbkjzXTyeri8a4fmG3cbLl7ItY9FEa46APOPe7TkF
	 Gm1h8smxxR4RYVbwSElpCobMcbCz84PIRM5gHkeWNA1BZiNOwhz5vDfWJxgAFiapArcIB
	 TH6zIAZmvDn8kfgl7NYxYZb9oVkG5wa/ACNdAbl5qO2sP/gSfsOxVhI/s3wlfmi8iJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f93MfwBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FDA606A31A;
	Sat, 12 Dec 2026 10:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f93MfwBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385D81F00936;
	Sat, 12 Dec 2026 10:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072851;
	bh=pRFLKxtwLR0ZSpl7qqvtJ7iN8D6yyfs96OwFzh1vTlw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f93MfwBLI9w3myLgneVJpriBQVss8M9zd28wUr5l9xGCyDbJKZCnno/jreawNW+Uv
	 ladL0+URFS3Xb39yYE2H1m092UIQUv88lmsAmXvYky3+GS2h3FlR/dC7K0gQXR9NqU
	 BpgUlu8NjjKml8a0Kg0ky7SxfMMxWLoWIC4IR+09Rd0Gbu4RJMP/4N3/iJB0c/Hikl
	 FaoZzQMdyv9f3to9vkveKFTzA0v/Zpy1azENY1b8MWdsP+bioCyPN1e5iQuw9p6BgF
	 HoNe27pM4qz9n9zjDUSXwn9tc3BpFdJun7qd0NRUNUZ9/6j2jxH7EGsJRgKkuknOsL
	 ruSApv2Oz3gzA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 28881378E6D5; Sat, 12 Dec 2026 10:54:08 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:54:08 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: rt5663: cancel the jack detect work on remove
Message-ID: <047a71d3-08a0-4450-9d20-c0bc485f5485@sirena.org.uk>
References: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>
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
	protocol="application/pgp-signature"; boundary="nwgAa/PStfcmb//d"
Content-Disposition: inline
In-Reply-To: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>
X-Cookie: snafu = Situation Normal All F%$*ed up


--nwgAa/PStfcmb//d
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:29:02PM +0800, Hao Jiang wrote:
> rt5663_i2c_remove() frees the IRQ and disables the regulators but does not
> cancel rt5663->jack_detect_work.  rt5663_irq() queues that delayed work with
> a 250 ms delay, and rt5663_set_jack_detect() queues the same work through
> rt5663_irq(0, rt5663).  If the work is queued before the driver is removed,

This doesn't apply against current code, please check and resend.

--nwgAa/PStfcmb//d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0nzAAKCRAv73Ows9A4
ifFUAQCVvLKM5HRDJZHGsWMrMup2vUOpa+jy8diVtWOWsYkkeAEAgEdoDqQuqc/J
bgWVd9VmBn+6yDUcQHpdjbBxe2O3kgs=
=kifc
-----END PGP SIGNATURE-----

--nwgAa/PStfcmb//d--
